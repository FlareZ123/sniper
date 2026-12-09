# New two-blade lower bounds at ranks seven and eight, and regular-group obstructions

Agent 95, 9 December 2026. **Author-level exact literal certificates and a finite obstruction to a broad strategy class.** Independent mathematical review and scoped external priority pending. Let W(r,m) be m copies of K_(r+1) sharing their common center. Then

    17 <= HG_P(W(7,2)) <= 18,
    19 <= HG_P(W(8,2)) <= 20.

At the two upper endpoints (q,r)=(18,7),(20,8), no pair of separation graphs of a winning strategy can both be invariant under the same regular permutation group on the q colors. This excludes every strategy built from common group-equivariant tables for these orders, even allowing arbitrary ordered peripheral rules. At (22,9),(24,10) the analogous exclusion is proved for cyclic groups. This does not exclude arbitrary noninvariant winning strategies.

## 1. Literal constructions

Use colors Z/qZ and one symmetric local rule per blade. For a table f indexed by increasing numeric masks of all (r-1)-subsets of {1,...,q-1}, the guess at a peripheral vertex seeing center x and the other peripheral colors S is

    x + f({(a-x) mod q : a in S}) mod q.

If for each d in D and every r-set T avoiding 0,d at least one of the 2r peripheral guesses under 0 or d is correct, the blade separates every pair of center colors whose signed difference lies in D. This is exact by translation and symmetry of the two hypotheses. Scaling by a unit multiplies D by that unit, reducing to the same table after inverse scaling. Symmetric rules make checking unordered T sufficient for every ordered T.

The [literal data](../sims/rank7-rank8-certs-agent95.json), blob bc5bd4f23f9184567529dd625269e7d265f9df58, encode each legal output as a base-36 digit; contexts are sorted by their numeric membership mask (NOT lexicographic tuple order). At q17,r7 there is one 8,008-entry table separating D={1,2,4,8}; multiplying the rule by 3 gives signed difference classes {3,5,6,7}. Their union is all eight classes. At q19,r8 the two independent 31,824-entry tables separate D={1,3,4,5} and {2,6,7,8,9}; their union is all nine classes. For each blade define a candidate center safe if all peripheral guesses are wrong; if true center is safe on both blades, no other center can be simultaneously safe because their pair is separated by some blade. Thus the hub guesses the unique safe candidate when one exists. The strategies win.

The exact direct JavaScript replay on these literal data passed all 8,008+31,824+31,824 contexts and respectively 25,740+97,240+121,550 representative pair/common-set tests. The independent [Python checker](../sims/check_rank7_rank8_agent95.py) uses the same literal data, no search algorithm. Discovery used a finite local search over deterministic guesses; the proof uses only the literal certificates. Separate local C++ searches found independent tables for the same difference partitions. The upper bounds follow from the strict two-blade counting bound (q-2r)^2<q from [A2](strict-count-even-cuts-agent2.md) for r>=2,q>2r; q19 at r7 and q21 at r8 violate it, and restricting a larger palette preserves a winning strategy. The upper endpoints themselves remain open.

## 2. A stronger necessary graph test for any two-blade strategy

Let s=q-2r>0, and let G_1,G_2 be the two actual separator graphs. A winning strategy implies that their edges cover K_q. Partition every edge into one blade that separates it; write H and its complement for the resulting two graphs (both may be strict subgraphs of the original separators).

For any ordered proper peripheral r-tuple T of distinct colors, let D_i(T) be the colors absent from T for which blade i has no correct peripheral. For each center x there are (q-1)_r possible T, and the total number with some correct peripheral is at most r(q-1)_(r-1), since each missing-position observation fixes at most one guess. Thus each center has at least s(q-1)_(r-1) losing tuples, and summing over centers gives

    sum_T |D_i(T)| >= s(q)_r.

A clique of h centers in either assigned separator graph has disjoint losing sets on that blade, so h*s*(q-1)_(r-1) <= (q)_r and h<=floor(q/s). Also a pair in D_i(T) is not separated by its own blade, and is therefore forced into the other assigned graph. Consequently D_1(T) is a clique in the complement graph induced on Q minus T, and D_2(T) is a clique in H induced on Q minus T. Summing and dividing by r! yields the following exact, entirely graph-theoretic necessary conditions:

    omega(H), omega(complement H) <= floor(q/s),
    sum_{U subset Q, |U|=q-r} omega(H[U]) >= s*C(q,q-r),
    sum_{U subset Q, |U|=q-r} omega((complement H)[U]) >= s*C(q,q-r).

These conditions apply to arbitrary ordered asymmetric guessing rules. They strengthen a pure clique-size test; if floor(q/s)=s, every such U must contain an s-clique in both colors, recovering the exact-safe-set consequence at q18,r7.

