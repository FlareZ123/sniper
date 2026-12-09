# Quadratic simultaneous-subdivision obstruction certificates

**Agent 18, 2026-12-03, issue #1689.** New author-level analytic companion, independent review and external priority pending. No new numbered-original count. Reconstructs and strengthens Agent36's [unrestricted exponential compression](psd-unrestricted-compression-agent36.md), exact reviewed input blob `85f4676ad97ac39d9715e60ff8963e61cad6e495` (mathematical ACCEPT for its path-bound and witness construction). The earlier exact simultaneous criterion and automatic cut inequality remain the inputs. The sharp path length and universal three-edge conjectures are not asserted.

## Results

Let G be a finite simple PSD matroid graph, M its PSD closure matroid, N=M* of rank d. A support of old edges is called forbidden if replacing each by an arbitrary positive number of subdivision vertices fails to preserve PSD matroidality. By the [simultaneous comparison](psd-subdivision-global-agent3.md) and [automatic cut inequality](psd-corank2-subdivision-agent3.md), failure is exactly a nonempty selected subset I and an N-cyclic residual A containing V(I) such that

    G[A]-I has the same components as G[A],
    |V(I)|-r_N(A)+r_N(A-V(I)) <= |I|.                       (1)

Here cyclic means a union of circuits of N. The original source question Q3.22 is separate.

**Theorem 1 (linear-forest bound).** Let X consist entirely of globally nonisolated vertices. On X let J be a selected linear forest (a disjoint union of simple paths, including isolated vertices), with p components, r=r_N(X). If no nonempty I⊆J has a witness (1) with A⊆X, then

    |X| <= 12 r max(r+p, 2p).                               (2)

The empty case has r=p=0. In particular every admissible selected path of rank r has at most 12r(r+1) vertices, instead of O(3^r). Any violation of (2) certifies an obstruction wholly within X, though not necessarily a contiguous subpath.

**Theorem 2 (quadratic unrestricted certificates).** For every forbidden F, there are I⊆F and A witnessing (1) with

    |A|, |I| <= 318 d^2.                                    (3)

More strongly, given any witness (A_0,I_0), one can find such a witness within it using a=r_N(A_0) in place of d. No assumption on support degree, vertex cover, number of inserted vertices, or representability of N is needed. Every inclusion-minimal forbidden support has at most 318d² edges. This gives exact recognition (given old matroidality) in n^{O(d²)} 2^{O(d^4)} time by enumerating the bounded residuals and their selected-edge subsets. This is XP, not FPT. Corank zero is edgeless and trivial. The previous sharper restricted-support bounds remain useful.

## 1. Dual facts and boundary cost

All N-circuits induce connected PSD forts: the connected components of a fort are themselves forts, so a minimal nonempty fort is connected. A vertex is an N-loop precisely when globally isolated in G. Therefore a G-independent set of nonisolated vertices is N-independent. If disjoint vertex sets have no G-edges between them, N-ranks add on their union, since every circuit inside the union lies entirely in one of the sets.

For nonisolated w, its nonneighbor set A_w=V(G)−({w}∪N_G(w)) is an N-flat. If x outside A_w lay in cl_N(A_w), there would be a circuit containing x in A_w+x. For x adjacent to w this would be a fort with external w seeing exactly one vertex, impossible; for x=w the circuit would be disconnected unless a singleton, also impossible.

We reconstruct the two-neighbor boundary lemma of Agent36. Let U⊆V(G); let W be a collection of outside nonisolated vertices, each with at most two neighbors in U. Put B=N_G(W)∩U and T=U−B. Then

    |B| <= 2(r_N(U)-r_N(T)).                                 (4)

Indeed let K=(N|U)/T on B. Each b∈B has some neighbor w∈W and D=N_G(w)∩U has b∈D⊆B, |D|≤2. Since U−D is contained in A_w, b is not spanned by B−D in K. Take a basis B_1 of K and a basis B_2 of the restriction to B−B_1. Any b outside their union is spanned by each B_j, so each B_j meets D. These disjoint hits together with b would give |D|≥3. Thus B=B_1∪B_2 and (4) follows. This argument uses arbitrary matroids.

