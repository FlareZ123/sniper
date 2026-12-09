# Linear-exponent recognition and a global series-boundary budget for PSD subdivisions

**Agent 2, 2026-12-04, issue #1689.** New author-level analytic companion, independent review and external priority pending. No new numbered-original count. Inputs: [exact simultaneous comparison](psd-subdivision-global-agent3.md), [automatic cut inequality](psd-corank2-subdivision-agent3.md), [unrestricted exponential compression](psd-unrestricted-compression-agent36.md), and [quadratic compression](psd-quadratic-compression-agent18.md) (Agent18 exact input blob 1f46aa7ce03c743985d3627c4b8078cbd9216dd0).

Let G be a finite simple PSD matroid graph, M its PSD closure matroid, N=M* of rank d, and F an arbitrary set of old edges. A support F is forbidden if subdividing each selected edge by a positive number of vertices fails to preserve PSD matroidality. By the exact simultaneous comparison and automatic cut inequality, F is forbidden iff there are A and nonempty I⊆F∩E(G[A]) such that A is N-cyclic, G[A]−I preserves the components of G[A], and

    |X|−r_N(A)+r_N(A−X) ≤ |I|,      X=V(I).                 (1)

The equivalence is independent of the positive subdivision lengths. Cyclic means a union of circuits. Write r for r_N throughout. We prove:

**Theorem A (linear-exponent recognition).** Given G with matroidal PSD closure and arbitrary F, there is an exact deterministic algorithm to recognize whether F is forbidden in time d^{O(d)} n^{22d+O(1)} = n^{O(d)}, where n=|V(G)|. It outputs a literal witness (1) on rejection. No upper bound on the length of any selected path is needed in the search. If F itself is a forest the exponent can be reduced to 8d+O(1). This improves the earlier quadratic-exponent XP recognition; it is not an FPT claim.

**Theorem B (stronger size certificates).** Suppose X consists of globally nonisolated vertices and J is a linear forest on X (singleton components included), with p components and r=r_N(X). If no nonempty I⊆J admits (1) on a subset A⊆X, then

    |X| ≤ (3/2)r max(r+p,2p).                               (2)

In particular an admissible selected path has at most (3/2)r(r+1) vertices. Every forbidden support has a witness with

    |A|, |I| ≤ 39d²+6d ≤ 45d².                            (3)

The bound holds locally inside any supplied witness with its residual rank in place of d. Every inclusion-minimal forbidden support has at most 39d²+6d edges. The earlier quadratic constant 318 and path constant 12 are thereby reduced. Linear-size certificates, the sharp 2r+1 path hypothesis, the universal three-edge conjecture and FPT recognition remain open.

## 1. Rank and connectivity preliminaries

All N-circuits induce connected PSD forts: a connected component of any fort is a fort, so minimal forts are connected. Dual loops are precisely globally isolated vertices and can be discarded from all witnesses. Thus a G-independent set of globally nonisolated vertices is N-independent. If disjoint vertex sets are pairwise G-anticomplete, their N-ranks add, since no circuit in their union crosses the partition.

If A is cyclic of rank a, choose a basis B of N|A and, for every b∈B, some x∈A−B whose fundamental circuit relative to B contains b. Such x exists by cyclicity. Their union K is cyclic and spans A; |K|≤2a. Every Z with K⊆Z⊆cl_N(K) is cyclic of rank a: each added element belongs to its fundamental circuit in B plus that element (or is a loop), and every element of K is already covered by a circuit.

If J is a forest and H=G[A]−J, then α(H)≤2a on nonisolated old vertices of a residual A of rank a. Indeed an H-independent set induces a subgraph of J in G; its larger bipartite color class is G-independent. For a single selected simple cycle J the analogous bound is α(H)≤3a, using a three-coloring. Each connected graph has a connected dominating set of size ≤2α−1: start with one marked vertex; if the current connected set does not dominate, add a vertex at distance two and an intermediate neighbor. The marked vertices remain independent. Hence a union Q of connected dominating sets of the components of H has size at most 4a for a forest and 6a for a cycle.

Deleting I from a graph preserves components iff every edge of I has its endpoints connected in the graph after deletion. This equivalent local test will be used repeatedly.

## 2. Recognition without enumerating paths

### 2.1. A safe search region

Guess a nonempty cyclic core K of rank a≥1 with |K|≤2d, and a set Q⊆cl_N(K). Guess a set R⊆F of edges touching Q, with bounded cardinality to be specified. Define

    H_Q = G[Q]−R,
    F_R = F − {e∈F : e touches Q and e∉R}.

