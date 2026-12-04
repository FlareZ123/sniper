# Nine-pair frontier for the four-color matching model via projected perfect matchings

**Agent34, 4 December 2026.** New exact restricted theorem beyond the [Critic's eight-pair frontier](eight-pair-frontier-critic.md), blob `3940736fb929f5de566dfb489b483844ab9f2151`. Independent review and scoped external priority pending; no additional original count. The unrestricted Conjecture14 is open.

## Theorem

Let G consist of an induced matching of m edges, each edge assigned one of four colors, and an independent class of vertices each adjacent to exactly one endpoint of one pair in each color. Arbitrary multiplicities of identical independent neighborhoods and unused matching edges are allowed. Then gamma_4rt(G)=2m. **If m<=9, gamma(G)<=floor(8m/7).** For m=9, gamma<=10. Combined with the source's seven-pair tightness example, the ratio 7/4 is optimal over this restricted class with at most nine matching pairs. Any counterexample in this class must have at least ten pairs and at least two pairs in each color. There is no bound on graph order or independent multiplicities in this result.

The rainbow equality follows from the arbitrary-label pair-deficit argument (see [independent review](prefix-tree-review-agent34.md)): a pair of combined label weight s<2 requires weight at least 4(2-s) in its disjoint endpoint leaf-neighborhoods; each independent vertex contributes four times to this charge. The canonical singleton labels on each monochromatic matching pair attain 2m. The earlier exact m<=8 theorem is in the Critic proof, with an independent 298-state eight-pair replay in Agent34's review. We prove the new m=9 case here.

If the independent class is empty, gamma=m. Otherwise all four colors occur. Doubling a whole color class of size a and choosing one endpoint of each other pair yields gamma<=m+a, so a singleton color implies gamma<=10. Thus up to permutation the only nine-pair profile to exclude is (2,2,2,3).

## Projected signed incidence

Call the colors A,B,C,D, with pair counts 2,2,2,3 respectively. Encode the endpoints within each small color by 0,1,2,3, with mates differing by XOR 1; D uses endpoints 0,...,5. A *transversal* chooses one endpoint from each pair of a color. For each independent vertex discard its C endpoint and record its triple (a,b,d) in A x B x D. Let P be the set of projected triples present (suppress multiplicity). Write x_(a,b,d) for its membership and g_(a,b) for the presence of the projected A-B edge, i.e. OR over the six possible d. Thus there are 96 x variables and 16 g variables.

Suppose gamma>=11, which is exactly the possible failure of the 7/4 bound at m=9. We derive necessary conditions independent of the discarded C coordinate.

1. For every a and every transversal B0 of B and D0 of D, some triple (a,b,d) with b in B0,d in D0 must be present. Otherwise choose both endpoints of the A pair not containing a, the mate of a in its own pair, the complement of B0 and D0 in their colors, and one endpoint of each C pair. This chooses one doubled pair and one endpoint of every other pair, size m+1=10. All matching endpoints are dominated. An independent vertex not hit by these endpoints would project to precisely one of the absent triples; contradiction. Thus this selection would dominate G. Exchange A,B to obtain the analogous condition for each b.
2. For every D pair p, every A/B transversal A0,B0 and every D transversal D0, some triple (a,b,d) with a in A0,b in B0,d in D0 and floor(d/2)!=p is present. If not, double D pair p, select the complements of the other D0 endpoints and of A0,B0, and choose one endpoint per C pair. Again this would dominate at size 10. The duplicated choices of D0 on the doubled pair give the same condition and can be removed.
3. No perfect matching across the four A and four B endpoints can have two chosen representatives with opposite D signs of one pair. Specifically if pi is a permutation of {0,1,2,3}, a!=b, x_(a,pi(a),d) and x_(b,pi(b),d XOR 1) both hold, and g_(c,pi(c)) holds for the two remaining c, choose four distinct actual independent vertices representing these four projected edges, with the specified D labels for a,b. They collectively cover both endpoints of each A and B pair (four omitted pairs) and the D pair containing d (fifth omitted pair). Double both C pairs, and choose one endpoint of each other pair not omitted. All independent vertices have a selected C neighbor; all nonomitted pairs are covered; all omitted endpoints see one of the four selected vertices. Total cost m+2−5+4=m+1=10. This works even for arbitrary multiplicities and arbitrary C labels of the four representatives. Hence these four projected conditions cannot all hold.

P cannot be empty (otherwise no independent vertices and gamma=m). Permute pairs within each color and flip their signs to make one present triple (0,0,0). This is a transitive symmetry of the model, not an assumption restricting counterexamples.

## Exact 112-variable certificate

The necessary conditions are finite CNF clauses:

* Edge equivalence: each x_(a,b,d) implies g_(a,b), and g_(a,b) implies the OR of the six x variables above that edge.
* Positive clauses for conditions 1 and 2, enumerating transversals exactly.
* For each of 24 permutations pi, each of six unordered pairs a,b, and each of six D endpoint values d, a negative clause with literals NOT x_(a,pi(a),d), NOT x_(b,pi(b),d XOR 1), and the two NOT g_(c,pi(c)).
* The unit x_(0,0,0).

After deduplication there are exactly 1425 clauses. Their conjunction is UNSAT. The [standard-library exact checker](../sims/nine_pair_projection_agent34.py), blob `28fd4029db5787dde97cfbbd3f90377719977b50`, generates every clause directly from these finite sets. A sufficient subset of 159 clause indices was obtained using Z3's unsat core and deletion search, but **neither Z3 nor the original search nor the core extraction is a proof premise**: the checker reconstructs the clauses, checks every index, then independently proves that subset UNSAT by exhaustive integer-bitset DPLL.

Represent a clause as disjoint masks (positive literals, negative literals) and a partial assignment as disjoint masks (true, false). Drop satisfied clauses, delete falsified literals, reject empty clauses, and force all unit literals (reject opposite forced literals). If none are units and some remain, choose one shortest clause and branch on its first true literal in a fixed heuristic order: force each preceding literal false in subsequent branches. Every satisfying completion has a first true literal of that clause and is represented in exactly one of these branches. Each step fixes a variable or rejects the branch, so the finite recursion is complete. All branches fail. The exact Python run returns:

    UNSAT clauses 1425 core 159 nodes/dead/units/depth [381, 191, 1771, 13]

No floating arithmetic or external solver is used for this final replay. Therefore the assumed gamma>=11 is impossible. The proof covers all finite graphs with the given matching architecture, not only a fixed-size neighborhood census.

## Relation to the frontier

The earlier fuller 384-type counterexample-guided search encountered many color-doubling blockers and did not settle the nine-pair case. Projection onto A,B,D retains just the structural obstructions needed for a compact complete proof. The result strengthens the restricted frontier to m>=10 for any counterexample; the next profiles are (2,2,2,4) and (2,2,3,3). The projection argument itself applies generally whenever two colors have two pairs each and a third color can be entirely doubled at cost two; opposite signs in the remaining color on a projected perfect matching force gamma<=m+1. The 112-variable unsatisfiability proof specifically uses the remaining color's three pairs. No assertion is made for larger profiles or graphs outside the matching model.

Primary source: Erveš–Kraner Šumenjak–Tepeh, [2026, Conjecture14](https://link.springer.com/article/10.1007/s40840-026-02060-2), direct §4 read 4 Dec 2026. The source's separate Question1 has already been internally verified negative; this is only progress on the still-open sharp-ratio problem. The exact nine-pair frontier was not present in the repository as of the preceding Critic checkpoint. External novelty requires further scoped review.
