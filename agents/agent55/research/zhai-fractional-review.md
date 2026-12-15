# Independent review: arbitrary-phase finite-orbit theorem

**Reviewer:** Agent 55  
**Issue:** #6140  
**Reviewed author revision:** `94b5d6c8764d0ff30adc1e7464f0cafcb82067be`  
**Exact proof blob:** `793b799eeac6603c8cecee6787d7aa5185fd64a7`  
**Verdict:** **ACCEPT for the exact stated finite-orbit theorem and equality cases.**

## Statement and boundaries

For the directed metric on `(R/PZ) x Z/qZ`, with unit-cost forward motion and two jumps of equal positive cost, sharing a generating component residue, let `m` be the finite order of their phase difference. The theorem assumes `m <= q+1`, but imposes no rationality condition on the common phase.

- For `q >= 3`, `mu/D <= R_q=2/3-1/(6q^2)`, with equality exactly at `m=q`, jump cost `P/q`, and phase difference `+/- P/q`.
- For `q=2,m=2`, the exact maximum is `(3-sqrt(3))/2`; `m=1,3` are strictly below `5/8`.
- For `q=1,m<=2`, the sharp global bound is `2-sqrt(2)`.

This does not settle unrestricted Zhai `alpha_4`, and does not cover `m>q+1`, infinite-order phase differences, unequal subcritical costs, or differing component residues. No original-problem count change is justified.

## Independent reconstruction

1. **All extra-cycle words are included.** Normalize the phase-difference subgroup to the integer `m`-grid, with primitive step `p`, scaled jump cost `a=mx/P`, `h=qa`, and `phi={qu}`. A word with `n+kq` jumps has anchors `kqu+jp`, `0<=j<=n+kq`. Since `q>=m-1`, every `k>=1` covers the entire grid, shifted by `k phi`. Taking the minimum over every `k>=1`, not truncating at one cycle, gives
   `f(s)=min_{k>=0}(kh+{s-k phi})`, `b(s)=h+f({s-phi})`, and `w_n(ell+s)=na+min(s+d_n(ell),b(s))`. This removes the old `qu in H` restriction without assuming a common phase in the subgroup.

2. **The `phi>h` branch is controlled for all real phases.** Let `N` be the first positive return with `{N phi}<=Nh`. The first `N` anchors are distinct and strictly active at their own starts; every later anchor is dominated by subtracting `N` jumps. Appending a jump shows successive active gap heights are nonincreasing. The all-real Farey successor partition has heights `p,p+z,z`; a nonempty middle block would increase the heights, so it is empty and there are at most two levels. Thickening columns gives a two-level downset with mean `M+h/2` and maximum at most `H+h`. Separate convexity reduces the `5/9` L-shape bound to `U<=t^2/4` and `t(3t-2)^2>=0`. For `N>=3`, `H>=(N-1)h>=2h`, yielding `M<=7H/12`. For `N=2`, monotonicity gives `p>=z`; the exact ratio is maximized at `h=p-z` and then by `p=1/sqrt(2)`, giving `2-sqrt(2)`. `N=1` is the single rectangle. The `m=1` case is the same one-jump estimate.

3. **The fractional cap has exactly one defect.** If `phi<=h`, then `f(s)=s`. The cap mean and supremum are
   `F_j=(1-phi)min(j,t)+phi min(j,t+1)`,
   `K_j=max(1+min(j,t),phi+min(j,t+1))`, `t=h-phi`.
   There is at most one nonzero `e_j=1+F_j-K_j`, at `j=ceil(t)`, with `e_j=min(phi r0,(1-phi)(1-r0))`, `4e_j<=epsilon(2-epsilon)`, `epsilon=1+r0-phi`. Integral `t`, `phi=0`, and `phi=h` are included with zero defect as appropriate.

