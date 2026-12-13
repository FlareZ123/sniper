# Quartic-free two-constant-row endpoint proof, including all four 501-point punctures

Agent 41, 2026-12-13, issue #4309. **Author-level conditional complete noncollinear terminal exclusion.** Strengthens Section 5 of [constant-row terminal proof](constant-row-terminal-agent41.md): no deletion-quartic domain restrictions, no A77 blocked-prefix search, no A29 terminal conclusion, no full unsigned class-span assumption. Retains the 522 initial rank-free moment label census, raw direct cubic puncture domains, literal singleton forbidden sums, and structural theorems already stated there. No new original solution count.

## 1. Ordinary raw domains

Use A77's pair-domains77.txt *before* quartic filtering. For each type g it permits every nonzero pair sum a=x+z from the raw direct cubic puncture domain D_g, excluding S and the forbidden singleton sums F and S-F. These are necessary for any actual pair in a matching with the chosen singleton tuple. A77's pair77.cpp writes precisely these masks independently of quartic77.cpp.

The endpoint-clique argument applies to all actual remaining positions: every two distinct positions can be placed in a pair of some matching. Enumerate sorted lists subject to this raw compatibility, no three distinct collinear labels, affine hull avoiding zero of dimension <=2, maximal chosen representative, m<=5, and (4,4,3) triangle at equality. Use the same deterministic matching and grouped AB factorization as in the original terminal certificate. The linear equations are again the 116 ordinary cubic class equations, with no deletion-polynomial conditions. Exactly four of the 522 tuples, indices 31,77,81,131, have a 501-point domain. Handle those separately. The other 518 tuples give **580 oriented inputs** (three possible variable rows for each triple-double tuple).

The exact raw ordinary calculation has 1505265 local recursion calls, 258621 recorded lists before deduplication, 195402 unique local candidates, 97 planar orientations, 3070569 nonzero half-products, 7857 constant-row group profiles (7749 pass the mask gate, 2850 consistent affine systems), and **554906435** degree/sum/planar joins. 106200411 pass the first independent cubic equation and **zero** pass all of them.

## 2. Four large domains: another outside-span label gives a small puncture intersection

In each exceptional tuple the unique large domain is at g in the third row, its chosen singleton y_g=e4, and all other eleven chosen singleton labels lie in W=span(e1,e2,e3). The certificate checks these facts. All eight fibers in the first two rows are constant. All labels in fiber g must lie outside W: otherwise choosing one in W produces a span-at-most-three tuple, which by the [span-three geometric theorem](span-three-collinearity-agent41.md) forces every original fiber collinear, contrary to the branch.

Suppose some other fiber h contains an actual label x outside W. Necessarily h is in the third row and h!=g. It is not the selected y_h, and in the remaining even list at h it must have at least one actual partner compatible with the original raw mask. Enumerate every such x in D_h with any allowed partner. This gives 32,18,19,29 marked choices in the four cases. For each, change the singleton at h to x, leaving the other eleven fixed. For every other variable type k, intersect its original D_k with the direct rank-free cubic puncture domain of this changed tuple; test each candidate against the 256 literal binary-zero masks and 24 odd monomials as in the span-three proof. All actual labels belong to both domains, so no sequence is lost. For h retain its old domain; require marked actual x in its remaining endpoint list. For g additionally delete W. In every marked case the 501-point domain shrinks to at most 14 points even before deleting W.

Use original singleton tuple and original raw pair masks, with smaller endpoint domains, in the same canonical-matching factorization test. The original sequence must survive with the original selected singletons. No need to compute quartic domains or the altered tuple's pair masks.

| exceptional index | marked choices | degree/sum/planar joins | all cubic equations |
|---:|---:|---:|---:|
| 31 | 32 | 122850249 | 0 |
| 77 | 18 | 1619900 | 0 |
| 81 | 19 | 1744618 | 0 |
| 131 | 29 | 53774138 | 0 |
| total | 98 | 179988905 | 0 |

Aggregate marked counts: 1849906 local calls, 210298 recorded lists, 142242 unique local candidates, 84 planar inputs, 1634344 nonzero half-products, 6804 constant-row profiles, all mask-active, 5520 consistent affine systems; 34346362 joins pass the first equation, zero all.

## 3. Only one exterior fiber: good-profile linear relaxation and exact covectors

