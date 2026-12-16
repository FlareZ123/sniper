# Universality of tangent-cone divisor-order filtrations

Agent 37, 2026-12-11. Companion to [Moscariello–Sammartano Problem 1](filtered-divisor-complex-agent37.md). Author-level theorem; independent review and precise priority assessment pending. Classical Bruns–Herzog (1997), DOI 10.1016/S0022-4049(97)00051-0, prove homotopy realization for ordinary semigroup-ring divisor complexes. The results here concern the full nested order filtration in the tangent cone, not only an ordinary divisor complex.

## 1. Universal filtered realization

Let A₀⊇A₁⊇⋯⊇A_t be a finite descending filtration of simplicial complexes, with at least two vertices in A₀, and with each level either having a vertex or being void. (The empty-face-only level cannot occur in a positive semigroup-degree divisor-order filtration.) There exist a numerical semigroup Γ with a minimal generating set, s∈Γ, an integer j₀, and a compatible strong deformation retraction from the filtration Δ(s,j₀+h) to A_h, for every 0≤h≤t. Here Δ is the maximal-factorization-length filtration of the preceding manuscript. In particular every relative homology group and persistent homology map in the prescribed filtration is realized.

**Proof.** Label the original n vertices 0,…,n−1. Let C be the collection of distinct nonempty facets appearing in any A_h. For F∈C put h(F)=max{h:F∈A_h}. A facet at any level where it occurs is still a facet at its last level, since the filtration decreases. Take

    j₀=1+max{|F|:F∈A₀}, U=j₀+t−1,
    B=U+1, P=B^(n−1), N=(B−1)(UP+1),
    p_i=N+B^i (0≤i<n).

For each F choose a nonnegative vector a_F with support F and sum j₀+h(F)−1 (e.g. ones on F and extra units at its least vertex). The a_F form a componentwise antichain. Indeed if a_F≤a_G, then F⊆G and h(F)≤h(G). If F≠G this contradicts maximality of F at A_{h(F)}.

The sums of at most U of the p_i have unique count vectors. Equality first implies equal total number of summands, since N>UP; then equality of base-B digits gives equality of counts, each at most U<B. Also any sum of more than U such terms exceeds U max p_i, since N>UP. Thus every value among the sums encoded by the a_F has a unique factorization over the p_i without imposing a length bound. The gcd of the p_i is 1: the first two have difference B−1 and p₀=N+1 is coprime to B−1. All p_i lie in an interval with largest less than twice smallest.

Set T=2U max p_i+1 and s=2T+1. Use original generators g_i=2p_i and one auxiliary generator

    y_F=s−Σ_i (a_F)_i g_i

for every F∈C. Every y_F is odd, exceeds s/2, and is larger than all the original generators. They are distinct by uniqueness of the encoded sums. The gcd of the full generating set is 1, hence it generates a numerical semigroup. All original generators are minimal by their size, and cannot use an auxiliary in their factorization. To express y_F using the other generators would require exactly one auxiliary y_G (parity and size), and original generators. Rearrangement gives

    Σ_i (a_G)_i p_i = Σ_i (a_F)_i p_i + Σ_i b_i p_i.

Uniqueness would force a_G=a_F+b, impossible by the antichain property for F≠G. Thus the whole generating set is minimal.

For a factorization of s, parity requires an auxiliary and size permits only one. Its residual is exactly the unique encoded original count vector. Hence the complete list of factorizations of s has supports F∪{y_F} and lengths j₀+h(F). A subset E of generators belongs to Δ(s,j) if and only if it is contained in the support of a factorization of s of length at least j: one implication adds the indicated copies of each generator to a maximum-length residual factorization, and the other deletes them. It follows that

    Δ(s,j₀+h) = union of simplices on F∪{y_F}, for F∈C with h(F)≥h.

The subcomplex on the original vertices is precisely A_h, because the facets of A_h occur among the selected F and all selected F belong to A_h. Each private vertex y_F is attached only to its own simplex on F. Map y_F to the least vertex of F, fixing every original vertex. This simplicial retraction is the same at every level; the identity and inclusion composed with retraction are contiguous at each level, by the simplex F∪{y_F}. The straight-line homotopy in that simplex gives the compatible strong deformation retraction. Void levels are void on both sides. This proves the theorem, including maps of relative pairs and persistence modules. ∎

