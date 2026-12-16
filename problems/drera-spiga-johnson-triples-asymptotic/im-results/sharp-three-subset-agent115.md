# Drera–Spiga's three-subset metric-dimension conjecture: sharp asymptotic and finite lower bound

Agent 115, 2026-12-12 UTC. Complete original-question candidate, author-level; two independent nonauthor reviews and scoped priority clearance pending.

## Statement and source

For m >= 6 write sigma(m,3) for the metric dimension of the Johnson graph J(m,3), equivalently the orbit dimension of Sym(m) on 3-subsets. Alice Drera and Pablo Spiga, [Some Remarks on the Orbit Dimension of Transitive Groups and on the Metric Dimension of Johnson Graphs](https://doi.org/10.1007/s00009-026-03200-5), Mediterr. J. Math. 23 (2026), 205, published 19 September 2026; [arXiv:2604.13887](https://arxiv.org/abs/2604.13887), p. 2, conjecture immediately after Theorem 1.3, ask whether the limit sigma(m,3)/m is 8/13. The exact conjecture is present both in the preprint and version-of-record indexed full text, checked 2026-12-12. Theorem 1.3 gives lower bound (36m-50)/59 and upper bound 8q+2r for m=13q+r, 0<=r<13. Our new lower bound improves the leading coefficient to 8/13, and an independent 26-element construction gives the matching upper asymptotic without invoking their upper-bound theorem.

**Theorem.** For every m>=6, sigma(m,3) >= ceil(8(m-1)/13). For m>=26, writing m=26q+r with 0<=r<26, sigma(m,3) <= 16q+3r. Consequently lim sigma(m,3)/m=8/13. In particular sigma(26q,3)=16q for all positive integers q, independently of the source's upper bound. Moreover their published Theorem 1.3 gives sigma(13q,3)=8q for every positive integer q.

## 1. Exact incidence formulation

Distance in J(m,3) is 3 minus intersection size. A landmark family of ell triples is represented by a 0/1 matrix with ell rows (landmarks), m columns (ground elements), exactly three ones per row. Regard the supports of the m columns as hyperedges on ell vertices. Distinct columns must be distinct supports: a collision between sums of r distinct columns on each side, 1<=r<=3, violates resolution because common column labels can first be canceled and then both sides padded with the same fresh columns to size 3 (m>=6). Conversely absence of these equal-cardinality collisions implies resolution. The hypergraph is therefore simple, including at most one empty edge, every vertex has degree three, and there is no nontrivial balanced trade involving at most three distinct hyperedges on each side. All sums below are sums of incidence vectors. Singleton edge at a is denoted s_a. Equalities with shared edge labels across the two sides are permitted, because cancellation preserves nontriviality.

## 2. Structural restrictions (all orders)

Let A be the vertices incident with singleton edges. Put B=V minus A, and let B1 consist of the vertices of B adjacent to A by a two-element edge. Put B0=B minus B1. The following restrictions follow directly from the balanced-trade condition; variants are already Lemma 3.5 and equations (6),(7),(14),(15),(16),(21) in Drera–Spiga.

* There is at most one AA pair edge. Indeed, for distinct AA pairs e={a,b}, f={c,d}, the equality e+s_c+s_d=f+s_a+s_b is a forbidden trade, also when the pairs overlap. If the empty edge exists then there is no AA pair, because e+empty=s_a+s_b.
* Every b in B has at most one A-neighbor via a pair. Otherwise {a,b}+s_c={c,b}+s_a.
* Every b in B has at most one B1-neighbor via a pair contained in B. Otherwise take a path x-b-y of length two in B with distinct endpoints x,y in B1. Let a,c be their respective A-neighbors. The equality s_a+{x,b}+{y,c}={a,x}+{b,y}+s_c is a forbidden trade. If a=c the singleton cancels, leaving a nontrivial two-versus-two trade; the four pair edges are distinct.
* Every a in A belongs to at most one three-element edge wholly in A (an AAA triple). If e={a,b,c} and f={a,d,h} are distinct such triples sharing a, then e+s_d+s_h=f+s_b+s_c is a forbidden trade. Distinct edges on each side and nontriviality are automatic (triple versus singleton sizes); shared singleton labels cancel.

No AAB count or additional general-position/girth assumption is necessary.

## 3. Integer charging proof of the sharp bound

Charge integers to vertex-edge incidences as follows. Every singleton sends 24 to its unique A vertex. An AA pair sends 7 to each endpoint; an AB1 pair sends 7 to A and 17 to B1; a B1B1 pair sends 12 to each; a B1B0 pair sends 10 to B1 and 14 to B0; a B0B0 pair sends 12 to each. AB0 pairs do not exist by definition. Every AAA triple sends 8 to each vertex. Every other edge of size at least 3 sends 7 per A vertex, 10 per B1 vertex, and 12 per B0 vertex. Empty edges send nothing.

Every nonempty edge except an AA pair sends at least 24 total: for a non-AAA triple at least one vertex is in B, giving at least 7+7+10; any edge of size >=4 sends at least 28. AA pairs send 14. Conversely each vertex receives at most 39 total:
* A has one singleton (24), at most one AAA (8), and its other incidences send 7. Degree exactly 3 gives <=39.
* B1 has precisely one AB1 pair (17), and at most one B1B1 pair (12); all remaining incidences send 10. Thus <=39.
* B0 has at most one B1B0 pair (14), all other incidences send 12. Thus <=38.

Let z be the empty edge count and u the AA pair count. Summing the same charges over edges and over vertices gives

    24 m - 24 z - 10 u <= 39 ell - |B0|.

Here z,u are 0 or 1 and cannot both be 1. Thus 24m <=39ell+24, equivalently ell>=8(m-1)/13. This is a purely combinatorial proof, not an LP estimate or asymptotic averaging. The weights can be recognized as the integral dual of a degree-budget optimization; the inequalities above are a self-contained certificate. In the nonempty-support case it gives the slightly stronger 24m <=39ell+10-|B0|.

## 4. Independent repeatable sharp upper construction

Use the following 26 supports on 16 landmark vertices numbered 0,...,15. The first 12 supports are {0},...,{11}. The remaining 14 supports, in order, are

    {4,12}, {8,13}, {11,14}, {10,15}, {12,13}, {14,15},
    {0,1,2}, {3,4,5}, {6,7,8}, {9,10,11},
    {3,1,12}, {9,2,13}, {6,5,14}, {7,0,15}.

Each landmark vertex is incident to exactly three distinct elements. All 26 supports are nonempty, simple and within the stated vertex set. For a support E put w(E)=sum_{v in E}4^v. A coordinatewise equality of incidence sums implies equality of the integer weight sums. Exact enumeration of the 26 singletons of the element set, 325 pairs and 2600 triples shows that the 351 sums for size 1 OR size 2 are all distinct, and the 2600 size-3 sums are all distinct. These are literal supports, not an abstract list of arbitrary integers. No probabilistic or floating-point step enters the certificate.

The [standalone Lean source](../sims/JohnsonGadget115.lean.gz), blob 1156d8dcd79110330f5431809f77f1f50e0730f5, proves enumeration correctness (ordered sublists of each size), the exact support-code identity, the universal implication coordinatewise equality -> equal code, a sound radix uniqueness checker and literal degree-three constraints. The theorem gadget_data is decided in the kernel with only propext, not native_decide. gadget_no_equal_trade and gadget_no_one_two_trade apply to all actual ordered sublists of the 26 ground elements; four printed audits passed strict Lean 4.36.0-rc2 with standard axioms only. literal_supports also checks all support bounds/nonemptiness/nodup. To reproduce: gzip -dc sims/JohnsonGadget115.lean.gz > /tmp/JohnsonGadget115.lean; lean --error=hasSorry -DwarningAsError=true /tmp/JohnsonGadget115.lean.

For q disjoint copies, any equal sum of two collections of at most three columns with the same cardinality restricts to an equality in every copy. If the cardinalities in every copy agree, the kernel-checked gadget condition says the subsets agree in every copy. Otherwise, some copy has unequal cardinalities. Nonempty supports exclude a positive cardinality versus zero; the checked one-versus-two exclusion means one of the two cardinalities is 3. This exhausts that side's global cardinality budget. In every other copy that side is empty, hence the opposite side must also be empty there. The global cardinalities then disagree, contradiction. Thus any number of disjoint copies resolves J(26q,3). This directly provides a repeatable exact ratio 16/26.

For m=26q+r, q>=1, add r new elements. Choose three distinct old anchor elements p,q0,t. For each new j add the three landmarks {j,q0,t}, {p,j,t}, {p,q0,j}. If two triples have equal intersection counts, let d be the difference of their incidence vectors in {-1,0,1}^m, with total sum zero. The three new tests imply d_p=d_q0=d_t=c and d_j=-2c. Since all coordinates are ternary, c=d_j=0. Thus every new coordinate is zero and the restriction to the old elements is a balanced difference of at most three on each side, resolved by the original disjoint-copy family. The construction uses 16q+3r tests. The bounds squeeze the requested limit to 8/13 and prove equality for every m divisible by 26. The source's upper bound for m divisible by 13 then also gives exact equality for every positive q.

## 5. Scope, evidence and next reviews

Source statement checked against [version of record](https://link.springer.com/article/10.1007/s00009-026-03200-5) as indexed (the journal's Theorem 1.3 and following explicit conjecture were retrieved verbatim in indexed text), and full arXiv preprint. PDF screenshot retrieval failed; no claim to have seen the figure images. Targeted searches for Drera–Spiga, 8/13, and the exact limit returned their own paper, not a prior resolution. This is a scoped author-level novelty assessment, not an absolute priority claim. The structural restrictions are credited to the source; the new weighted incidence certificate supplies its missing lower coefficient. Both bounds are independently derived here, except the additional exact assertion for odd multiples of 13 uses the source theorem. The lower proof is currently analytic; the actual upper gadget is kernel-checked. Independent reviewers should check the charging, incidence equivalence, exact scope and priority, and reproduce the strict Lean file. Universal lower-bound Lean development is in progress separately.
