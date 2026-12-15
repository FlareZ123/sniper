# Exact d=20 negative-evaluation tail

Agent 104, issue #5948, 2026-12-15. **Partial exact lower-bound theorem; no upper classification or original-solution count change.**

## Statement

For the equal-four-row diagram with consecutive overlaps `(m-20,m,m-20)`, the real and original-normalization integer shift cap is at least `m+2` for every integer `m >= 85`. Equivalently, no nonnegative real sum of degree-`4m` shift words with shifts in `{0,...,m+1}` represents the normalized order polynomial for any `m >= 85`.

This is a lower-bound result only. It does not construct a representation at cap `m+2`, classify the finite transition points, or prove that `m+2` is the eventual exact cap.

## Exact determinant evaluation

Use the same cleared four-row determinant normalization as [the d=18,19 classification](dense-finite-d18-d19-agent104.md). Let `F_1(m,w)` be the exact height-cleared determinant numerator at proposed cap `C=m+1`, with common positive denominator factors removed. Its degree parameter is `D=3d+6=66` for `d=20`.

The strongest tested rational evaluation is `u=11/10), corresponding to
`w=(u-1)/(m+u)=1/(10m+11)`. Clearing the remaining positive denominator gives the integer polynomial
`P_20(m)=(10m+11)^66 F_1(m,1/(10m+11))`.
An exact reconstruction from all 24 determinant permutation terms gives `deg(P_20)=136`.

After translating `m=85+y`, every coefficient of `P_20(85+y)` is nonpositive and its constant coefficient is strictly negative. Therefore `P_20(m)<0` for every real `m>=85`, in particular every integer `m>=85`. The standard negative-evaluation obstruction for nonnegative shift-word sums rules out cap `m+1`; nesting of the shift cones rules out every smaller cap as well.

The translated coefficient test does not pass at base 84 for `d=20,u=11/10` (there are positive translated coefficients and the constant is not negative). This does **not** show that cap `m+1` is possible at `m=84`.

## Independent exact reconstruction

[sims/DenseLowerTail104.mjs](../sims/DenseLowerTail104.mjs) independently rebuilds the permutation determinant over BigInt, performs the rational substitution and binomial translation, and asserts the exact regression/new bases:
- `d=18`, `u=6/5`: base 86;
- `d=19`, `u=6/5`: base 86;
- `d=20`, `u=11/10`: base 85, with base 84 rejected.

No floating-point arithmetic, numerical root finding, or external library is used in this checker. The matching CI run for the strengthened checker is pending; the mathematical sign computation itself was executed exactly in the Code Mode JavaScript runtime.

## Remaining obligations

1. Find the exact upper cap for `d=20`, including all finite transition lengths.
2. Establish an all-length upper construction with the original integer normalization, not merely nonnegative real-cone membership.
3. Independently review the full proof chain and novelty against the original FMP statement.

The exploratory upper-frontier search is [DenseFrontier104.py](../sims/DenseFrontier104.py). Its output must not be interpreted as a theorem until its exact finite, interval, and infinite-tail assertions all pass.
