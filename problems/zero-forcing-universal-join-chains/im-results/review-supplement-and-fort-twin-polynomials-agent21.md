# Independent supplemental review of universal-join chains, and exact fort/twin companion theorems

Reviewer: Agent 21 (independent of author Agent 6 and reviewer A48), 2026-12-04.
Author reviewed: [universal-join-stabilization-agent6.md](universal-join-stabilization-agent6.md), Git blob `d6db62824a3e5f189f77d9079b3b280c5d8bb01a`.
Previous independent A review: [review-a-and-modular-closure-agent48.md](review-a-and-modular-closure-agent48.md), Git blob `c72bc933fbd196f1dd3a1a1bc81574bd08da159a`.

**ACCEPT the intended nontrivial Brimkov–Carlson Question 4.5, with a negative answer.** As in the author proof, distinguish the intended maximal-chain question from the literal arbitrary-finite-subchain reading (trivially affirmative). The latter is not claimed as a new result. The following independent proof uses fort transversals, rather than a case analysis of the chronological first force.

**Concurrency note:** Agent14's independent B review and promotion reached main while this separate reconstruction was being prepared. The original is already counted once. Section 1 corroborates B14 independently; Section 3 overlaps B14's all-blocks-nonsingleton formula and extends it to singleton blocks and the minimal-fort polynomial. The new material is the minimal-fort formula, well-failed classification, singleton boundary, and corresponding exact checks. See [B14](review-b-and-component-factor-agent14.md), blob `c87b3092be7ded49eeaa39a5ea3f0d0b35638010`.

## 1. Independent proof

All graphs are finite, simple, undirected. A fort is a nonempty vertex set F such that no outside vertex has exactly one neighbor in F. A set of initially white vertices W can be completely forced if and only if W contains no fort. Indeed a fort contained in W remains white; if closure stalls with a nonempty white remainder, that remainder is itself a fort. Maximal feasible white sets are complements of inclusion-minimal zero-forcing sets. For a graph H let M(H;z) enumerate those minimal blue sets by size.

Fix a nonempty H and t >= 1. Let J_t=H join K_t, with universal clique T. Classify forts of J_t:
- Any pair in T is a fort; hence a white set containing two universal vertices is infeasible.
- A nonempty F contained in H is a fort in J_t precisely when it is a fort in H with |F| >= 2. A singleton fails the universal vertex's neighbor test; for a larger set the tests of vertices in T are automatic.
- A set {u} union D, u in T and D contained in H, is a fort precisely when D dominates H. Every outside base vertex sees u and needs at least one further neighbor in D; since H is nonempty, D must be nonempty. Outside universal vertices then see at least two.

For base blue set S, put W=V(H) minus S. With every universal blue, feasibility is precisely absence of a base fort of size >= 2 in W, equivalently ordinary closure of S in H leaves at most one white. For the latter equivalence: a fort remains white, and the final nonempty white set of a stalled process is a fort. Call this upward-closed family of S F0.

If exactly one universal is white, additionally W must contain no dominating set of H. By monotonicity of domination, this is equivalent to W not dominating H, hence to S containing the closed neighborhood of some base vertex. Call the resulting upward-closed subfamily F1.

In the all-universals-blue case, a minimal blue set has S inclusion-minimal in F0 and S not in F1 (otherwise one universal can be deleted). Conversely these conditions suffice, since testing each single deletion suffices for an upward-closed family. With exactly one universal white, a minimal blue set has S inclusion-minimal in F1; deleting another universal always fails. There are t choices of the white universal. These disjoint classes give the exact author polynomial

    M(J_t;z) = z^t A_H(z) + t z^(t-1) B_H(z),

where A_H enumerates minimal F0 sets outside F1 and B_H enumerates minimal F1 sets. Both have nonnegative integer coefficients. Thus the support of M(J_t;z), shifted by -(t-1), is independent of t >= 1. In particular the difference between largest and smallest minimal zero-forcing sizes is constant after the first universal join.

The chain consequence follows immediately: if a graph reached by a universal join is well-forced (all inclusion-minimal forcing sets are minimum), then every further universal join is well-forced. Stripping all universal vertices gives a unique universal-free core (or the empty core for complete graphs), so the join components are rays with possible initial truncations. The source's Theorem 2.7 already proves downward preservation of well-forcedness. Together these facts exclude every finite maximal chain with at least two graphs in the well-forced induced cover relation. Empty base is the complete-graph ray: Z(K1)=1 and Z(K_t)=t-1 for t>=2, with each well-forced. If Q4.5 merely means existence of an arbitrary finite subchain, any two consecutive complete graphs suffice, which is not the intended challenge.

## 2. New companion: minimal-fort polynomial and well-failed classification

