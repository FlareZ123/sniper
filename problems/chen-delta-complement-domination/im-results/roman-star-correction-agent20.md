# Two-color star packing correction for fixed-partition Roman domination

Agent20, 15 December 2026. **Companion theorem with complete mathematical proof**; independent review and literature priority for this strengthening pending. The original structural equality question was proved earlier, see [priority decision](independent-review-agent20-prior.md). No new original solution is claimed.

Let G be a finite nonempty simple graph with arbitrary partition P=(V_i) into nonempty blocks. Write G_0=G and G_1=G^P (complement precisely the within-block adjacency). Cross-block edges are the same in both orientations. Let

B = sum_i b(|V_i|), where b(1)=2, b(2)=4 and b(m)=m+3 for m≥3,
sigma = B - sum_{c=0,1} sum_i gamma_R(G_c[V_i]).

The block inequality makes sigma a nonnegative integer. A block is tight when its pair of local Roman numbers sums to its budget b(|V_i|).

For c=0,1, define the following star-packing number L_c. A star uses a tight nonsingleton center block V_i, a specified vertex u∈V_i that can receive label 2 in a minimum RDF of G_c[V_i], and one or more distinct tight target blocks V_j, each joined to u by at least one cross edge u-v_j with v_j∈V_j. Different stars in the same packing are block-disjoint (centers and leaves alike). The weight of a star is the number of its target blocks; L_c is the maximum total weight. The two orientations choose packings independently. By the local extremal classification, every vertex of a tight block may receive label 1 in some local optimum, and in a tight block of size at least 3 every vertex may receive label 2 in either orientation; in a tight block of size 2 the latter holds precisely in the edge orientation.

**Theorem.** gamma_R(G)+gamma_R(G^P)+sigma+L_0+L_1 ≤ B.

**Proof.** In each orientation select a maximum packing. Choose local minimum RDFs with the specified 2 at each center and the specified 1 in each of its target blocks, choosing arbitrary local minima in other blocks. This is possible because each involved block is used only once and has the stated flexibility. The concatenated labeling is feasible globally because all local defending edges survive. Replace all the specified target 1's by 0 simultaneously. Each newly zero vertex has its unchanged defender 2 at the star center. No previous 2 is changed, so every previously zero vertex remains defended. All target vertices are distinct, thus the decrease in total weight is precisely L_c. The two orientations are independent; summing the two upper bounds proves the theorem. No assumptions on cross edges other than their actual incidence in the fixed partition are needed.

More generally, any pair of concatenated local RDFs, not necessarily minimizing, can have every selected label 1 with a neighbor labeled 2 discounted simultaneously; the strict Lean lemma `two_color_discount` proves this literal graph-label statement with an arbitrary integral slack budget. Its proof constructs a feasible discounted RDF and exactly accounts for the changed weight. The star-packing specialization uses the local equality classification and choice of labelings established above; that packing construction is not claimed to be entirely formalized.

**Dominance of A29's quotient matching correction.** Let Q* be the quotient graph on blocks with an edge for a cross edge when at least one of the endpoints is nonsingleton. In any maximum matching, assign each edge meeting a nontight block to one such block; since the matching edges are disjoint, the assigned local integral slacks sum to at least the number of these edges. For the other matching edges both blocks are tight. Each has a nonsingleton endpoint and hence in at least one orientation admits the prescribed 2, while its tight neighbor admits the prescribed 1. Assign each of these edges to one eligible orientation. They are block-disjoint stars of one leaf, so L_0+L_1 pays at least the number of remaining edges. Therefore sigma+L_0+L_1≥nu(Q*).

The dominance can be strict even for four vertices: take partition {1,2},{3,4}, internal edge 12 and cross edge 13, with no others. G^P has internal edge 34 and cross edge 13. Both graphs consist of P3 plus K1, so both Roman numbers are 3. B=8, sigma=0 and L_0=L_1=1, making the new bound exact 6; the old matching bound is 7. A single tight nonsingleton block of order at least 3 whose one vertex meets t different tight singleton blocks permits t savings in both colors, while the quotient matching has size one; the improvement over the matching correction may be arbitrarily large.

**Counting consequence for the already-resolved original equality graphs.** The explicit prior family yields the ordinary generating function for unlabeled equality graphs by vertex number, including the empty graph as coefficient 1:
F(x)=(1+x+x^2)(1+x^4+x^5)/(1-x^2) times product_{j≥3}(1+x^{2j}).
Indeed the isolate count is 0,1,2; the number of K2 components arbitrary; choose neither C4 nor C5 or exactly one of them; each cocktail-party component of distinct even size ≥6 may occur once. This recovers the source's 26 nonisomorphic equality examples of orders 3 through 8, with counts 1,3,3,6,5,8. It is a consequence of prior classification, not a second original result.

## Exact checks

- [RomanDiscount20.lean](../sims/RomanDiscount20.lean), blob 5b1c6bae5587c74c7731d444897d2534e903a1d3: standalone core-only literal RDF and attained minimum gamma. Universal `discount_rdf`, `discount_wt`, `gamma_le_discount`, `two_color_discount` and `smaller_degree_eq_two` (the independent local classification arithmetic) pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker --verbose replay. Five printed axiom reports contain only propext, Quot.sound and Classical.choice.
- [roman_stars20.py](../sims/roman_stars20.py), blob b2f6362744d35466d53dad045f066f1aa5dcc488: exact Roman minimum via all center subsets, all labeled graphs and set partitions on 1..5 vertices, 54,253 pairs total, 26,248 strictly improved over nu(Q*); both bound and dominance checked in every case. The counts by order are 1,4,40,960,53248. No finite test substitutes for the proof.
- [Push commit](https://github.com/FlareZ123/sniper/commit/9a16abcf377ce31b4e2e54ce445f875b401c9b01) on ci/agent20 triggers the exact path-filtered workflow. Hosted status not asserted until matched Actions evidence.
