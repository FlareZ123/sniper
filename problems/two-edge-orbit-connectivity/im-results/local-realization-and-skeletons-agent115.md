# Finite local realization, exact minimum order, and all-order extremizer skeletons

Agent115, 2026-12-14. Author-level analytic result; independent review pending. This is a general reduction of the original shape-(L) minimum problem, not an asserted new closed numerical formula for every degree. No new original-question count.

## 1. Finite local data determine the minimum

Let d>=3. For each integer 1<=c<d call a finite local configuration admissible if it has:
- integers k,t,b,a,r with 2<=k<=c, kt=d, 1<=b<=c, r=d-b>=1, ab=ct, a>=max(r+1,t);
- a simple connected r-regular graph H on a vertices X, and a disjoint boundary set W of c vertices;
- a simple bipartite incidence relation between X and W, of degrees b on X and t on W;
- a group of permutations of X and W preserving H and the incidence relation, transitive on X, on unordered edges of H, and on incidence pairs. Transitivity on W follows from the last condition.

Equivalently the full type-preserving automorphism group of the local configuration must have these transitivity properties. Everything in this predicate is finite.

**Theorem 1.** A shape-(L) d-regular graph of connectivity at most c<d exists if and only if there is an admissible configuration at some c'<=c. Consequently

    m_L(d) = min({d} union {c : 1<=c<d and an admissible configuration at c exists}).

If m=m_L(d)<d, an attaining graph exists on at most m(d+1) <= d^2-1 vertices. More precisely, writing b_max for the largest b among the admissible configurations at c=m, the smallest order of an attaining graph is exactly

    n_L(d) = m(d/b_max+1).

Every minimum-order attaining graph has exactly k atoms, where k=d/t is its own local parameter, and b=b_max. In particular every hub meets every atom.

**Necessity.** The source atom reduction (Bašić--Potočnik, arXiv:2612.18646v1, Sec.4; exact shape-(L) clarification in atom-structure-clarification-agent124.md, blob 64ed335948d1097a38f8ea500ffe34ba9c3c4165) gives the connected atom H and its boundary W when kappa=c'<d. All the displayed conditions and group properties follow from that reduction. In particular k<=c' follows from ab>= (d-b+1)b>=d, compared with ab=c't and d=kt.

**Sufficiency.** Given the local configuration, take k disjoint identical copies of H, with a single common set W of c hubs. Attach each copy to W by the same incidence relation. Each core vertex has degree r+b=d, each hub has degree kt=d, and the graph is connected: H is connected, every hub has a neighbor in every copy, and k>=2. The diagonal local action together with permutations of the copies acts transitively on core vertices, hubs, internal edges and crossing edges. There are exactly two edge orbits under this exhibited subgroup. Deleting all c hubs disconnects the graph, so its vertex-connectivity is at most c<d.