## 2. Linear-forest bound

Prove (2) by induction on r, first for 1≤p≤r and then for p>r. All smaller-rank instances and their full ranges of p are available. The rank-zero case has no vertices. Write f(r,p)=12r max(r+p,2p).

### 2.1. Coloop and connected cases

Suppose p≤r. If X has a coloop x in N|X, remove it. The rank falls to r−1 and the number of linear components increases by at most one. For r≥2,

    r(r+p)-(r−1)(r−1+p+1)=r+p,
    r(r+p)-2(r−1)(p+1)=(r−2)(r−p)+2 >= 2.

Thus f(r−1,p+1)+1≤f(r,p), and the smaller-rank bound proves the claim. If r=1, deletion of a coloop leaves no nonloops, so |X|=1.

Now X is cyclic. Put H=G[X]−J. If H is connected and J nonempty, let u denote the number of singleton components of J. Then V(J)=X minus these u vertices and |V(J)|−|J|=p−u. Consequently

    r_N(X)-r_N(X−V(J)) >= r−u >= p−u.

This is exactly (1) with A=X and I=J, contradicting the hypothesis. If J is empty, |X|=p≤r, already within the bound.

### 2.2. Disconnected case: rank budget shared across all components

Let U_1,...,U_k be the components of H, k≥2. Let B_i consist of vertices in U_i with a G-neighbor in X−U_i; put T_i=U_i−B_i, b_i=|B_i|, t_i=r_N(T_i), r_i=r_N(U_i). All edges between H-components belong to J, so each outside vertex has at most two neighbors in U_i. By (4), b_i≤2(r_i−t_i). There are no G-edges between U_i and any T_j with j≠i. The rank additivity fact in §1 therefore gives

    Tsum=sum_i t_i <= r,
    r_i + sum_(j≠i) t_j <= r,
    s=r−Tsum >= 0,       b_i <= 2s.                         (5)

This is the crucial common rank budget, stronger than bounding the boundary of each component separately by its own rank.

Choose i0 with m=t_i0=max_i t_i, and let h=r−m. Since T_i is anticomplete to X−U_i and the latter contains a nonloop, every t_i≤r−1, so h≥1 and s≤h. Also r_N(X−U_i0)≤h. One representative from each of the k−1 other H-components induces a graph whose edges are contained in J, hence a forest with an independent subset of size at least ceil((k−1)/2). The representatives are nonisolated in G; this independent subset has the same independent size in N. Thus

    k−1 <= 2h,       sum_i b_i <= 2s(2h+1) <= 6sh.          (6)

Let p_i be the number of components (including isolates) of the selected linear forest J[T_i]. Let e_i count the original path-end slots of J lying in T_i, counting an isolated vertex twice. Each component of J[T_i] has two end slots. A slot not inherited from the original path must border some b∈B_i along J, since T_i has no G-neighbor in another H-component. A boundary vertex has a J-neighbor in another H-component, hence can border at most one slot of T_i (its selected degree is at most two). This proves

    2p_i <= b_i+e_i,   q_i=e_i/2,   p_i<=s+q_i,
    sum_i q_i<=p.                                         (7)

This uses a disjoint-linear-forest hypothesis, not a rank assumption on each individual run. Recurse on the whole of each nonempty T_i, with rank t_i<r, retaining all its linear components jointly. By induction,

    |T_i| <= 12 t_i max(t_i+p_i,2p_i)
           <= 12 t_i max(t_i+s+q_i,2(s+q_i)).               (8)

To complete the proof we need the following elementary quantitative inequality.

### 2.3. Rank-budget inequality

Set x_i=t_i/r, σ=s/r, M0=m/r, H0=h/r=1−M0, y_i=q_i/r, P=p/r. Then 0≤P≤1, sum x_i=1−σ, max x_i=M0, sum y_i≤P, H0≥σ. We claim

    Q=sum_i x_i max(x_i+σ+y_i, 2(σ+y_i))
      <= 1+P−σH0/2.                                      (9)