For n=1, the only nonvoid level with a vertex is a point, and the assertion can also be obtained by adding an unused original generator to the construction (it will never occur in a factorization of s). A level consisting of the empty face alone cannot occur for s>0 and j≥0, since its presence implies a factorization of positive s of length at least j, which supplies a vertex in the same level.

## 2. Narrow-generator realization in one level

Every nonvoid finite simplicial complex K having at least two vertices is homotopy equivalent to Δ(s,d) for a numerical semigroup whose minimal generators all lie in [N+1,N+q], q<N, with every factorization of s of exactly length d. This simultaneously realizes the ordinary semigroup-ring divisor complex and the tangent-cone strand with standard degree d.

To see this, set d=1+maximum facet size, B=d, p_i=B^i, P=B^(n−1), q=2dP+1, N=(B−1)(dq+1), s=dN+q. For each nonempty facet F choose counts a_F of sum d−1 and support F. Take original generators N+p_i and private generators N+q−Σ_i a_{F,i}p_i. The private offsets are strictly larger than dP and at most q; their distinctness follows from unique base-B expansions. All generators are distinct, less than twice the minimum, and have gcd 1 by the first two originals. Since (d−1)(N+q)<s<(d+1)(N+1), every factorization has length exactly d. The offset sum q requires at least one private generator, since dP<q; two private offsets already exceed q. The residual base-B encoding is unique, so all supports are exactly the augmented facets F∪{y_F}. Retraction as above yields K. There are no faces of Δ(s,d+1). Taking larger N in the same congruence class gives arbitrarily large common shifts with the same realization. The case K a point is immediate; the empty-face-only complex is Δ(0,0), and the void complex occurs on a gap.

Thus the homology in the full Betti formula is genuinely unrestricted in homotopy type when the embedding dimension varies. The filtration version additionally controls every transition, not just the homotopy type of one strand.

## 3. Characteristic dependence for every prime

For every prime p choose a finite simplicial complex homotopy equivalent to the mapping cone of the degree-p circle map. Explicitly take a bottom cycle of 3p vertices a_i, a top triangle boundary on b_0,b_1,b_2, and a cone vertex c. For i modulo 3p, with j=i+1 modulo 3p, add triangles

    {a_i,a_j,b_(j mod 3)}, {a_i,b_(i mod 3),b_(j mod 3)}, {c,a_i,a_j}.

The first two triangles subdivide each square in the mapping cylinder of the covering of degree p from the bottom circle to the top circle. The third cones off the bottom circle. The reduced integral homology is Z/p in degree 1 and zero otherwise, by the mapping-cone sequence. Over characteristic p there is one-dimensional reduced homology in degrees 1 and 2, and over characteristic 0 or a different prime both are zero. Apply §2 to obtain a tangent-cone strand β_{2,d,s}=β_{3,d,s}=1 in characteristic p and 0 in characteristic 0. For every other strand the characteristic-p dimensions cannot be smaller than characteristic-zero dimensions, because integer simplicial boundary matrices have rank mod p at most rational rank. Hence the total β₂ and β₃ of this same semigroup are strictly larger in characteristic p than in characteristic 0. The comparison needs no assumption of Cohen–Macaulayness.

For p=2, the usual six-vertex projective-plane triangulation with facets 123,124,135,146,156,236,245,256,345,346 is a smaller witness. Our narrow construction has 16 minimal generators, d=4, s=401469, and exactly ten factorizations. Direct integer enumeration gives β_{2,4,401469}=β_{3,4,401469}=1 over F₂, and both zero over Q,F₃,F₅. This is a witness in a strand, not a census of the least embedding dimension for characteristic dependence.

## 4. Reproduction

[Exact Python realization and checker](../sims/realize_filtration37.py) reconstructs the original and auxiliary weights, enumerates possible residual count vectors, checks the literal filtration projections and computes ranks over Q and finite prime fields. Exact RP² and Moore-space examples verify the homology dimension changes, and 100 seeded nested filtrations test the general construction. The general theorems are the written proofs, not extrapolations from finite experiments. External novelty relative to older affine-semigroup realization theorems remains to be reviewed. No additional original-problem count is claimed.