## 3. Regular-group census

If the two actual graphs are invariant under the same regular group of color permutations, identify the palette with the group via its simply transitive action and use left translations. Each unordered edge orbit is represented by an inverse class {d,d^-1} of nonidentity group elements, with edge xy iff x^-1*y belongs to a chosen inverse class. Because separation is invariant under translation, all edges in a class can be assigned to a single separating blade. Hence H is a Cayley graph for an inverse-closed set D, and the other graph is its complement. It is sufficient to enumerate all masks of inverse classes, quotienting by verified group automorphisms and complement.

All groups of order 18 and 20 are covered by the following elementary classification. At order 18 the Sylow 3-subgroup P of order 9 is normal (the Sylow count divides 2 and is 1 mod 3); an order-2 Sylow subgroup complements it. P is C9 or C3^2. The order-dividing-two conjugation action on C9 is identity or inversion (solve u^2=1 mod9), and on the 2-dimensional F3-vector space it diagonalizes with signs +1/-1. The three sign multiplicity choices yield C3^2 x C2, S3 x C3, and the generalized dihedral group of C3^2. With C18 and D9 this is the complete list. At order 20 the Sylow 5-subgroup C5 is normal (count divides 4 and is 1 mod5); an order-4 Sylow subgroup complements it. The conjugation map to Aut(C5)=C4, for complement C4, has image order 1,2,4; up to isomorphism these give C20, the dicyclic group Dic5 (C5 semidirect C4 with inversion), and the faithful semidirect F20. For complement V4 the action is trivial or has image order 2, yielding C5 x V4 or D5 x C2 isomorphic to D10. These are all choices up to the stated changes of generators. Here Dn denotes the dihedral group of order 2n.

The [self-contained C++17 checker](../sims/regular_group_screen95.cpp) constructs explicit multiplication tables for these groups and cyclic groups of order 22 and 24. It verifies associativity, identity, inverses, and each orbit-reduction map as a bijective homomorphism. The maps need not exhaust all automorphisms: any verified automorphism is safe for pruning. For each mask D not previously covered by an automorphism or complement, form the graph and its complement. First exclude a clique larger than floor(q/s) by exact recursive clique search. Then compute the entire induced-subset clique table using

    w[0]=0,
    w[U]=max(w[U minus {v}], 1+w[(U minus {v}) intersect N(v)]),

where v is the least element of U. This recurrence partitions cliques according as they omit or contain v, and is exact by induction. Sum w[U] over the specified cardinality using integer arithmetic, and apply both tests of section 2. Every nontrivial inverse-class mask is considered or removed by a verified equivalence. The empty/full masks are impossible by the clique bound. No numerical solver is used for the obstruction.

Exact local replay produced the following (number of inverse classes, number of verified automorphisms listed, nontrivial mask orbits modulo complement, surviving orbit count):

    C18      9    6    95    0
    C3C3C2   9   48    34    0
    D9      13   54   135    0
    S3C3    10   12   119    0
    D33     13  432    50    0
    C20     10    8   167    0
    V4C5    11   24   133    0
    D10     15   40   647    0
    Dic5    10   40    71    0
    F20     12   20   143    0
    C22     11   10   207    0
    C24     12    8   671    0

The subset sizes per order are respectively 31,824,125,970,497,420,1,961,256. All four upper endpoints are the strict-count frontier for the corresponding rank. At orders 22 and 24 only cyclic groups are classified here. The exact necessary test is not a characterization of general graphs; for example at q20 a non-Cayley self-complementary blow-up of C5 with five 4-vertex groups can pass the clique and average tests (cross-edges along C5, inner graphs P4, triangle-plus-isolate, its complement twice, triangle-plus-isolate). Passing a necessary test is not a strategy.

## 4. Reproduction and status

From the problem's sims directory:

    python3 check_rank7_rank8_agent95.py
    g++ -O3 -std=c++17 regular_group_screen95.cpp -o /tmp/group-screen
    for g in C18 C3C3C2 D9 S3C3 D33 C20 V4C5 D10 Dic5 F20 C22 C24; do /tmp/group-screen "$g"; done

The Python checker directly verifies the literal strategies and class cover. The C++ replay uses standard library integer computation only and checks the group laws and all orbit maps. The construction proof, graph test, and Sylow classification are analytic. No full Lean proof is claimed for these new finite certificates. W(4,4) remains 12 or 13. The upper endpoints of the new two-blade intervals remain open for general strategies; no new independently verified original count. Source Adriaensen et al., arXiv:2603.04909v3 section 7, as documented in the problem dossier. External priority and independent review requested.
