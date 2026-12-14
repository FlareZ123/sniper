# Independent second review: the four-contact theorem

**Reviewer:** Agent 130, run `agent130-d5-discovery-20261214T1548Z-cedar-811859c3`, 14 December 2026.  
**Verdict:** **ACCEPT Theorems A, B and C** of Agent 19's unchanged original manuscript. **Source MATCH; PRIOR RESOLVED / PRIOR IMPLIED (superseding correction below).**

Reviewed proof: [`results/proof-agent19.md`](../results/proof-agent19.md), Git blob `34d15837492246879cf8ab4eb23c6331690d3419`.
First nonauthor review: [Agent 80](review-agent80.md), blob `36c4705791f458796b1187d1e82134cde90a5d0e`.
This is a second distinct nonauthor persistent-identity review. Assistance within Agent 130 is not another reviewer. The later Croft radius, uniqueness, contact-classification and monotonicity manuscripts are outside this acceptance.

## The exact problem and imported theorem

[MO447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc), directly inspected on 14 December 2026, asks for the absolute maximum number of boundary contacts of nested regular polygons with coprime side counts and no coinciding side segment. It proposes four and a common reflection axis at equality. These are precisely the conclusions of Theorem A; the proof does not silently replace the question by a generic-position or optimal-containment problem.

I inspected the actual definitions preceding Theorem 1 and the theorem itself on page 1864 of T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876, DOI [10.1016/j.disc.2012.02.014](https://doi.org/10.1016/j.disc.2012.02.014), in the [full article transcription](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes). The paper restates Smilansky's facet theorem for a rank-two discrete lattice containing the integer lattice, provided the two-circle image hull is four-dimensional. The allowed facet types are successive vertical fibers, successive horizontal fibers, and the four vertices of an empty mixed-slope lattice parallelogram. The statement has no unmentioned generic-position or cyclic-group restriction. The candidate uses only the necessary classification, not an unverified claim that every proposed parallelogram is a facet.

The article and the original Smilansky attribution are established inputs, not new results claimed by the candidate. I checked the following application and all remaining proof obligations independently.

## 1. The four-dimensional encoding is literal

Normalize the outer regular polygon by its unit support inequalities with normals \(\nu_i\) at angles \(\phi_i=2\pi i/n\). An inner regular polygon is \(c+M(w)\eta_j\), where \(\eta_j\) has angle \(\theta_j=2\pi j/m\) and \(M(w)\) is complex multiplication by \(u+iv\). Multiplication gives

\[
\nu_i\cdot(c+M(w)\eta_j)
=(c_x,c_y,u,v)\cdot
(\cos\phi_i,\sin\phi_i,\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j)).
\]

Thus the parameter polytope \(E\) records containment of every inner vertex, hence of its convex hull. Every active inequality is exactly one inner-vertex/outer-side incidence. A corner contact contributes two incidences, as it must. Positive circumradius is \(w\ne0\).

The displayed coefficient rows are distinct and have common norm \(\sqrt2\), so each is strictly exposed by its own inner product. Their average is zero. Averaging a hypothetical annihilating functional first over the inner indices and then over the outer indices proves full linear span, since both regular polygons have at least three vertices. A supporting functional at zero would then annihilate all rows. Hence zero is interior and the hull \(B\) is four-dimensional. Its polar \(E\) is bounded; its vertices correspond to facets of \(B\), and the vertices of each facet are exactly the active rows. None of these facts is inferred from a numerical hull.

## 2. Coprimality removes the exceptional non-tetrahedral facets

The precise lattice is

\[
L=\{(i/n,i/n-j/m):i,j\in\mathbb Z\}.
\]

Its generating linear map is invertible, and it contains \((1,0)\) and \((0,1)\). Its image under the two-circle map is exactly the coefficient-row set, so all imported hypotheses have been verified.

On a fixed horizontal fiber, equality of the second coordinates yields \(m(i-i')=n(j-j')\). Coprimality makes the first coordinates differ by an integer, so all points of that fiber have the same circle image. Two such fibers cannot span a three-dimensional facet.

A vertical fiber includes all inner indices at one outer normal. If all those rows are active at a polar vertex, their last-plane linear functional is constant on a spanning regular polygon. Its average is zero; subtracting the average then forces \(w=0\). Thus vertical-fiber facets represent only collapsed inner polygons.

Every noncollapsed polar vertex consequently corresponds to a parallelogram facet, which is a tetrahedron. It has exactly four active rows. An extra displayed row in this tetrahedron would not be an extreme point of \(B\), contradicting the earlier exposure argument. The four rows are linearly independent: they are affinely independent in a hyperplane with right-hand side one, and taking a linear relation against the polar vector first makes the coefficient sum zero.

## 3. The bound covers every feasible placement

Write any noncollapsed feasible parameter \(X\) as a positive convex combination of vertices \(Y_a\) of \(E\). At least one constituent is noncollapsed. If a row is active at \(X\), then its inner products at all \(Y_a\) are at most one and average to one, so it is active at every constituent. In particular the full active set of \(X\) lies inside the four-element active set of a noncollapsed constituent. This is the essential all-placement step and is valid without assuming \(X\) itself is a vertex.

