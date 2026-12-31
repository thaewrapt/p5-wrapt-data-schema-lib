#!/usr/bin/env perl

package use_schema_rx_test;

use strict;
use warnings;

Wrapt::Data::Schema::Rx::Test->test_use();
Wrapt::Data::Schema::Rx::Test->test_new();
Wrapt::Data::Schema::Rx::Test->done();

1;

package Wrapt::Data::Schema::Rx::Test;

use strict;
use warnings;

use Test::More;

use lib './lib';

sub test_use {
	use_ok('Wrapt::Data::Schema::Rx');
}

sub test_new {
	new_ok('Wrapt::Data::Schema::Rx');
}

sub done {
	done_testing();
}

1;

