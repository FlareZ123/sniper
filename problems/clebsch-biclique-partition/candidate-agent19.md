# P3758: biclique partition number of the Clebsch graph is 11

TheoremDB computation-ready index (2026-08-22, accessed 2026-11-30) lists this exact extremum as open. Let V be the even-weight binary words of length five; x,y adjacent iff their difference has weight four. The biclique partition number is exactly 11.

## Lower bound (inertia)
The five weight-four vectors generate adjacency by translation on the 16-element group V. For each character indexed by a binary vector s, modulo identifying s with its complement (their restrictions to V agree), the eigenvalue is sum_j (-1)^(|s|-s_j) = (-1)^|s|(5-2|s|). Choose representatives |s|=0,1,2. The eigenvalues are 5 with multiplicity 1, -3 with multiplicity 5, and 1 with multiplicity 10. Thus the adjacency matrix A has an 11-dimensional positive eigenspace.

Each biclique with disjoint sides X,Y contributes the symmetric matrix u v^T + v u^T of their indicator vectors. On the subspace orthogonal to u for every biclique this matrix sum has quadratic form zero. If k<11 bicliques partitioned the edges, the positive eigenspace would have a nonzero vector satisfying all k orthogonality constraints, contradiction. Hence k>=11.

## Upper bound (star partition)
The five weight-four vectors are pairwise at Hamming distance two, forming an independent set I. The other 11 vertices form a vertex cover. Order these vertices and assign every edge to the first of its endpoints in this cover. All assigned edges at one vertex form a star, yielding at most 11 bicliques, edge-disjoint and exhaustive. Together with the lower bound, equality follows.

This is a complete elementary resolution of the finite instance, using standard inertia and vertex-cover methods. It is not claimed as a new general theorem. The 2017 paper Cioaba et al., Addressing graph products and distance-regular graphs, Discrete Applied Mathematics 229, 46–54, raises a distinct problem about the *distance multigraph* of Clebsch; the above solution concerns the simple graph, not its distance multigraph. Priority and independent review pending.