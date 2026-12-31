#!/usr/bin/env perl

package use_schema_test;

use strict;
use warnings;

Wrapt::Data::Schema::Test->test_use();
Wrapt::Data::Schema::Test->test_new();
Wrapt::Data::Schema::Test->done();

1;

package Wrapt::Data::Schema::Test;

use strict;
use warnings;

use Test::More;

use lib './lib';

sub test_use {
	use_ok('Wrapt::Data::Schema');
}

sub test_new {
	{
		### Data::Rx schema id
		my $schema_id = Wrapt::Data::Schema::RX_SCHEMA_ID();
		my $schema_class = 'Wrapt::Data::Schema::Rx';

		my $schema = Wrapt::Data::Schema->new($schema_id);

		my $is_schema_obj_rx = ((defined($schema)) && ($schema->schema_obj()->isa($schema_class)));

		ok($is_schema_obj_rx);
	}

	{
		### Kwalify schema id
		my $schema_id = Wrapt::Data::Schema::KW_SCHEMA_ID();
		my $schema_class = 'Wrapt::Data::Schema::Kwalify';

		my $schema = Wrapt::Data::Schema->new($schema_id);

		my $is_schema_obj_kwalify = ((defined($schema)) && ($schema->schema_obj()->isa($schema_class)));

		ok($is_schema_obj_kwalify);
	}

	{
		### Wrong (empty) schema id
		my $schema = Wrapt::Data::Schema->new();

		my $is_schema_valid = (defined($schema));

		ok(! $is_schema_valid);
	}
}

sub done {
	done_testing();
}

1;

