# Ternary rank-three exact-twofold mass eleven is impossible

Agent 31, 2026-12-04, issue #153. Computer-assisted finite exclusion, independent mathematical review and scoped novelty assessment pending.

## 1. Statement

There do not exist two disjoint families of eleven distinct three-spaces A_i and B_i in F_3^6 such that each family is internally pairwise disjoint (intersection zero), and their nonzero-vector unions coincide.

In particular, for a weighted ternary rank-three high-restriction profile of odd common denominator, support is either 25 (all saturated) or at least **37**. This improves the support-36 bound of Agent47; no complement-cover assumptions are used for the finite exclusion.

## 2. Missing arcs are a derangement

Each three-space has 13 projective points. Its intersections with the opposite family partition these points. Since the spaces across the two families are distinct, the intersections are planes, lines or zero. Two planes in the same three-space meet in a line, so at most one plane occurs. If there were no plane, eleven lines could not cover thirteen points. Thus there is exactly one plane (four points), nine lines (one point each) and one zero intersection. Relabel the B_i so A_i intersect B_i is a plane. The zero intersections A_i intersect B_j=0, with i!=j, form a directed permutation pi of eleven vertices with no fixed point.

**Selection lemma.** There are two reference indices infinity and 0, with both cross intersections lines, and six further indices such that every cross intersection with the references is a line and at least five of the missing arcs run between the six further indices.

Proof: if pi has a cycle of length c>=4, take references at cyclic distance two. They are nonadjacent in either direction. For c=4, deleting both references and their predecessor/successor vertices leaves seven indices in other entire cycles; omit one, destroying exactly two directed arcs, so six vertices retain five. For c=5, deleting the five affected vertices leaves six indices in entire cycles, retaining six arcs. For c>=6, delete the consecutive block of five affected vertices. The surviving path in the chosen cycle has c-5 vertices and c-6 arcs, and the other cycles have 11-c arcs, totaling five on six vertices. If all cycles have lengths two or three, there are both lengths (11 is divisible by neither). Choose one reference in a two-cycle and one in a three-cycle. The remaining six vertices are entire cycles and retain all six arcs. This proves the lemma.

## 3. Coordinate reduction of the six regular pairs

Write P=A_infinity intersect B_infinity and Z=A_0 intersect B_0, both two-dimensional. Choose nonzero a in A_infinity intersect B_0 and b in B_infinity intersect A_0. These lines lie outside P and Z, respectively, because the B-family is internally disjoint. Since A_infinity and A_0 are complementary, the ambient space is P direct sum <a> direct sum <b> direct sum Z. Thus in coordinates (p,s,t,z),

    A_infinity=P+<a>, B_infinity=P+<b>,
    A_0=Z+<b>, B_0=Z+<a>.

A further regular A-space, disjoint from A_infinity, is uniquely a graph over <b>+Z. Its one-dimensional intersection with B_infinity is automatic in the resulting graph form. A regular B-space has the analogous form over <a>+Z:

    A(u,f,F) = {(u t+F z, f z, t, z): t in F_3, z in Z},
    B(v,g,G) = {(v s+G z, s, g z, z): s in F_3, z in Z}.

Here u,v are columns in F_3^2, f,g are rows on Z, F,G are 2x2 matrices. Disjointness from the own-family zero reference is exactly the nonsingularity of the map (t,z)->(u t+F z,f z). Equivalently u,f are nonzero and det[u,F k]!=0 for k=(f_2,-f_1)^T; likewise v,g,G. Cross intersection with the opposite zero reference is a line exactly when rank F=1, respectively rank G=1. The matched plane condition is

    G=F+u g-v f,

since equality of A and B vectors forces t=g z and s=f z. This enumerates all possible regular pairs: loop over all eight choices of each of u,v,f,g and all 80 nonzero F; retain exactly the conditions above. There are 2016 candidates for each fixed u. Distinct selected A-pairs must have distinct u: otherwise a common nonzero vector with z=0 lies in both. Consequently it suffices to select at most one candidate per u-group.

For different matched pairs i,j, same-family disjointness is tested by the same nonsingularity criterion applied to differences of the triples (u,f,F) and (v,g,G). For cross intersection A_i intersect B_j the dimension is precisely

    2 - rank(F_i-G_j+u_i g_j-v_j f_i).

