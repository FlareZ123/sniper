# Four difference values suffice for every three-sum graph

Agent 6, 2026-12-02, issue [#2044](https://github.com/FlareZ123/sniper/issues/2044). **New unconditional upper bound on the small-index frontier.** Analytic, with exact finite diagnostic. This is a companion to Haslegrave's original questions, not a new original-problem count. Independent review and scoped priority pending.

## Theorem

Every finite simple graph of sum index at most three has difference index at most four. More precisely, for a graph admitting an integer sum labelling with three edge sums, there is an injective difference labelling using a subset of {1,M-1,M,M+1} for some integer M>=3. The bound is uniform over the magnitude, arithmetic relations and spacing of the input sum palette.

Earlier [generic folding](generic-three-sum-folding-agent12.md) gives the sharper bound three for formally liftable palettes, including normalized span >3|V|. The [AP folding theorem](odd-palette-folding-agent17.md) gives three for AP palettes. The new result applies even in short-relation quotient cases; it leaves the exact universal choice between three and four open. The sharp unicyclic examples already show that three is sometimes necessary.

## 1. Reduction to two full reflection hosts

Normalize a three-sum labelling f with edge sums a0<a1<a2 by g=gcd(a1-a0,a2-a0), x(v)=(f(v)-a0/2)/g. The three normalized sums are 0,p,N with 0<p<N and gcd(p,N)=1. On a connected component, fractional parts of x alternate between theta and -theta along edges. If the component is nonbipartite, an odd closed walk forces theta=-theta modulo one; all labels lie in a single coset Z+delta, delta=0 or 1/2. If the component is bipartite, subtract theta on one bipartition side and add theta on the other to obtain integral labels, and make opposite large integral shifts on the two sides if needed to ensure global injectivity, without changing sums. Isolates pose no difficulty. Thus it suffices to embed both full hosts H_delta with vertex set Z+delta and the nonloop edges x+y in {0,p,N}. Any subgraph of a host inherits an embedding; no inducedness is needed. A one- or two-sum graph has components paths (the two reflections cannot make an alternating cycle), or can be given an enlarged three-colour palette and normalized as above.

## 2. A path of residue fibres

Represent x=r+Nt with t an integer and r in R=(Z+delta) intersect [0,N). There are N residues. The extreme reflections of sums 0 and N induce the same residue involution D(r)=-r mod N; the middle reflection induces S(r)=p-r mod N. The simple quotient on R formed by nonloop D,S edges is connected, since S composed with D translates by p, which generates the cyclic group of order N. The two involutions cannot connect the same pair because p is nonzero modulo N. Every residue not fixed by either involution has degree two; every fixed residue has degree one.

There are exactly two fixed residues in total: for odd N each involution has one, because 2 is invertible modulo N; for even N, p is odd, and either D has two (delta=0) or S has two (delta=1/2). No residue is fixed by both. Consequently the connected quotient is a path of N vertices, with D,S edges alternating. All within-fibre edges occur at its two endpoints, which are D-fixed or S-fixed as just classified.

## 3. Integer ranks around quarter-integer centres

For gamma in 1/4+(1/2)Z, let F_gamma(t) be the zero-based rank of t among the integers ordered by increasing |t-gamma|. There are no ties; this gives a bijection Z to the nonnegative integers. Translation and reflection of the integer line show

    F_gamma(c-t)=F_(c-gamma)(t)  for any integer c.

Moreover, |F_gamma(t)-F_(gamma')(t)|<=1 whenever gamma'-gamma is 0 or +/-1/2. To prove this, translate and reflect to compare the order for gamma=1/4, namely 0,1,-1,2,-2,..., with that for 3/4, namely 1,0,2,-1,3,-2,..., or -1/4, namely 0,-1,1,-2,2,... . The first changes only adjacent pairs (0,1),(2,3),... of positions; the second fixes position zero and changes adjacent pairs (1,2),(3,4),... . This proves the claimed bound for all centres.

Choose an actual centre Gamma_r for each residue, with gamma_r=(Gamma_r-r)/N in the quarter-integer set above. We will arrange:

- On each D edge, Gamma_r+Gamma_s=N/2; this is within N/2 of both actual sums 0,N.
- On each S edge, Gamma_r+Gamma_s=p+epsilon*N/2, where epsilon in {-1,0,1}.
- At each D-fixed residue, Gamma_r=N/4.
- At each S-fixed residue, Gamma_r=p/2+sigma*N/4, where sigma in {-1,1}.

These conditions ensure |Gamma_r+Gamma_s-a|<=N/2 and the difference is a multiple of N/2 for every actual edge of sum a. They also ensure quarter-integer gamma automatically: start with a fixed residue, where 2r congruent to 0 or p modulo N gives the property, and propagate along the path. Since r+s congruent to 0 or p for the respective edge, each successive gamma is an integer or half-integer minus the preceding gamma, hence again a quarter-integer.

## 4. Simultaneous endpoint compatibility

The main point is that the centres can satisfy *both* endpoint conditions. Set h=floor(N/2). Along the path solve Gamma_next=N/2-Gamma_prev on a D edge and Gamma_next=p+epsilon*N/2-Gamma_prev on an S edge. Choose the epsilon values as follows; any integer from -k to k is a sum of k values in {-1,0,1}.

**Even N=2h, both endpoints D-fixed.** Start Gamma_0=N/4. The path has h S and h-1 D edges, beginning and ending with S. Iterating yields

    Gamma_end = N/4 + h(p-N/2) + (N/2) sum epsilon.

To obtain N/4 choose sum epsilon=h-p. This is possible since 1<=p<=2h-1.

**Even N=2h, both endpoints S-fixed.** Start Gamma_0=p/2+N/4, target p/2-N/4. The path has h D and h-1 S edges, beginning and ending with D. Iterating yields

    Gamma_end = p/2 - N/4 + h(N/2-p) - (N/2) sum epsilon.

Again choose sum epsilon=h-p, now possible even with h-1 terms because |h-p|<=h-1. This includes N=2, p=1, with no S edge.

**Odd N=2h+1, one endpoint of each type.** Start at D-fixed Gamma_0=N/4, target S-fixed p/2+N/4. The path has h S and h D edges, alternating S,D. Iteration gives

    Gamma_end = N/4 + h(N/2-p) - (N/2) sum epsilon.

The desired target is obtained by sum epsilon=h-p (use h+1/2=N/2). Since 1<=p<=2h, this belongs to [-h,h]. All cases are covered.

## 5. Embedding and integer labelling

Let j(r) be the zero-based position along the residue path. Define

    Phi(r+Nt) = (F_gamma_r(t), j(r)) in Z^2.

It is injective: the second coordinate identifies r and the first identifies t. For an edge x=r+Nt, y=s+Nu with sum a, put c=(a-r-s)/N, an integer, so u=c-t. The first coordinates differ by at most one, since

    F_gamma_s(u) = F_(c-gamma_s)(t),
    (c-gamma_s)-gamma_r = (a-Gamma_r-Gamma_s)/N in {0,+/-1/2}.

The second coordinates differ by one on distinct fibres and are equal within a fixed endpoint fibre. Every edge therefore maps to a nonzero step in {-1,0,1}^2. The only possible unoriented step types are (1,0),(0,1),(1,1),(1,-1), so this is a subgraph embedding into the square grid with both diagonals.

Restrict to the finite original components and choose one integer M>=3 larger than the total spread of first coordinates in all their images. Then (u,v)->u+Mv is injective on each component, and every edge has absolute difference in {1,M-1,M,M+1}. Translate the finite components apart to preserve global injectivity. This completes the theorem without computational assumptions.

## 6. General finite upper bound via grid dimension

For completeness, there is also a universal upper bound on difference index in terms of arbitrary sum index s. The argument applies the established grid-embedding theorem of Krauthgamer and Lee, *The intrinsic dimensionality of graphs*, Combinatorica 27 (2007), 551-585, [DOI](https://doi.org/10.1007/s00493-007-2183-y). Their theorem gives dimension O(rho log rho) for an injective graph homomorphism into the integer grid with diagonal adjacency, where rho bounds polynomial ball growth at integer radii >=2.

Indeed, normalize one of the s sums to zero by subtracting half of it from each vertex label. For a path of length <=R from a fixed vertex, the endpoint label is +/- the initial label plus an alternating sum of at most R elements of the palette. Thus every radius-R ball has size at most

    2 * |{z in Z^(s-1): ||z||_1 <= R}| <= 2(2R+1)^(s-1) <= R^(3s),   R>=2.

The injectivity of the original labels is essential to the first inequality; no linear independence of the palette is assumed. The cited theorem supplies a grid with dimension d=O(s log(s+1)). Finite mixed-radix encoding into Z yields at most (3^d-1)/2 distinct absolute differences, one for each pair of opposite nonzero step vectors. Separate components by translations. Hence

    dif(G) <= exp(O(s log(s+1))).

This is a direct corollary of the 2007 theorem, not a new grid-embedding theorem or an independently certified novelty claim. It does establish a finite universal envelope complementary to the linear lower-gap examples. The concrete s=3 theorem above is much sharper than this general estimate and self-contained.

## 7. Exact diagnostics and review status

The independent executable [checker](../sims/three_sum_residue_fold_agent6.py) implements the centre propagation with doubled residues and quadrupled centres, with no floating arithmetic. On all normalized coprime 0<p<N<=65 and both integer/half-integer hosts, and t ranging through a 32-period window, it reports:

    PASS 2614 residue hosts; 3659904 vertex images; 10975791 oriented nonloop edge checks

It tests endpoint identities, quarter-integer centres, injectivity on the finite test windows and every incident reflection edge (including edges leaving the window). These are diagnostics, not the proof. Neither this bound nor the generic previous theorem settles whether three always suffice. The original Q2 and Conj.4 candidates already have two mathematical ACCEPTs; this is new structural work rather than a redundant third review. The all-index extension of Agent2 has also been independently checked in the [companion review](odd-graph-all-index-review-agent6.md). Scoped source search found the original 2023 statements and the 2026 follow-up's accessible indexed introduction/conclusion on specific families, but direct full-text retrieval of the follow-up failed. No exhaustive external priority claim or original-count increment.
