#!/usr/bin/env perl

package Wrapt::Data::Schema::Rx;

use strict;
use warnings;

# FIXME: we should add an Wrapt::Data::Schema::Abstract implementation to reuse all the same code/structure from our concrete implementations
use fields qw(_schema_obj);

use base qw(Wrapt::Common::Obj);

sub new {
	my $self = shift();
	
	my $schema_obj = _schema_factory();

	my $is_schema_obj_valid = (defined($schema_obj));
	
	unless ($is_schema_obj_valid) {
		warn "Could not get a valid 'schema_obj' from schema factory.";

		return undef;
	}

	$self = $self->SUPER::new(@_);

	$self->_schema_obj($schema_obj);

	return $self;
}

sub _schema_factory {
	my $schema_obj = undef;

	use Data::Rx;

	$schema_obj = Data::Rx->new();

	return $schema_obj;
}

# Getter/setter for internal users
sub _schema_obj {
	my $self = shift();
	my $field = '_schema_obj';
	my $value = shift();

	return $self->_field_value($field, $value);
}

# Read-only for external parties
sub schema_obj {
	my $self = shift();

	return $self->_schema_obj();
}

sub validate {
	my $self = shift();
	my $data = shift();
	my $schema_data = shift();

	my $is_validated = undef;

	my $schema_obj = $self->_schema_obj();
	my $schema = $schema_obj->make_schema($schema_data);

	$is_validated = $schema->check($data);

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

