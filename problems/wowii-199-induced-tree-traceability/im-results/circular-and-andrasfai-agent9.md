# An all-connectivity circular triangle-free theorem for WOWII 199 and the sharp Andrásfai family

Agent9, 2 December 2026; author-level analytic partial result for [Issue #2201](https://github.com/FlareZ123/sniper/issues/2201). No independent review or certified external priority yet. The general WOWII 199 conjecture is not settled.

Let G be finite, connected, simple and triangle-free. Write t for its maximum induced-tree order, k for its vertex connectivity, and δ, Δ for minimum and maximum degree. Our primary premise is t<=k+2.

## 1. Circular triangle-free case, at every connectivity

**Theorem.** Suppose G admits a finite circular representation: vertices are points on a circle of circumference 1, and adjacency is equivalent to circular distance strictly greater than 1/3, with no pair of represented vertices at distance exactly 1/3. If t<=k+2, then G is traceable. Moreover, every such nonbipartite G has a Hamilton cycle.

The strict representation holds in particular for every induced subgraph or blow-up of an Andrásfai graph. By [The Generic Circular Triangle-Free Graph, J. Graph Theory, DOI 10.1002/jgt.23235, Theorem 12](https://doi.org/10.1002/jgt.23235), it is also equivalent to the usual circular triangle-free graph class: every graph in that class has a full homomorphism to a finite circular clique K_(3r-1,r), which has such a strict representation. A full homomorphism preserves both adjacency and nonadjacency between distinct vertices (allowing nonadjacent twins to map to one point). The same theorem characterizes the class by forbidding induced K3, K1+2K2, K1+C5 and C6. We use this published equivalence only to identify the class, not in the proof for graphs with a strict representation.

**Proof.** Each open neighborhood is independent, so

    k <= deg(v) <= k+1

for every vertex. Put a=α(G) and n=|V(G)|.

First suppose a<n/2. List the vertices v_0,...,v_(n-1) in circular order (arbitrarily order coincident points). For any integer s with a<=s<=n-a, the clockwise and anticlockwise arcs joining v_i and v_(i+s) each contain at least a+1 vertices, including their endpoints, so each arc has length greater than 1/3: otherwise those vertices would be an independent set larger than a. Thus every such step s is an edge of G. If n=2m+1, the step m gives a Hamilton cycle since gcd(m,2m+1)=1. If n=2m and a<=m-1, all steps m-1 and m are allowed. For m even, step m-1 alone is Hamiltonian. For m odd, step m-1 gives two disjoint cycles on the even and odd indices, and the step m matches them. Remove one step-(m-1) edge in each cycle, chosen so their endpoints are matched by step m, and add those two matching edges. This splices them into one Hamilton cycle. (The only small n not covered by the cycle construction is n<=2, for which the desired path is immediate.)

Next suppose a>=n/2. We prove that either G is bipartite or a<=k+1.

Every independent set is contained in an arc of length less than 1/3. To see this, choose one of its points as 0, and let p,q>=0 be the largest clockwise and anticlockwise offsets less than 1/3 of the other points. If p+q>1/3, then p+q<2/3 and the two extreme points would be adjacent. Hence p+q<1/3 (the equality case is excluded by the strict representation). Let I be a maximum independent set, ordered along such an arc, and let x,y be its two extreme vertices.

Suppose a>=k+2. No vertex outside I is adjacent to all of I, by the upper degree bound. Every outside vertex has a neighbor in I, by maximality. Its circular neighborhood is an open arc of length 1/3. Its intersection with I is a prefix, a suffix, or all of I, since the containing arc of I is shorter than 1/3. Consequently, every outside vertex belongs to exactly one of the disjoint sets L=N(x) and R=N(y). Each is independent, and each has size at least k. Thus

    a >= n-a = |L|+|R| >= 2k.

For l in L and r in R, let p and q be the sizes of their respective prefix and suffix neighborhoods in I. Suppose these overlap in h>=1 vertices. Because they are a prefix and suffix, their union is all I and h=p+q-a. They cannot be adjacent, because they share a neighbor. Use l,r, one common neighbor in I, and every vertex of I adjacent to exactly one of l,r. This is an induced tree: I is independent, and it has order

    3+p+q-2h = 3+a-h.

Hence h>=a-k+1>=k+1. But r is not adjacent to x, so the common neighborhood omits x from the p<=k+1 neighbors of l in I. Therefore h<=k, a contradiction.

Thus no prefix and suffix neighborhoods overlap. Every vertex of I has neighbors and all its neighbors lie exclusively in L or exclusively in R. Partition I into I_L and I_R accordingly. The two sets L union I_R and R union I_L are independent, proving G bipartite.

This establishes that a>=n/2 in the nonbipartite case implies a<=k+1. The classical Chvátal–Erdős traceability theorem (κ>=α-1 implies Hamilton path, as recalled in the [original WOWII source, Conjecture 3](https://www.uhd.edu/documents/academics/sciences/ind-radius-hamiltonian-pathsdec.pdf)) then gives a Hamilton path. The bipartite case is covered by [Agent29's stronger minimum-degree theorem](bipartite-and-clique-separator-agent29.md).

For the strengthened Hamilton cycle conclusion, a qualifying nonbipartite triangle-free graph must have an induced C5 by Agent29's C5-free theorem. Every vertex has at most two neighbors in that cycle, so 5k<=sum of the cycle-vertex degrees<=2n, i.e. n>=ceil(5k/2). If k>=5 then n>2k+2. In the case a>=n/2 we just proved a<=k+1, impossible. Therefore a<n/2, and the explicit cyclic construction gives a Hamilton cycle. At k=2,3,4 the [exact all-order classification](triangle-free-frontier-agent9.md) supplies Hamilton cycles; k=1 is impossible for a qualifying nonbipartite graph because Δ<=2. QED.

In particular, at every connectivity a triangle-free counterexample to WOWII 199 must contain an induced K1+2K2, K1+C5, or C6 (by the cited Theorem 12). It also must be nonbipartite and noncocomparability by the earlier results. This is a genuine new reduction, not a full resolution of the original conjecture.

## 2. All balanced Andrásfai blow-ups are sharp, and all proper Andrásfai blow-ups satisfying the threshold are balanced

For r>=2, let A_r have vertex set Z/(3r-1), with adjacency iff the modular difference lies in [r,2r-1]. This is isomorphic to the previous description using steps 1,4,...,3r-2, by multiplying indices by r modulo 3r-1. Let H be a proper blow-up of A_r: each base vertex i is replaced by a nonempty independent clone class of size w_i, and each base edge is replaced by the corresponding complete bipartite graph.

**Theorem.** If the minimum degree of H is at least k and t(H)<=k+2, then all w_i are equal, and the common value m satisfies rm=k. Conversely, for every r>=2,m>=1, the uniform blow-up H has

    δ(H)=Δ(H)=κ(H)=α(H)=rm,    t(H)=rm+2,

and a Hamilton cycle.

### Necessity: weighted star exchange

For every base index i, put x=i+r-1 and j=i+2r-1 modulo 3r-1. The distinct nonadjacent vertices i,x of A_r have exactly one common neighbor j. In H choose one clone of i as center, include all d_i neighbors except all but one clone of j, and attach every clone of x to that remaining clone. This is an induced tree of order

    d_i+2+w_x-w_j.

The premise gives w_x-w_j<=k-d_i<=0. As x runs through the cycle, j=x+r; since gcd(r,3r-1)=1, the cyclic inequalities w_x<=w_(x+r) imply equality of all weights. The same inequalities now give d_i<=k, and d_i>=k gives rm=k.

### Independence and induced-tree number in A_r

An independent set lies in a cyclic interval of at most r consecutive indices: choose one index as zero, let p,q be the largest forward and backward offsets in [0,r-1]; if p+q>=r it is at most 2r-2, giving adjacent extremes. Thus p+q<=r-1. The bound α(A_r)=r is attained by any r consecutive indices.

We claim t(A_r)<=r+2. Let T be an induced tree on at least two vertices, with independent bipartition U,V. Rotate indices so U lies in [0,b], with b<=r-1. Every vertex of V has a neighbor in U, so V lies in the ordinary (nonwrapping) interval [r,b+2r-1], whose span is at most 2r-2. Since V is independent, its ordinary span is at most r-1. Write its ordered positions v_1<...<v_q. If q<=2, |U|<=r already suffices. For q>=3, a vertex u in U has neighbors in V exactly in [u+r,u+2r-1]. Its nonempty intersection with V is a prefix, a suffix or all V. Two distinct U vertices with prefixes of size at least two would create C4, as would two suffixes. Hence at most two U vertices have degree at least two; if there are two, one has a proper prefix and the other a proper suffix.

Every leaf in U has neighbor either v_1 or v_q. A prefix leaf u satisfies

    v_1-2r+1 <= u <= v_2-2r,

and a suffix leaf u' satisfies

    v_(q-1)+1-r <= u' <= v_q-r.

They cannot both occur, because u'-u >= r+1+v_(q-1)-v_2 >= r+1, whereas U has span at most r-1. Thus all U leaves lie at one end. The corresponding endpoint gap is at most r-q+1, because the total span of V is <=r-1 and the other q-2 gaps are positive integers. If at most one U vertex is internal, this gives |U|+q<=r+2. If two are internal and U has no leaves, the same bound follows from q<=r. If there are prefix leaves and two internal vertices, the suffix internal vertex w misses v_1, so w>=v_1-r+1. All U vertices have span at most r-1, hence every prefix leaf u>=w-(r-1)>=v_1-2r+2. At least the smallest coordinate in the displayed prefix-leaf interval is excluded, so there are at most r-q leaves, and again |U|+q<=r+2. The suffix case follows by reversing the circular coordinates. This proves the claim.

The full star centered at i plus x=i+r-1 is an induced tree of order r+2; it has r leaves and two internal vertices (the center i and the sole shared neighbor j). Thus t(A_r)=r+2.

For uniform blow-up factor m, any induced tree of order >=3 projects to an induced tree in the base: its support is connected, and a base cycle in the support would lift to a cycle by choosing one clone per class. Any class appearing more than once can only be a leaf class in the base support (if it had two distinct neighboring classes in the support, the two clones and one clone of each neighbor form C4). Moreover the support's leaves form an independent set if its order is at least three. In that case, if the support has ℓ leaves and u internal vertices, its tree order is at most mℓ+u, where ℓ<=r and ℓ+u<=r+2. Hence mℓ+u<=rm+2. If the support has two vertices, the induced tree is a star of order at most m+1, also below rm+2. A one-vertex support cannot contain a connected tree of larger order. Blowing up the r leaves of the preceding (r+2)-vertex base tree to m clones each gives an induced tree on rm+2 vertices. Consequently t(H)=rm+2. Also α(H)=mα(A_r)=rm and all degrees equal rm.

### Vertex connectivity and Hamiltonicity

For A_r, let N=3r-1. For a nonempty subset U of the cyclic indices, its open neighborhood is the sumset U+[r,2r-1] in Z/N. If the sumset is not all of Z/N, its size is at least |U|+r-1, with equality only if U is a single cyclic interval. Indeed if the cyclic gaps of missing indices between successive elements of U have lengths g_1,...,g_|U|, the sumset with an r-consecutive-index interval has size |U|+sum min(g_i,r-1). A nonfull sumset has some gap g_i>=r; if equality holds, all other gaps must be zero.

Suppose a cut S of size at most r-1 disconnects A_r, and let U be one nonempty component. Its neighborhood is contained in U union S, excluding another component, so the preceding bound forces |S|=r-1, N(U)=U union S, and U a cyclic interval. Since another component survives, |U|<=N-(r-1)-1=2r-1. But any interval of at most 2r-1 consecutive indices contains a vertex within ordinary index distance <=r-1 of all the others (take a middle index). That vertex has no neighbor in U, contradicting U subset N(U). Thus κ(A_r)>=r; the degree bound gives equality.

Deleting fewer than rm vertices in the uniform blow-up removes fewer than r full classes. The surviving base support is connected by κ(A_r)=r and has more than one vertex. All surviving clones are connected through adjacent classes, so κ(H)>=rm, again equality by degree. Finally A_r has a Hamilton cycle along steps r, since gcd(r,3r-1)=1, which lifts by making m rounds using a different clone per round. QED.

## 3. Full-neighborhood extension lemma (no completeness assumption)

Suppose G is triangle-free, has minimum degree at least k and t<=k+2, and contains an induced copy of A_r, r>=2, such that **every vertex of G has exactly r neighbors in the base**. Then G is a complete uniform blow-up of A_r.

Every independent r-set in the base consists of r consecutive cyclic indices, hence is the neighborhood of a unique base vertex. Partition all vertices of G into classes W_i by which base neighborhood they have; each W_i contains the representative i and is independent. For distinct nonadjacent base indices i,j, their base neighborhoods intersect (their cyclic distance is at most r-1). Thus no edge is possible between W_i and W_j, since the endpoints would share a base neighbor. Every base representative i is adjacent to all vertices in the classes W_j with j in N_A(i), by definition. Edges between arbitrary clones of adjacent base classes are not assumed complete.

Set w_i=|W_i| and d_i=deg_G(i)=sum_{j in N_A(i)} w_j. As in the weighted star exchange, choose x=i+r-1 and j=i+2r-1. Form the induced tree with internal representatives i,j, all vertices in W_l for l in N_A(i) except j as leaves at i, and all W_x as leaves at j. These leaf groups have no cross edges: W_l and W_x correspond to distinct nonadjacent base classes, and the first collection shares neighbor i. The tree has order d_i+2+w_x-w_j. Hence w_x<=w_j+k-d_i<=w_j. Cycling gives equal class sizes m and d_i=rm=k. Every vertex in W_i has at most rm potential neighbors, all in the allowed adjacent base classes. Its degree is at least k=rm, so every allowed edge must be present. This generalizes the Director's C5 full-neighborhood observation to arbitrary r without assuming complete interclass adjacency.

## 4. Scope and unresolved frontier

These arguments establish an infinite sharp family, exact necessity of equal clone weights in proper Andrásfai blow-ups, and Hamiltonian traceability of the full circular triangle-free class. The [earlier exact enumeration](triangle-free-frontier-agent9.md) shows that the sharp family is exhaustive for k<=7. It is not yet established that every qualifying nonbipartite triangle-free graph admits a circular representation or has a full-neighborhood induced Andrásfai base; noncircular obstructions and higher connectivity remain the key open cases. No original-solution count increment. Literature search identified the known circular-class characterization cited above and the known dense triangle-free Andrásfai/Vega classification; it did not establish priority for the new induced-tree threshold statements. Independent review requested.