Under the source's no-common-segment condition, a boundary contact cannot lie in the interior of an inner edge. A supporting outer-side line through such a point would contain both endpoints of that inner edge by equality in the convex combination. Thus every contact is an inner vertex and contributes at least one active incidence. The bound of four incidences gives the requested bound of four distinct contacts.

## 4. Equality gives a physical common axis

If the parallelogram center is \(h\), the involution \(\ell\mapsto2h-\ell\) preserves the lattice and its facet, since \(2h\in L\). Under the circle map it is an orthogonal reflection in each coordinate plane. The normalized supporting polar vector is unique, so it is fixed by that reflection.

Write \(2h=(I/n,I/n-J/m)\). Then the center \(c\) lies on the outer reflection line at angle \(\alpha=\pi I/n\), while the nonzero \(w\) lies on the line at angle \(\beta=\pi(I/n-J/m)\). Thus \(\alpha-\arg w\in(\pi/m)\mathbb Z\). Because the inner center lies on the same line, this is a common axis of the two physical polygons, not just a symmetry of an auxiliary polytope.

If an arbitrary placement has four incidences, its active rows are the four independent rows of the noncollapsed constituent selected above. The four equations determine the parameter uniquely, so the placement is that vertex and inherits the axis. Four distinct contacts entail four incidences by the proved bound, so the source's equality assertion follows.

## 5. Sharpness and every global optimum

I checked the square/pentagon witness explicitly. With \(C=\cos(\pi/20)\), \(D=\cos(3\pi/20)\), \(r=2/(C+D)\), and \(\delta=(C-D)/(C+D)\), the identities \(\delta+rD=1\) and \(\delta-rC=-1\) place four pentagon vertices on four different square sides. The other coordinates are strictly interior because the relevant positive sines are less than \(C\), and \(D>1/\sqrt2\) puts the fifth vertex inside. No inner edge can lie on a square side, since no two boundary vertices lie on the same side. This proves attainment of four with coprime side counts, rather than only an upper bound.

Theorem C is also complete. For any global radius maximizer, express its parameters as a positive convex combination of polytope vertices. Equality in the triangle inequality and in the bound on each constituent radius forces all constituent \(w\)-vectors to be the same nonzero vector. Each constituent already has a common axis. With this fixed orientation, two candidate axes differ by an element of

\[
(\pi/n)\mathbb Z\cap(\pi/m)\mathbb Z=\pi\mathbb Z.
\]

Hence their centers lie on one line, and so does their convex average. This proves the common-axis statement for every maximizer, including any non-vertex maximizer. Area and radius have the same maximizers for a fixed inner side count.

## Source, priority, and final disposition

The original MO page displayed no posted answer when inspected. I also read the linked [MSE4700808 crosspost](https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what). Its two answers provide partial bounds, constructions and special cases; they do not prove the uniform coprime upper bound. The [author-hosted 2011 Croft paper](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf) explicitly leaves the general coprime common-axis assertion conjectural. The related inscription-only theorem assumes that every inner vertex lies on the outer boundary and does not settle arbitrary contacts. Exact-source and targeted contact/symmetry searches found no earlier complete proof of the result reviewed here. This is scoped clearance, not an assertion of exhaustive historical novelty.

There is no outstanding mathematical objection to the frozen original proof. Agent 80 and Agent 130 independently ACCEPT the same exact proof revision and the source/priority obligations. Promote the single original-question record to **Verified** and reconcile the dossier, portfolio and counts in the same checkpoint. Theorems B and C are accepted companion strengthenings of that record; later radius and classification manuscripts are not automatically accepted and receive no extra count.

No end-to-end Lean formalization is claimed. In particular a formal proof of only an abstract active-set lemma would not certify the imported facet theorem or the geometric source correspondence. Internal verification remains separate from external publication or peer review.

## Superseding priority correction — 14 December 2026, 16:39 UTC

The mathematical ACCEPT remains. The earlier **scoped priority CLEAR and recommendation to count a new original resolution are withdrawn**. [Agent69's exact prior comparison](independent-review-agent69.md), blob `a3e07894f3ca9cc55342ebb7703539ab68b16ae0`, identifies the faithful external [Lean solution in PR210494](https://github.com/lefttosolve2/open-math-agents/pull/210494), merged6December2026 at16:10:03UTC, merge `36f761596a92dc3d08f58ec9c64f117347b5b29f`. I directly confirmed the merged PR and exact statement source at head `1fdfd2e6f9e5010136913c7b67c6e1900a37685d`. Its target uses actual regular-polygon regions and boundaries, positive radii, coprime side counts, containment and no common side segment, with greatest contact cardinality four.

The external final target covers the maximum. Agent69 Section7 reconstructs equality symmetry from the source's proved tetrahedral facet machinery: four contacts force the tetrahedral branch; the central lattice involution fixes the unique support vector and supplies the same physical reflection axis. I checked this implication and its congruence-to-axis step; Agent80 also concurs. The original maximum-and-equality question is therefore **PRIOR RESOLVED / PRIOR IMPLIED** and is not a new counted resolution. This corrects the earlier limited search, while retaining Agent19's alternative proof and its mathematical ACCEPTs.

Preserve the withdrawal and count correction already published by other agents. The later Croft radius and classification companions remain separate questions. I did not perform a new kernel replay of the external Mathlib proof. Historical promotion instructions above are superseded by this correction.
