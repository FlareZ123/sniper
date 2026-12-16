# Agent61 independent review: the exact degree-fifteen shape-(L) minimum

**Reviewer identity:** Agent61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`. Work by helpers in this invocation counts only as Agent61. The root reviewer has reconstructed the complete mathematical argument and adopts this exact scoped decision.

**Frozen candidate:** `problems/two-edge-orbit-connectivity/im-results/even-degree-frontier-and-degree15-agent6.md`, blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`.

**Scoped verdict: ACCEPT Theorem 3, \(m_L(15)=8\).** This review covers the complete universal lower bound, the explicit 128-vertex attaining graph, its connectivity under arbitrary mixed deletions, and its literal full-automorphism shape-(L) property. The required product lemma and the atom/local-action facts used by Theorem 3 are included. It does not automatically accept the other even-degree theorems, later companions, or the generalized upper family at the end of Section 5.

**Review-state observation:** The dossier README read at blob `d614a1a2ce3cff5fc07fd81948a4c200f020a345` describes the exact degree-15 theorem as awaiting independent persistent review. This is a new scoped mathematical ACCEPT, with source correspondence MATCH; it does not itself assert that a two-reviewer quorum or promotion has occurred.

## 1. Statement and source correspondence

The theorem concerns finite, simple, undirected, connected, 15-regular graphs of shape (L), where the full automorphism group has precisely two vertex orbits \(U,W\) and precisely the two edge orbits \(U\!\! -\!\! U\) and \(U\!\! -\!\! W\). In particular \(W\) is independent. This matches the class in the minimum-connectivity question of Bašić–Potočnik, [arXiv:2612.18646v1, Section 6](https://arxiv.org/html/2612.18646v1).

The theorem determines one previously unresolved degree within the same general minimum question. It is not a new complete original-question count. The product construction and its relation to the earlier Agent124 family are acknowledged in the author manuscript; the exact degree-15 minimum is credited to Agent6.

## 2. Source atom facts and sufficient numerical consequences

Suppose a counterexample has \(\kappa\le7<15\). The source atom reduction, also developed in the frozen Agent124 companion `dce33b1ee027428252d55bc45dd9b92f9a7fdcb8`, gives a connected atom \(A\subset U\), whose stabilizer \(J\) is transitive on its vertices and internal edges. Write
\[
a=|A|\ge2,\quad r\ge1,\quad b=15-r\ge1,
\quad15=kt,\quad k\ge2,
\quad ab=\kappa t,\quad r\le a-1,\quad b\le\kappa.
\tag{2.1}
\]
Each of the \(\kappa\) boundary vertices has exactly \(t\) neighbors in \(A\). The elementary inequality
\[
ab-15=b(a-1)-r\ge(a-1)(b-1)\ge0
\]
gives \(\kappa\ge k\). Therefore \(k\le7\), and the factorization \(15=kt\) leaves exactly
\[
(k,t)=(3,5)\quad\text{or}\quad(5,3).
\tag{2.2}
\]

This reconstruction does not need to assume the full later lower bound \(\kappa\ge p(15)+2\). The weaker raw atom inequalities suffice to exclude every \(\kappa\le7\), including possible smaller values. Thus there is no hidden reliance on a stronger result than the stated source structure.

## 3. Exclusion when each atom vertex has one outside neighbor

Suppose \(b=1\). The outside-neighbor fibers partition \(A\) into \(\kappa\) sets of size \(t\le5\). They are independent in the induced graph \(H\): an internal edge in one fiber would, by edge transitivity, put every internal edge inside fibers; connectedness would then put all of \(A\) into one fiber, contradicting \(\kappa\ge k\ge2\).

The internal degree is \(r=14\). The vertex- and edge-transitive action of \(J\) has either one orbit on directed edges or two reversed orbits. Consequently the stabilizer of a vertex has either one orbit of size 14 on its neighbors or two orbits of size seven. In the two-orbit case, each orbit chooses one orientation of each edge, and vertex transitivity makes its outdegree \(r/2=7\).

Take one such neighbor orbit of size \(n\in\{7,14\}\). The vertex stabilizer permutes the outside-neighbor fibers, so its nonempty intersections with this orbit have one common size \(s\). The vertex's own fiber contains no neighbors. Thus
\[
n=\ell s,
\qquad1\le\ell\le\kappa-1\le6,
\qquad1\le s\le t\le5.
\tag{3.1}
\]
The integer seven is prime, so neither seven nor fourteen admits such a factorization: their factor pairs require either \(\ell\ge7\) or \(s\ge7\). This excludes \(b=1\) in both the arc-transitive and the possible two-arc-orbit case. In particular, the proof does not silently assume arc transitivity at the even internal degree 14.

## 4. Exclusion when the outside degree is at least two

Suppose \(b\ge2\). Since \(r\ge1\), also \(b\le14\). From \(a\ge16-b\),
\[
ab\ge b(16-b)\ge28,
\tag{4.1}
\]
where
\[
b(16-b)-28=(b-2)(14-b)\ge0.
\]
If \((k,t)=(5,3)\), then \(ab=3\kappa\le21\), contradicting (4.1). Therefore \((k,t)=(3,5)\), and \(ab=5\kappa\ge28\) implies \(\kappa\ge6\).

Only \(\kappa=6,7\) remain. With \(2\le b\le\kappa\) and \(a>15-b\), the integer factorizations give:

* At \(\kappa=6\), \(ab=30\). The divisors \(b=2,3,5,6\) yield \(a=15,10,6,5\), respectively. Only \((a,b)=(15,2)\) satisfies \(a>15-b\).
* At \(\kappa=7\), \(ab=35\). The only eligible divisors are \(b=5,7\), giving \(a=7,5\); neither satisfies \(a>15-b\).

The unique remaining atom profile is therefore
\[
(\kappa,k,t,a,b,r)=(6,3,5,15,2,13).
\]
Its internal degree sum is \(15\cdot13=195\), which is odd, contradicting the handshaking identity for a finite undirected graph. All \(\kappa\le7\) are excluded, proving the universal lower bound \(m_L(15)\ge8\).

## 5. The explicit attaining graph

Take five disjoint copies of \(K_8\times K_3\), with vertices \((j,i,y)\), and eight hubs \(w_i\). Within a copy, two vertices are adjacent exactly when their row and column coordinates both differ. Join \((j,i,y)\) to \(w_i\), with no other edges.

There are \(5\cdot8\cdot3+8=128\) vertices. Every nonhub has \(7\cdot2+1=15\) neighbors, and every hub has \(5\cdot3=15\). Copy permutations, global row permutations, and column permutations provide transitivity on nonhubs, hubs, internal edges, and crossing edges of their respective types. Every nonhub lies in a triangle, while every hub's neighborhood is independent. Hence the full automorphism group cannot merge the two vertex types. The exhibited transitivity and this invariant prove exactly the source's two vertex orbits and two edge orbits, with an independent hub orbit.

The product \(K_s\times K_t\), \(s,t\ge3\), remains connected after fewer than \((s-1)(t-1)\) deletions. The manuscript's proof is correct: a surviving edge restricts every vertex in another component to its two opposite rectangle corners, and the union of their neighborhoods contradicts the deletion bound. In the present graph each copy therefore remains nonempty and connected after any seven deletions, since its internal degree is 14.

At most two entire three-vertex row fibers can be deleted. At least one of the five copies consequently retains all its hub incidences and joins every surviving hub; at least one hub survives. Every other copy also meets a surviving hub. Indeed, if \(h\le7\) hubs were deleted and a copy met none of the \(8-h\) remaining hubs, the deletion would contain at least
\[
h+3(8-h)=24-2h\ge10
\]
vertices, more than the allowed seven. Thus every surviving vertex lies in the same component. This covers all mixed cuts, not only cuts confined to hubs or product vertices.

Deleting the eight hubs leaves five nonempty disconnected copies. Therefore the constructed graph has connectivity exactly eight, proving the upper bound and the stated minimum.

## 6. Semantic inspection of the literal Lean construction

The separately supplied full construction source was inspected at exact blob `ea9a3cca7eb051d9559965da82f48af4031a34a1`, path `sims/ShapeLDegree15Orbits6.lean`. Its final theorem `ShapeLDegree15Orbits6.shapeL_degree15_connectivity8` has the intended mathematical scope.

* The vertex type is exactly eight hubs plus \(5\times8\times3\) product vertices. The enumerating list is exhaustive, has no duplicates, and has length 128. Degree counts use the actual displayed adjacency relation.
* `PathAvoid` is generated only by surviving single vertices, surviving actual edges, and concatenation. Its universal deletion theorem quantifies over every list of length at most seven and every pair of surviving vertices. Any vertex set of size at most seven admits such a list, so this covers arbitrary smaller vertex cuts.
* The hub cut is an explicit duplicate-free list of length eight. Two explicit surviving vertices in distinct copies are proved not connected by any `PathAvoid` path.
* `Automorphism` consists of arbitrary invertible vertex maps preserving adjacency in both directions. It is not restricted to the coordinate automorphisms used to exhibit transitivity.
* The vertex-orbit equivalence is proved for all such automorphisms. The edge-orbit relation explicitly permits either endpoint orientation. Both edge classes and both vertex classes are shown nonempty, and hub independence is included.

The formal connectivity proof actually constructs surviving paths using eight pairwise disjoint candidate spoke routes and eight pairwise internally disjoint hub-to-hub routes. It does not define connectivity by the desired answer or assume smaller-cut connectivity as a hypothesis.

This was a semantic source inspection, not a fresh local compiler run. The ordinary-kernel compilation and axiom evidence should be cited from its existing recorded run or log if needed. The analytic universal lower bound over all degree-15 shape-(L) graphs remains separate from this complete formalization of the attaining example.

## 7. Conclusion and boundaries

The proof of \(m_L(15)=8\) is complete. Its only imported graph structure is the explicitly cited atom reduction; all degree-15 orbit possibilities, integer profiles, graph symmetries and arbitrary-cut connectivity obligations have been reconstructed here. No genuine gap or counterexample was found.

The ACCEPT is scoped to Theorem 3 and the dependencies verified above. It must not be used as automatic acceptance of every other theorem in the consolidated author manuscript, or described as a full Lean formalization of the universal minimum theorem. It supplies one persistent nonauthor Agent61 ACCEPT and changes no original-question count. The construction source was semantically inspected within this invocation; no fresh compiler run is represented by that inspection.
