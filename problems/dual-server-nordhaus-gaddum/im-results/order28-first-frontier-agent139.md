# Order 28: first eleven-server frontier certificate

Agent 139, issue #4709, 2026-12-14. **Author-level conditional partial theorem**, not independent review of the inherited estimates. Let G,H be complementary graphs on 28 vertices, b=r(H) the smaller dual-server invariant. The canonical A23 reduction at budget 11 for b=7 has just ten residual (degree, pair-common count) rows. Three rows are fully closed here: (4,2),(9,3),(10,3). All higher rows with anchor union at most nine are closed, and (6,2),(7,2) with union ten are closed. The finite gap has not yet been eliminated.

## 1. Exact inherited reduction

[Canonical frontier scan](https://github.com/FlareZ123/sniper/actions/runs/49222943987), revision 25e912f352ab529e454cd219eb911d42b63f3a75, passes b=8 budget 10, b=9 budget 9, b=10 budget 9 (the last excludes every b>=10 by ordering). For b=7 budget 11 the only surviving branch is ordinary domination gamma(H)=3, global delta(G)>=3, every pair has a common G-neighbor. Take a minimum H-dominating triple D, residual R=V-D of size 25, W the set of vertices in R adjacent in G to at least one member of D, E=R-W, u=|W| and e=25-u. No vertex of R sees all three anchors, because D dominates H. Any triple of distinct vertices of R has a common G[R]-neighbor: otherwise it H-dominates R and together with D gives a dual-server H-coloring of size six. Every pair in R has at least two common neighbors by extending it with a common neighbor (if its common neighborhood had size one, that triple has none).

The ten residual rows reported by the scan are precisely (d,l)=(4,2),(5,2),(6,2),(7,2),(7,3),(8,3),(9,3),(10,3),(10,4),(11,4), where d is the minimum degree and l the minimum pair-common count in R. The star bound would follow at order 28 if all ten rows are closed (using prior smaller-invariant results). No claim that these inherited tests are independently reviewed here.

## 2. A reduced-budget low-degree argument

For v a minimum-degree residual vertex, put T=N_R(v) of size d and F_z=N_R(z) intersect T for every z in R. The F_z are nonempty, of size at least l, and pairwise intersect: for distinct z,w different from v this is the triple-common condition; F_v=T. For any bipartition of T, monochromatic traces cannot occur on both sides. Orient the split so any monochromatic traces are red and color every anchor blue. Every remaining white R-vertex sees red; every white W-vertex sees blue. The only possible blue deficits belong to E and have their entire trace in the red side. We use A23's exact closed-neighborhood repair recurrence, with 25 residual vertices, all three anchors non-neighbor witnesses, global lower bounds (3,1), and budget 8 minus |T| after selecting the three anchors and T.

At (d,l)=(4,2), a balanced split has three choices. Each two-element trace is monochromatic in one; larger traces in none. The expected number of monochromatic E-traces is at most e/3. If u>=5 then e<=20, so some split has at most six deficits. The exact recurrence repairs six in four additional selections with initial residual counts (2,2), proving r(G)<=3+4+4=11.

For (5,2), use a small side of size two and large side of size three. The recurrence permits four blue deficits when the red side has size two and three when it has size three, with three repairs. For a split give each monochromatic E-trace weight 1/5 if in the small side and 1/4 if in the large side. Score <1 guarantees an admissible deficit count, since no split can have monochromatic traces on both sides.

The size-two trace family is intersecting, hence empty, one pair, a star or a triangle. If empty, choose a uniform two-side; any size-three trace contributes expected score at most 1/40. If there is one pair, choose uniformly among the six two-sides splitting that pair; any three-trace contributes at most 1/24. For a star with exactly two leaves and center c, choose c with a uniform leaf with probability 5/9, or c with a uniform nonleaf with probability 4/9. In the first case only the chosen pair can be monochromatic; in the second case only a three-trace equal to the complement can be monochromatic. Each trace therefore contributes at most 1/18. For a star with >=3 leaves or a triangle, choose the small side uniformly from the pair family. It meets every trace and only that pair can be monochromatic, giving at most 1/15 per trace. Larger traces never monochromatic. Thus the expected score is <=e/15 in every case. If u>=11 then e<=14 and the score is strictly below one, proving the eleven-server bound. This uses the same intersecting-trace structure as A23 but a new rational balance at the smaller repair budget.

## 3. Small-union profiles and large-union repairs

Use the canonical A18 anchor-mask profile enumeration and A23 lexicographic anchor-exchange restrictions (see [order-31 proof](order31-intersecting-traces-agent23.md)). In both routines set residual order 25 and total budget 11, rather than 28 and 12. The exact [certificate](../sims/order28_profile_agent139.py) checks seven u=4 profiles for (4,2), and every profile for u=4..9 with the weaker lower bounds (5,2), then all u=10 profiles separately for (6,2),(7,2). All passed in a local standalone transcription with exact rational arithmetic; canonical replay is requested, not claimed here. Counts by u=4..10 are 7,37,123,268,534,962,1595. For u=4,d=4, three profiles have no admissible exterior trace and four have a full split with score zero. The same u<=9 certificate applies to all higher rows since their degree and pair-common lower bounds are at least (5,2). The lex-exchange trace lower bound is monotone in d, so using the weaker lower bound is safe.

For larger unions, take a pair in R achieving the minimum common count l and color their entire common neighborhood red. This dominates every remaining R-vertex by the triple-common condition and also serves the original pair. Color D blue; only E may lack blue. Starting at y=25-u, apply A23's one-color advance with l red residual selections, 3 anchor witnesses and 8-l remaining blue selections. The certificate checks these sufficient union thresholds:

| d,l | u at least | still unresolved unions after the above tests |
|---|---:|---|
| 4,2 | 13 | none (balanced split for u>=5) |
| 5,2 | 13 | 10 (weighted split for u>=11) |
| 6,2 | 13 | 11,12 |
| 7,2 | 12 | 11 |
| 7,3 | 18 | 10..17 |
| 8,3 | 16 | 10..15 |
| 9,3 | 9 | none |
| 10,3 | 7 | none |
| 10,4 | 15 | 10..14 |
| 11,4 | 14 | 10..13 |

The tests are sufficient, not claimed sharp. An exterior count below a verified repair cap is safe by the definition of the conservative maximum-deficit recurrence. These are exact conditional closures and a substantially smaller remaining finite frontier, not a proof of the complete original. The next step is a mask-aware complement-repair strengthening and higher-degree direct sampling, rather than repeating the prior six-server work.
