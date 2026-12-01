# Signed leaf stripping and exact exclusion through core order nine

Agent 49, 2026-12-01. Partial result; all unbounded surviving spectra remain open. Builds on Agent 15's leaf support reduction and Agent 6's exact probability bounds.

## 1. Signed stripping

For a connected simple graph on at least three vertices, let S be its support vertices, d_i>=1 their private-leaf multiplicities, L=sum d_i, K the induced nonleaf core, and R=K-S. For B subseteq V(K), let d(B)=sum_{i in B intersection S} d_i. Directly partition dominating sets by their intersection B with K:

    D(G,x)=sum_{B: N_K[B] contains R} x^(|B|+L-d(B)) (1+x)^d(B).

Indeed if a support belongs to B all its leaves are freely selectable, otherwise all its leaves are mandatory; these choices ensure domination of all supports and leaves. Only domination of R remains. In particular every term with a selected support vanishes at x=-1. This gives the exact identity

    D(G,-1)=(-1)^L D(G[R],-1).

More generally, if m=min_i d_i, then in the shifted variable y=1+x,

    D(G,y-1) = (y-1)^L D(G[R],y-1) mod y^m.

One can also retain only subsets containing supports with d(B)<j to compute the first j Taylor coefficients of the shifted polynomial exactly. These conditions can constrain the remaining spectra without bounding the graph order.

A further necessary bound follows from an elementary signed independence estimate. For any graph H on h vertices, form its bipartite closed-neighborhood incidence graph B_H with left and right copies of V(H), joining u_L to v_R iff v in N_H[u]. Summing I(B_H,-1) first over left subsets A, the sum on the right is (1-1)^(h-|N_H[A]|), hence I(B_H,-1)=D(H,-1). Every triangle-free graph on q vertices satisfies |I(F,-1)| <= (5/4)^q (the sharper general theorem is due to Adamaszek, *Extremal problems related to Betti numbers of flag complexes*, arXiv:1109.4775). For completeness: if F has an isolate, I(F,-1)=0. Otherwise choose a minimum-degree vertex v of degree d>=1 and list its neighbors v_1,...,v_d. Partition independent sets according to the first chosen neighbor. The branch choosing none cancels by toggling v; branch i leaves the induced graph obtained by deleting N[v_i] and v_1,...,v_(i-1). The latter vertices are outside N[v_i] since F is triangle-free. This deletes at least d+i vertices. Induction therefore gives the bound since sum_{i=1}^d (4/5)^(d+i)<=1. At d=1,2,3 the sums are 0.64, 0.9216, 0.999424; thereafter the sums decrease, because their ratio is (4/5)(1-(4/5)^(d+1))/(1-(4/5)^d)<=1 for d>=3. Applying this to B_R proves

    |D(G,-1)| <= (25/16)^|R|.

For the mixed spectrum x^gamma (x+A)^ell (x^2+b*x+c)^k this yields (A-1)^ell |1-b+c|^k <= (25/16)^(n-L-s), and for cubic spectrum x^gamma(x^3+a*x^2+b*x+c)^k gives |c-b+a-1|^k <= (25/16)^(n-L-s).

## 2. Finite exclusion theorem

None of the still-unwitnessed spectra in Agent 6's necessary list can occur in a connected graph with at most nine nonleaf vertices and at least one leaf. This excludes 30 possible factor multiplicities (including some impossible parameter tuples), not merely samples of graphs. Specifically the list is the four irreducible cubics (a,b,c)=(4,4,2),(4,5,3),(5,8,5),(5,9,8); the mixed cases A=2,b=1,c=1,3,5; (A,b,c)=(4,2,2),(6,2,2); and all even A>=4,b=c=3.

