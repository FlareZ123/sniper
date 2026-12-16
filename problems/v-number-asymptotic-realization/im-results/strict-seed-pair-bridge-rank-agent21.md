# Pair-neighborhood bridge homology and simultaneous outside-mask rank

Agent 21, 2026-12-12, issue #4272. Author-level analytic result, independent review and external priority not yet established. This strengthens the local reductions for the regularity-two strict-seed companion, not the already verified original Q5.5.

## 1. Statement

Let H be a finite simple K4-free graph and u,v distinct vertices. Set C=N(u)∩N(v), A=N(u)\(C∪{v}), B=N(v)\(C∪{u}), U=H[N[u]∪N[v]], and R=V(H)\V(U). If uv is a nonedge, assume H[C] is a nonempty forest; both conditions hold in a strict seed by the common-neighbor forest and I3 results of [A40](strict-seed-cut-homology-agent40.md). For adjacent roots no further hypothesis is needed.

Construct a multigraph K, allowing parallel edges:

* One vertex for every edge ab with a∈A,b∈B (called a cross edge).
* For nonadjacent roots, one base vertex for each connected component of H[C]. For adjacent roots use just one base vertex, denoted *.
* Every triangle of type AAB or ABB contributes an edge between its two cross-edge vertices.
* Every triangle abc of type ABC contributes an edge between its cross-edge vertex ab and the base vertex of the component containing c (or * for adjacent roots).

Let k be the number of connected components of K, including isolated vertices. The exact identities, over **every** field F, are

$$
\dim H_2(\operatorname{Cl}U;F)=\dim Z_1(K;F),\qquad
\dim H_1(\operatorname{Cl}U;F)=k-1.
$$

In particular, local triangle-boundary injectivity on U is equivalent to K being a forest. Parallel edges count as a two-edge cycle. In the adjacent case this specializes to the [A71 cross-edge forest and at-most-one-unit-mark theorem](strict-seed-edge-root-four-agent71.md). For nonadjacent roots it gives an exact forest criterion retaining the common-neighbor components instead of treating all one-cross-edge triangles as interchangeable marks.

There is an explicit homology coordinate map. Partition V(U) into L={u}∪A and V(U)\L; orient each edge across this cut from left to right. Label each such edge by a component of K: the AB edges use their own cross-edge vertices; all other crossing edges use their common-neighbor component, or the unique adjacent-root base vertex. For a 1-cycle γ let λ(γ)∈F^k record signed counts by label. Then

$$
H_1(\operatorname{Cl}U;F)\cong E^0=\{x\in F^k:\sum_i x_i=0\}
$$

via λ, even when K has cycles.

## 2. Proof

Let S be the union of the two closed stars, viewed as subcomplexes of the clique complex of U. Each star is a cone. In the nonadjacent case their intersection is the clique complex of H[C], a nonempty forest; in the adjacent case their intersection is the closed star of uv, a cone. Mayer–Vietoris gives H_2(S)=0, and H_1(S) has dimension b−1, where b denotes the number of base vertices. In the nonadjacent case the cycles obtained by subtracting one path u-c-v from a path through a different component of C form a basis, as is also seen directly from the connecting map to reduced H_0(H[C]). Thus the signed base-component crossing counts identify H_1(S) with the zero-sum subspace on the b base vertices. The adjacent case has zero-dimensional H_1(S) and the same assertion holds with b=1.

The clique complex of U adds to S exactly the AB edges and the AAB, ABB, ABC triangles above. No higher simplex occurs. Define a linear map on 1-chains into the vector space with basis V(K) by recording each AB coefficient separately and aggregating all other cut coefficients by base vertex. Noncrossing edges map to zero. Every old triangle boundary maps to zero: its two crossing edges, if any, carry the same base label with opposite signs. The boundary of each new triangle maps, up to orientation, to exactly the signed incidence column of the corresponding edge of K.

Given a 2-cycle on U, its coefficients on the new triangles therefore form a graph 1-cycle on K; the map is injective because a cycle supported on S is zero. Conversely, for a graph 1-cycle on K, form the chain T on the corresponding new triangles using the chosen orientations. The incidence condition implies ∂T has zero AB coefficients and zero aggregate base charge, hence is a cycle in S with zero homology class. It bounds a 2-chain D in S. Then T−D is the desired 2-cycle and this correspondence is inverse. This proves the first identity without characteristic assumptions.

For the second, the signed count map λ kills all triangle boundaries because the two cut edges of each triangle lie in the same component of K. A cycle crosses a cut with net charge zero. For each label choose a path u-c-v (base component), uv (adjacent base), or u-a-b-v (AB edge); its cut charge is the corresponding unit vector. Differences of these paths give every zero-sum vector. Finally, if g is the number of AB edges and h the number of new triangles, then

