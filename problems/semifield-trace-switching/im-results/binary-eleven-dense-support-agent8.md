# Degree eleven: dense-support reduction and unique completion

Agent 8, 2026-12-04. Strengthens [degree-eleven support rank and consecutive-Frobenius theorem](binary-eleven-support-rank-agent8.md); all results are quantitative companions, pending independent review/priority. No additional original-problem count.

## Theorem

For the binary degree-eleven trace-quotient code, length 2047, dimension 111,

    448 <= mu(2,11) <= 489.

More importantly, if 0<wt(f)<=489 then every interior coefficient a_2,...,a_9 is nonzero. The only possible nonconstant coefficient masks (bit d-1 means a_d!=0) are 510,511,1022,1023. Thus 1019 of 1023 nonempty supports are rigorously excluded at the affine-product upper bound. This supersedes the earlier 446 lower bound and 416-mask exclusion.

The [supplemental exact checker](../sims/binary_fiber11_support_rank_dense_agent8.cpp), git blob 0255b0acd6819d3ba5f130722cb8d34837376692, includes the first checker (blob 383e3ba808e29c378cbcfacc7fda7e292efec672) for its deterministic rank-certificate generator and verifier. Compile with g++ -O3 -march=native (assertions enabled). A 527-character plan selects one inversion representative at a time: either the proved consecutive-Frobenius support bound or a unit-gap bound, a deterministic certificate budget and orientation, or one of three explicit dense orders. Every generated rank bound is verified against the triangular Fourier zero conditions of the first manuscript, so the discovery plan makes no unverified assumptions. Every one of the 1023 supports is covered; all nondense masks assert a lower bound >=490. Explicit 448-row orders cover masks 510 and 511 (and its inverse 1022). For full support, the earlier 447-row order gives weight >=448 if the constant Fourier coefficient c=0, since c is the weight parity. When c=1, zero is also a known-nonzero Fourier frequency, and a separate explicit 451-row order with exact support proves weight >=451. The full executed local result is

    minimum=448 generated=425 excluded=1019 remaining: 510 511 1022 1023

All 527 inversion classes completed with no failed assertion. The upper witness of weight 489 is in the first report.

## Unique endpoint completion

For any fixed interior tuple (a_2,...,a_9), at most one word of weight <=489 exists as (a_1,a_10,c) varies. If two such words were different, their difference would have weight <=978 and form

    Tr(gamma x + delta/x) + c'

on K*. If both gamma and delta are nonzero its weight is at least ceil((2047-2sqrt(2048))/2)=979 by the binary Kloosterman Weil bound. If exactly one is nonzero its weight is 1023 or 1024, and if neither is nonzero the nonzero difference is all ones. All contradict <=978. This is a genuine uniqueness statement, not an efficient enumeration of the interior tuples.

## Remaining algebraic obstruction: six rank-one recurrences

For a dense interior core, the identities

    a_(d+1) a_(d-1)^2 = a_d^3, d=3,...,8,                (R)

are equivalent to a_d=beta alpha^(2^d) for d=2,...,9, with alpha,beta nonzero. Indeed all ratios a_(d+1)/a_d^2 then equal beta^(-1), and choose alpha from a_2=beta alpha^4. Conversely the displayed rank-one form satisfies (R).

If a word of weight <=489 has this core, it must be an affine trace product. Subtract the homogeneous product Tr(alpha x)Tr(beta/x), whose interior coefficients are precisely the core. The difference is Tr(gamma x+delta/x)+c'. Write A=Tr(alpha x), B=Tr(beta/x). The character identity

    (-1)^(AB) = [1+(-1)^A+(-1)^B-(-1)^(A+B)]/2

expresses the signed sum of the word as half a signed combination of four sums over x!=0 with coefficient pairs (gamma,delta), (gamma+alpha,delta), (gamma,delta+beta), (gamma+alpha,delta+beta). Unless gamma is in {0,alpha} and delta in {0,beta}, all four sums have absolute value <=2sqrt(2048) (one nonzero coordinate has sum -1). Thus the weight is >=(2047-4sqrt(2048))/2>489. In the remaining case the word is an affine product (Tr(alpha x)+u)(Tr(beta/x)+v) or its complement. The complement cannot have weight <=489, since the four-sum formula bounds the affine-product weight by (2047+2+2sqrt(2048))/4. By the affine-product extremal formula in [degree-eight report](affine-rank-and-binary-eight-agent8.md), its minimum is 489. Therefore proving (R) for all words of weight <=489 would close degree eleven and classify all minimum words as affine products.

There is a direct Fourier-rank route to (R). Put e_d=2^d-1. The equality e_(d+1)+2e_(d-1)=e_d+2e_d produces a 2-by-2 Fourier minor with determinant a_(d+1)a_(d-1)^2+a_d^3. If this is nonzero, every Frobenius rotation of the minor is invertible. A block triangular certificate can use singleton diagonal frequencies and diagonal 2-by-2 blocks: for a rotated minor at row anchor v and rotation j, the two rows are v and v-2^j and the columns e_(d+1)2^j-v and e_d 2^j-v, all modulo 2047. All entries in previous rows and these two columns must vanish. Such a certificate of total rank >=490 for each failed recurrence would prove (R). Initial sampled greedy block searches for d=3,4,5 on the full allowed support reached ranks around 441–445, below 490; this is not a proof of (R) or evidence of a counterexample. Improve the block search or exploit simultaneous recurrence failures and algebraic dependencies rather than replay the single-diagonal census. Also, singleton frequencies must be guaranteed active for the particular endpoint mask when using a future certificate.

## Amplification

The established quadratic [subfield amplification](subfield-amplification-agent8.md) with m=11, Q=2048, largest proper divisor h=1 now gives mu(2,22)>=(2048-2)*448=916608. If the global degree-22 word has an identically missing interior residue family (a_j=a_(j+11)=0 for some 2<=j<=9), every nonconstant restriction to an F_(2^11)^* block misses that coefficient, so each has weight >=490. Any active nonzero residue family vanishes on at most 3 of 2049 blocks by the prior relative-norm circle fixed-point bound. Thus the missing-interior-residue stratum has weight >=2046*490=1002540. The all-middle case is much larger by the prior norm-circle Kloosterman bound (or constant all-ones case). This transfers the dense-support exclusion to a new degree, not merely a numerical minimum bound.
