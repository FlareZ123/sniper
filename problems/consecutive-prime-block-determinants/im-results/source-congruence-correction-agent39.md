# Source-congruence correction for the Mersenne divisor-pair census

**Status:** exact correction to the relaxed finite census; no original determinant solution.

## The missing condition

The frozen opposite-sign setup uses an odd positive integer e, h=2e, t in {-1,+1}, and
`v=hV+t=2eV+t` for an integer V>0. The residual factorization sets
`a=2^e`, `x=a+z-v`, and `y=a+z+v), with
`xy=a^2-1` and `x+y=2(a+z)). Writing `z=4es`, the other source congruence is
`2s ≡ t (mod e)`.

The converse in the relaxed divisor-pair note checks `2s ≡ t (mod e)`, but does not check the independent defining condition `v=2eV+t`. For integer V this is exactly
`v ≡ t (mod 2e)`. Thus the exact source-compatible divisor-pair correspondence must impose **both**
`2s ≡ t (mod e)` and `v ≡ t (mod 2e)`, where `v=(y-x)/2).
When z>0 the residual identity gives v>1, so the second congruence reconstructs a positive integer V=(v-t)/(2e).

## Explicit finite counterexample to the relaxed converse

At e=7, take
`x=43, y=381, z=84, v=169, s=3, t=-1, r=1`.
Then
- `xy=16383=2^14-1`;
- `x+y=424=2(2^7+84)`;
- `v^2=28561=z^2+1+z·2^8`;
- `z=4es`, and `2s=6 ≡ -1 (mod 7)`;
- `r=(2s-t)/e=1) is positive odd.

But `v=169 ≡ 1 (mod 14)`, not `-1 (mod 14)`. Hence no integer V satisfies `v=14V-1`; this tuple is a solution of the relaxed divisor-pair equations, not of the full source setup. The omission is not implied by the sum congruence.

## Exact regression

`sims/check_divisor_pair_source_congruence39.py` enumerates all positive factor pairs x<y of 2^(2e)-1 for 1≤e≤20 using exact integer arithmetic. It reproduces 594 checked factor pairs and the eight tuples satisfying the relaxed s-congruence. Applying the missing v-congruence leaves seven source-compatible tuples; the sole rejected tuple is the e=7 example above. This is a finite census, not an asymptotic exclusion.

The previous dossier statement that eight tuples satisfy the source congruence should therefore be read as eight relaxed s-congruence tuples. The Critic's separate reconstruction reports that all eight relaxed tuples have reconstructed p=1, so none is a prime-pair example; this correction does not change the original determinant status or solution count.

## Corrected equivalence

For z>0, the factor-pair converse is source-exact when it assumes:
1. e odd positive, t∈{-1,+1}, s>0, 2s≡t (mod e);
2. x<y positive integers, xy=2^(2e)-1 and x+y=2^(e+1)+8es;
3. with v=(y-x)/2, also v≡t (mod 2e).

Then r=(2s-t)/e is a positive odd integer, V=(v-t)/(2e) is a positive integer, and the original residual identities follow. Dropping item 3 gives only the relaxed square-equation reformulation.

No claim is made here about the prime/order constraints on the reconstructed p,q, and no complete solution or original-solution count change is justified.
