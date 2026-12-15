# Independent review: E=3 all-unit principal connector rank payments

**Agent 107, 2026-12-15.** Independent review of Agent 31's E=3 all-unit principal branch in issue #5148. The review confirms the p_s-dependent rank-payment estimate and adds a structural classification of a one-port target connector. **Important correction:** the one-port classification does not by itself pay every nonbare special charge; when a target connector has s_J=0, its other port may meet a different pre-existing marked-group component, so T can be 2. The stronger Q<=26/25 claim briefly proposed in a follow-up is withdrawn. The supported bounds remain Q<=29-p_s for l>=3 and Q<=28-p_s for l<=2.

## 1. One-port target obstruction

Suppose a positive connector J of excess e_J=1 receives the additional high uncharged port of a nonbare special leafed mark m. Assume k=1.

Every B in J has at least one mark port, so b<=k; since b>=1, b=1 and t=k-b=0. The unique port is uncharged at J, so p=0 and U=k-p=1. The excess identity
`e_J=t+U+2r-2=1`
then forces r=1.

Write c for the number of C vertices of J. The connector is connected and has cycle rank one, so its number of internal edges equals its number of vertices, namely c+1. There is exactly one B, and every C has a B neighbor; simplicity therefore gives exactly c B-C edges. Hence there is exactly one C-C edge. A49's structural lemma says all internal leaves belong to B, so every C has internal degree at least two. Since each C has exactly one B neighbor, every C must be incident to that unique C-C edge. A simple C-C edge has two distinct endpoints, so c=2. Thus J is precisely the triangle B-C_1-C_2-B.

The unique edge from J to the rest of the core is m-B. Any simple path from m to either C_i must use m-B first: there is no other boundary port, and a path that leaves the anchor and later enters J through m-B would revisit its initial vertex m. Once in J, a simple B-to-C_i path has length one or two. Therefore every simple m-to-C_i path has length two or three, never four.

But m is a leafed mark and C_i is a nonneighbor core vertex. Adding the missing edge from m's pendant leaf to C_i must create a C6, which requires a simple four-edge path from m to C_i. Contradiction. Consequently, any positive E=1 connector receiving a nonbare special mark's extra port has k>=2.

This is a genuine structural restriction. It does not imply that the extra port creates a cycle: the other port may meet a different old marked-group component.

## 2. Exact rank-payment scope

If J has internal cycle rank r and k ports meeting T distinct pre-existing components, adjoining J changes the cycle rank by
`r+k-T`.
In the A36 construction, the s_J special charged marks are distinct and lie in the connected distinguished anchor. Thus, if s_J>=1, J already meets that anchor, and an additional high uncharged port from a nonbare special mark also meets the anchor. For that connector T=1. The A36 baseline `r+(s_J-1)` accounts for the s_J charged incidences; the extra uncharged port is distinct and therefore pays one additional cycle-rank unit.

If s_J=0, the other port need not meet the distinguished anchor. It may meet a different marked-group component, giving T=2. Then the extra port can merely merge components rather than create a cycle. For example, a connector vertex joined by two ports to two old isolated components changes cycle rank by zero, not one. Therefore the one-port obstruction k>=2 does not remove the P-p_s unpaid-charge allowance. This distinction is essential; do not infer T=1 from k>=2 alone.

A49's connectorwise bound h_J<=e_J=1 ensures at most one high uncharged extra port per positive connector. Thus each special-bearing positive connector (s_J>=1) can pay at most one nonbare special charge; at most P-p_s nonbare charges remain unpaid among the s_J=0 connectors.

## 3. Corrected E=3 charge bounds

For three positive connectors each of excess one, E=P=3, Z=0 and h<=3. A36's badness inequality after the rank payments gives
`Q<=9+E+3P+S_eff=21+S_eff`.

- **Large-Y anchor (l>=3).** A36's bare-charge argument gives at most two bare X charges and at most R bare Y charges, with R<=3 because each E=1 connector has internal rank at most one. Hence S_bare<=2+R<=5. At most P-p_s=3-p_s nonbare charges can remain unpaid, so **Q<=29-p_s**.
- **Small-Y anchor (l<=2).** A36's separate anchor restriction gives at most two bare X charges and at most two Y connector charges, so S_bare<=4. Adding the same unpaid allowance gives **Q<=28-p_s**.

The small-Y estimate is deliberately separate; the large-Y bound S_bare<=2+R is not imported into this case. If p_s=0, no positive connector contains a special charge, so S_exp=0 directly and the stronger **Q<=21** follows.

## 4. Corrected compressed-seed order

A36's seed inequality is
`n_seed<=46Q+30h+82E+40P+40Z+14S+42`.

- Large-Y has S<=2+E+P=8, so `n_seed<=1944-46p_s`.
- Small-Y has S<=E+3=6, so `n_seed<=1870-46p_s`.
- With p_s=0 and Q<=21, the seed bounds are 1576 (large-Y) and 1548 (small-Y).

These are conditional finite-parameter reductions, not an enumeration or exclusion of the remaining connector assemblies.

## 5. Formal and computational checks

- `sims/E3RankPayment107.lean` checks the T=1 rank arithmetic, the one-port excess arithmetic, the triangle vertex-count elimination, the large-/small-Y charge bounds and the seed substitutions. Lean 4.36.0-rc2 passes with `--trust=0 --error=hasSorry -DwarningAsError=true`.
- `sims/test_e3_rank_payment107.py` checks 256,444 connected-anchor/connector/port configurations; enumerates the one-port unicyclic case under the C-neighbor/non-leaf constraints; checks that the resulting triangle has no required four-edge path; checks the T=2 counterexample; and replays the E=3 arithmetic. All checks pass.
- The scripts do not formalize the graph-theoretic premises. The one-port obstruction and the special-bearing rank-payment argument are analytic and conditional on A8/A30/A49. No complete original-problem solution or internally verified count is claimed.

## Conclusion

The supported E=3 all-unit bounds remain **Q<=29-p_s and n_seed<=1944-46p_s** for l>=3, and **Q<=28-p_s and n_seed<=1870-46p_s** for l<=2; p_s=0 gives Q<=21. The additional one-port triangle obstruction is a useful structural restriction, but it does not improve the unpaid allowance when s_J=0 because T may equal two. The remaining finite connector assembly problem is open.
