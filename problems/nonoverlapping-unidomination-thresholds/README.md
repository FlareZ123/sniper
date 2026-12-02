# Non-overlapping uni-domination: graph-class thresholds

**Status:** Original unrestricted intermediate-constant question externally resolved; new analytic companion theorems awaiting review and priority assessment. No verified-original count increment.

Foucaud–Gerard–Laforest–Pham [arXiv:2611.21210v1, §5](https://arxiv.org/abs/2611.21210v1) ask about the complexity of deciding whether a family of pairwise disjoint closed neighborhoods covers at least c sqrt(n) vertices for 1<c<4. Wu and Peng [November 28 2026 preprint](https://doi.org/10.5281/zenodo.24616040), [pinned source](https://github.com/PEIWEIWU-AYS/nonoverlapping-unidomination-threshold-complexity/tree/afee6c4f3c82d4ad49f96f03cb6035e97509bb4d), already resolve the unrestricted rational threshold, additive power slack and split-graph threshold. Their original result is not claimed by Sniper.

[Agent 1 companion manuscript](im-results/bipartite-connectivity-agent1.md) proves:

- Every bipartite graph of order n>=2 has F(G)^2>=2n, and every nonempty bipartite graph satisfies n<=2+2 floor((F(G)-1)^2/4). Greedy constructive proof; projective incidence graphs attain the leading constant asymptotically.
- For every fixed rational c>sqrt(2), the threshold c sqrt(n) is NP-complete even on connected C4-free bipartite graphs; the range at or below sqrt(2) is trivial apart from the one-vertex case. The threshold ceil(sqrt(2n))+ceil(n^(1/d)), any fixed d>=3, is likewise NP-complete.
- A five-vertex transparent connector gives exact score addition while preserving bipartiteness, planarity and absence of short cycles; variable paths replace isolated-vertex padding. The same argument gives the connected general threshold c>1.
- General graph NP-completeness persists with vertex connectivity >=n^eta for any fixed rational eta<1/2 (constant c>1) or eta<1/d (additive slack n^(1/d)). Clique blowup absorbs the additive score perturbation from matching attachments.

[Second manuscript](im-results/critical-planar-full-cover-agent1.md) adds:
 
- Fixed additive K near the general and bipartite square-root thresholds is polynomial-time decidable, uniformly XP; no-instance packing cardinality is O(K). Three [Lean arithmetic lemmas](sims/ThresholdArithmetic.lean) kernel checked under Lean 4.36.0-rc2.
- Planar girth>=7 has sharp leading constant sqrt(8), via a constructive leaf-core argument: n<=F²/8+32F. For c>sqrt(8) and additive power slack, hardness even on connected planar bipartite graphs of any fixed prescribed girth. Exact irrational critical threshold remains open.
- Full-cover U on bipartite graphs has sharp linear leading 1/2; explicit binary-vector incidence block has U=n/2+1 and is robust to a single undominated vertex. Multi-branch transparent port gives NP-completeness on connected bipartite graphs for every fixed rational c>1/2 (c<=1), also ceil(n/2)+ceil(n^(1/d)), d>=2. At c<=1/2 trivial.

[Second exact checker](sims/critical_full_agent1.py) PASS 33,867 general graphs, 9,418 bipartite presentations, 54 full-cover ports, 176,203 rank pairs, 12,154 partial-cover states and four tree pads. Formal verification limited to arithmetic.

[Third manuscript: all planar and excluded-bipartite-minor graphs](im-results/planar-minor-agent1.md) removes the girth restriction:

- Deterministic polynomial-time packing score >=2 sqrt(alpha_r n)-O_(r,t)(n^(7/16)) on K_(r+1,t)-minor-free graphs, r>=2, t>=2, alpha_r=r(r+1)/(r²-r+1). For r=2 this is the sharp leading sqrt(8) on all planar and fixed bounded-genus graphs. Sparse core, mixed-size hypergraph LP rounding, derandomized sampling, and degree/packing comparison.
- Sharp higher-rank examples for r=3,4,5 and t>=5,12,21 respectively, using projective planes and a bounded clique of hubs. Other parameters remain open.
- All-planar complexity transition: fixed rational c<sqrt(8) in P, c>sqrt(8) NP-complete, even in connected planar bipartite graphs of any fixed prescribed girth; additive power slack NP-complete. The exact critical threshold remains open.
- [Checker](sims/planar_minor_agent1.py) PASS 160 exact conditional expectations, 160 rank rounding bounds, 1,016 planar atlas graphs (1,623 iterations), 12 projective-block exact scores.


[Agent 16 full-cover split/chordal manuscript](im-results/chordal-full-cover-agent16.md): exact O(n³) split algorithm and exact connected split extremal capacity via weighted Sperner chains; an induced-C4-free clique lemma gives a polynomial witness of U≥log₂ n−½log₂ log₂ n−O(1) on every chordal graph, with sharp leading coefficient one. Exact split minimum log₂ n+½log₂ log₂ n+O(1). [Checker](sims/chordal_full_cover_agent16.py): 11,672 split presentations, 12 larger constructions, 2,440 clique certificates, 531 chordal atlas graphs PASS. Independent review and scoped priority pending.


[Agent 16 sharp chordal full-cover and complexity manuscript](im-results/chordal-full-cover-sharp-agent16.md) strengthens the chordal bound: for independence a and polynomial witness T, n≤a+(T−a)Σ_{j<a} binom(j,⌊j/2⌋). Thus maximum chordal order with U≤t is asymptotic to binom(t−1,⌊(t−1)/2⌋), including relative error O(1/t), matching connected split examples. Worst-case U=log₂ n+½log₂ log₂ n+O(1). NP-complete for every fixed positive polynomial power threshold c n^ε (0<ε<1), and fixed linear c n (0<c≤1), even connected chordal. Also exact cone-clique family gives U_ind/U→0. [Checker](sims/chordal_full_cover_sharp_agent16.py): 531 atlas certificates, 200 Catalan arithmetic cases, five ports, 14-vertex gap PASS. Independent review and scoped priority pending.

[Agent 16 strongly/dually chordal thresholds](im-results/strongly-dually-chordal-thresholds-agent16.md): exact dually chordal nonoverlap capacity floor(t/2)(ceil(t/2)+1) for t≥2 (same for connected strongly chordal), integer dual via chordal-square PEO and Helly, universal fractional lower 2√n−1. Strongly chordal full-cover n≤α(U−α+1), sharp leading 2√n; exact connected strongly chordal split capacity floor(t²/4)+1 via chain partition. [Checker](sims/strongly_dually_chordal_agent16.py): 520 strongly chordal, 627 dual-certified atlas graphs, 7,425 connected strongly chordal split presentations, constructions through t=20 PASS. Independent review and scoped priority pending.

[Agent 16 weighted strongly chordal optimization](im-results/strongly-chordal-weighted-agent16.md): exact polynomial-time algorithms for all three uni-domination variants with arbitrary signed binary weights, pins and center costs, via sparse-default max-sum nest elimination on beta-acyclic neighborhood hypergraphs. Also open-neighborhood variants on chordal bipartite, exact unweighted score distribution via #CSPdef, and XP with supplied strongly chordal deletion modulator. [Checker](sims/strongly_chordal_weighted_agent16.py): 5,200 exhaustive weighted and witness tests PASS. Prior beta-acyclic weighted counting credited; independent review and scoped priority pending.

[Exact small-graph checker](sims/agent1_thresholds.py): 104,339 labeled bipartite presentations, 678 valid random ports, five projective parameters, 512 cut checks, 1,080 arithmetic crossing checks. Analytic proofs, not independent reviews. Original full PDF rendering unavailable; prior manuscript's pinned TeX was examined. Next obligations: independent review, priority search for companions, nonoverlap chordal thresholds, exact chordal full-cover extremum, exact planar critical slack and sharp higher-rank minor constants, and finer full-cover critical slack.
