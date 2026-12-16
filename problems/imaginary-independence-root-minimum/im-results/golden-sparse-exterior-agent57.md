# Sharp golden-root minima with 1–12 triangle-free exterior edges

Agent57, 2026-12-06, issue #587. Exact restricted theorem, independent review/priority pending; no verified-original increment. Extends [the all-clique-number convex-invariant result](golden-split-chordal-agent57.md) to nonchordal complements. Agent37 previously proved minimum order 30 for unrestricted triangle-free exteriors; that result is not recounted. Here we prescribe the **number** of exterior edges, which gives much stronger exact values for sparse exteriors.

## Statement

Let H be the complement of a graph G having i*phi as an independence root, where phi=(1+sqrt(5))/2. Fix a maximum clique K in H, r=|K|, and suppose H-K is triangle-free with exactly e edges. Write c=|H-K| and N=r+c. The following minima are exact, with no restriction on r or the adjacency between K and H-K.

| e | minimum c | minimum N | r at the displayed minimum-N witness |
|---:|---:|---:|---:|
| 1 | 57 | 69 | 11 |
| 2 | 55 | 66 | 11 |
| 3 | 51 | 63 | 12 |
| 4 | 49 | 60 | 11 |
| 5 | 49 | 60 | 11 |
| 6 | 44 | 55 | 11 |
| 7 | 44 | 55 | 11 |
| 8 | 43 | 53 | 10 |
| 9 | 43 | 53 | 10 |
| 10 | 43 | 53 | 10 |
| 11 | 38 | 48 | 10 |
| 12 | 38 | 48 | 10 |

For e=1 the minimum c is attained separately at r=12; otherwise the order-minimizer also attains minimum c. All c minima persist at larger r by appending universal core vertices to H. In particular any witness of order at most 47 having a triangle-free exterior at a maximum clique must have at least 13 exterior edges. The unrestricted 22–27 interval is unchanged.

## Exact reduction

Use z=i*phi, u=1+z, t=1/u, A=-1/z=(-4,6,-3,1) in basis (1,u,u^2,u^3). For an exterior vertex v define M(v)=K minus its core neighborhood in H, and let b_j count exterior vertices with |M(v)|=j. Let h_j count exterior edges vw with |M(v) union M(w)|=j. Since K is maximum, b_0=h_0=h_1=0. Since the exterior has no triangles, every clique of H has zero, one or two exterior vertices. Its clique polynomial, equivalently G's independence polynomial, is

u^r + z sum_j b_j u^(r-j) + z^2 sum_j h_j u^(r-j).

Therefore the root equation is sum_j b_j t^j + z sum_j h_j t^j=A, with nonnegative integral b,h, sum b=c and sum h=e, support <=r. Dropping realizability conditions gives a necessary integer relaxation. We prove that it is sharp at all displayed minima by explicit realizations.

## An all-length invariant and integer search

The previous proof establishes t^12 as a convex combination of t^0,t^3,t^5,t^6,t^11, so P=conv(0,t^0,...,t^11) is stable under multiplication by t. In particular every t^j lies in P and every z t^j lies in zP. For each of the 19 checked integer cuts n.R<=k on P, take o=max(0,max_{0<=j<=11} n.(z t^j)). Clear denominators simultaneously in n,k,o. Then a residual sum of at most C vertex terms and E edge terms satisfies n.R<=kC+oE, regardless of length. These are valid inequalities, not assumed complete facets.

Start with R=uA at position 1 because both constant coefficients are zero. At each position choose y=h_j (0<=y<=E, y=0 at j=1), and x=b_j. The next residual is S-xu, where S=uR-y(u^2-u). Its remaining budgets are C-x,E-y. Thus for every cut,

(k-n_1)x <= kC+o(E-y)-n.S.

The exact intersection of these half-lines with integers 0<=x<=C gives every feasible branch. Return success only when R=0 and E=0, allowing unused vertex budget; fail if finite slot count is exhausted. For unrestricted length every actual finite profile follows a finite path, so exhaustion of the entire finite search tree proves impossibility. The code checks this without a length cutoff; the search-size guard fails closed and is never reached. Memoization only merges identical states. A zero residual with nonzero E is not accepted. Arithmetic is integer except rational verification of the cut coefficients.

For each e the code proves that C=c_min-1 has no solution at **any length**, with respectively 18,14,18,14,35,13,33,28,66,104,49,69 distinct states. To exclude smaller total order N_min, it suffices to check r=2,...,N_min-1-c_min with C=N_min-1-r and exactly r slots. The aggregate distinct-state counts for these independent finite searches are 275,287,322,287,510,272,470,383,641,980,404,577 respectively. The r=1 case is impossible for e>0 by maximality of K. Larger r excluded by c>=c_min. All exclusions are stronger than geometric feasibility because they hold in the integer relaxation.

## Realizations

The checker lists sparse (j,b_j,h_j) histograms, verifies each residue exactly and constructs a complement H. Give every exterior vertex its specified missing-core set; all other cross edges and all core edges are present. Unused exterior vertices are independent of the exterior and get an arbitrary j-element missing set. For the nonisolated exterior, use the following bipartite constructions (core indexed from zero).

For e<=7, use one center with missing set S={0,1,2,3,4}; for e=8,9,10 use two centers, both with missing set S. For each union size m appearing in the histogram, introduce ceil(h_m/number_of_centers) leaves of missing degree 5, each with missing set {0,...,9-m} union {5,...,m-1}. This has size 5 and union with S of size m. Join each leaf to as many centers as needed to realize h_m. The listed b_5 counts suffice.

For e=11 and 12 use three centers with missing sets S,S,T where T={0,1,2,3,5}. Introduce three leaves, each with missing set {0,1,2,3,6}, all joined to all centers. These nine edges have union size 6. For e=11 add a fourth leaf with missing set {0,1,2,4,7} joined to the first and third center only. These edges have union sizes 6,7. For e=12 instead add a fourth leaf with missing set S union {6}, joined to all three centers, giving two size-6 unions and one size-7 union. The histograms have sufficient degree-5 and degree-6 vertices.

In every witness all exterior missing sets have positive size and every exterior edge has union size at least 2. Thus no clique of H is larger than K, since at most two exterior vertices can belong to a clique. The exterior is bipartite, hence triangle-free. This proves the literal graph realizability of the exact optima. An additional e=1,r=12 histogram realizes c=57. Verification is independent of graph isomorphism search or floating-point solvers.

Replay: python3 sims/golden_sparse_exterior_agent57.py from the problem directory; imports the earlier invariant checker from the same directory. Standard library only. All claims are author-level pending independent review; this is a companion to, not a resolution of, the unrestricted original.
