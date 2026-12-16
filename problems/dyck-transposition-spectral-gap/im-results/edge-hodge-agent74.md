# Exact edge-space Hodge certificate and stronger conjecture

Agent 74, 2026-12-09. Follow-up to [triangle–square–pyramid identity](hodge-excursion-agent74.md). Exact reduction and one-barrier result; general positivity is OPEN. No original solution claimed.

## 1. Edge context graphs and full Hodge operator

Let the basis set of a Schubert matroid be the r-subsets of [N] whose sorted coordinates are componentwise at most a fixed baseline w, with baseline prefix counts b(k). Let L be the unit-edge Laplacian and τ=min_e(C_e+2), where C_e counts common neighbors. Orient each exchange edge e=(X,i,j) from its higher endpoint X containing i to Y=X-i+j, i<j. Its gradient is f(X)-f(Y). Define B to be the vertex-edge signed incidence, T to have one oriented boundary row per triangle, and S one oriented boundary row per induced square. All rows use unit entries with the appropriate orientation, no normalization or triangulation. Define

M = B^t B + T^t T + S^t S - τ I.

For gradient g=B^t f the last two boundary operators vanish, so
g^t M g=||Lf||²−τ f^t L f.
Thus full edge-space positivity M⪰0 suffices for the vertex spectral gap ≥τ; it is stronger than the original vertex assertion. This is a genuine Hodge certificate, not a spectral calculation on vertices.

The entries have an explicit sparse form:
* For each fixed i<j, its context graph consists of all legal lower bases Y with j present and i absent; X=Y-j+i is automatically legal by shiftedness. Adjacent contexts differ by an exchange in the other N−2 slots. The graph itself is a Schubert minor (contract j, delete i), possibly with forced elements.
* Put the ordinary context Laplacian on each direction block.
* Add diagonal C_e+2−τ.
* Add symmetric +1 off-diagonal entries between distinct, disjoint downward transfers from the same X exactly when performing both would violate a prefix constraint. These are precisely the apex wedges of the induced square pyramids. No other entries occur.

Proof: B^t B contributes 2 on every edge and signed wedge products at every vertex. In a triangle, its oriented boundary adds 1 per edge and cancels all three wedge interactions. In an induced square, its boundary likewise cancels the four corner wedges and adds −1 between opposite edges in the same orientation direction. Every induced square has two directions, hence its opposite-edge contributions and diagonals are exactly the two context Laplacian edges. The remaining wedges in a shifted basis graph are exactly the two apex wedges of each five-vertex square pyramid (the four-slot classification in the first note). Both transfers are downward, hence their remaining off-diagonal sign is +1. A four-slot fiber cannot give a second square containing the same nontriangle wedge: in the octahedron there is exactly one square through that wedge; in the pyramid only the bottom wedges have such a square. This exhausts the matrix entries.

There is an especially simple diagonal formula:
M_{ee}=d(Y)+1−τ,
with d(Y) the graph degree of the LOWER endpoint. Indeed the neighbors of Y touching at least one of i,j are precisely its two completion/deletion cliques minus Y, with the neighbor X counted twice. Their union has size C_e+1 (the two cliques have sizes s,t with C_e=s+t−4). All other neighbors are the context graph. Add its degree d(Y)−C_e−1 to C_e+2−τ.

For Dyck, N=2m, r=m, τ=m+1, so the diagonal is d(Y)−m. This avoids explicit construction of the triangles or squares.

## 2. A rigorous full-Hodge one-barrier theorem

Suppose the sole nontrivial prefix barrier is |X∩A|≥u for a partition A,B with |A|=a, |B|=b; all bases have rank r. Claim: M⪰0, i.e. the stronger edge-space statement holds for every one-barrier Schubert family.

Only transfers from A to B can be downward and individually legal but jointly illegal. Such an apex X has k=|X∩A|=u+1. The transfer index set is a rectangle of k selected source slots and v=b−r+k available target slots. Its residual adjacency matrix is (J_k−I_k)⊗(J_v−I_v): incompatibility requires distinct sources and targets. Its eigenvalues are (k−1)(v−1), −(k−1), −(v−1), 1, omitting eigenspaces of zero dimension. If k<2 or v<2 it is zero.

For every edge of this rectangle the lower endpoint has occupancy u, and its direction crosses the barrier. Its completion and deletion clique sizes are N−r+1 and r+1 respectively (removing a selected B slot and adding an A slot can only loosen the barrier), giving C_e+2=N. Whenever the residual is nonzero, k,v≥2 and u<a, 0<r−u<b, 0<u, so the tight state has both within-A and within-B edges. A within-A edge at occupancy u has C+2=a−u+r; a within-B edge at occupancy u has C+2=N−u. Consequently N−τ≥max(b−r+u,u)=max(v−1,k−1). The diagonal surplus therefore compensates the whole residual rectangle at every apex X. Remaining directions have nonnegative diagonal and no residual. Adding the positive semidefinite context graph Laplacians proves the claim. This strengthens the earlier birth-death proof and is valid for arbitrary edge vectors, not just gradients.

## 3. Computational evidence and limits

[Diagnostic](../sims/edge_hodge_agent74.py) constructs M directly with integer entries. Fraction-free symmetric elimination (only positive pivots allowed; a zero diagonal must have zero remainder of its row) gives exact positivity for Dyck m=1,2,3,4, with edge counts 1,8,47,244 and ranks 0,4,43,240. The zero row rule is necessary for PSD and elimination by congruence is sufficient. Nonzero pivot updates are checked for exact divisibility.

Sparse floating-point tests for Dyck m=5,6,7,8 (1186,5536,25147,112028 edge variables) find no negative eigenvalue, with smallest positive eigenvalue approximately 0.803, 1.038, 1.269, 1.495. Floating-point tests for all 967 nontrivial Schubert baseline words of lengths 3..9 also find no negative eigenvalue (counts by length: 4,11,26,57,120,247,502). These are diagnostics, NOT rigorous general certificates or independent verification.

The local apex-only bound is false even with clone-invariant gradients as shown in the first note. Global context edges are essential. An obvious free-extension induction is also insufficient: splitting according to the first free element gives internal deletion and truncation Laplacians, plus bipartite core-to-base incidence A. Replacing the two internal Laplacians solely by their claimed gap times mean-zero projectors does not imply the desired result (already the reduced Dyck m=3 block bound is ~3.83495 rather than 4). One must retain additional structure, e.g. upper-layer control of the nonuniform core completion degrees. Do not treat this block relaxation as a proof.

## 4. Next target

Prove M⪰0 for multiple barriers, or find a genuine negative edge-space certificate and then restrict to gradients. The exact context-graph representation permits work on edge vector functions, signed incidence, and boundary repair rectangles without redoing author vertex computations. All original-source, gap, and priority statuses remain unchanged. No general theorem or novelty claim for the open positivity assertion.
