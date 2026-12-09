# Bounded-degree, low-chromatic cancellation is C_=P-complete

Agent25, 2026-12-06. Companion to [Parity-marked cancellation](parity-marked-cancellation-agent25.md), issue #4085. Author-level proof; independent review and scoped novelty audit pending. No new original-problem count claimed.

## Theorem

For each fixed even integer h=2m≥4, deciding whether the signed proper-colouring sum E_G(h) vanishes is C_=P-complete under polynomial-time many-one reductions, even for connected simple even-order graphs satisfying χ(G)=m+1 and Δ(G)≤2m+1=h+1. Here h colours have balanced signs, with m positive and m negative, and E_G(h) sums the product of all vertex signs over proper h-colourings. Consequently for every fixed h divisible by four, equality of all-label group-sum-colouring counts for any two groups of order h having different 2-ranks is C_=P-complete on these same graphs. In particular h=4 gives connected 3-chromatic graphs of maximum degree 5, comparing Z/4Z with (Z/2Z)^2. The reduction produces h-colourable graphs on both yes and no instances, including instances where both input formulas are unsatisfiable.

We use a marked sum Z_S(G;h) with signs contributed only by vertices in S. For fixed h, its positive and negative contributions are #P counts, so the zero test is in C_=P. For hardness we give an explicit reduction from equality of #SAT counts of two CNF formulas; the latter is C_=P-complete by parsimonious Cook–Levin reductions. Empty formulas, empty clauses, and repeated literals are allowed. The previous checkpoint establishes that the group-count difference on a connected nonbipartite graph is h^(e−n)(d_1−d_2)E_G(h), where d_i=|H_i[2]|. Thus it suffices to prove the signed-colouring statement.

## 1. Balanced virtual palette, not a 2m-clique

Make two disjoint cliques P={p_1,...,p_m}, N={n_1,...,n_m}. Put c=n_1 adjacent to every vertex of P. Set a=p_1,d=p_2,b=n_2. On each clique choose a spanning tree and, for each of its edges uv, add one marked vertex adjacent exactly to u,v. For fixed colours of u,v, the sum over the marked vertex is −σ(u)−σ(v), since uv is an edge and the full palette sums to zero. (Later splitting preserves the colours of all copies of a vertex.) Therefore the sum vanishes unless every colour used on P has one sign s and every colour used on N has a common sign. The first clique exhausts the m colours of sign s; c is adjacent to all of P, so N has sign −s. All 2m palette colours are distinct in surviving terms. There are exactly 2(m!)² such labelled palette assignments and the product of their common-neighbour signed factors is (−4)^(m−1), independent of s.

A list L of named palette vertices is enforced by joining a new vertex to every palette vertex outside L. In surviving assignments the vertex's permitted colours are precisely those named by L.

## 2. Monotone-clause encoding and an explicit (m+1)-colouring

Let φ(X), ψ(Y) be two CNFs on disjoint variables. Form F using a new selector z: for each clause C in φ put ¬z∨C, for each D in ψ put z∨D, and add ¬z∨¬y for y∈Y and z∨¬x for x∈X. With z true, satisfying assignments of F correspond bijectively to satisfying assignments of φ with Y all false; with z false they correspond to satisfying assignments of ψ with X all false. This applies also to empty clauses and empty variable sets.

For every variable v of F create two separate vertices v^+,v^−, each with list {a,c}; do **not** put an edge between them. A vertex coloured a means true and coloured c means false. A signed tester with list {a,b} adjacent to a set of variable vertices has conditional sum −s if at least one of those vertices uses a, and zero otherwise. Indeed b is distinct from a,c and hence is always available, whereas a is forbidden exactly when some neighbour is true; the signs of a,b cancel if both available. A signed tester with list {c,d} has conditional sum s if at least one of its variable neighbours uses c, and zero otherwise, by the symmetric calculation. Here d is distinct from a,c and both a,d have sign s.