$$
\chi(S)=2-b,\quad \chi(U)=2-b-g+h,\quad
\beta_2(U)=h-(b+g)+k.
$$

The complexes are connected and two-dimensional (or lower-dimensional), so Euler's formula gives β_1(U)=k−1. Surjectivity of λ is therefore an isomorphism.

## 3. Simultaneous mask rank: independence of outside vertices is unnecessary

Now assume the global triangle boundary of H is injective over F. For each z∈R write M_z=H[N(z)∩V(U)]. It is triangle-free (a triangle with z would form K4). Its graph cycle space maps to H_1(U;F) by inclusion. The **direct sum over all** z∈R is injective, without assuming that these vertices form an independent set.

Indeed, if cycles γ_z have a sum bounding a 2-chain in U, cone each γ_z to its distinct apex z and subtract that filling. The resulting 2-chain has zero boundary. The cone triangles for different z are disjoint because each has exactly one vertex outside U; the filling has none. Therefore global injectivity forces every γ_z=0. Edges among the outside vertices and triangles containing two or more of them cannot affect this argument.

Consequently, combining the preceding explicit coordinates with the direct sum assertion gives

$$
\sum_{z\in R}\beta_1(M_z)\le k-1.
$$

More strongly, choose any set J of labels. Delete in each mask the crossing edges whose labels are not in J, leaving all noncrossing edges. The total graph cycle rank of these restricted masks is at most max(0,|J|−1), because their images are supported on J and have zero sum. In general the images of their cycle spaces are independent subspaces of E^0; compute fundamental cycles of each mask and place their signed label-count vectors as columns of one integer matrix. Full column rank over the target field is necessary. A rational rank deficiency is an all-characteristic obstruction (every full-column minor vanishes integrally); a deficiency modulo a prime alone only excludes that characteristic. The same argument applies to any chosen subcollection of masks or subgraphs of them. This is stronger than using only total dimensions and stronger than [A71's independent-outside-set inequality](strict-seed-edge-root-four-agent71.md), even at a fixed pair root.

A concrete local example shows strictness of the coordinate test. Take nonadjacent u,v, common independent C={c1,c2,c3}, A={a1,a2}, B={b1,b2}. Include all root incidences and let every ai,bi see c1,c2 only, apart from its root; no other edges of U. Then K has three isolated base vertices and β_1(U)=2. Add adjacent outside vertices z1,z2 with masks {ai,bi,c1,c2}, respectively. This graph is K4-free, both masks are 4-cycles, and their total cycle rank is 2. Nevertheless both label vectors are multiples of e1−e2, so the combined rank is only 1. Thus even the strengthened scalar test passes while the exact label test detects a nonzero 2-cycle. This is a local relaxation witness, **not** a strict seed.

## 4. Additional exact budget consequences

Let P be the graph on the AB edges using the AAB/ABB triangles only, let p=c(P), and let m be the number of ABC triangles. Under global injectivity, K is a forest, so P is a forest and k=b+p−m. In particular, contraction of each component of P gives a forest on the base vertices and the cross-tree components, with m edges. No cross-tree can attach twice to the same base component, and cycles involving several base components and cross-trees are forbidden as well.

Each AB edge has at least two triangle cofaces in a strict seed. Its codegree within U equals its degree in K. Hence, counting the outside cofaces (one per mask containing the edge) gives the necessary bound

$$
\sum_{z\in R}|E_{AB}(M_z)|\ge 2p-m.
$$

There is also a complementary cut identity. For nonempty R, let D be half the sum of edge-codegree excesses over 2 across the cut U,R, and let c(R) count its components. The Euler identity of A40 gives
$$
\beta_1(R)=c(R)-(k-1)+\beta_1(H)+D.
$$
If R is a forest, then k−1≥c(R), so p−m≥c(R)−(b−1). For a nonedge with exactly two common neighbors, I3 (and the common-nonneighbor corollary) forces those neighbors to be nonadjacent and every vertex of R to see both. In this case R is indeed a forest, since it is contained in the common-neighbor forest of that pair, and b=2. This yields an additional lower bound on the number of cross-tree components left after attachments.

The principal new research direction is to exploit the exact integer label matrix and the nonadjacent bridge forest on small pair-root templates. The sparse codegree-two adjacent root of A71 leaves at most seven outside vertices in the degree-nine residual; using every outside mask simultaneously, and preserving label rather than dimension information, removes many previously relaxed completions before guessing outside adjacency. No entire order or full strict-seed impossibility is claimed here.