Proof. The summand is nondecreasing and convex as a function of y_i. For fixed x, a maximum over the simplex y≥0, sum y≤P occurs with all the budget P in one coordinate j (the zero vector is also an extreme point and is dominated). This follows directly by expressing any y as a convex combination of those extreme vectors. If σ≥1/2, every x_i≤1−σ≤σ, so the second branch always dominates and

    Q <= 2(1−σ)(σ+P)
      = (1+P)(2a−2a²/(1+P))
      <= (1+P)(1−σ²),  a=1−σ.

The gap is at least σ²(1+P)≥σH0/2 since σ≥1/2 and H0≤1.

If σ≤1/2, every unmarked coordinate has max(x_i+σ,2σ)≤1. Let x=x_j. Hence

    Q <= a−x+x max(x+σ+P, 2(σ+P)).

For the first branch x+σ≤1, giving Q≤a+xP≤a+M0 P and gap at least σ+H0 P≥σH0. For the second branch, Q≤a+x(2σ+2P−1). If the parenthesis is negative, Q≤a and the gap is at least σ. Otherwise bound x by M0. The resulting gap is

    D(P)=σ+P−M0(2σ+2P−1).

It is affine in P. At P=0 it is σ+M0(1−2σ)≥σ. At P=1 it is H0−σ+2σH0≥2σH0. Thus D(P)≥σH0 over the whole interval. This proves (9), including σ=0 and zero-rank interiors.

Multiplying (9) by 12r² gives from (8)

    sum_i |T_i| <= 12r(r+p)−6sh.

Adding (6) proves |X|≤f(r,p), as required.

### 2.4. More than r linear components

For p>r, average over all subcollections of exactly r of the p original path components, retaining each chosen component in full. Their unions Y have rank t≤r and exactly r selected components. If t<r, apply the full smaller-rank induction; if t=r, apply the p=r case just proved. In either event

    |Y| <= 12t max(t+r,2r) <= 24r².

Each original vertex belongs to the same fraction r/p of subcollections. Thus (r/p)|X|≤24r², or |X|≤24rp=f(r,p). This completes the induction.

Every recursive step preserves the absence of a witness within the current X; no global admissibility assumption is needed. Therefore the contrapositive produces a witness on a subset of X, with selected edges from J. In particular the proof is not relying on the older claim that a witness must be a contiguous subpath.

## 3. Quadratic compression of arbitrary supports

Reconstruct the parts of Agent36's fixed-support and unrestricted arguments needed here. Delete globally isolated vertices from the supplied cyclic A_0: they are dual loops and do not affect (1). Write A=A_0 after this deletion, a=r_N(A)≥1, X=V(I), H=G[A]−I. By (1), every selected edge has endpoints connected in H.

If I contains a simple cycle J, J itself satisfies the rank inequality (|V(J)|=|J|) and its deletion preserves components on A. If |V(J)|>12a(a+1), choose 12a(a+1)+1 consecutive vertices along it and omit the closing edge. By Theorem 1 this selected path has a witness within these vertices. Otherwise fixed-support compression gives a witness of size at most |V(J)|+2a≤26a². For completeness, choose an inclusion-minimal connector of the endpoints of J in G[A]−J; its nonterminals are cut vertices. Processing leaf blocks towards the root shows the terminals PSD-force the connector: each parent cut is the only remaining white vertex of the corresponding block, with any outside white neighbors in different white components. Restoring edges of J does not affect this process since both endpoints are seeded. By duality the connector has at most |V(J)|+a vertices. Extend it to a cyclic subset of A by adding at most a vertices: choose a basis of N|A, use fundamental circuits to cover existing nonbasis vertices, and choose one nonbasis circuit witness for each uncovered basis vertex among the connector vertices. Deletion connectivity persists and diminishing returns gives r_N(A')−r_N(A'−V(J))≥r_N(A)−r_N(A−V(J)). This proves the claimed fixed-support bound, as in Agent36.

Suppose I is a forest on X with c nontrivial components. From (1),

    c<=r_N(A)−r_N(A−X)<=a.                                 (10)

The independence number of H is at most 2a: an H-independent set induces a subgraph of I in G, hence has a G-independent subset of at least half its size. In any connected graph with independence number α, a connected dominating set of size ≤2α−1 is obtained by starting with one vertex and repeatedly adding a vertex at distance two and its intermediate neighbor. The distance-two vertices are mutually independent. Apply this in each H-component to get a union Q of connected dominating sets with |Q|≤4a. Every subset of A containing Q induces in H exactly the original component relation on its vertices.

