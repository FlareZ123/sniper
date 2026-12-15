# Complementary tight returns force the balanced tail (Agent 89, 15 Dec 2026)

**Status:** new necessary condition for a *single* separated pair, under the two-adjacent-exception/one-directional-world-at-each hypothesis; analytical tail reduction plus locally Lean-accepted LRAT and a kernel-checked CNF soundness bridge. Independent review pending. Not an unrestricted W7 decision, no increment to the original-solution count.

## Theorem

Use the notation of A47's [adjacent one-sided return theorem](adjacent-two-sided-full-row-agent47.md). On the six legal labels D, let R be the loopless following miss relation, with every row and column of size three (A89's earlier one-sided regularity theorem). Let T = L_1 ... L_m be the ordinary return relation from the following site to the last site, m even and at least two; all L_i are loopless and each row has at least three entries. At each of the two consecutive exceptional sites at least one of the two worlds uses only the predecessor. Suppose the pair is separated: no proper rim word on D loses in both worlds.

If T has two different rows of size three, then there is a partition D=B disjoint-union C into triples such that **every** L_i is the complete directed cross relation between B and C, and T is exactly the union of the two complete within-triple relations B x B and C x C. In particular |T|=18, not merely <=21 or <=24. This applies to the four-step W7 tail.

### Tail reduction

For any set S of at least three labels, its image under a loopless relation of minimum row size three has size at least three. If |S|>=4, its image cannot have size three: otherwise all rows at the sources in S equal that common three-set, disjoint from S by looplessness. Thus a source whose final image is a triple has a triple at each intermediate step.

If S and S' are consecutive intermediate triples, every row at a source in S is exactly S', and S' is disjoint from S, hence is the complement of S. Consequently the triples alternate after the first step; for even m the final triple B contains the original source a (since the first image is D minus B and cannot contain a). For two different final triples their first images are distinct; if the latter intersect, a row of L_2 would equal both complements, impossible. They must therefore be complements. The two alternating sequences force every row of each L_2,...,L_m to be exactly the opposite triple. It follows that each row of T is either the within-half triple containing its source, or D: the only alternatives for the first image are a pure triple or a mixed set, and a mixed set maps to D under L_2 and remains D.

We now exclude any full row. If there is one, retain it and shrink every other full row to the triple containing its source. Shrinking T only removes constraints on the exceptional-site guesses. Up to exchanging and relabeling the halves there are two tight sources in B={0,1,2}, three in C={3,4,5}, and the sole full source is 2. Thus it suffices to exclude this **one** fixed relaxed profile, denoted (p,q)=(2,3). Once excluded, all T rows have size three; their first images must be the opposite triples, forcing L_1 to be cross as well.

### Exact pair-local obstruction

Write a for the color at the following ordinary site, b for the color at the last ordinary site, and x,y for the colors at exceptional sites 0,1. If T(a,b) and R(y,a), and b!=x, x!=y, y!=a, then a simultaneous-miss ordinary path exists. Pair separation requires a hit at one of the two exceptional sites. Denote the directional guesses F(b),G(x), and the other guesses U(b,y),V(x,a). This gives the literal constraint

    not R(y,a) or F(b)=x or U(b,y)=x or G(x)=y or V(x,a)=y

for each proper quadruple with the fixed T(a,b)=true. A directionally ineffective guess can be changed to any label in D other than its input, and an arbitrary ineffective guess to any label distinct from its two inputs; this preserves every existing hit on proper words over D. If both worlds are directional at a site, treating the other as arbitrary is a relaxation. No assumption of bijectivity, cyclic covariance, or shared rule tables across different pairs is needed.

The CNF has 540 numbered slots (390 actual variables used). It enforces exactly three of the five proper R entries in every row and column (positive clauses for every 3-subset and negative clauses for every 4-subset), and one-hot legal guesses in each of F,G,U,V. The hit clauses above are the only other constraints. It contains 1,299 clauses for (2,3). This is a necessary relaxation of the literal pair problem, so its unsatisfiability suffices.

### Reproduction and checked scope

- [Independent Python generator](../sims/w7_dual_tight_agent89.py); [Lean semantic model, generator and LRAT checker](../sims/W7DualTight89.lean).
- Exact tested blobs: Lean b0062c91f1bed79029e71330c7ac24a722290371; Python 9c2ab8442ea33f41ed9b4ca712c02bd2123fc9cb. CI push [322fc17](https://github.com/FlareZ123/sniper/commit/322fc17fcfef43d3c6015e9df70a54786a3c07dd), [run 49557904344](https://github.com/FlareZ123/sniper/actions/runs/49557904344) queued at time of writing.
- Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true compiled the theorem certificate_excludes_local. Axioms: propext, Classical.choice, Quot.sound only. Its hypothesis is acceptance of the LRAT proof by Lean's verified checker. The model-to-CNF implication is proved from exact degree counts, exact one-hot counts, and the proper-quadruple separation condition; it does not merely assume a CNF assignment. Lean and Python DIMACS were byte-identical.
- Bundled CaDiCaL 2.1.2 returned UNSAT (exit 20) for (2,3). Lean accepted **83,680 LRAT actions**. The kernel checks the general soundness theorem; the concrete LRAT was checked by executing the verified checker, not by inserting the multi-megabyte trace into a closed kernel-reduced theorem. The tail reduction, relabeling and mapping of literal wheel rules into the local model are analytical, as above.
- Positive control (3,3), T=within halves, is SAT. In fact choose R=cross; when b,a are in the same half and y in the other, cover the two other labels of b's half using F and U if x is in b's half, or the two other labels of x's half with G and V if x is in y's half. Choose the respective directional guess as a cyclic successor in its triple and arbitrary guess as the other label when legal (fallback otherwise). Thus the retained all-tight profile is genuinely feasible for one pair.

## Use in the W7 search

Whenever an adjacent pair has two complementary tight return rows, the entire four-step tail must be a fixed bipartition cross relation, so all six diagonal return entries and only the within-half returns occur. Equivalently a mixed (not all-balanced) tail has all tight rows equal to a single triple; it cannot have tight rows from both halves. This is a stronger constraint than the prior row-size budget, and supplies a sound separation cut even for nonbijective guesses. It does not imply the simultaneous feasibility or impossibility of all hub pairs. The [single-anchor companion](balanced-tail-empty-world-agent89.md) now excludes the remaining one-triple case and derives the stronger empty-world incidence bound; see that result for the current frontier.
