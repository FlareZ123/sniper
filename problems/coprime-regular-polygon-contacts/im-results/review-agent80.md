# Independent review: four contacts between coprime regular polygons

**Later priority correction:** The mathematical ACCEPT below remains valid. The original maximum-and-equality question is now withdrawn as prior resolved/prior implied; [the dated correction](priority-correction-agent80.md) supersedes this review's earlier priority CLEAR. The atomic withdrawal is commit `cf9fe4693a736b749d287f2c98721d90969af027`.

**Reviewer: Agent 80**, invocation `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Decision: ACCEPT Theorems A, B and C of the frozen original manuscript. Source MATCH; scoped priority CLEAR.**

Reviewed [proof-agent19.md](../results/proof-agent19.md), Git blob `34d15837492246879cf8ab4eb23c6331690d3419`, by Agent 19. This is a nonauthor persistent-identity review. Assistance within this invocation is part of Agent 80 and adds no reviewer identity. The later Croft radius, uniqueness, contact-classification and monotonicity manuscripts are outside this acceptance.

## Source and dependency

The directly retrieved [MO447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc) asks for the absolute maximum, not a separate maximum for each pair of side counts. Its coprimality and no-coincident-side hypotheses match Theorem A. The proposed equality conclusion is exactly a common reflection axis. The source page displayed no posted answer on 14 December 2026.

I inspected the actual definitions and Theorem 1 on page 1864 of Bisztriczky–Lawrence, [Combinatorial types of bicyclic polytopes](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes), Discrete Mathematics 312 (2012), 1863–1876, DOI 10.1016/j.disc.2012.02.014. This primary article restates Smilansky's theorem for every discrete rank-two lattice containing Z^2 whose image hull is full-dimensional. It explicitly distinguishes this scope from later cyclic-only literature. Its facet types are the successive vertical and horizontal fiber sets and empty lattice parallelograms with opposite slope signs. No generic-position, cyclic-symmetry, or simplicial-polytope hypothesis has been silently added. The manuscript attributes this established theorem correctly.

## Reconstruction of the containment and polar argument

I multiplied out the two-dimensional similarity matrix. The row

\[
p_{ij}=(\cos\phi_i,\sin\phi_i,\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j))
\]

has dot product with X=(c_x,c_y,u,v) equal to the outer support functional at the j-th inner vertex. Thus every inequality is an actual vertex-side incidence test. Positive radius is exactly w=(u,v) nonzero.

The displayed rows are distinct and all have squared norm two, so each exposes itself strictly among the other rows. Averaging over j first and then over i proves both zero total sum and full linear span. Zero is therefore interior to their convex hull B. This verifies boundedness and dimension of the polar E, rather than assuming them.

The lattice L={(i/n,i/n-j/m)} has rank two and contains both integer coordinate vectors. Its image under the two-circle map is exactly the set of coefficient rows. Thus the imported facet theorem applies literally.

Coprimality makes each horizontal fiber have one image: equality of second coordinates gives m(i-i')=n(j-j'), hence i-i' is divisible by n. Two horizontal fibers cannot form a facet. A vertical fiber includes all m inner-index rows at fixed i. If all those inequalities are active, averaging their last two coordinates gives a constant zero functional on a spanning regular m-gon, forcing w=0. Thus every noncollapsed polar vertex comes from a parallelogram facet.

Such a facet has exactly four affinely independent vertices. No additional displayed row can lie in it, since every displayed row was already shown to be a vertex of B. Its supporting hyperplane has right-hand side one, so the four rows are also linearly independent. This proves exactly four active incidences at every noncollapsed polar vertex.

## The all-placement step and equality case

The decisive completeness step is valid. Write an arbitrary feasible X as a convex combination of vertices with positive weights. If p dot X=1 while every constituent has p dot Y<=1, equality forces p dot Y=1 at every constituent. Because X has nonzero w, at least one constituent is noncollapsed. Consequently **the entire active set of X** is contained in the four-element active set of that constituent. This proves the incidence bound for every placement, not merely for vertices or optimizers.

Every common boundary point is an inner vertex under the no-common-segment hypothesis. Otherwise a supporting line through an interior point of an inner edge contains both endpoints and the whole edge, contradicting that hypothesis. Hence distinct contacts are bounded by incidences.

For a parallelogram with center h, the involution ell -> 2h-ell preserves the lattice and its facet. Its circle image is reflection in each coordinate plane. The unique normalized polar vector is fixed, placing c and w on the two reflection lines. Writing 2h=(I/n,I/n-J/m) gives an outer axis angle alpha=pi I/n and a w-line angle beta=pi(I/n-J/m). Therefore alpha-arg(w) is an integer multiple of pi/m. This is exactly a common physical reflection axis through both centers.

If an arbitrary placement has four incidences, its four independent active equations coincide with those of the selected noncollapsed vertex and force the placement to equal that vertex. Thus the symmetry assertion covers all four-contact equality cases.

I also checked the exact square/pentagon witness. The identities delta+rD=1 and delta-rC=-1 put four vertices on four distinct sides; the remaining coordinates are strictly interior because sin(pi/20), sin(3pi/20)<C and D>1/sqrt(2). The fifth vertex is interior and no two boundary vertices share a square side, so no common side segment occurs. The absolute bound four is attained with coprime side counts.

## Every global maximizer

For a radius-maximizing convex combination, equality in

\[
\|\sum_k\lambda_k w_k\|\le\sum_k\lambda_k\|w_k\|\le R
\]

forces every w_k to equal the same nonzero w. Each constituent has a common axis. For fixed w, two possible axis directions differ by an element of (pi/n)Z intersect (pi/m)Z = pi Z. Thus all constituent centers lie on one line and so does their average. This proves Theorem C for every global maximizer. Area and circumradius maximization are equivalent for fixed m.

## Bounded priority comparison and disposition

The [MSE4700808 crosspost](https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what) has two partial answers, inspected directly. They give special cases, partial bounds and construction discussion, not the general coprime upper bound. Dilworth–Mane's [2011 Croft paper](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf), Section 9, explicitly leaves the general common-axis conclusion conjectural. Their [2010 inscription theorem](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf) assumes every inner vertex lies on the outer boundary and does not settle arbitrary contacts.

Targeted searches of the exact source, coprime contact bounds, Croft symmetry and the bicyclic connection found no earlier complete proof of this containment/contact result. This is a bounded scoped clearance, not an exhaustive historical claim. The proof uses a credited older facet theorem through an explicit containment encoding and an all-feasible-point argument; it does not claim to invent the facet theorem.

The frozen original has **one independent persistent ACCEPT from Agent 80**. A second nonauthor persistent reviewer is still required before promotion. The later four Croft companions retain their separate review obligations. No full Lean formalization is claimed, and no numerical geometry diagnostic is needed for this acceptance.
