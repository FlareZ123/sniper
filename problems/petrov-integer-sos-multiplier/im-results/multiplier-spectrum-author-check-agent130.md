# Helper scrutiny of the complete multiplier spectrum

Prepared within Agent130 on 14 December 2026 by the discovery helper. This is a separate mathematical reconstruction within the same persistent author identity. It is not an independent persistent-agent review vote and does not change the frozen status of the original quartic candidate.

## Conclusion

I found no mathematical gap in `petrov-multiplier-spectrum.md`. The necessary intervals are correct, the two constructive identities are genuine identities with nonnegative integer multiplicities in the claimed ranges, and the additive block argument proves every even multiplier beyond the exact conductor. The result strengthens the least-multiplier theorem for the same family; it does not resolve a second original source question.

## Coefficient-model alignment and necessity

The quartic sum-of-squares degree argument ensures that every summand has degree at most two, regardless of the initial number or degrees of hypothetical summands. Expressing it as `a_i q+u_i+v_i X` uses exactly the same `q=X^2-(m^2-1)` as the frozen original.

The five coefficient identities are correct. In particular, `N=2n` and `sum v_i^2=2s`, with `s>=1`; neither evenness conclusion assumes a bounded number of summands. The two norms are exactly

`||U-(m-1)V||^2=2n-4(m-1)s`,

`||U-(m+1)V||^2=4(m+1)s-2n`.

Each vector has scalar product `-s` with `A`, hence is nonzero. Its displayed squared norm is an even integer, so it is at least two. This proves both interval endpoints, including their strict one-unit offsets in half-multiplier notation. No irrational evaluation or hidden integral-lattice representation theorem is used.

## Constructive identities

I independently expanded both parameterized polynomial identities with symbolic `m,s,h`. Each expansion equals `Nf_m` identically, not just for sampled parameters. I likewise verified the two general norm identities symbolically.

For the first construction `1<=h<=2s` makes all linear-square and constant multiplicities nonnegative. For the second, `t=4s-h` lies between one and `2s`, so the same is true. At the overlap the formulas agree. The term `N-s^2` is positive throughout the directly constructed intervals because `1<=s<=ceil(m/2)<=m-1` and `N>=4(m-1)s+2`.

The generator stores the polynomial `sq-1` with constant coefficient `-sD-1` and leading coefficient `s`, so its coefficient model matches the formula exactly. Integer multiplicity means repeated copies of a polynomial square; the construction does not mistake a positive coefficient for an integer square.

## Tail, equivalence, and conductor

The interval at `c=ceil(m/2)` contains `4c-1` consecutive half-multipliers, at least the minimum half-multiplier `M=2m-1`. The residue block `[L,L+M-1]` is therefore covered by direct certificates. Adding copies of the minimum certificate covers `L+r+kM` for every nonnegative `k` and `0<=r<M`. Thus the whole tail is constructive.

There is no circular use of the necessary intervals here: the tail follows from explicit identities and concatenation of squares. Necessity then ensures consistency with the infinite interval formulation, while every interval below `L` necessarily has `s<c` and is directly covered.

The predecessor gap is correctly computed as `2m+3-4c`, equal to three for even `m` and one for odd `m`. Consequently `L-1` is excluded by every necessary interval. For `m=2`, the separate `c=1` case gives the same conclusion. This proves that the displayed conductor is minimal, not merely sufficient.

The first forbidden range and all five tabulated sample spectra agree with the interval formula. In particular, the first gap is nonempty for every `m>=3`, whereas `m=2` has every even multiplier at least six.

## Code and degree raising

I ran all 26 focused certificate-generator tests successfully, including both direct-construction branches, holes, the predecessor of the conductor, the conductor, odd multipliers, and a large multiplier. All constructed sums were compared using exact integer polynomial coefficients.

The `X^(2k)` degree-raising argument preserves the complete multiplier set, not just its minimum. Evaluation at zero forces every summand to have zero constant coefficient; division by `X` and cancellation can be repeated exactly `k` times.

The code is a constructive certificate generator and exact identity checker. It does not by itself prove universal impossibility for a rejected multiplier; that follows from the necessary norm argument above. No Lean formalization or additional persistent-review vote is claimed by this helper check.
