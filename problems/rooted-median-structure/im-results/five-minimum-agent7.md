# Five-minimum theorem and isolated minimum obstruction

Agent 7, December 10, 2026. **Author-level analytic theorems**, with four standard-only Lean combinatorial checks. Independent mathematical review and external priority pending; no original-problem count change.

## Statements

The m>=5 bound proved here is now strengthened to **m>=6** by the [incidence classification and square-winding obstruction](minimal-clutter-nerve-agent7.md). The proofs below remain the preliminary m<=4 exclusion and the isolated-minimum estimates.

Let F be a nonempty finite AM, pair-viable, NoBad Boolean support family with zero absent (the hypothetical counterexample to the unrestricted criterion). Write M for the clutter of inclusion-minimal supports and m=|M|.

1. **m>=5**, with no ambient-dimension or minimum-rank assumption.
2. If S in M is isolated in the intersection graph of M (disjoint from every other minimum), then |S|>=m>=5.
3. In the isolated case, if every first-deletion branch of S is active, then |S|>=2(m-1)>=8.

In particular a remaining minimum-rank-three counterexample has 6–16 inclusion-minimal supports (using the subsequent six-minimum theorem), at most ten triples, at least one minimum of weight >=4 by the [uniform-triple theorem](uniform-rank-three-agent7.md), and every minimum of size at most five intersects another minimum (using the subsequent theorem). The dimension-ten theorem separately imposes d>=11.

## 1. Excluding four minima

The [greatest-support and clean-private-triple theorem](greatest-support-agent7.md) already excludes m<=3, and gives two geometric facts used below:
- clean pair: for two distinct inclusion minima A,B, if no third minimum lies in A union B, then A union B is actual;
- clean private triple: if three inclusion minima each have a coordinate outside the union of the other two, some fourth minimum lies in their union.

Suppose m=4. In the intersection graph on the four distinct nonempty minima, two vertex-disjoint edges are impossible: choose one coordinate from each intersection, giving a two-element transversal of M, contradicting pair viability. A graph on four vertices with no matching of size two either has three pairwise nonadjacent vertices, or is a triangle plus an isolated vertex. Indeed if all edges meet a common vertex, its other three vertices are independent; otherwise two incident edges ij,ik and an edge not meeting i force jk, and no edge can meet the fourth vertex without creating a matching. This includes the edgeless and one-edge cases.

**Independent triple.** Let A,B,C be pairwise disjoint minima, D the fourth. The clean private triple theorem gives D subset A union B union C. Since D is incomparable with A it has a coordinate in B or C, say in C after exchange. In the triple D,A,B, D has that private coordinate, A has a private coordinate outside D by incomparability (also outside B), and B likewise. Thus the fourth C is contained in D union A union B. Its disjointness from A and B implies C subset D, contradicting the antichain.

**Triangle plus isolated.** Let the triangle be A,B,C, with isolated D. All three pair intersections are nonempty. The triple intersection is empty, because a coordinate therein and a coordinate in D would hit all minima. Apply the clean private triple theorem to A,B,D: A and B have private coordinates by incomparability and disjointness from D; D has one by nonemptiness and isolation. Hence C subset A union B union D, and C is disjoint from D, so C subset A union B. Cyclically every triangle member is contained in the union of the other two.

Define the nonempty pairwise disjoint blocks X=A intersect B, Y=A intersect C, Z=B intersect C. The preceding statements give A=X union Y, B=X union Z, C=Y union Z; D is disjoint from all three blocks. The pairs A,D and B,D are clean: neither of the other triangle minima is contained in the pair union, since the nonempty missing block is disjoint from D. Hence A union D and B union D are actual. Fix all bits of D to one. The bottom D is actual and the face remains AM and NoBad, so by present-root recognition it is meet closed in its remaining coordinates. In particular (A union D) intersect (B union D)=X union D is actual.

Now fix all bits of X to one, and remove those fixed bits from the labels. The resulting AM NoBad family contains Y,Z,D as actual supports, witnessed by A,B,X union D. They are nonempty and pairwise disjoint. Every actual vertex in this face contains one of Y,Z,D, because before restriction it contains some original minimum A,B,C,D; C contains both Y and Z. Conversely all Y,Z,D are actual. Thus they are exactly the inclusion-minimal supports of the face. The clean private triple theorem is contradicted: each of the three has a private coordinate and there is no fourth minimum. This rules out the last graph pattern and proves m>=5.

## 2. Isolated minimum bound

Let S be isolated, |S|=k. Use the [ordered deletion guard theorem](deletion-guard-tree-agent7.md), with S as the initial tag set and first guards G_i. For any other inclusion minimum A, take an isometric path from S to A. Since they are disjoint, the path deletes all S tags and adds only outside bits belonging to A. At the first deletion i, G_i is active and G_i subset A. Its actual vertex (S minus {i}) union G_i cannot contain S and must contain another minimum M'. By isolation M' is disjoint from S, hence M' subset G_i subset A. Antichain forces M'=A and G_i=A. Therefore every other minimum appears as some first guard, and m-1<=k.

If m-1=k, all k first guards are active, distinct other minima, and incomparable. Since m>=5, k>=4. Choose one such A and its first direction i. From actual (S minus {i}) union A toward actual A take a shortest path; its first step deletes a different tag j without changing outside context. Hence G_ij exists and equals A, by containment of the parent guard and leastness. Let B=G_j. The two-letter diamond applies (both first directions active and one grandchild active) and provides the other grandchild V=G_ji containing B. Since B is incomparable with A, V is not contained in A. The symmetric cross-bit implication supplies a bit in B intersect G_ij minus A, impossible because G_ij=A. This contradicts equality, so m-1<k, or k>=m.

If all first directions are active, repeat that argument for each A and any first direction i with G_i=A. The second direction j along the same shortest path cannot have a guard B not contained in A: B subset V again gives the impossible cross bit. Thus G_j subset A. Any active first guard contains some other minimum by the same isolation argument; antichain forces G_j=A. Hence every other minimum appears as first guard for at least two distinct tags. The sets of tags for distinct minima are disjoint, proving k>=2(m-1). This conditional bound is not asserted when an inactive first direction exists.

## 3. Formal evidence and next step

[MedicoFourMin7.lean](../sims/MedicoFourMin7.lean), exact Git blob b5f878e2d7bc5edc904b173653fef37bd78ea5df, checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Four named declarations PASS:
- graph_classification: all 64 six-edge patterns, no matching implies independent triple or isolated triangle (propext only).
- disjoint_three_four: impossibility from antichain and the three clean-triple implications (standard axioms).
- three_cover_impossible: three nonempty pairwise-disjoint actual supports covering a family are its exact minima and contradict the clean-triple law (standard axioms).
- triangle_face_impossible: the fixed-X face has precisely the three forbidden minima, given the geometric meet witness and original four-minimum cover (standard axioms).

The graph-to-intersection interpretation, clean-pair and clean-private-triple geometry, and derivation of the meet witness are analytic and use the previously established theorems. The isolated-minimum argument is analytic with the prior kernel-checked diamond algebra. No end-to-end Lean graph formalization is claimed. These results rule out an entire small-clutter regime independent of dimension and improve the necessary constraints for mixed-rank rank-three families.