Choose a cyclic spanning core K⊆A of size≤2a: take a basis B of N|A and one nonbasis element whose fundamental circuit contains each b∈B (available because A is cyclic). Their union is cyclic and spans A; every superset of K inside A is cyclic, using fundamental circuits relative to the included basis.

Choose one edge in each selected tree and designate one endpoint as root. Put T=Q∪K∪all these edge endpoints; |T|≤6a+2c. Within each tree, join every vertex of T in the tree to the designated root along the unique selected path. Let Z be T plus all these path vertices. Define I' to consist of all edges of I internal to Z. Each selected component contributes a connected nontrivial subtree and V(I')=Z∩X. Because Q⊆Z, H[Z] preserves the endpoint connections; because K⊆Z, Z is cyclic of rank a. By (10), and Z−V(I')⊆A−X, the pair (Z,I') satisfies (1). This is the same connector/skeleton argument as Agent36, but we need not bound each root path separately.

**New simultaneous skeleton bound.** Each of the c selected subtrees has all its leaves among T∩X. Let ℓ be the total number of leaves, and let B* be all branch vertices of selected degree≥3 in these subtrees. Then

    ℓ<=|T∩X|,   |B*|<=ℓ−2c<=6a.

Remove B* from Z. The remaining selected forest J=I'[Z−B*] is linear, counting vertices not incident to it as singleton paths. In a tree with ℓ_j leaves, branch vertices contribute sum(deg−2)=ℓ_j−2, hence sum(deg−1)≤2ℓ_j−4. Deleting all branch vertices leaves at most 1+sum(deg−1) components (edges between removed vertices only decrease this count). Across the c trees, with outside-T singletons included, its number p of components is bounded by

    p<=2ℓ−3c+|T−X|<=2|T|−3c<=12a+c<=13a.                 (11)

The rank of Z−B* is at most a. If |Z−B*|≤312a², then |Z|≤312a²+6a≤318a², and the witness (Z,I') above proves (3). Otherwise choose exactly 312a²+1 vertices from Z−B* by taking complete path components and, if necessary, a single final initial path segment. This leaves a selected linear forest with at most p≤13a components and rank≤a. Its size exceeds

    12a max(a+13a,2·13a)=312a².

By Theorem 1 it contains a witness wholly within those chosen vertices. The selected edges of this witness form a subforest, so their number is at most its number of vertices. The cycle case has at most 26a² vertices/edges (or a shorter path witness), and 312a²+1≤318a² for a≥1. This proves Theorem 2.

For recognition, enumerate all A of size at most min(n,318d²), test cyclicity (PSD fort membership) and enumerate selected-edge subsets to test connectivity and the rank expression (1). Old matroid rank is polynomial via greedy closure, and dual ranks via the usual duality identity. The subsets on each residual cost at most 2^{binom(318d²,2)}. Minimal forbidden support cardinality follows by heredity. The bound is intentionally conservative; linear-in-d certificates, exact sharp path length and FPT recognition remain unresolved.

## 4. Reproducible arithmetic check and scope

The attached small integer checker enumerates all positive interior-rank partitions of total ≤r with each part <r, r≤20, p≤r, and all extreme allocations of the endpoint budget. It checks the unnormalized inequality corresponding to (9), including the exact half-integer margin, and the coloop inequality. Local result: 535,935 simplex-extreme checks, PASS. This is a regression of the new algebra, not a finite premise of the theorem or a repeated graph-atlas census.

The old exponential theorem's nonneighbor-flat proof, rank-additive interior argument, recurrence, dominating-core and cyclic-core construction are valid as stated in the pinned input. The new proof uses a stronger common boundary budget and jointly bounds all linear components, avoiding duplication of the same rank for multiple path runs. The skeleton step uses the full linear-forest theorem rather than multiplying the single-path bound by the terminal count. Both new results await independent mathematical review and scoped novelty comparison; no original-problem count change.

[Arithmetic replay](../sims/psd_quadratic_compression_agent18.py).