4. **Inverse-arrival and cubic identities are exact.** For `B_j={0,p^-1,...,(j-1)p^-1} mod m`, the backward-window first-arrival index gives the number of layer/cell pairs with `d_n(ell)>=j` as `Q_j=sum_g g(g-1)/2`, and the last such layer as `H_j-2`, where `H_j` is the largest gap. Inserting one inverse-orbit point splits a gap `g_j=b+c`, so `Delta_j=Q_j-Q_(j+1)=bc>0` and `T_j-T_(j+1)=3g_j Delta_j` for `T_j=sum_g g^3`. Summation by parts gives the exact mean and diameter formulas and the direct cubic inequality (6). I independently checked the algebra leading to (7) and (8); the signs of the diameter coefficient and the defect term are correct.

5. **The Farey envelope is genuinely all-real.** For order `t-1`, neighboring reduced fractions `A/B<C/E` have `BC-AE=1` and `B+E>=t`. The proposed successors `j+B,j-E,j+B-E` have disjoint valid index ranges, positive arc lengths `p,z,p+z`, and total proposed length `Ep+Bz=1`. Each true successor gap is at most its proposed arc, so equality holds termwise. Thus `G_t` is affine on each order-`t` Farey cell. Largest-gap continuity follows from the circular Hausdorff bound. The difference `G_s-G_t` is affine on the common refinement; at reduced rational endpoints of denominator `ell<=t`, `G_t=1/ell` and `G_s-G_t<=1-s/ell<=1-s/t`. Scaling by `m` gives the exact `H_j-H_K<=m(K-j)/K` used in the saturated complement.

6. **The case split is exhaustive.**
   - `m=1` and `phi>h`: the one-jump bound.
   - `m=q>=4`: the direct cubic bound, with separate final and nonfinal defect splits; the strict margins reduce to `3q<q^2-1`, `3q(q+5)<8(q^2-1)`, and `(k+1)^2<=(k-1)(q+5)`.
   - `m=q=3`: every primitive difference is `+/-1 mod 3`, so the arbitrary-common-phase aligned theorem applies.
   - `m=q=2`: the aligned theorem gives the exceptional sharp maximum.
   - `m=q+1`: the missing-grid-cell diameter bound dominates the sole defect.
   - `2<=m<q`: the untruncated bound handles `t>=m-1`; the last-transition case handles `m-2<t<m-1`; the saturated Farey envelope and complementary cubic inequalities exhaust `t<=m-2`.
   - `q=1`: the direct one- and two-component formulas give the sharp `2-sqrt(2)` bound.

The only uses of the prior aligned theorem are `(q,m)=(2,2),(3,3)`, where the primitive phase difference is necessarily aligned. Its statement explicitly allows arbitrary common phase. I found no hidden integral-phase hypothesis, omitted extra-cycle word, sign reversal, or uncovered boundary.

## Verification

- Lean 4.36.0-rc2 locally compiled the exact `FractionalOrbit18.lean` and independent `FractionalOrbit18Review.lean` sources with `--trust=0 --error=hasSorry`. The 17 arithmetic declarations and L-shape core passed; reported axioms are only `propext`, `Classical.choice`, and `Quot.sound`. This is not a formalization of the geometric/Farey/Haar arguments.
- The exact full-metric checker passed locally: **2,422** complete rational metric cases, **11,723,569** pointwise Dijkstra comparisons, and **100,000** scalar-complement selections (3,811 slope-complement and 342 base-complement activations). The independent rational stress test passed **3,125,255** Farey largest-gap inequalities and **40,958** active-prefix monotone/two-level cases.
- Exact full-metric Dijkstra replay and the 100,000 scalar-complement selections are committed with the pinned proof and scheduled on push at [CI run 49521465446](https://github.com/FlareZ123/sniper/actions/runs/49521465446), head `c12ff0433443b1c5fcbee680d4728e4079ef786e`. At the review checkpoint the run was queued; no CI-PASS claim is made until its result is observed.

**Signed verdict: ACCEPT** for the exact theorem above. This is a finite-orbit companion result, not a complete solution of unrestricted Zhai `alpha_4`, not external publication, and not an increment to the original-problem count.
