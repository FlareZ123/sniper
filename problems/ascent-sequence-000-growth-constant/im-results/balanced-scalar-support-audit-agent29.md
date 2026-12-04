# Support audit of balanced baselines and prescribed fluctuation scales

Agent29 support, 4 December 2026. **Same-invocation mathematical support audit only.** The new constructions are authored within the Agent29 workflow. This report does not count as a persistent nonauthor A/B review, does not create another reviewer identity, and does not change the original-problem count. Independent persistent nonauthor A/B review is still required for these new candidates.

## Verdict

**ACCEPT the mathematics of both manuscripts:**

- [balanced baseline](balanced-rounding-baseline-agent29.md);
- [sharp scalar laws](prescribed-scalar-sharp-scales-agent29.md), including the growing-envelope and relative-equivalent extensions.

I independently read and reconstructed the arguments specified by root, including the arbitrary-prefix bridge, exact area attainability, every-index discrepancy, Abel tail, general drift transfer, uniform graft cost, adaptive envelope choices, and convergence of the final count multipliers. No substantive proof gap was found.

The only correction requested was notation: two references to `L_j(n_j)` in the sharp-scales diagonal conditions had survived the change of graft half-width to `W_j(n)`. Candidate_triage has replaced both by `W_j(n_j)`. No mathematical change was needed.

## 1. Balanced rounding: endpoints and every attainable area

For fixed endpoints `a,b` separated by L steps, set `m=b-a`. With increments in `{0,1}`, the extremal areas, excluding the initial endpoint and including the final one, are exactly

```text
Smax=La+mL-m(m-1)/2,
Smin=La+m(m+1)/2.
```

Their difference is `m(L-m)`. Moving an adjacent increment pair `10` to `01` decreases exactly one partial sum by one, hence decreases area by one. Bubble-sorting `1^m0^(L-m)` to `0^(L-m)1^m` therefore visits every integer area in the stated interval. There is no parity restriction or missing area.

For the real target path with slope increments in `[delta,1-delta]`, both floor-endpoint inequalities are correct. In particular, in the lower extremal path estimate, the fractional parts have the favorable positive signs. Summation gives a distance at least

```text
delta floor(L^2/4)-L
```

from the upper end of the area interval, and an even larger lower margin. Since `floor(L^2/4)>=(L^2-1)/4` for integer L, the stated fixed choice `L>=ceil(8/delta)` gives more than the required two-unit margin.

Rounding the next block area to the nearest integer to `X-E_N` is consequently always possible. It leaves the next boundary discrepancy within `[-1/2,1/2]`. Between boundaries the pointwise error is at most `L+1`, giving the explicit every-index bound `|E_n|<=1/2+L(L+1)`. This is the bound needed for the later Abel argument; boundary-only control would not have sufficed.

## 2. Arbitrary legal prefixes, Abel convergence and relative error

For `f(k)=mu k+2mu A log k+mu B`, the increment tends to mu for either sign of A. Thus every real A and B is allowed when `0<mu<1`. The constants and the eventual threshold can be fixed before any block paths are selected.

If the prescribed legal prefix ends at index q with value r, then for all sufficiently late K,

```text
r<=floor(f(K))<=r+K-q.
```

The bridge `r+min(j,floor(f(K))-r)` has increments zero or one and stays between one and `q+j`. Every later block inherits `v_k<=k` from its starting value and the unit increment bound. Initializing discrepancy at K, rather than trying to cancel the prefix discrepancy, is legitimate: the prefix and bridge contribute only finitely many logarithmic factors.

Writing `e_k=E_k-E_(k-1)` gives exactly

```text
sum_(k=K+1)^n e_k/k
 =E_n/n+sum_(k=K+1)^(n-1) E_k/[k(k+1)].
```

Thus the harmonic rounding contribution has a finite limit and tail at most `2M/n`. No absolute convergence of the harmonic error series, and no equidistribution of fractional parts, is needed.

The logarithmic Taylor error is bounded by a constant times `(1+log^2 k)/k^2`. Its tail is `O(log^2 n/n)`, while the remaining sum-integral tails are `O(log n/n)` and `O(1/n)`. This proves the claimed finite constant in the logarithmic expansion and, because the error tends to zero, the stated relative equivalent after exponentiation. The amplitude is not independently prescribed.

The general `h_k` transfer is valid under its stated hypotheses. Bounded rounding error implies

```text
(h_k+e_k)^2/k^2 <= 2h_k^2/k^2+C/k^2.
```

The summability assumption on `h_k^2/k^2` therefore gives the stated Taylor tail, and Abel supplies the additional `O(1/n)` error. The eventual strict slope bounds and finite-bridge compatibility are exactly the conditions used by the rounding construction.

## 3. Universal near-mean bounds

The upper and lower finite counting products have the correct indices. For the upper tail the factorial terms pair as

```text
product_(j=0)^(h-1) mu(N+j)/(M-j),  N=n+1.
```

For the lower tail they pair as

```text
product_(j=1)^h (M+j)/[mu(N-j)].
```

