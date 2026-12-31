#!/usr/bin/env perl

package Wrapt::Data::Schema;

use strict;
use warnings;

our $VERSION = '0.7.0';

use fields qw(_schema_obj);

use base qw(Wrapt::Common::Obj);

use constant RX_SCHEMA_ID => 1;
use constant KW_SCHEMA_ID => 2;

sub new {
	my $self = shift();
	my $schema_id = shift();

	# FIXME: better validation and test cases.
	my $is_schema_id_valid = ($schema_id);

	unless ($is_schema_id_valid) {
		warn "Invalid schema_id: '${schema_id}'.";

		return undef;
	}

	my $schema_obj = _schema_factory($schema_id);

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

	my $schema_id = shift();

	if ($schema_id == RX_SCHEMA_ID()) {
		use Wrapt::Data::Schema::Rx;

		$schema_obj = Wrapt::Data::Schema::Rx->new(@_);
	}
	elsif ($schema_id == KW_SCHEMA_ID()) {
		use Wrapt::Data::Schema::Kwalify;

		$schema_obj = Wrapt::Data::Schema::Kwalify->new(@_);
	}
	else {
		warn "Unsupported schema_id '${schema_id}'.";

		return undef;
	}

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

	$is_validated = $schema_obj->validate($data, $schema_data);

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