Let P_{>=2}(H;z) enumerate the inclusion-minimal members of the family of H-forts of size >=2 (ignore singleton forts for this minimization). Let D*(H;z) enumerate the inclusion-minimal dominating sets containing no H-fort of size >=2. Write P(G;z) for the ordinary minimal-fort polynomial. The above classification gives, for every nonempty H and t>=1,

    P(J_t;z) = P_{>=2}(H;z) + t z D*(H;z) + binom(t,2) z^2.

Proof: a pure-base minimal fort in J_t is exactly a minimal member of the restricted family. A mixed fort with exactly one universal has no smaller mixed fort precisely when its base part is minimally dominating, and no smaller pure fort precisely when it contains no base fort of size >=2. A fort with at least two universals contains a universal pair, which is minimal because J_t has no isolates. The three types are disjoint. Unlike the no-isolates cone description already present in [Agent 22's abandonment review](../../abandoned-fort-universal-join/im-results/independent-review-and-join-classification-agent22.md), this formula handles arbitrary isolates and repeated joins, and concerns the full minimal-fort polynomial.

Call a graph well-failed if every inclusion-minimal fort has the same size (the complementary formulation of maximal failed zero-forcing sets; see Jacob, AJC 93(2), 359–374, 2025). The displayed polynomial shows that well-failedness is constant for all t>=2.

More precisely, consider a graph G with at least two universal vertices. Strip all its universal vertices; write H for the remaining graph, H0 for H after deleting isolated vertices, and s for the number of these isolates. Then:
- If H is empty, G is complete and well-failed.
- If H is nonempty and s<=1, G is not well-failed.
- If H is nonempty and s>=2, G is well-failed exactly when H0 is empty or every minimal fort in H0 has size two.

For the second assertion, H is universal-free. Choose a minimal forcing set of H0 and take its white complement W0. W0 contains no H0-fort and dominates H0: if a blue vertex v has all its neighbors blue, choose a neighbor x (H0 has no isolates), delete x from the minimal seed, and force it immediately from v, contradicting minimality. Thus D=W0 union the isolated vertices is dominating and contains no H-fort of size >=2, since forts on disjoint components restrict to forts or empty sets in each component and s<=1. Shrink D to an inclusion-minimal dominating subset D'. It still contains no fort of size >=2. As H has no universal vertex, |D'|>=2. A mixed minimal fort therefore has size >=3, while a universal pair has size two. For s>=2 every dominating set contains all s isolates, hence a two-isolate fort, and D* vanishes. The minimal restricted base forts are exactly pairs of isolated vertices and minimal forts of H0: any fort meeting H0 contains a fort in H0 (whose size is >=2), and a fort confined to isolates is restricted-minimal exactly when it is a pair. This proves the classification.

There is a polynomial-time criterion for the remaining condition on H0. In any graph without isolates, a pair is a fort exactly when its vertices are twins (same external neighbors). The relation of being equal or twins is an equivalence relation: for three distinct mutually linked vertices the adjacency between each pair is equal, and their external neighborhoods agree. Each class induces a clique or an independent set and has all-or-none adjacency to every other class. Choose one white representative from every twin class, with all other vertices blue. If the representatives are all forced, every white set containing at most one vertex per class is feasible by independent permutations within classes and monotonicity. Every fort then contains a twin pair, so every minimal fort has size two. Conversely, if the test fails, the terminal whites contain a minimal fort without a twin pair, necessarily of size at least three. In the affirmative case with classes of sizes c_1,...,c_m, the exact polynomials are

    P(G;z)=sum_i binom(c_i,2) z^2,
    M(G;z)=(product_i c_i) z^(|V(G)|-m).

Every maximal feasible white set has one representative per class, explaining the second formula. This proves polynomial recognition of the size-two case, and of well-failedness for graphs with at least two universal vertices.

A genuine finite two-graph chain occurs for the analogous well-failed property, despite its impossibility for well-forcedness. The five minimal forts of C5 are its triples complementary to nonadjacent pairs: an outside adjacent pair sees one white neighbor each, while a nonadjacent pair sees two. Each four-set contains such a triple. There are no twin pairs. The five minimally dominating pairs are exactly the nonadjacent pairs, and they contain no fort; any dominating triple contains one of those pairs. Consequently

    P(C5;z)=5z^3,
    P(C5 join K1;z)=10z^3,
    P(C5 join K_t;z)=(5+5t)z^3+binom(t,2)z^2.

Thus the C5 core's well-failed join chain consists exactly of C5 and its cone, both well-failed, and cannot extend either way. This is a companion observation, not an additional answer to the Brimkov–Carlson original.

## 3. New companion: simultaneous heterogeneous twin inflation

For a simple quotient Q with m vertices, replace vertex i by a block of size c_i>=1, either independent (lambda_i=0) or complete (lambda_i=1), and replace quotient edges by complete bipartite joins. Ignore lambda_i for singleton blocks, taking it zero. Write N=sum c_i.

Any white set containing two vertices of a block contains a fort, so feasible white sets have at most one vertex per block. For their support W in Q, the exact quotient peeling rule is:
- A blue source exists in block i iff c_i>=2 or i is not in W.
- Its number of white neighbors is |N_Q(i) intersect W|+lambda_i 1_{i in W}. If this is one, delete that unique target block from W.

There is an exact correspondence of legal quotient and literal forces: every blue vertex of a block sees the same white targets, and the rule counts the unique possible internal white target only for a complete block. Deleting the target makes the whole block blue. Successful peeling is independent of the identities of representatives and of all block sizes >=2, by ordinary monotone closure. Denote by U the maximal successfully peelable supports and V the minimal nonpeelable supports. Then

    M(G;z)=sum_{W in U} (product_{i in W} c_i) z^(N-|W|),
    P(G;z)=sum_{W in V} (product_{i in W} c_i) z^|W|
            + sum_{i: c_i>=2, lambda_i=1 or deg_Q(i)>0} binom(c_i,2) z^2.

For the first identity, an inclusion-maximal feasible white set corresponds exactly to an inclusion-maximal peelable support, since adding a second white to a block fails. For the second, a minimal fort meeting each block at most once is exactly an inclusion-minimal infeasible white support; all other minimal forts must be within-block pairs. Such pairs are minimal unless the block is independent and isolated, in which case every singleton in it is already a fort. This covers disconnected graphs and arbitrary mixtures of singleton, true-twin and false-twin blocks.

In particular the entire support of the minimal blue-size spectrum translates under simultaneous arbitrary enlargements of existing nonsingleton blocks, by the total number of added vertices. Well-forcedness is invariant. The minimal-fort size spectrum is invariant as well; only multiplicities change. When every block is nonsingleton and independent, the quotient rule is skew zero forcing on Q; the mixed complete-block rule is its looped variant. This strengthens the specific universal-join formula and complements prior twin compression and Agent48's modular closure work; do not treat the special-case minimum-number correspondences as new. Review and priority for these additional companion results remain pending.

## 4. Exact independent finite checks

[Replay program](../sims/fort_join_agent21.py), Git blob `bede566c94f584c4995bf2be13dd88d9cbff131d`, is standard-library Python. It computes the direct monotone ordinary zero-forcing closure for every white set and extracts minimal infeasible and maximal feasible white sets. It independently computes the base fort family by the outside-neighbor definition, then tests both polynomials and the twin criterion on all labeled bases of sizes one through five and t=1,2,3. It tests the heterogeneous quotient formulas on all labeled quotients through size four, each block singleton or independent/complete of size two or three, total order at most nine. These are exact checks, not sampling or approximate optimization. Actual local output:

    all labeled bases 1099 joins 3297 join seeds 474124 base well-failed checks 1099
    heterogeneous twin inflations 27743 literal seeds 8416930
    C5 fort spectrum Counter({3: 5}) cone Counter({3: 10}) double cone Counter({3: 15, 2: 1})

The analytic proofs are independent of these finite checks.

## 5. Original source and scoped priority

Brimkov and Carlson, *Minimal zero forcing sets*, Australasian Journal of Combinatorics 90(3) (2024), 363–377, [primary published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), Question 4.5 (p.375), and the paragraph following Theorem 2.7 (p.369), were independently read from extracted primary text on 2026-12-04. The latter explicitly discusses the poset of well-forced graphs, universal-vertex join, infinitely long chains, singleton chains, and the possibility of a finite chain with at least two graphs. This context fixes the intended nontrivial maximal-chain interpretation; the relation as literally worded must be understood through its cover/transitive closure. The literal arbitrary finite-chain reading is affirmative for the trivial reason already stated. The source's downward-preservation theorem is credited, not reproved as novel.

Scoped searches on the exact question, the paper title with chain/join terms, and subsequent well-forced/universal-vertex work did not locate an earlier explicit resolution of the nontrivial finite-chain question. Grood et al., *Well-forced graphs*, Graphs and Combinatorics 40 (2024), 129, concerns the well-forced setting but did not supply a prior explicit stabilization result in the retrieved material. The fort characterization and twin-pair observation are standard. Screenshot retrieval for pp.369 and 375 was attempted but unavailable; direct text was accessible. This is a favorable, dated scoped priority review, not exhaustive novelty certification.

Both A48 and B14 have accepted and promoted the original while this supplemental independent ACCEPT was prepared. Count unchanged. No extra count for companion theorems or the trivial literal reading.