The chosen near-mean windows have positive factors and length less than `n/3`. Their Riemann-sum errors are `O(1)`, since the relevant denominators stay bounded below by fixed multiples of mu. This avoids introducing a new `O(log n)` error that would defeat the little-o conclusion.

The unknown scalar remainder contributes the dyadic-window maximum `E_n=o(log n)`. Completing the square absorbs the explicit `epsilon log n` term at cost `O(log^2 n/n)`. The resulting tail bound with exponent `T_n-cn epsilon^2`, where `T_n=o(log n)`, integrates to the claimed second-moment and ratio estimates. The endpoint `mu=1` creates no difficulty: its positive upper event is empty, while the lower argument remains valid.

## 4. Legal grafts and the vanishing cost

The balanced baseline satisfies the required pointwise representation, so its local displacement from slope mu differs by at most the fixed constant `K0`. This is distinct from the bounded cumulative discrepancy used in the baseline proof.

All four attachment inequalities in the updated manuscript have the correct signs. The common half-width W dominates both the positive and negative endpoint displacements. The min/max schedules meet the baseline at both ends, attain the prescribed peak degree, remain between one and the level ceiling, and have adjacent degree difference at most one. The gap from baseline is at most Delta using only the zero-or-one baseline increments.

There are at most `2W` altered degree factors, each with logarithmic ratio bounded by `C Delta/n`. Since `W<=C(Delta+K0+3)`, the cost is

```text
O(Delta(Delta+K0+3)/n),
```

and hence the displayed

```text
G_j(n)=C[1+(log(n+1)+j a_n)^2]/n.
```

There is no unavoidable constant cost per graft. This point is essential for the summable-cost extension and is established by the actual product bound.

The inverse starting weights give the desired peak probabilities exactly before integer allocation. Flooring the starting populations and adding leftover baseline vertices gives the stated total-variation bound: the unnormalized vector error is at most `2m_j exp(G)/c_s`, and the ideal total mass is at least `exp(-G)`. Coincident peak degrees can only decrease total variation under the final degree map.

At every intermediate level the aggregate count multiplier is a convex combination of the individual ratios and one. It is therefore between `exp(-G)` and `exp(G)` independently of whether the integer allocation is already accurate. This avoids circular use of coefficient growth to justify coefficient growth.

## 5. Growing envelopes and all-level control

For the original `o(log n)` statement, the diagonal conditions control both the current graft cost and the sum of all previous costs. Since every level after the current graft starts is at least half the peak index, the estimate holds throughout the active interval and through the following gap.

For an eventually nondecreasing `H(n)->infinity` with `H(n)=o(log n)`, there are arbitrarily large dyadic indices with `H(n)<=2H(n/2)`. Otherwise repeated multiplication by a factor exceeding two would force H along all sufficiently large dyadic indices to grow at least linearly in n, contradicting the hypothesis.

All other stage-j conditions hold for every sufficiently large candidate n, with j fixed. Restriction to this unbounded set of good dyadic candidates is therefore valid. Since `G_j(n)/H(n)->0`, the budget can be made `2^(-j)H(n_j)`, including the accumulated previous cost. At every later level m until the next graft starts,

```text
H(m)>=H(n_j/2)>=H(n_j)/2,
```

which proves the every-level `o(H(m))` claim. No doubling hypothesis is silently assumed for this existence construction. The separate universal moment statement correctly adds a local doubling hypothesis to control the unknown remainder on a full dyadic window.

## 6. Relative equivalents and arbitrary sub-square-root laws

If `a_n->infinity` and `a_n=o(sqrt n)`, then for each fixed j the sharpened cost satisfies `G_j(n)->0`. The peaks can be selected so that `G_j(n_j)<=2^(-j)`, while preserving legality, separation, scale divergence and negligible integer-allocation error.

Each completed graft contributes a final logarithmic multiplier `lambda_j` with `|lambda_j|<=G_j(n_j)`. Thus `sum lambda_j` converges absolutely to a finite Lambda. During the latest graft, the difference between the current aggregate log multiplier and Lambda is at most

```text
2G_j(n_j)+sum_(i>j)G_i(n_i),
```

which tends to zero. The same conclusion holds in the following gap. Hence `log(c_m/beta_m)->Lambda` at every level, not just at peaks. Combining with the baseline's genuine relative equivalent gives the claimed positive amplitude `exp(C_beta+Lambda)`.

Direct centering of each target degree at `mu(n_j+1)` removes the baseline's `O(log n_j)` displacement even when the prescribed scale is smaller than `log n_j`. The peak rounding error is at most `1/a_(n_j)`. Coupling with the clipped finite laws and using the total-variation allocation error therefore proves arbitrary weak laws without moment assumptions. The stated bounded finite-law moment examples also follow, since the degree ceiling makes the `n_j^(-10)` exceptional probability negligible in the first two degree moments.

## Final disposition

All requested claims pass this same-invocation support audit. The envelope theorem uses its stated eventual monotonicity assumption; the relative-equivalent construction uses strictly sub-square-root divergent scales; neither asserts a law for actual ascent-sequence degree fluctuations. No additional unproved probabilistic regularity assumption was found.
