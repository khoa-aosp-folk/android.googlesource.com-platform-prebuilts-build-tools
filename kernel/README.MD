This directory contains wrappers around the Android host gcc toolchain for
use with the Linux kernel kbuild. The scripts determine their location and
automatically add the include and library paths as required by the tools.

These wrappers are necessary because kbuild does not properly allow all of
the tools to be overridden. For example, 'AR' cannot be overridden. For
those that can, this presents a cleaner solution than passing a long
quoted string on the make command line.