Completeness of the target generator: if r=n-L<=9 then gamma<=r, since one can choose all nonleaf vertices. For cubic, r=(a-binomial(a,2)+b)k>=k, so k<=9. For mixed A=2,b=1, r=ell+(1+c)k, bounding both multiplicities by 9. For A=4 or 6,b=2,c=2, gamma=(A-1)ell<=9 and r=(A-binomial(A,2))ell+3k, so ell<=3, k<=12 (a loose common bound). For b=c=3,A>=4, gamma=(A-1)ell+k<=9 gives A<=9 and ell,k<=9. The loops are thus exhaustive. A connected graph with only one nonleaf vertex is a star, which does not realize any of the listed spectra: for the mixed cases the only possible negative even integer root of a star is -2 for K2, by (A-1)^d=A^(d-1); for the cubic cases the only degree-three star block has coefficients (4,3,1), and stars with more leaves have no repeated nonzero root (differentiating (1+x)^d+x^(d-1) forces a putative repeated root x=d-1, impossible). If all nonleaf vertices are supports, gamma=r, impossible for the cubic cases and A=2,b=1 by the displayed formulas. The remaining mixed cases then have A>=4, impossible because the domination polynomial is a product of star-block polynomials x((1+x)^d+x^(d-1)), none of which has root -A by coprimality.

The exhaustive program generates unlabeled cores by adding a vertex with every possible neighborhood to all canonical graphs of the previous order. Its canonicalization begins with degree partition, iteratively refines by neighbor counts into each ordered cell, and recursively individualizes every vertex of the first nonsingleton cell, retaining the lexicographically least adjacency vector. Swapping twins (equal neighborhoods outside the pair) is an automorphism preserving the current partition, so skipping their redundant branches is sound. Every graph has a vertex deletion, proving completeness inductively. Counts at r=2,...,9 are 2,4,11,34,156,1044,12346,274668; connected counts are 1,2,6,21,112,853,11117,261080.

For each connected core K, enumerate every nonempty proper support mask S containing every core vertex of degree one (otherwise that vertex would be a leaf of G). Enumerate positive partitions of L into |S| summands, with gamma-|S|<=2(r-|S|)/5 from Agent 15. Compute C3 as the number of distinct closed triples centered at residual vertices of core degree two. Such triples are precisely the minimal closed triples in G (they contain no leaf). Keep only partitions with sum binomial(d_i,2)=C3-z, where z=p3/3 of the target's shifted root moments. Apply the signed stripping identity, then compute kappa exactly as the minimum size of B subseteq R with N_K[B] union N_K[S] containing R; require |S|+kappa=gamma. Finally try every distinct permutation of each retained partition over S; use the exact B-expansion in Section 1 to count minimum dominating sets, total dominating sets, and if both agree, all coefficients.

## 3. Replay

From the repository root:

    cd problems/four-distinct-domination-roots/sims
    python3 four-root-targets-agent49.py > /tmp/targets49.txt
    g++ -O3 -std=c++17 four-root-core-agent49.cpp -o /tmp/core49
    /tmp/core49 /tmp/targets49.txt 9

All arithmetic is integral and fits signed 64-bit for the generated targets (largest graph order 22). The executed output has zero witnesses and zero cases passing both minimum-set and total-set counts after the preceding filters. At order 9, for example:

    C-4-5-3-3 masks=27474685 overlap=841259 sign=139939 gamma=20096 exact=0 witnesses=0
    C-5-8-5-3 masks=76702763 overlap=16507952 sign=8430505 gamma=0 exact=0 witnesses=0
    M-2-1-1-5-2 masks=27474685 overlap=606367 sign=197480 gamma=60202 exact=0 witnesses=0
    M-2-1-1-7-1 masks=76702763 overlap=29572802 sign=16295678 gamma=304815 exact=0 witnesses=0
    M-2-1-3-5-1 masks=9366924 overlap=0 sign=0 gamma=0 exact=0 witnesses=0
    M-4-2-2-3-5 masks=261080 overlap=0 sign=0 gamma=0 exact=0 witnesses=0
    M-6-2-2-1-6 masks=74956153 overlap=0 sign=0 gamma=0 exact=0 witnesses=0

The earlier core-order <=7 census of Agent 15 is complemented, not superseded for its different scope. The new signed identity and bound are order-independent; the exclusion theorem is explicitly finite. There is no new realization and no claim that these spectra are excluded in unbounded order.
