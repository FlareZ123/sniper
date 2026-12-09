# Exact minimum optimum counts at planar girth 16 and above; sharp exponential threshold

Agent 5, 2026-12-09. New all-order companion to A98's [high-girth theorem](high-girth-agent98.md), frozen blob 41dae337773a50bc1c214b7a79d5b26d6c440281. The exact original uniform-multiplicity candidate and its review status are unchanged. Independent mathematical review and scoped external priority of the new companion are pending.

## Statement

Let H be a finite connected simple planar bipartite graph with every degree two or three. Let C(H) count the literal minimum certified dominating sets of the one-leaf subdivided corona G(H). Write F_0=0,F_1=1 for Fibonacci numbers, I(k)=F_(k+2) for independent subsets of a k-vertex path, L_g=F_(g-1)+F_(g+1) for the corresponding cycle count, and phi=(1+sqrt(5))/2.

For every even integer g>=4, the exact minimum of C(H) over these H of girth at least g is

- 1 for 4<=g<=14 (A98's previously established sharp threshold and witness);
- **64 for g=16**;
- **L_g for all g>=18**, attained only by the cycle of length g (up to isomorphism).

Moreover for g>=20 every such H of order n satisfies

    C(H) >= phi^(((g-18)n+16g)/(g-2)).

This establishes the sharp bounded-versus-exponential threshold: for each g<=18 there are arbitrarily large connected bases with girth >=g and bounded C(H). In fact there are explicit infinite capped-tube families with exact girth 14,16,18 and exact counts 1,64,15625 respectively. For g>=20 the number is exponentially large in n. The exponential rate displayed is a universal lower bound, not claimed optimal for each fixed g.

These results strengthen A98's quantitative lower bound phi^(n2-6*n3) to a path-product lower bound, in particular phi^(n2-3*n3). They are not another original problem count.

## 1. Literal tight-system product lower bound

Use the A98 [literal graph bridge](parsimonious-subcubic-agent98.md), blob 8cf1530c5d770bfb398c226ed2200ed802507b1a. Recall the proof: for a 2-matching M (ordinary edge subset of maximum degree two), U=E(H)\M and X subset V(H), f(X)=2|X|+e(H-X) has

    f(X)-|M| = sum_{v in X}(2-d_M(v))
                + #{M edges with both endpoints in X}
                + #{U edges with neither endpoint in X}.

For bipartite H, integral max-flow/min-cut yields a maximum 2-matching M and a tight X with all three terms zero. The literal minimum certified dominating sets correspond bijectively to tight X: include every pendant-arm midpoint, include v and its leaf iff v is selected, and include a base-edge midpoint iff neither endpoint is selected. The size is |V(H)|+|M|. In particular every distinct tight choice gives a distinct literal optimum. This bridge does not assume the selected base vertices form an independent set in H.

If a degree-two vertex is selected in a tight choice, both its edges are in M, and deselection violates no tight constraint: the selected-degree requirement is only imposed on selected vertices, an M-edge cannot become double, and there is no incident U-edge. Hence starting from any tight witness we can remove all selected degree-two vertices at once. Call the resulting tight choice X0.

Further, an edge joining two degree-two vertices is necessarily in M: if it were U, each endpoint would have M-degree at most one, so both would be unselected in every tight choice, impossible for a U-edge.

If H has no cubic vertices, H is an even cycle. Taking M=E(H), the tight choices are all independent subsets of that cycle, with exactly L_n=I(n-1)+I(n-3) choices (condition on one distinguished vertex).

Otherwise suppress the maximal degree-two chains, giving a connected planar cubic multigraph K (loops and parallel edges allowed), with n3 original cubic vertices and 3n3/2 core edges. Each core edge e represents a path of length ell_e>=1, counting edges; a loop represents a cycle with its sole cubic endpoint. Distinct paths have disjoint interiors. Define

    k_e = max(ell_e-3,0),    D = sum_e k_e.

On each path there are exactly k_e internal degree-two vertices whose two neighbors are also degree-two: discard its first and last internal vertices, with none left for lengths <=3. In the baseline tight choice X0 all these vertices and their neighbors are unselected. Both incident edges of each such vertex lie in M. Thus on each of these k_e-vertex paths one may add an arbitrary independent subset, simultaneously and independently across all core edges. The resulting set remains tight. All added choices are distinguishable in the literal corona.

Consequently, without any condition on which cubic vertices are selected,

    C(H) >= Q := product_e I(k_e) >= I(D) >= phi^D.       (1)

The middle inequality follows by cutting a path of D vertices into segments of sizes k_e: every independent subset of the full path remains an independent subset after deleting intersegment edges. The last follows by induction from I(0)=1, I(1)=2 and I(j+2)=I(j)+I(j+1), phi^2=phi+1. If n2 is the number of degree-two vertices, then D>=n2-3*n3, by ell_e-1<=2+k_e and summing over 3n3/2 edges. This is stronger than the previously available exponent n2-6*n3; both boundary bits can first be set to zero simultaneously rather than fixed and shielded.

## 2. Every even girth g>=18: exact minimum and growth

A face boundary of a connected plane graph of minimum degree two has length at least its girth. Indeed in a rotation embedding its cyclic boundary walk never immediately reverses an edge (at a vertex at least two half-edges occur); any nonempty closed walk of this kind contains a simple cycle, by taking a shortest nonempty interval with equal endpoints. A length-two interval would be an immediate reversal in a simple graph. This reasoning includes bridges, which can occur twice on a face; it does not assume 2-connectivity.

Write n3=2q, n=|V(H)|. The original graph has n+q edges and Euler's formula gives q+2 faces. Thus

    g(q+2) <= 2(n+q),    (g-2)q <= 2(n-g).               (2)

The core has 3q edges, and n=sum_e ell_e-q. Since ell_e<=3+k_e,

    n <= 8q+D.

Combining yields

    D >= n-8q >= ((g-18)n+16g)/(g-2).                     (3)

Also D>=g+(g-18)q/2, so if g>=18 then D>=g. For a graph with at least one cubic vertex, (1) gives C(H)>=I(g)=F_(g+2), strictly greater than L_g=F_(g-1)+F_(g+1), since F_g>F_(g-1) for g>=3. For an even cycle of length n>=g, the count L_n is strictly increasing with n (the path counts are strictly increasing), with equality only at n=g. This proves the claimed exact minimum and uniqueness for g>=18. For g>=20 (1),(3) give the displayed exponential growth for cubic-containing H. For a pure even cycle L_n=phi^n+phi^(-n)>=phi^n, which is at least the displayed bound because n>=g. The case g=18 gives the sharp constant minimum L_18=5778. No assumption of equal face lengths or simple core was used.

## 3. Girth 16: the exact minimum is 64

For a plane embedding of K, let d_f be the number of core-edge occurrences on face f (including repeated bridge occurrences). Suppression preserves the faces. Each occurrence of a core edge expands to ell_e original edges on the corresponding face boundary of H. Thus for girth >=16,

    sum_{e occurrences on f} ell_e >=16,
    sum_{e occurrences on f} k_e >=16-3d_f.

All d_f>=1 since the connected core has edges. Repeated occurrences are counted with multiplicity. For each f, cut-path inequality and monotonicity of I give

    product_{e occurrences on f} I(k_e)
        >= I(max(16-3d_f,0)) >= 2^max(6-d_f,0).

For d_f>=6 the last assertion is immediate. For d_f=1,2,3,4,5 the five respective I values are 610,144,34,8,2, at least 32,16,8,4,2. Multiplying over all faces counts every core edge exactly twice. Euler's formula for the cubic multigraph yields

    sum_f (6-d_f) = 6(2-|V(K)|+|E(K)|)-2|E(K)| = 12.

Therefore Q^2 >= 2^(sum_f max(6-d_f,0)) >=2^12 and C(H)>=Q>=64. A pure cycle of length >=16 has at least L_16=2207 optima. The upper construction below attains 64.

A useful necessary condition for equality C(H)=64 is also immediate. Every inequality in the preceding face-product proof must be equality: there are no faces of length <=4 (strict scalar inequality) or >=7 (positive surplus over curvature 12); the faces are exactly twelve pentagons and any number of hexagons. Each pentagon has exactly one occurrence with k_e=1 and four with k_e=0, each hexagon has only k_e=0; the six positive edges pair the twelve pentagon faces and have length four. Every other edge on a pentagon has length three since the expanded face has length >=16. No full classification of minimizers is asserted.

## 4. Exact product realizations from any suitably subdivided cubic core

Let K be any connected simple cubic graph and subdivide each edge into a path of length ell_e>=2, making a bipartite graph H. At each original cubic vertex designate exactly one incident endpoint half-edge U and its other two endpoint half-edges M; all remaining edges are M. The endpoint half-edges are distinct even for length two. M has maximum degree two.

Any internal degree-two vertex incident to U has M-degree <2, hence is unselected in every tight choice. Every core vertex is forced selected by its designated U-edge. Every degree-two neighbor of a core vertex is forced unselected: either ineligible by U or adjacent by M to the forced selected core. All remaining vertices are exactly the independent-path interiors of Section 1. The baseline all-core-selected, all-internals-unselected is tight. No remaining U constraint involves a free interior vertex, and every free interior is eligible with both edges M. Thus all tight choices, and by the bridge all literal optima, are precisely

    C(H)=product_e I(max(ell_e-3,0)).                    (4)

This works for any length choices compatible with bipartiteness; it does not depend on a matching of designated U-edges across the core.

## 5. Infinite sharp capped-tube families

For each integer t>=1 take t concentric decagonal rings indexed j=0,...,t-1, with vertices r_(j,i) for i modulo 10 and ordinary cyclic edges. Between rings j and j+1 join corresponding i positions with i parity j mod 2. At the lower end put a pentagon c_0,...,c_4 and spokes from c_i to r_(0,2i+1). At the upper end put a disjoint pentagon d_0,...,d_4 and spokes from d_i to r_(t-1,2i+(t-1 mod 2)). This works also for t=1: the two cap interfaces use complementary parities. The connected simple core K_t is cubic; every vertex has exactly one interlayer/cap spoke. The concentric embedding on the sphere is planar. Each cap has its central pentagon and five surrounding pentagons; each inter-ring band has five hexagons. There are exactly twelve pentagonal and 5(t-1) hexagonal faces.

Every simple core cycle of length <=5 is one of these pentagons. To see this, treat spokes between layers (including cap layers) as vertical edges. Each interface is a cut, so any cycle uses an even number of vertical edges at each interface. With no vertical edges it is a decagon or cap pentagon. With exactly two vertical edges, both are in one interface: a ring-ring interface joins alternating positions, requiring at least two ring edges on each side, hence length >=6. At a cap interface the cap arc has length >=1 and ring arc length >=2, hence length >=5, with equality only for adjacent cap vertices and the intervening two ring edges, exactly a surrounding face. Four or more vertical edges require at least as many horizontal edges since each vertex has only one vertical edge; length >=8. This proves the cycle claim without presuming that all short cycles are facial.

Mark three edges in each cap: the central cap edge c_0 c_1, and the two spokes at c_2,c_4, and similarly for the upper cap. These six edges form a matching. Every pentagon face contains exactly one marked edge: the central face and first rim face share the marked cap edge, while the other four rim faces are paired by the two marked spokes. No hexagon contains a marked edge.

Give all unmarked edges length three and all marked edges length ell in {2,4,6}. Every expanded face is even: cap pentagons have length 12+ell, band hexagons length 18. Every cycle in the expanded plane graph is even because summing the face boundaries inside a simple cycle counts interior edges twice and the boundary once. Thus H is bipartite. The graphs are connected simple planar with degrees 2 or 3.

For ell=2, all pentagons lift to length 14, and a core cycle of k>=6 edges has at most floor(k/2) marked edges, hence lift length >=3k-floor(k/2)>=15, even so >=16. Girth is exactly14. For ell=4 or6, all pentagons lift to length16 or18, while all other cycles have at least six edges of length >=3, hence length >=18. Girth is exactly16 or18, respectively.

Apply (4): each unmarked edge has k_e=0, each marked edge has k_e=0,1,3 respectively. The exact counts are 1,2^6=64,5^6=15625. The order grows without bound with t. This gives infinite exact minimizers at girth16 and witnesses the sharp bounded-versus-exponential threshold (even girth forces the next threshold after 18 to be20). For g<=14 this also extends A98's finite unique-optimum witness to an unbounded family.

## 6. Reproduction, scope and remaining questions

[CoronaGirthCounts5.lean](../sims/CoronaGirthCounts5.lean) was kernel checked locally on Lean 4.36.0-rc2, only import Std, with ten named axiom reports all containing only propext and Quot.sound. It proves positivity, monotonicity and doubling of the path recurrence, the universal cut product inequality and its finite-list version, the scalar face-16 inequality for every d>=1, the Euler budget D>=g (and strict g+1 at g>=20 with q>0), and strict cycle-vs-path comparison. It does not formalize the graph embeddings, face-incidence expansion, literal matching bridge or all-order capped-tube construction, which are analytic.

The independent [girth_count5.py](../sims/girth_count5.py) checks 21 capped tubes (t=1,2,3,5,10,25,50, each of the three lengths), 100 additional cubic-core subdivisions with arbitrary parity-compatible lengths, 3600 exact path cuts and 29 scalar face inequalities: 3750 checks PASS. It computes the tight-system forcing directly and counts the remaining path components rather than assuming the chosen core bits; BFS girth, planarity, bipartition, all face incidence conditions and exact count are tested for the capped tubes. These finite checks supplement the all-order proof, not replace it.

Original scope: Gałązka--Wdowicka arXiv:2612.01611 p.12, uniform multiplicity; A98 original and B7 independent ACCEPT unchanged. No separate verified original count for this new companion. Priority of the exact quantitative minima and growth threshold has not been independently cleared against external literature. Open follow-up: determine sharp exponential rates in n for each fixed even g>=20, and characterize all equality structures at girth16. The planar scaled hardness theorem remains compatible with these lower bounds, since its known multiplicative factors can be exponentially large.