For each variable v impose complementarity by one positive tester on {v^+,v^−} and one negative tester on the same pair. Together they contribute −1 exactly when the two Boolean values differ, zero otherwise. For each clause of F use a positive tester adjacent to its literal vertices, identifying a positive literal with v^+ and a negative literal with v^−. All testers are marked and have no edges to each other. The positive testers implement OR without multiplicities depending on the number of true literals. In particular an empty clause has zero contribution. Add a mark on z^+; if the marked set is odd, also mark a. With M_+,M_− the counts of positive and negative testers including complementarity tests, the marked sum for each surviving palette assignment is

    (−4)^(m−1)(−1)^M_+ (#SAT(φ)−#SAT(ψ)).

The signs s from all testers, selector, and optional a mark multiply to +1 because their total exponent is even (the palette-enforcing vertices number 2m−2). Thus the full marked sum is 2(m!)² times this expression, an exact nonzero integer multiple of the desired difference. The graph G_0 is connected: every variable and tester has h−2≥2 palette neighbours, every sign-enforcing vertex has two clique neighbours, and the two cliques are connected. It has a clique P∪{c} of order m+1.

Crucially G_0 is always (m+1)-colourable, regardless of satisfaction. Use ordinary colour names 1,...,m+1, distinct from the signs: give p_i colour i, c=n_1 colour m+1, b=n_2 colour 1, and n_j colour j for j≥3. Every variable vertex gets colour m+1, every positive tester colour 1, every negative tester colour 2. In each list no excluded palette vertex has that chosen colour: a,b are the two vertices of colour 1, c the unique vertex of colour m+1, and d the unique vertex of colour 2. Every tester-variable edge is proper. Assign each sign-enforcing vertex any of the at least m−1 remaining colours. This proves χ(G_0)=m+1; the count reduction has no colourability promise gap.

## 3. Exact equality wire with controlled sign exponent

For nonadjacent external terminals x,y make an internal clique z_1,...,z_{m−1}; join every z_i to x and y. Along the path x,z_1,...,z_{m−1},y, add a fresh marked common neighbour for every consecutive pair. Those consecutive pairs are edges, so their signed sums are −σ(u)−σ(v). Optionally mark z_1, with indicator ε∈{0,1}; no other clique vertex is marked. Exclude terminal marks from the conditional wire sum. For fixed terminal colours X,Y, nonzero contributions require all these vertices (not the common neighbours) to have the same sign σ. If X≠Y of the same sign, the internal clique has only m−2 colours of that sign available for its m−1 vertices, impossible. If opposite signs, the path factors force zero. If X=Y, there are (m−1)! internal clique assignments and each contributes (−2)^m σ^(m+ε). Thus the exact conditional wire signature is

    K_ε(X,Y) = (m−1)! (−2)^m σ(X)^(m+ε) 1_{X=Y}.

The wire can independently implement either sign exponent parity by choosing ε. It uses 2m−1 internal vertices, has degree m at each terminal within the wire, at most m+2 at each internal clique vertex, and 2 at every marked common-neighbour vertex. When terminals have the same ordinary colour in an (m+1)-colouring, the wire extends: choose m−1 distinct colours avoiding it for its clique, then independently colour each common neighbour using a colour different from its two neighbours.

## 4. Degree reduction and conversion to an all-marked graph

For each vertex v of G_0 of degree d_v≥2, replace it by d_v distinct copies along a path. Attach exactly one incident original edge to each copy, preserving both endpoints' incidences (one per copy). Join consecutive copies by disjoint equality wires as above; there is no direct edge between those copies. Mark every copy. Choose ε on each of its d_v−1 wires so the total sign exponent of the d_v copies and their conditional wire signatures equals the original mark indicator at v modulo 2. This is possible because there is at least one wire and either parity is available. Vertices of degree ≤1 keep one copy with their original marking. The graph is simple and connected, and all wire internal vertices are disjoint from other gadgets. Summing conditionally over wires forces all copies of each vertex to have exactly the same colour. Every original proper colouring extends to a term with total conditional weight equal to its original marked weight times the nonzero constant

    [(m−1)! (−2)^m]^(∑_v max(d_v−1,0)).

Consequently cancellation is preserved. The total new mark cardinality is even because its parity equals that of the original set: for each split vertex, the number of marked copies and its wire internal marks has precisely the original parity. No terminal signs were counted twice. The construction is linear in the original number of incidences for fixed h. In the new graph attach one fresh pendant leaf to every unmarked vertex, and mark all vertices. Summing over such a leaf for fixed parent colour gives −σ(parent), so the now-marked parent contributes an extra σ(parent) and each conversion multiplies by exactly −1. The resulting graph G_1 is even-order, because its order is |V|+(|V|−|S|) ≡|S| ≡0 mod 2. It preserves the zero test.

Each marked split copy has degree at most 1+2m. Internal clique vertices of a wire have degree at most m+2 before leaf conversion, and at most m+3≤2m+1 afterward (m≥2). Common-neighbour vertices are marked degree 2; unsplit vertices and fresh leaves have degree at most 2. Thus Δ(G_1)≤2m+1. The explicit (m+1)-colouring of G_0 lifts to its copies, extends over all equality wires, and then over leaves. Therefore χ(G_1)≤m+1. The wires contain triangles, and there is at least one wire since the palette contains a clique of size m+1≥3, so G_1 is nonbipartite. For m=2 this already gives χ=3 exactly. For general m we use the following harmless exact-chromatic attachment.

## 5. Ensuring χ=m+1 with no loss of the degree bound

At a vertex of G_1 of spare degree (e.g. any internal marked common neighbour in a wire, of degree 2) attach by one bridge a fresh K_{m+1} with root r in the clique. If m+1 is odd, additionally attach one fresh leaf to r. All added vertices are marked, and their number is even. For fixed colour of r, the sum of all signs of the attached graph is constant independent of r's colour, by permutations within sign classes and by swapping the two sign classes (the total number of added vertices is even). When m+1 is even, summing over r gives the nonzero all-marked clique sum

    (m+1)! (−1)^((m+1)/2) binom(m,(m+1)/2).

When m+1 is odd, summing over the extra leaf multiplies by −σ(r), unmarking r and giving minus the marked clique sum with even mark size m:

    −m! (−1)^(m/2) binom(m,m/2) (h−m).

Both formulas follow by choosing distinct marked colours, using [x^k](1+x)^m(1−x)^m, then choosing the remaining distinct unmarked colours. Both are nonzero. The bridge excludes precisely the external parent's colour; the total conditional weight of the attachment is (h−1)/h times the corresponding nonzero sum, independently of the external colour. Thus it multiplies E_{G_1}(h) by a nonzero constant. The attached clique makes χ≥m+1, and its ordinary (m+1)-colouring can be permuted so the bridge is proper, with the extra leaf then coloured separately. The clique root has degree at most m+2≤2m+1, and the chosen old vertex has degree 3 afterward. This proves the claimed exact χ, Δ and connected even-order promises.

Combining the exact nonzero multipliers proves the many-one reduction, and membership was noted above. All gadgets are fixed-size per original incidence for fixed h. This strengthens the earlier unrestricted-degree χ=h hardness without invoking any unproved graph-colouring hardness result or relying on unsatisfiable graphs for the zero answer.

## Reproduction

The adjacent checker exhausts the conditional equality kernel with all terminal colours and both parity settings at h=4,6,8,10,12, tests the low-chromatic formula encoding by literal marked-colouring enumeration on small CNF pairs, verifies explicit ordinary colourings and exact degrees/parities of the fully constructed split graphs, and checks the attachment constants. The global proof is analytic; these tests are diagnostics, not evidence of exhaustive whole expanded graph enumeration. The specific bounded-degree theorem requires independent review and a scoped priority check. The original P3.5 disposition and original solved count remain unchanged.
