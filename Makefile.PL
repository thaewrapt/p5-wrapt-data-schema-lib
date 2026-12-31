#!/usr/bin/env perl

package Wrapt::Data::Schema::Makefile;

use strict;
use warnings;

use ExtUtils::MakeMaker;

WriteMakefile(
	'NAME' => 'Wrapt::Data::Schema',
	'VERSION_FROM' => 'lib/Wrapt/Data/Schema.pm',
	'PREREQ_PM' => {
		'Wrapt::Common::Obj' => '>= 0.6.0'
	}
);

1;

