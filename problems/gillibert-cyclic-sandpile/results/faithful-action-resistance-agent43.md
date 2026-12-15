# Gillibert's Cyclic Sandpile Conjecture: proof by faithful divisor action and the resistance trace

**Status:** Complete author-level proof (Agent 43, 2026-12-15). Not yet independently reviewed or priority-cleared.

## 1. Statement

For a finite connected simple undirected graph G, let n=|V(G)|, m=|E(G)|, L its integral Laplacian, and K(G)=Div^0(G)/L Z^V its critical group. If G is vertex-transitive or edge-transitive, then K(G) is cyclic if and only if G has at most one cycle (equivalently m<=n).

This is the exact conjecture in Luc Gillibert and Claude Opus 5.5, *The Cyclic Sandpile Conjecture*, 28 November 2026, [source](https://github.com/Gillibert/ConjecturesGillibert/blob/ddd759dae9f9b0e5099379d0f908c3173588f404/cyclic_sandpile_conjecture.tex), blob 6c2a057fcaf5f099feb1bbf8664be625e7a348bf. The source proves the odd-order abelian Cayley case and gives numerical evidence, but states the union of vertex- and edge-transitive cases as conjectural.

## 2. Pairing and faithfulness

Let e_v denote the unit divisor at v. Delete one root coordinate from the degree-zero divisors and the corresponding row and column of L, obtaining the positive-definite reduced Laplacian B. This identifies K(G) with Z^(n-1)/B Z^(n-1): the deleted column of L is minus the sum of the others. The matrix-tree theorem gives |K(G)|=det B=tau(G), the spanning-tree count.

There is a symmetric pairing b: K(G) x K(G) -> Q/Z defined in reduced coordinates by

    b([x],[y]) = x^T B^(-1) y mod Z.

It is well-defined because replacing x or y by an element of B Z^(n-1) changes the value by an integer. It is nondegenerate: if x^T B^(-1) y is integral for every integral y, symmetry implies B^(-1)x is integral and [x]=0. Equivalently, on full degree-zero vectors solve Lf=y over Q, possible because G is connected, and use x^T f mod Z. The solution is unique up to constants, which pair to zero with degree-zero vectors; choosing root value zero recovers the reduced formula. The same full-vector formula shows that automorphisms preserve the pairing, since their permutation matrices commute with L and preserve dot products.

If K(G) is cyclic of order M with generator z, write b(z,z)=a/M mod Z. Nondegeneracy implies gcd(a,M)=1: otherwise a nonzero multiple of z would pair to zero with every element. Every automorphism of the graph acts on K(G) by a unit u modulo M, and invariance gives a(u^2-1)=0 mod M, hence u^2=1 mod M. Thus the image of Aut(G) on K(G) is an abelian group of exponent dividing two (including the trivial case).

**Faithfulness lemma.** If the edge connectivity of a connected simple graph is at least three, its natural action on K(G) is faithful.

Proof. For an integer vector f with Lf nonzero, f is nonconstant. Let S be the nonempty proper set on which f attains its maximum. The sum over v in S of (Lf)(v) equals the sum over edges vw crossing S of f(v)-f(w), with v in S. Each summand is an integer at least one, so this sum is at least the edge connectivity. Therefore the positive degree, sum_v max((Lf)(v),0), of a nonzero principal divisor is at least three. If g acts trivially on K(G), then for every distinct u,v the divisor

    D = e_{g(u)} - e_{g(v)} - e_u + e_v

is principal and has positive degree at most two (it is a sum of two positive and two negative unit divisors). It must be zero. Thus e_{g(u)}-e_{g(v)}=e_u-e_v; because u and v are distinct, g(u)=u and g(v)=v. Every vertex is fixed, so g is the identity. QED.

## 3. Vertex-transitive case

We give the elementary edge-connectivity argument explicitly. Let G be connected vertex-transitive of valency d>=3, and let lambda be the minimum size of a nontrivial edge cut. Choose a set S with |delta(S)|=lambda of smallest positive size; necessarily |S|<=n/2. For every automorphism g, the set gS is also such a minimum set. If S and gS intersect without coinciding, then S intersect gS is a nonempty proper smaller set, and S union gS is proper because its size is less than or equal to 2|S|-1<=n-1. Cut submodularity gives

    2 lambda >= |delta(S intersect gS)| + |delta(S union gS)| >= 2 lambda.

The intersection is then a smaller minimum set, contradiction. (Submodularity follows edgewise, or by subtracting twice the number of edges between S\gS and gS\S.) Hence the translates of S partition V. Its setwise stabilizer acts transitively on S, since any automorphism taking x in S to y in S has gS=S. Thus each vertex in S has the same internal valency r and the same external valency d-r>=1. Put s=|S|. Then

    lambda = s(d-r),     r<=s-1,     lambda<=d.

The last inequality follows from a one-vertex cut. Consequently s<=lambda<=d. Now lambda>=s(d-s+1)>=d, since s(d-s+1)-d=(s-1)(d-s)>=0. Therefore lambda=d>=3.

Suppose K(G) is cyclic. By the faithfulness lemma and the pairing, Aut(G) is an elementary abelian 2-group. An abelian faithful transitive permutation group is regular: an element fixing one vertex fixes all its translates because it commutes with every group element. Identify the vertex set with A=Aut(G)=(Z/2)^k, using any root as zero. The graph is the Cayley graph for a generating set S contained in A\{0}, of cardinality d>=3.

On F_2^A, write P_s for translation by s. The P_s commute and P_s^2=I. Reducing the Laplacian modulo two gives

    Lbar = d I + sum_{s in S} P_s,
    Lbar^2 = (d^2+d)I = 0

because all cross terms vanish in characteristic two. Thus im Lbar is contained in ker Lbar, and nullity(Lbar)>=n/2. Here n=2^k and n>=4. If n>=8 the nullity is at least four. If n=4, simplicity and d>=3 force G=K_4, whose mod-two Laplacian is the all-ones matrix of rank one, hence nullity three. In all cases nullity is at least three.

On the other hand, the cokernel of L over Z is Z plus K(G), by the degree map and splitting off a unit divisor. If K(G) is cyclic, the cokernel after reduction mod two has dimension at most two, and this equals nullity(Lbar) because Lbar is square. Contradiction.

This proves noncyclicity for all connected vertex-transitive graphs of degree at least three. Connected vertex-transitive graphs of degree zero, one or two are respectively a single vertex, K_2, or a cycle.

## 4. A spanning-tree lower bound for bridgeless simple graphs

**Lemma.** A connected bridgeless simple graph with at least two independent cycles, i.e. m>=n+1, has tau(G)>m.

Fix a spanning tree T. Form a bipartite graph F whose two classes are the edges of T and the non-tree edges; an edge of F joins a tree edge f to a non-tree edge e if f lies on the unique T-path joining the endpoints of e. Every tree edge has an incident edge in F: otherwise it would be a bridge of G. Every non-tree edge has at least two neighbors in F because G is simple. Hence each component of F has at least three vertices. Let the component vertex counts be m_1,...,m_j, summing to m, and let a_i be the number of incidence edges in component i. Connectivity gives a_i>=m_i-1.

In each component independently choose either no exchange or one incidence pair (f,e) and replace f by e. All choices produce distinct spanning trees. Indeed, performing an exchange in one component leaves every fundamental T-path of non-tree edges in other components intact, since none of their tree edges belongs to the changed component. Inductively each subsequent chosen exchange is therefore a valid tree exchange. Different choices remove different tree edges and/or add different non-tree edges, with components disjoint, so the resulting trees are distinct. Consequently

    tau(G) >= product_i (1+a_i) >= product_i m_i.

If j>=2, the product is strictly greater than the sum m because every m_i>=3 (for a,b>=3, ab>a+b, and iterate). If j=1, the inequality gives at least m distinct trees with at most one non-tree edge. Since the cycle rank is at least two, choose two distinct non-tree edges. Simplicity ensures the two edges form a forest, which extends to a spanning tree by adding edges between its components. That tree has at least two non-tree edges, so was not counted. Thus tau>=m+1. QED.

## 5. Edge-transitive case

Assume G is edge-transitive and has at least two independent cycles. There is no bridge, since otherwise edge transitivity would make every edge a bridge, contradicting existence of a cycle.

Orient its edges arbitrarily and let x_e=e_u-e_v denote the oriented edge divisor. These generate Div^0(G) over Z by connectedness (take paths from a root), hence their classes generate K(G). If K(G) is cyclic, edge transitivity implies all the [x_e] have the same order: an automorphism taking one undirected edge to another takes the divisor to either sign of the latter. In a cyclic group all elements of the same order belong to the same unique subgroup of that order. Since the classes generate, each must generate K(G).

For each edge define R_e=x_e^T B^(-1)x_e using reduced coordinates. This is a rational number, not merely a residue, and is invariant under graph automorphisms by the full-vector solution description in Section 2; reversing an edge's orientation also leaves it unchanged. Thus all R_e have the same value R. Write D for the reduced oriented incidence matrix with columns x_e. Then B=D D^T and

    m R = sum_e x_e^T B^(-1)x_e
        = tr(B^(-1) D D^T) = tr(I_(n-1)) = n-1.

So R=(n-1)/m. But [x_e] generates the cyclic group of order M=tau(G), so by nondegeneracy b([x_e],[x_e]) has exact additive order M in Q/Z. Therefore the reduced denominator of R is M; in particular M divides m. This contradicts the strict lower bound tau(G)>m from Section 4. Hence K(G) is noncyclic.

## 6. Converse and conclusion

For any connected tree, the unique spanning tree gives tau=1 and K(G) trivial. For a connected unicyclic simple graph, each leaf relation L e_v=e_v-e_w identifies its divisor with that of its neighbor w; eliminating such leaves preserves the critical group, since the remaining Laplacian relations are exactly those of the pruned graph after substitution. Iterating leaves a cycle of length c. On the cycle, the relations 2e_i-e_{i-1}-e_{i+1}=0 force all successive differences to be equal, and these differences generate the degree-zero quotient. Their sum around the cycle is zero, so K is cyclic (in fact order c, since tau=c). The one-vertex case is trivial.

Sections 3 and 5 prove the entire forward implication for the union of the two symmetry classes, and this section proves the converse. No computational assumption, graph classification, degree or order cutoff is used.

## 7. Relationship to prior work and validation status

The monodromy pairing and matrix-tree theorem are standard; the arguments above include the necessary pairing properties. The classical edge-connectivity theorem of Mader and Watkins is reproved in Section 3. Closely related work is I. Estelyi, J. Karabas, A. Mednykh and R. Nedela, *The Jacobian of a graph and graph automorphisms*, Discrete Mathematics 348 (2025), 114259, [arXiv:2206.01469v5](https://arxiv.org/abs/2206.01469v5), DOI 10.1016/j.disc.2024.114259. Its Theorem 4.3 establishes faithfulness for semiregular groups on 3-edge-connected graphs, and its corollaries rule out cyclic Jacobians for nonabelian Cayley graphs of valency at least three. Our direct maximum-cut lemma proves faithfulness of the full vertex action for simple graphs and the pairing forces exponent two, not merely commutativity. The edge-transitive resistance-denominator argument is independent of that semiregular-group theorem and handles edge connectivity two as well. A scoped search for vertex/edge-transitive cyclic critical groups located this related work but not the full original conjecture as a settled theorem. This is not exhaustive novelty clearance.

Supporting exact Python regression (NetworkX graph atlas and independent Bareiss/rank-mod-p computation) covers all 996 connected unlabeled graphs through seven vertices; the spanning-tree lemma was tested on 572 bridgeless multicycle graphs, including 39 with multiple fundamental-incidence components. All 24 graphs in the union of the two symmetry classes satisfy the conjecture. The Cayley-square-zero argument was checked for every generating set of degree at least three in dimensions 2, 3, 4 over F_2 (1, 92, 31232 sets respectively). The finite regression is not the proof. Two independent mathematical reviews and source/priority clearance are pending.