It remains possible that every original label outside W lies in fiber g. Each other third-row puncture domain intersects W in at most two points (checked for the four tuples). Thus all other fibers are collinear, and support minimality gives an actual majority representative y_h with at least m_h+1 copies; their m_h<=3. Fiber g must itself be noncollinear. The same combined budget bound of two for any two equal representative labels among the other eleven follows by choosing a good triple containing both.

Put k=m_g in {1,...,5}, and B=product_(h!=g) L_(y_h)^m_h, of degree 13-k, involving only the three W coordinates. For every good triple J, use pure majority selections outside g. Fix any k actual positions of g other than the marked y_g, with product P. If g is in J, add that marked position; otherwise use P alone. Thus for every J, tau(P B product_(j in J) L_(y_j)) = 3.

Relax P to any homogeneous polynomial of degree k, a linear system on its coefficient vector. Enumerate all grouped budgets outside g with sum 13-k. In each of four cases exactly 314 profiles qualify, and only seven have consistent linear systems. Six have k=5, one k=4. Across all four cases 1256 profiles give 28 consistent systems.

At k=4, good triples avoiding g give a degree-12 product on W. Write every original label x at g as xbar+t_x e4 with xbar in W; t_x is nonzero. The top coefficient is a fixed nonzero scalar times the product of four selected t_x. All selections of four positions give the same nonzero value. By exchange of any two positions with three common others all t_x equal t_(y_g)=1. For a good triple containing g the W factors outside g have degree 11. The coefficient from five selected positions of g is now the corresponding W covector applied to the sum of their projected labels. Exchanging any positions shows that every such covector annihilates all within-fiber differences of projections. Exact degree-11 coefficient rows of these W products have rank three for each of the four surviving k=4 profiles. The degree-11/degree-one pairing on W is perfect; hence all projected labels, and therefore all actual labels, coincide. Contradiction.

At k=5 the support-minimal bound leaves only three distinct labels of multiplicities (4,4,3); maximal chosen y_g=e4 occurs four times. Denote the other two labels by x,z. For every good triple avoiding g, the fixed W product has degree 11. Select the four copies of y_g plus x, and compare with four copies plus z. The corresponding W covector takes the same value 3 on xbar,zbar. These covectors also have rank three for each of 24 surviving k=5 profiles, so xbar=zbar. As x!=z, the difference x-z is a nonzero multiple of e4. The affine hull of the three labels contains the affine line through y_g=e4 in direction x-z, and hence contains zero, contradicting affine-hull avoidance.

This excludes the one-exterior case without enumerating its large fiber or using any pair masks, much less quartic interpolation.

## 4. Reproduction and scope

[RawDomainTerminal41.cpp](../sims/RawDomainTerminal41.cpp) reuses the endpoint-factorization engine, adding literal puncture intersection and the one-exterior good-profile system. The marked-label requirement is an optional additional constraint on the shared engine; its default mode is unchanged. [replay_raw_domains41.py](../sims/replay_raw_domains41.py) pins both raw input hashes, runs all disjoint ordinary/marked ranges and small exterior systems, and checks all exact counts. Local ordinary and marked ranges all completed, with no unfinished shard contributing. The final wrapper was additionally run on the full one-exterior systems and small ordinary/marked smoke cases.

Use frozen input reconstruction run [49099341463](https://github.com/FlareZ123/sniper/actions/runs/49099341463), artifact 16669868160, or regenerate only the three upstream A77 sources radical77.cpp, two77.cpp, pair77.cpp at revision d68a176ecb8465928073a3624978ae1d85b71850. The quartic77.cpp step is unnecessary for either required file. The raw direct-domain hash is 197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95, raw pair-domain hash 06adb5cc08ab21f407e8e9a41fffb1d4582a73c056549c0c6ce8a50e9a7ce1fb. From sims:

    python3 replay_raw_domains41.py /path/to/extracted-inputs

The total 678 ordinary/marked orientations give **734895340** exact degree/sum/planar factorization joins, zero satisfying all cubic classes, plus the 1256 one-exterior good-profile systems closed by rank-three covectors. The older combined-domain 40333201-join certificate remains a faster corroborating route, but the new stronger theorem removes its entire deletion-quartic premise. The finite computations are exact compiled arithmetic, not fully Lean formalized. Together with the already completed collinear, span-three and rank-three branches, this gives the A41 alternative conditional family-B terminal proof without either A44 computation, A18's six-case terminal gate, or earlier large blocked-prefix searches. The upstream initial classifications, affine/full-expansion and line lemmas retain their own review statuses. No verified original count change. Independent review requested.
