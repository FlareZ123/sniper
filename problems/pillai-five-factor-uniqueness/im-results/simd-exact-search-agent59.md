# SIMD acceleration with exact final divisibility

The bounded parallel search has a certified vectorized terminal filter. Apply [pillai_bounded_simd_progress.patch](../sims/pillai_bounded_simd_progress.patch) to [pillai_bounded_parallel_adaptive.cpp](../sims/pillai_bounded_parallel_adaptive.cpp), for example using patch -o pillai_bounded_simd_progress.cpp pillai_bounded_parallel_adaptive.cpp < pillai_bounded_simd_progress.patch. Compile g++ -O3 -std=c++17 -fopenmp -march=native on an AVX-512-capable CPU (requires AVX512F, AVX512DQ, and FMA). Do not use fast-math. The previous scalar code remains a portable exact replay route.

The exact terminal numerator a=2Bx-B-1 and denominator b=Dx-2B are positive. In the 64-bit path both final integers fit unsigned 64 bits and the modular intermediate operations preserve their exact residues. In the 128-bit path, multiplication by a 32-bit prime x splits the coefficient's low limb into two 32-bit halves, computes the two full 64-bit products, adds the shifted middle term and carries into the high limb. The high limb includes the exact high-coefficient product and the shifted middle product. The proven overall 128-bit bound ensures no lost high carry. Subtraction is exact with an unsigned borrow. Thus the vector integers equal the corresponding scalar integers.

For positive integers a,b, the floating conversion of an exact 128-bit unsigned integer uses separately rounded hi and lo and a fused multiply-add hi*2^64+lo. Under round-to-nearest IEEE binary64 with unit roundoff u=2^-53, both separate conversions have relative error at most u (zero is exact). The fused addition introduces at most u relative error, giving total relative error at most (1+u)^2-1<3u. The 64-bit conversion is even tighter. Division has relative error at most u, so the final computed quotient q differs from a/b by relative error less than 16u, from the bounds (1+3u)(1+u)/(1-3u) and (1-3u)(1-u)/(1+3u). All quantities here are normal finite positive binary64 numbers: the integer inputs are <=2^128 and >=1.

If q<2^40 and a/b is an integer, the distance from q to that integer is less than 16u*2^40/(1-16u)<2^-8. The nearest-integer rounding gives the closest integer; the difference is exactly representable by Sterbenz's lemma for these positive values. Hence every integral exact quotient is retained by the near-integer mask. The filter also retains q>=2^40 and unordered lanes. Every retained candidate is recomputed by exact integer division and the final defining identity is asserted. False positives are harmless; there are no false negatives. The source checks IEEE binary64 and round-to-nearest settings in every worker.

A full replay at N=10^17, k=7..19 matched scalar terminal and interval counts exactly and produced zero candidates (0.718282 seconds for SIMD). The N=10^22 run used four workers. Its explicitly completed shards so far are:

| k | Terminal tasks | Feasible intervals | Prime x trials | Survivors |
|---:|---:|---:|---:|---:|
|9|4009125323|3556869423|329099599157|0|
|10|4916275934|4355403282|213674255039|0|
|11|2043946313|1809804184|49098972653|0|
|12|266915240|236517186|3735878886|0|
|13|7568349|6704731|60795973|0|
|14|15448|13594|63917|0|
|15|0|0|0|0|

Counts for k>=14 are redundant with the separate exact high-factor exclusion up to N2. Do not infer completion of k=7 or 8 from this partial census. The global established lower bound remains 10^21 until all remaining shards finish.
