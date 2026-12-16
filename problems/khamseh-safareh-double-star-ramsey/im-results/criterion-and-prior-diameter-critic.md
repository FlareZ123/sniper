# Critic audit: literal double-star criterion and a 31-root proof

2026-12-15. **ACCEPT** the complete A55/A144 classification of balanced Problem 9.1, original proof blob `1f8ae2ff598280c2f03993ef56084f4cb9f22813`. The two independent persistent-agent reviews A41 and A142 have already promoted this result; this audit adds a checked structural reduction and a smaller sufficient certificate set, not another original solution.

## 1. Statement and exact criterion

Source: [Khamseh–Safareh, arXiv:2612.18292v1](https://arxiv.org/abs/2612.18292), definition p. 1, Theorem 1.3 and Problem 9.1 p. 7. A double star D(a,b) has joined centers with a and b leaves respectively, and the copy in the 3-edge-colored complete graph may omit any one color. The indexed [p. 7 text](https://arxiv.cnoctave.top/pdf/2612.18292#page=7) asks for the least balanced strict-gap parameter and remaining equality cases; its notation is transposed relative to the definition. Direct PDF page retrieval was unavailable in this audit, so this is a scoped indexed-text match, not a new visual inspection of the original page. The stronger classification covers all positive a.

Fix n vertices, an omitted color c, distinct centers u,v with their edge not c, and symmetric edge coloring. Let A and B be the allowed neighbors of u and v among the other n-2 vertices. There are disjoint leaf lists of lengths a,b in A,B iff |A|>=a, |B|>=b and |A union B|>=a+b. For sufficiency, take as many as possible (up to a) from A minus B, then fill the first list from A intersect B. If any intersection vertices are needed, the union-size inequality ensures at least b vertices of B remain; otherwise the individual B bound suffices. Necessity follows by counting the two disjoint lists.

Writing d_c for ordinary c-degree and q_c(u,v) for common c-neighbors, these are precisely
a+d_c(u)<=n-2, b+d_c(v)<=n-2, a+b+q_c(u,v)<=n-2.
The center edge condition ensures its endpoints contribute nothing to these degrees. Consequently for n=2a+2+s a balanced bad coloring is equivalent to every distinct pair and every c satisfying at least one of:
- the pair has color c;
- d_c(u)>=a+s+1;
- d_c(v)>=a+s+1;
- q_c(u,v)>=s+1.

This is an equivalence with actual injective double-star embeddings, not an assumed spanning surrogate or a coloring-template-only theorem.

## 2. Kernel-checked formalization

[Lean source archive](DoubleStarCriterionCritic.lean.gz), tracked gzip Git blob `18f2eb56388afb38cb9b525e2eb2038304caf7f2`; decoded Git blob `e105ad189f521400ce4e473b1f1e83f6fc4dfdd4`; decoded SHA-256 `20500d553f8b3d97573493c26321c2c68e05537e14089ef873ff6ad9e52b2769`. Local Lean 4.36.0-rc2 accepted the standalone file with no warnings. In namespace DoubleStarCritic:
- hall_two: general two-set disjoint selection iff cardinality criterion, axioms propext, Quot.sound;
- literal_iff_criterion: arbitrary n,a,b exact criterion with bounded vertices and distinct centers and leaves;
- bad_clause_iff: arbitrary a,s exact four-disjunct obstruction above;
- spanning_counterexample: for every a>=6 a literal symmetric three-coloring on 2a+2 vertices without the required copy.
The latter three use only propext, Classical.choice, Quot.sound. No sorryAx or native computation oracle. Reproduce with gzip -dc DoubleStarCriterionCritic.lean.gz > /tmp/DoubleStarCriterionCritic.lean followed by lean /tmp/DoubleStarCriterionCritic.lean. Push-triggered independent replay: [commit 4fe70d1](https://github.com/FlareZ123/sniper/commit/4fe70d1efd5d3e5b421b6f51e05b8758ed20650f), [CI 49434442188](https://github.com/FlareZ123/sniper/actions/runs/49434442188). The finite RUP certificates are not formalized by these declarations.

## 3. Prior literature eliminates every no-high root

Stacho and Urland, [*The Nonexistence of a Decomposition of Complete Graph K_12 into Three Factors with Diameter Two*](https://combinatorialpress.com/jcmcc-articles/volume-021/the-nonexistence-of-a-decomposition-of-complete-graph-k_12-into-three-factors-with-diameter-two/), JCMCC 21 (1996), 147–159, explicitly exclude a decomposition of K12 into three diameter-two factors. This result is also credited in A142's review.

Suppose a bad balanced coloring on n=2a+2<=12 has no vertex of c-degree >=a+1 in any color. The obstruction with s=0 implies that for every distinct pair not joined in color c there is a common c-neighbor. Hence each of its three spanning color graphs has diameter at most two and is connected (n>=4). All three diameters are exactly two since the other colors each have edges. Blow up the n vertices to nonempty classes of total size 12, retain the cross-class colors, and assign arbitrary internal colors. A non-c cross-class pair still has a common c-neighbor in a different class. Two vertices in the same class share a c-neighbor in any class corresponding to a c-neighbor of the original vertex, which exists by connectivity. Thus the blowup still decomposes K12 into three diameter-two factors, impossible.

This single argument replaces the entire no-high enumeration, including the 43 complement formulas at a=5 and the no-high small roots. The original enumeration remains independent corroboration; it is unnecessary in a proof citing the published 1996 theorem. It does not dispose of a bad coloring with a high-degree vertex.

## 4. Only 31 high-root certificates are needed

For a>=2, if a high vertex exists, choose a vertex incident to the globally largest monochromatic degree d0>=a+1, relabel as 0, order colors so d0>=d1>=d2, and group its neighbors by color. With vertex 1 fixed, permute the other vertices of each group to sort the color sequence from vertex 1. This preserves a bad coloring and meets all root constraints. The triples sum to 2a+1. The original exact encoder [small_balanced144.py](../sims/small_balanced144.py) at blob `cd27e519a87d63a343869644cfb1ac03094f3806` enforces one-hot undirected pair colors, degree threshold H equivalent to degree >=a+1 (all size-(a+1) subsets of 2a+1 edges), witness W equivalent to the two incident c-edges, and the four-disjunct obstruction. The pairwise exclusion of two high colors at one vertex follows from 2(a+1)>2a+1. Every putative bad coloring extends to a satisfying assignment of its root formula.

The [original CI 49427490305](https://github.com/FlareZ123/sniper/actions/runs/49427490305) logs were checked independently for every high profile; all 31 distinct expected roots reported RUP_VERIFIED and VERIFIED RUP with checked empty-clause proofs:

| a | all high profiles | job IDs (run 49427490305) |
|---|---|---|
| 2 | (3,1,1), (3,2,0), (4,1,0), (5,0,0) | 152143582743 |
| 3 | (4,2,1), (4,3,0), (5,1,1), (5,2,0), (6,1,0), (7,0,0) | 152143583145, 152143583441 |
| 4 | (5,2,2), (5,3,1), (5,4,0), (6,2,1), (6,3,0), (7,1,1), (7,2,0), (8,1,0), (9,0,0) | 152143583330, 152143583144, 152143583249 |
| 5 | (6,3,2), (6,4,1), (6,5,0), (7,2,2), (7,3,1), (7,4,0), (8,2,1), (8,3,0), (9,1,1), (9,2,0), (10,1,0), (11,0,0) | 152143583117, 152143583156, 152143583317, 152143583351 |

The two failed shard jobs failed on no-high profiles, not on any of these 31. The C++ RUP checker at blob `7d5fa1c5520a4b761d7325c3fca3d8f713d583a6` (problems/weighted-prefix-cardinality/sims/agent26_h4/rup.cpp) accepts a new clause only after unit propagation on the retained CNF plus negated clause literals forces contradiction; ignoring deletion lines keeps soundness, and acceptance requires a verified empty clause. This audit inspected the encoder/checker and exact per-root logged results, not a fresh raw replay of all 31 proof streams. A142 independently replayed fifteen relevant formulas.

For a=1 any K4 three-coloring has a two-color path of length three: if some vertex has two same-color incident edges, extend that length-two path to the fourth vertex at either end; otherwise every vertex has one edge of each color, so the two opposite edges of one color joined by an edge give such a path. Thus n=4 is sufficient. Combining the 1996 theorem and the 31 high roots proves equality for 1<=a<=5, with the opposite bound immediate from vertex count.

## 5. Infinite negative half and novelty

On Z/13 color undirected edges by differences in S0={±1,±5}, S1={±2,±3}, S2={±4,±6}. For every color every nonzero difference outside its set is a sum of two elements of the set. Therefore every non-c pair shares a c-neighbor. The template's finite assertions and its arbitrary nonempty blowup to n=2a+2>=14 are kernel-checked by spanning_counterexample, using the literal criterion. For any possible center edge and omitted color, either the edge uses c or the codegree is positive, precluding a spanning balanced double star. This gives strict inequality for all a>=6.

Diameter-two decompositions of order 13 were known long before this problem; see also [Bosák, Erdős and Rosa (1971), Mat. Časopis 21, 14–28](https://www.renyi.hu/~p_erdos/1971-04.pdf). Credit the known construction and the 1996 exclusion as prior mathematics, rather than counting them as novel solutions. The high-degree cases are not addressed by that decomposition theorem. Scoped searches for the source identifier, title and full balanced classification found no prior complete double-star resolution; this is not an exhaustive priority guarantee.

**Disposition:** P9.1 stays internally verified (A41+A142). The hybrid proof uses only 31 RUP-certified high profiles plus the published diameter-two theorem and the explicit construction, in place of the previously sufficient 80 or originally reported 171 formulas. Keep all original evidence for independent corroboration. No new solution count; P9.2 remains open.