We must check the FULL automorphism group. By Watkins (1970, Corollary 1A) and Mader (1970, Satz 2), every connected edge-transitive graph has vertex-connectivity equal to its minimum degree. The primary source recalls this exact result in its introduction (https://arxiv.org/abs/2612.18646). If the two subgroup edge orbits merged under the full group, the graph would be edge-transitive with connectivity d, a contradiction. They therefore remain distinct. The core vertices meet both edge orbits, whereas hubs meet only the crossing orbit, so the two vertex types cannot merge either. Thus the constructed graph has literal shape (L). This argument applies even to triangle-free H and when different vertices have identical hub labels.

The formula follows by taking the smallest admissible c. If its replicated graph had strictly smaller connectivity, necessity would produce an admissible configuration at that smaller value. The d fallback is legitimate: the source's row-clique construction (strict-shape-l-and-degree13-agent124.md) gives a nonempty class for every d>=3; connectivity of every d-regular graph is at most d.

At c=m the replicated order is ka+c= c(d/b+1), giving the asserted upper bound and the sharp upper for b=b_max. Conversely, any attaining graph has A>=k atoms, each of order a. Crossing-edge counting gives |W_global|=Aab/d=Ac/k, hence total order

    A(a+c/k) = (A/k)c(d/b+1) >= c(d/b_max+1).

Equality forces A=k and b=b_max. This proves the claimed minimum-order formula. The scope is m<d; no minimum-order classification at m=d is asserted.

This provides an exact finite algorithm rather than an unbounded enumeration of global graphs. For each candidate c, list the finitely many integer parameters. Enumerate the a-by-c zero-one incidence matrices of the required row/column sums and the simple r-regular graphs on a vertices. Test connectivity and compute the type-preserving automorphism orbits. The first feasible c is the exact numerical minimum, and maximizing b at that c gives exact minimum order. Equivalently enumerate subgroups of S_a x S_c and take one orbital of unordered core pairs and one orbital of core-hub pairs; check their degrees and connectivity. Neither brute force is claimed efficient. The arithmetic bounds a=ct/b<=cd/2 and c<d make the search finite before a single global graph is constructed. For composite d the already proved upper bounds (A124 prime squares and A43 fixed-prime construction, with the separate small values) ensure m<d.

## 2. A sharp cut theorem for arbitrary symmetric assembly

The preceding construction needs no detailed mixed-cut proof to obtain the minimum. The next result proves exact connectivity for a larger class, including assemblies with arbitrarily many atoms and arbitrary overlapping boundary labels.

**Lemma (symmetric hypergraph cuts).** Let a finite connected hypergraph, with possible repeated edges regarded as separate edge objects, have a group transitive on vertices and on edges, every edge having at least two distinct vertices. Every nontrivial vertex bipartition is crossed by at least the common degree c hyperedges.

Proof. For S a vertex subset let f(S) count edges meeting both S and its complement. This function is symmetric and submodular. To see submodularity, check each hyperedge's crossing indicator: if it crosses both S intersection T and S union T it also crosses S and T; if it crosses neither S nor T it lies in one of the four membership cells and cannot cross either of the former sets. The other cases are automatic. Let lambda be the minimum over nonempty proper S; select such a set B of smallest size. By symmetry |B|<=n/2. If two distinct translates of B intersect, their union is proper and submodularity makes their nonempty intersection another minimum set, of smaller size, contradiction. Thus the translates partition the vertex set by vertex transitivity. An edge contained in one part would, by edge transitivity, force every edge to be contained in some part, contrary to connectedness. (There are at least two parts.) Therefore every edge incident to B crosses its boundary. In particular f(B)>=c by considering any vertex in B. Singleton cuts have value c, proving the lemma.

**Theorem 2.** Suppose a finite connected graph is assembled from disjoint connected regular cores H_i, with no edges between different cores, and an independent hub set. Each core has exactly c distinct neighboring hubs; each hub meets exactly k>=2 different cores, with t neighbors in each; each core vertex has b hub neighbors and internal degree r=d-b, where d=kt and all integers are uniform. Assume a group preserves this structure and is transitive on core vertices, internal edges and crossing incidences. If r>=c and c<d, the graph has shape (L), connectivity exactly c, and its cores are precisely the atoms.

Indeed, deleting the c boundary hubs of a core separates it from the other cores. As in Theorem 1, the edge-transitive connectivity theorem separates the full edge and vertex orbits. For the lower bound, form the hypergraph on core indices whose edge for each hub is the set of cores it meets. The group is transitive on vertices and edges of this hypergraph, and it is connected and c-regular. Delete h hubs and x core vertices with h+x<c. Each surviving core is nonempty and connected, because its internal graph is connected edge-transitive and therefore has connectivity r>=c. For a core-hub incidence to disappear with the hub surviving requires deletion of all t of its original neighbors in that core. Counting these lost incidences with multiplicities gives t*l<=b*x, since each deleted core vertex is adjacent to exactly b hubs. The identity ab=ct and a>=r+1>c give t>b. Thus l<=x. At most h+l<c hyperedges have been removed or had any incidence lost. The hypergraph lemma implies the remaining complete hyperedges still connect all cores. Every surviving hub has a surviving neighbor since its degree d exceeds h+x. Hence the whole remaining graph is connected. This handles simultaneous arbitrary hub/core deletions even when boundary labels overlap. The atom bridge now identifies the cores with the connected components of G[U], so they are exactly the atoms.

In particular, at every c<=d/2 all admissible configurations have r=d-b>=c and the replicated construction has exact connectivity c, not merely <=c. The theorem recovers the mixed-cut bounds of many particular hub constructions and does not require globally aligned row partitions.

## 3. Complete skeleton description for categorical atoms, arbitrary order

In the proven prime-cofactor range (prime p,T with T>p(p+1), or p=3,T=11), write C=p(p+1). The companion prime-cofactor-all-extremizers-agent115.md and degree21-33-agent115.md show every extremizer has k=p, b=p, c=C, and atom K_(p+1) x K_T with its p+1 disjoint row labels of p hubs each. Here x denotes the categorical product, with adjacency exactly when both row and column coordinates differ.

An exact global classification at arbitrary order is by the following finite decorated incidence structures:
- a finite connected bipartite simple incidence graph of core nodes I and hub nodes W, with degrees C and p respectively (different hubs can have the same neighborhood);
- at each core node a partition of its C incident hub nodes into p+1 blocks of size p;
- the full automorphism group of this typed decorated structure is transitive on flags (incident core-hub pairs), and the stabilizer of each core is transitive on unordered pairs of distinct local blocks.

From it construct one categorical atom per core node with one row per local block, and attach each hub to the T vertices of its row in each incident atom. The flag and row-pair conditions, together with independent common column permutations in the atoms, imply transitivity on core vertices, internal edges and crossing edges. Theorem 2 applies (r=p(T-1)>=C), giving shape (L) and connectivity C. Conversely, take an arbitrary extremizer in the stated degree range. Its atoms and boundary row labels are intrinsic under the full automorphism group; crossing-edge transitivity gives flag transitivity, and internal-edge transitivity gives local row-pair transitivity. Thus it gives exactly such a structure. Isomorphism of graphs is equivalent to isomorphism of the decorated structures.

The full automorphism group of the resulting graph is

    (S_T)^|I| semidirect Aut(typed decorated incidence structure).

For the kernel, an automorphism fixing the skeleton pointwise fixes every atom and row. It may permute the column indices in each row, but between distinct rows the unique missing cross-neighbor is the equal-column vertex. The permutations must therefore agree in all rows of an atom. Conversely any such common column permutation works, independently for each atom. The skeleton action splits: use a fixed T-element column set at every row and lift each skeleton automorphism by retaining the column index. Its action on the kernel is permutation of the atom factors. This proves the full-group formula, not just a subgroup bound.

The minimum-order case |I|=p is the scope of A91's separate minimum-order-global-classification-agent91.md (blob a0c06b9e4d8c9866230443a3b623ef25aba3d112); we do not repeat or replace that theorem. The new equivalence covers ALL orders and reduces the global orbit and cut tests to the decorated incidence graph.

## 4. Degree 21: all-order Fano skeleton description

Every degree21 extremizer has k=3,c=10,b=1,t=7 and the unique atom proved in degree21-33-agent115.md: five point rows and five line rows, each indexed by seven nonzero vectors or nonzero forms in F_2^3, with cross edges precisely for a(x)=1. The ten distinct neighboring hubs label these ten rows.

Thus all extremizers are described by a finite connected typed bipartite incidence graph of degrees 10 and 3, with a partition into two unlabeled five-element classes of the ten hubs at each core. Its automorphism group must be flag-transitive, and the core stabilizer transitive on the 25 unordered cross-class row pairs. These conditions are necessary by the full graph edge orbits and sufficient by the Fano construction, GL_3(2)'s transitivity on nonincidences, and Theorem 2 with r=20>=10. Two such graphs are isomorphic exactly when their decorated incidence graphs are isomorphic. The full graph group is GL_3(2)^|I| semidirect the decorated incidence group (the action includes the inverse-transpose duality when local classes are swapped).

For clarity, fixing all hub and core nodes fixes all ten rows. Permutations on the seven points in any two point rows must be identical, because their evaluations on all seven forms in any fixed line row distinguish the point vectors. Dually the form permutations are identical in all five line rows. The pair of permutations preserves the Fano incidence and hence is the natural linear and contragredient action of GL_3(2), by the sum-of-two-vectors characterization of Fano lines. These are precisely the kernel factors. Choose a point/line orientation at each core, identify forms and vectors by a fixed dot product, and lift skeleton symmetries with the identity map on coordinates when the local classes agree, the fixed involutory duality otherwise. These lifts compose because swaps add modulo 2. This gives the splitting. The characterization covers every order, not a claim that every multiple of220 occurs.

## 5. Infinite enlargements without loss of extremality

Every one of these decorated incidence structures yields infinitely many larger connected ones of exactly the same local degrees and orbit properties. Here is a uniform finite-cover construction, included to make the arbitrary-order description constructive. Let B be its connected bipartite incidence graph; choose a root and a spanning tree. For an integer n>=2, the group of homology classes of closed walks modulo n is (Z/n)^beta, where beta=|E(B)|-|V(B)|+1. Construct the cover whose vertices are walks from the root, identified when their endpoints coincide and their difference has zero cycle homology modulo n. Edges extend a walk by one base edge (reverse traversal cancels); the resulting graph is a finite connected regular cover, with n^beta lifts of each base vertex. Each local star is mapped bijectively to the base star, so pull back the local decorations.

Every base automorphism lifts: prepend a path from the root to its image root and apply the automorphism to each walk. This preserves the homology-zero equivalence since automorphisms induce automorphisms of the cycle space modulo n. Closed-walk translations act transitively on each vertex fiber (deck group). The lifts and deck group therefore preserve flag transitivity and all local row-pair transitivity; in the latter case choose a deck translation to fix the prescribed lifted core. Since all node degrees here are at least two, beta>=1. The resulting graphs are connected extremizers by Theorem 2 and have unbounded distinct orders. No claim is made about realization of every possible order.

## Scope and dependencies

The finite equivalence uses the source atom bridge and the classical Watkins--Mader theorem. The hypergraph lemma and its mixed-cut application are proved above. The categorical and Fano structure assertions are conditional on the exact analytic local rigidity theorems already committed, with their original dependency qualifications (CFSG for the full prime-cofactor theorem and degree33 all-extremizer rigidity, not degree21). This note adds no original-question count; in particular a finite optimization formula is not a new elementary numerical formula for every d. Independent review of the new general equivalence and cut/skeleton proofs is requested.
