#!/usr/bin/env perl

package Wrapt::Data::Schema::Kwalify;

use strict;
use warnings;

# FIXME: we should add an Wrapt::Data::Schema::Abstract implementation to reuse all the same code/structure from our concrete implementations
use fields qw();

use base qw(Wrapt::Common::Obj);

sub validate {
	my $self = shift();
	my $data = shift();
	my $schema_data = shift();

	my $is_validated = undef;

	use Kwalify qw();

	eval {
		Kwalify::validate($schema_data, $data);
	};

	$is_validated = ($@) ? 0 : 1;

	unless ($is_validated) {
		warn "Failed to validate the data against the schema, reason: '${@}'.";
	}

	return $is_validated;
}

# We need an access to all current errors from the caller
sub _last_error {
	# FIXME: implementation 

	return undef;
}

sub last_error {
	# FIXME: implementation 

	return undef;
}

1;

