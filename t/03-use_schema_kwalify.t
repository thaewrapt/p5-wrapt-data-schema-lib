#!/usr/bin/env perl

package use_schema_kwalify_test;

use strict;
use warnings;

Wrapt::Data::Schema::Kwalify::Test->test_use();
Wrapt::Data::Schema::Kwalify::Test->test_new();
Wrapt::Data::Schema::Kwalify::Test->done();

1;

package Wrapt::Data::Schema::Kwalify::Test;

use strict;
use warnings;

use Test::More;

use lib './lib';

sub test_use {
	use_ok('Wrapt::Data::Schema::Kwalify');
}

sub test_new {
	new_ok('Wrapt::Data::Schema::Kwalify');
}

sub done {
	done_testing();
}

1;

