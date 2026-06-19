#!/usr/bin/perl
#
# DESCRIPTION:
#       Test sending more than one passive result to nsca
#
# COPYRIGHT:
#       Copyright (C) 2007 Altinity Limited
#       Copyright is freely given to Ethan Galstad if included in the NSCA distribution
#
# LICENCE:
#       GNU GPLv2


use strict;
use NSCATest;
use Test::More;

my $iterations = 10;

plan tests => 2;

my $data = [
	["hostname", "0", "Plugin output"],
	["host", "service", 0, "A good result here"],
	];

my $copies = [];
for (1 .. $iterations) {
	my $c = [ map { [ @$_ ] } @$data ];
	push @$copies, @$c;
}

foreach my $type (qw(--single --daemon)) {
	my $nsca = NSCATest->new( config => "basic" );

	$nsca->start($type);

	my $i = 0;
	for($i; $i < $iterations; $i++) {
		$nsca->send($data);
	}

	my $output = $nsca->wait_cmd_count(scalar @$copies);

	is_deeply( $output, $copies );

	$nsca->stop;
}
