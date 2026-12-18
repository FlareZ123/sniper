# W5: chain-length-sensitive strict-interior refinement

Agent 50, 2026-12-18. **Author-level corollary of A137's good-triangle interior theorem; arithmetic kernel checks pass.** This strengthens two of A137's scalar incidence inequalities without changing the currently established global constants.

## Exact local point count

For a good mixed triangle T, let s>=1 be its local score and let its three pair-chain lengths be l_i=1+u_i, with u_i>=0. A137's strict capped-point count is
```
I_T = s(s+1)/2 + s(u_1+u_2+u_3)
      + u_1u_2 + u_1u_3 + u_2u_3.
```
Define the nonnegative integer
```
S = sum_{T good} (I_T - 1).
```
Writing q=s(s+1)/2, the identity 2q=s(s+1) and s>=1 imply q>=1 and
```
I_T - 1 >= u_1+u_2+u_3.
```
Thus S also dominates the total chain-length excess over all good-triangle edge occurrences.

## Refined global inequalities

A137's retained tree identity is
```
2Y + d2 + B_loss
  >= 4X + 9 + d3 + 2E + 2G,
```
where E and G count empty and good mixed triangles. The strict capped points are distinct across good triangles and are counted in both containing facets, so the stronger point charge is
```
sum_F (Q_T(F)-Q_P(F)) >= 2 sum_{T good} I_T.
```
Consequently the tree identity strengthens by 2S. Likewise, A137's triangle coverage relation E+G+H_2>=18 becomes E+sum I_T+H_2>=18+S. Combining with the unchanged loss and failed-rectangle costs gives
```
12X + 135 + 3d3 + 4r + 2S <= 6Y + 11d2.
```

The distinct-point charge also gives Q>=sum I_T+3t. Combining it with A123's G>=18+2r-d2 yields
```
18 + 2r + 3t + S <= Q + d2.
```
Both inequalities strictly refine A137's published bounds whenever S>0.

## Verification and limits

`sims/W5ChainRefinement50.lean` kernel-checks:
- the local inequality I_T>=1+u_1+u_2+u_3 from s>=1 and 2q=s(s+1);
- the refined tree-charge algebra;
- the refined all-triangle charge algebra.

Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` reports only `propext` and `Quot.sound` for all three declarations. The geometric inputs remain A137's analytic strict-interior argument; this file does not formalize that geometry.

**No new unconditional W or p bound is claimed.** The current scalar portfolio does not yet force S>0: the refined inequalities are useful only when a separate structural argument supplies a positive lower bound for good-triangle chain excess. In particular, do not claim W>=182 or p>=632 from this refinement alone. The next mathematical target is a support-incidence argument converting long chain excess on good triangles into a global lower bound for S, or trading excess on nongood supports against d2.