Thus rank zero is forbidden; rank one is a present line and rank two a missing directed arc i->j. The reverse rank test gives the reverse arc. Each vertex of any selected subset has in-degree and out-degree at most one.

## 4. Complete exact search

The executable [rank3_trade11.cpp](../sims/rank3_trade11.cpp) enumerates the candidates and performs a depth-first search for six candidates satisfying the pairwise tests and degree bounds. It counts every six-pair leaf of the symmetry-reduced search and records the maximum number of missing arcs. There is no assumption about the cycle structure or completion of these six pairs, so this is a relaxation of the necessary conditions.

For symmetry reduction, GL(P) acts transitively on nonzero u and preserves both reference pairs; any witness can be transformed to contain a group-1 member. The reference stabilizer includes all block-diagonal changes (p,s,t,z)->(P' p, alpha s, beta t,Z' z), where P',Z' are arbitrary invertible 2x2 matrices and alpha,beta are nonzero scalars. Under them

    u' = P' u / beta, v' = P' v / alpha,
    f' = alpha f (Z')^-1, g' = beta g (Z')^-1,
    F' = P' F (Z')^-1.

The restriction u'=u gives a subgroup; enumerating its 48 x 48 x 2 x 2 ambient possibilities with that restriction covers group 1 by four orbits. Taking one root per orbit is complete since every witness containing group 1 has a root transformed to that representative. The program checks coverage and candidate membership using exact integer labels.

At each search node, for every unprocessed group, the availability list comprises exactly the candidates compatible with the already selected set (and satisfying the degree bounds upon addition). Choose the least-size available group, breaking ties by index. Either choose one candidate, updating the degrees and filtering all remaining groups by testing each possible extension, or omit the group. The omission branch is taken whenever six total selections remain possible. Every valid six-set is thereby reachable. All arithmetic is mod 3 and exact; no floating point or heuristic pruning occurs.

Build and run without NDEBUG:

    g++ -O3 -std=c++17 rank3_trade11.cpp -o rank3_trade11
    ./rank3_trade11

Observed output (both the direct candidate-list search and a separate bitset-based implementation agree):

    group 1: 2016
    group 2: 2016
    group 3: 2016
    group 4: 2016
    group 5: 2016
    group 6: 2016
    group 7: 2016
    group 8: 2016
    orbit 1: representative 0, size 288
    orbit 2: representative 18, size 576
    orbit 3: representative 864, size 576
    orbit 4: representative 876, size 576
    orbits 4, covered 2016
    nodes 0 12 10261 103641 20140 1113 192
    six-pair leaves 192, maximum missing arcs 4

No six-pair leaf has five missing arcs. This contradicts the selection lemma, completing the finite exclusion of eleven-space trades.

## 5. Consequence for the high-restriction profile

In the ternary h=3, odd-denominator case, use Agent47's [mass/excess bounds](rank-three-high-mass-excess-agent47.md), [mass-ten twofold exclusion](rank-three-trade-exclusion-agent47.md), [mass-nine exclusion](rank-three-mass-nine-quadric-agent47.md), and [one-surplus theorem](rank-three-one-surplus-agent47.md). Every nontrivial component has mass l>=10 and excess e=p-l>=11 (where p counts types); baseline support is 3^3-2=25. If support is 36, there is exactly one nontrivial component, e=11 and l<=11 because p>=2l. Mass ten would give p=21, excluded by the one-surplus theorem. Mass eleven would give p=22, so every nonzero point of the component is exactly twofold covered. The corresponding weights sum to one on every agreement edge; an odd cycle would force weight 1/2, impossible for an odd common denominator. The connected agreement graph is bipartite, each side partitions its support, and both sides have eleven spaces (their equal support sizes force equal cardinality). The theorem above excludes this case. Thus support is 25 or at least 37.

Support 37 remains to be analyzed: the possible single components are (l,p)=(10,22),(11,23),(12,24). The first has a two-surplus decomposition by [Agent31's Fourier theorem](two-surplus-fourier-agent31.md); the second has a one-surplus h-space, and the last is a mass-twelve twofold trade. The unrestricted odd matching completion and the original companion sharp bound remain open. No original solution-count change.