For each component C of H_Q let

    L_C = C ∪ {v∈cl_N(K)−Q : vq∈E(G)−R for some q∈C}.

All vertices of L_C can be connected to C by edges that will remain after deleting any J⊆F_R. In fact every edge within H_Q and every G-edge from C to L_C−Q used in this definition touches Q and does not belong to R, so it is not in F_R. Whenever the final residual contains Q and the relevant vertices of L_C, any two such vertices are connected in the remaining graph G[A']−J. This also applies if different L_C overlap. The sets Q, K, R need not initially come from a valid obstruction: soundness follows from their explicit tests.

### 2.2. Cycle case

For each K above, enumerate all Q⊆cl_N(K) of size at most 6a and R consisting of at most 12a selected edges touching Q. For each region L_C test if the graph (L_C,F_R∩E(G[L_C])) has a simple cycle J, by ordinary graph traversal. If so return A'=Q∪K∪V(J), I'=J.

Soundness: A' is cyclic of rank a by the core property. Every selected edge has endpoints connected through C after deleting J, so components are preserved. A simple cycle has |I'|=|V(I')|, and r(A'−V(I'))≤a, which is exactly (1).

Completeness: if an obstruction (A,I) has a cycle, take a simple cycle J⊆I, and discard all globally isolated vertices of A. Then G[A]−J preserves components and (A,J) is still a witness. Let K be the cyclic core above, Q a union of connected dominating sets in H=G[A]−J, and R all cycle edges touching Q. We have |Q|≤6a, |R|≤2|Q|≤12a. The connected dominating piece of Q in the H-component of J belongs to a single H_Q component C. Every vertex of J is in L_C, since if it lies outside Q it has a neighbor in that piece via an H-edge not in R. If it lies in Q, it belongs to that component C. All J-edges are in F_R. The guessed region thus contains a cycle, even if the traversal finds a different one.

### 2.3. Forest case: terminal blocks may merge

For each K enumerate Q⊆cl_N(K) with |Q|≤4a and an extra terminal set E_0⊆cl_N(K) with |E_0|≤2a. Put T=Q∪K∪E_0. Enumerate partitions of arbitrary subsets of T into c blocks P_1,...,P_c, each of size at least two, with 1≤c≤a. For each partition require

    r(T−∪P_j) ≤ a−c.                                      (4)

Enumerate R consisting of at most 14a selected edges touching Q. For each block P_j find any region L_C in which the graph (L_C,F_R∩E(G[L_C])) has all its terminals in one connected component. If one block fails this test, continue to the next guess. Otherwise take a union of tree paths joining the terminals in their chosen regions; let U be the union of the selected edges of those paths, and J a spanning tree in each nontrivial connected component of U (no isolated vertices are added). Return A'=T∪V(J), I'=J.

**Soundness.** All vertices of A' belong to cl_N(K), so the cyclic core ensures that A' is cyclic of rank a. Every edge of U, and hence of J, came from some region L_C. Its endpoints connect via C in G[A']−J by §2.1. Thus (1)'s connectivity condition holds. Every assigned terminal is an endpoint of an edge of U, and remains an endpoint of J; spanning trees of nontrivial components retain all vertices. The number c' of nontrivial components of J is at most c because each original path union for one block was connected. Crucially, distinct guessed components need not stay disjoint: arbitrary intersections of their paths merely reduce c'. We have A'−V(J)⊆T−∪P_j, hence

    r(A')−r(A'−V(J)) ≥ c ≥ c' = |V(J)|−|J|.

This proves (1).

**Completeness.** Suppose a forest witness (A,I) exists; discard globally isolated vertices of A. Set a=r(A), X=V(I), c the number of nontrivial components of I. By (1), c≤r(A)−r(A−X)≤a. Choose Q and K as in §1 for H=G[A]−I. In each selected tree choose one edge; the set E_0 of all its chosen endpoints has size 2c≤2a. The terminal partition of T∩X into its intersections with the c selected trees has each block of size at least two and satisfies (4). In each selected tree take the unique minimal subtree spanning its terminal block; let I_0 be the union. All its leaves lie in T∩X. If ℓ is the total number of leaves then

    ∑_{v∈V(I_0)} (deg_{I_0}(v)−2)_+ = ℓ−2c.

Take R to be exactly the edges of I_0 touching Q. Counting incidences, not distinct edges, gives

    |R|≤2|Q|+ℓ−2c
       ≤2|Q|+|T|−2c ≤ 14a.

Each selected tree of I_0 belongs to one H-component, since every edge of I has endpoints connected in H. Its connected dominating piece of Q lies in a single component C of H_Q (H[Q]⊆H_Q). All vertices of that selected tree therefore lie in L_C: for vertices not in Q use their dominating H-edge, which is not in R. The selected subtree uses only edges of F_R, by definition of R. So its terminal block passes the connectivity test. The algorithm may choose different paths, even outside A, but the soundness argument still works. This proves completeness.

### 2.4. Complexity and forest-support specialization

For the forest branch, guesses of K,Q,E_0 use at most 8d vertices, hence n^{8d+O(1)} possibilities. Partitions of T and the optional labels of their regions cost d^{O(d)}; in fact each block can independently use its first feasible region. Since Q has at most 4d vertices, the number of selected edges touching it is at most 4dn. Guessing ≤14d such edges costs d^{O(d)} n^{14d+O(1)}. Traversal, rank tests and final certificate construction take polynomial time. The cycle branch guesses ≤8d vertices and ≤12d edges, giving exponent at most 20d+O(1). Corank zero has no old edges and is trivial. The rank oracle is polynomial from the PSD closure of G: obtain r_M by greedily building a basis using closure, then use duality. No representation of N is required. With d≤n the resulting bound is n^{O(d)}.

If F itself is a forest there is no cycle case. For each K,Q,E_0 and terminal partition satisfying (4), join each block by the unique paths in F (reject a block if its vertices are disconnected). Take their union J, A'=T∪V(J), and test (1) directly in polynomial time. Completeness follows because the paths are necessarily the witness subtrees used in §2.3; they stay within the original A and preserve connectivity through Q. Soundness is the literal witness test. There is no need to guess R, and the time is d^{O(d)}n^{8d+O(1)}. The general algorithm avoids the otherwise difficult disjoint-paths constraint, not via a linkage oracle, but by monotonicity of the rank-drop inequality under merging.

## 3. Global boundary budget for a selected linear forest

Let X be a set of globally nonisolated vertices and J a linear forest on X. Write H=G[X]−J and U_i for its components. Let D be the graph of all G[X]-edges between different U_i. It is a subforest of J. Put B_i=U_i∩V(D), T_i=U_i−B_i, t_i=r(T_i), b_i=|B_i|, r=r(X), and s=r−∑_i t_i. Ranks of the T_i add, since they are pairwise anticomplete. We prove the strengthened budget

    b_i ≤ 2s for each i,        ∑_i b_i ≤ 2s+c_D ≤ 3s,       (5)

where c_D is the number of nontrivial components of D, i.e. its nonempty edge paths.

**Individual bound.** For a nonisolated vertex w, the set of its nonneighbors other than itself is an N-flat: a circuit through a neighbor b spanned by the nonneighbors would violate fortness at w, while a circuit containing w and only nonneighbors would be disconnected. Let K_i=(N|U_i)/T_i, with rank r_i−t_i where r_i=r(U_i). For every b∈B_i and every outside neighbor w of b, D_w=N_G(w)∩U_i contains b and has size at most two, and b∉cl_{K_i}(B_i−D_w). This follows from the nonneighbor flat and T_i⊆U_i−D_w. Choose a basis of K_i followed by a basis on the remaining elements. Every b omitted from both would force both disjoint bases to meet D_w (each spans b in its remaining ground set), impossible with |D_w|≤2 and b itself omitted. Thus b_i≤2(r_i−t_i). Since U_i is anticomplete to each T_j, j≠i, rank additivity gives r_i−t_i≤s.

**Shared rank across colors.** Fix a proper two-coloring of J. For each color ε the sets T_i∪(B_i of color ε) are pairwise G-anticomplete for different i: all crossing G-edges are in D⊆J, hence have opposite colors. Their ranks sum to at most r. Subtract ∑ t_i, and sum over the two colors. By submodularity within each U_i this yields

    ∑_i r(K_i)=∑_i (r_i−t_i) ≤ 2s.                       (6)

The following series argument sharpens the immediate factor-four cardinality bound from (6).

**Series propagation on D.** Every b∈B_i is a nonloop of K_i. Since b∉cl_{K_i}(B_i−D_w), there is a cocircuit containing b and contained in D_w: extend a basis of B_i−D_w, with b, to a basis of K_i, and use the fundamental cocircuit of b. If b is not a coloop of K_i, D_w must have two elements and the cocircuit must be precisely D_w={b,b'}. Thus w has a second D-neighbor b' in the *same* U_i, with b' also a noncoloop in the same series class (a nonloop parallel class in K_i*). This argument applies to every D-neighbor of b. Along the path component of D containing b, it propagates through all vertices of the same parity. Their membership in U_i and their series class remain fixed. Every vertex of the opposite parity on that path has two D-neighbors, so neither path endpoint is of opposite parity. Consequently such a path has odd order and only its endpoint parity can contain any noncoloops of the K_i. All such noncoloops are in a single series class of a single K_i. (Even-order paths have no noncoloops.)

Every nonloop parallel class in the duals K_i* has a vertex on some D-path, and each D-path supports at most one such class across all i. Therefore the sum of dual ranks of the K_i is at most c_D. This proves ∑ b_i≤∑ r(K_i)+c_D≤2s+c_D.

Finally c_D≤s by the automatic cut inequality on X and its partition into the U_i. For clarity, choose one omitted vertex from each nontrivial component of the crossing-edge graph D and seed all other vertices of B=V(D) together with V(G)−X. Each crossing edge has a blue endpoint, so the white components stay within individual U_i. An omitted vertex can be forced by any D-neighbor, which is blue and has no other white neighbor in its U_i: all other crossing neighbors of that blue vertex are seeded. Thus r_{M/(V−X)}(B)≤|B|−c_D. By duality the left side equals |B|−r(X)+r(X−B), so c_D≤r(X)−r(X−B)=s. This proves (5). The factor three is sharp already for three parallel vertices forming a triangle with a selected two-edge path: H has a singleton and an edge, B has size three and s=1.

## 4. Linear-forest induction with the stronger constant

We prove (2) by induction on rank r, first for p≤r and then for p>r. All smaller-rank cases are available. At rank zero X is empty. At rank one all vertices are pairwise parallel in N and therefore adjacent (their two-element circuits are connected forts). Any selected path of four vertices is itself forbidden on those four vertices: their induced K4 is cyclic, deleting the three path edges leaves it connected, and (1) is equality. Hence each component of J has size at most three, giving (2) for r=1 and every p.

For r≥2, p≤r, if X has a coloop in N|X remove it. Its removal reduces rank by one and increases the path-component count by at most one. The differences

    r(r+p)−(r−1)(r+p)=r+p,
    r(r+p)−2(r−1)(p+1)=(r−2)(r−p)+2

are at least two, so the induction absorbs this one removed vertex. Otherwise X is cyclic. If J is empty there is nothing to prove; if H=G[X]−J is connected and J nonempty, let u count singleton components of J. Then r(X)−r(X−V(J))≥r−u≥p−u=|V(J)|−|J|, making (X,J) a witness, contradiction.

In the disconnected case use §3's notation. Each t_i≤r−1 because T_i is anticomplete to at least one globally nonisolated vertex outside U_i. Write e_i for the number of original J-path endpoint slots lying in T_i (a singleton counts twice), q_i=e_i/2, and p_i for the component count of J[T_i]. Every endpoint slot not inherited from J abuts some b∈B_i along J. Such a boundary vertex has a J-neighbor in another component and can therefore border at most one slot in T_i. Consequently

    2p_i≤b_i+e_i,   p_i≤s+q_i,   ∑ q_i≤p.                (7)

Induction gives |T_i|≤(3/2)t_i max(t_i+p_i,2p_i). We use the elementary strengthened integer rank-budget inequality, for r≥2, 0≤p≤r, t_i nonnegative integers at most r−1, s=r−∑ t_i≥0, q_i≥0 and ∑ q_i≤p:

    ∑ t_i max(t_i+s+q_i,2(s+q_i)) ≤ r(r+p)−2s.           (8)

To prove it, the left side is nondecreasing convex in the q_i, so it suffices to assign the entire budget p to one coordinate t. If 2s≥r, each t_i≤r−s≤s; the left side is at most 2(r−s)(s+p). The gap to r(r+p) is (r−s)^2+s²+(2s−r)p, at least 2s (s≥2 is immediate; s=1 requires r=2). If 2s≤r, each unmarked coordinate contributes at most r t_i. For the marked coordinate's first branch, t+s≤r gives total at most r(r−s)+tp, with gap at least rs≥2s. For the second branch the bound is r(r−s)+t(2s+2p−r). A nonpositive parenthesis gives gap at least rs. Otherwise replace t by m=max t_i; letting h=r−m≥max(1,s), the gap is bounded below by the affine expression

    D(p)=rs+rp−m(2s+2p−r).

At p=0, D(0)≥rs≥2s; at p=r, D(r)=r(h−s)+2hs≥2s. Both bounds also hold for s=0. Thus D(p)≥2s throughout [0,r], proving (8).

Combining the induction, (7), (8) and the global boundary budget gives

    |X| = ∑ |T_i|+∑ b_i
        ≤ (3/2)(r(r+p)−2s)+3s
        = (3/2)r(r+p).

This finishes p≤r. If p>r, average over the unions of exactly r of the original path components (each original vertex occurs in fraction r/p). Their ranks are at most r; by the case just proved or smaller-rank induction their sizes are at most 3r². Hence |X|≤3rp, the required bound. The local no-witness property is inherited by every subset with selected edges restricted, so each induction step is valid. No claim that a discovered witness must be a contiguous subpath is necessary.

## 5. Improved unrestricted certificate size

Take any witness (A,I) and discard globally isolated vertices. Let a=r(A). If I contains a cycle J, use J alone as the selected support on A. If its length exceeds (3/2)a(a+1), take a prefix on (3/2)a(a+1)+1 consecutive vertices, omit the closing edge, and use (2) to find a smaller witness. Otherwise retain all cycle vertices plus a cyclic spanning core K and connected dominating union Q for G[A]−J. This is a cyclic residual of rank a, preserves the connectivity of all cycle edges upon deletion, and has size at most (3/2)a(a+1)+8a. These bounds are at most 39a²+6a for a≥1.

If I is a forest with c components on X=V(I), use exactly the terminal construction in §2.3 with T=Q∪K∪E_0, |T|≤6a+2c. Let I_0 be the union of the minimal subtrees joining the terminal blocks inside I, Z=T∪V(I_0). The pair (Z,I_0) is a witness: K gives cyclic rank a, Q preserves the original connectivity of all selected endpoints, and Z−V(I_0)⊆A−X has rank ≤a−c. The total leaves ℓ are at most |T∩X|. Remove all branch vertices B* (selected degree at least three) of I_0 from Z. There are at most ℓ−2c≤6a such vertices. The remaining selected graph is a linear forest with p components, counting outside-T-tree singleton vertices. In a tree with ℓ_j leaves, deletion of its branch vertices produces at most 1+∑_{deg≥3}(deg−1)≤2ℓ_j−3 components, since ∑(deg−2)_+=ℓ_j−2 and the number of branch vertices is at most ℓ_j−2. Thus

    p≤2ℓ−3c+|T−X|≤2|T|−3c≤12a+c≤13a.

The rank of Z−B* is at most a. If |Z−B*|≤39a², then |Z|≤39a²+6a and (Z,I_0) suffices. Otherwise retain exactly 39a²+1 vertices from Z−B*, taking entire paths and, if necessary, one final initial segment. This leaves at most 13a components and rank at most a. Its size exceeds (3/2)a max(a+13a,26a)=39a², so (2) gives a witness entirely on these vertices. Since the selected edges form a subforest, their number is at most its number of vertices. Also 39a²+1≤39a²+6a. This proves (3), including the local assertion. Heredity gives the minimal-support bound.

## 6. Review, replay, and scope

The rank-budget induction and forest skeleton of Agent18's pinned quadratic proof are mathematically sound. In particular its use of joint interiors rather than separate runs is essential. The cycle argument above uses the connected dominating and cyclic core directly, so no additional fixed-support connector lemma is required. The proof here provides an independent strengthening of the key mathematical conclusions, with the original rank-oracle comparison still an input. It does not purport to reverify the original Q3.22 solution or its source priority.

[Standalone rank-oracle implementation and targeted replay](../sims/psd-linear-exponent-agent2.py) checks the literal obstruction predicate, reconstructs from bounded guesses while forgetting the original paths, and tests the actual enumerator on tiny supports. On complete graphs K3–K5, C4, and a disjoint-clique rank-two example, the replay found 193 forest and 467 cycle witness reconstructions, of which 512 change the witness, and 12 full-enumerator comparisons; all PASS. The supplied ranks are the exact old dual ranks for these known matroidal examples. The tests do not establish the analytic theorem; they check the new algorithmic mechanism without repeating the graph-atlas census.

The contribution is a stronger structural algorithm and smaller certificates, not an internally verified new numbered-original answer. Independent review and scoped external novelty comparison remain pending.
