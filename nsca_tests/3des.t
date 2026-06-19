#!/usr/bin/perl
#
# DESCRIPTION:
#	Test sending passive results with 3DES encryption
#
# COPYRIGHT:
#	Copyright (C) 2007 Altinity Limited
#	Copyright is freely given to Ethan Galstad if included in the NSCA distribution
#
# LICENCE:
#	GNU GPLv2

use strict;
use NSCATest;
use Test::More;

plan tests => 2;

my $data = [
	["hostname", "0", "Plugin output"],
	["host", "service", 0, "A good result here"],
	["host54", "service with spaces", 1, "Warning result"],
	["host-batman", "another service", 3, "Unknown status"],
	];

foreach my $type (qw(--single --daemon)) {
	my $nsca = NSCATest->new( config => "3des" );

	$nsca->start($type);
	$nsca->send($data);

	my $output = $nsca->wait_cmd_count(scalar @$data);
	is_deeply($data, $output, "Got all 3DES data as expected");

	$nsca->stop;
}
