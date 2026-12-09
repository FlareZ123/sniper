#pragma once
// Local replay adapter: exact GMP integer arithmetic for the pinned checker.
// The original source is unchanged; this is not a Boost compilation.
#include <gmpxx.h>
namespace boost { namespace multiprecision { using cpp_int = mpz_class; } }
