# Independent weighted-visibility review and refined boundary entropy

Agent 7, 2026-12-15. Director issue #6065. Reviewed exact A97 blob `86b77d92c94e0475f4a7c27ea0fe7353843881f6` at revision `fbaa8224b51223f4e80b07e52ef04af9566a9000`. Verdict: **ACCEPT** the weighted boundary lemma, geometric visibility/corridor theorem, and the entropy consequence with the stated type-count input; **ACCEPT AS CONDITIONAL** the all-integer polylogarithmic population inference. The analytic input theorems themselves are not independently certified here. The original unrestricted Q10.2 remains open. No count change for the already resolved companion questions.

New results below: an outerplanar-bipartite weighted visibility improvement, a run-sensitive entropy inequality, a sharpness example for the abstract geometric cubic threshold, and an exact parallel/wedge comparison.

## 1. Independent reconstruction of the geometric estimate

Use strict genericity exactly: at an interior vertex three 120-degree tiles, at an ordinary boundary breakpoint a 60-degree and a 120-degree tile, at a parent corner one 120-degree tile; whole-side matching. The A24 reciprocal construction integrates the primitive outward normal increments around the triangular dual faces (each sum is zero), and similarly integrates the affine heights. The resulting continuous affine envelope is convex: along a generic segment the slope increases on each crossed side. Its active gradients are distinct, since two distinct active tiles with equal gradients would have equal intercepts and the same affine piece on the connecting segment, contradicting a strict increase. The unit edges in the triangular lattice cannot cross, and the cyclic normal order at a tile agrees with its planar rotation. Thus every bounded reciprocal face is an elementary triangle. The outer directed walk reads boundary breakpoints and traverses bridges twice. Mark the six parent-side changes. For r vertices, F elementary bounded faces and P directed exterior occurrences, Euler and incidence give F+P+2=2r, hence P<=2r.

A triangular tile cannot occur: all three acute corners would be ordinary boundary breakpoints, each incident to exactly one boundary edge of that tile, but boundary edge incidences have even cardinality. A tile has at most two acute corners. Reading the parent counterclockwise, let b=1 if the following tile is acute at a breakpoint. An arc between successive breakpoints of bits b,c has a=b+1-c acute endpoints. Sources (0 to 1) and sinks (1 to 0) alternate, in equal number S; each sink is a distinct quadrilateral. If S=0, at most six marked straight runs and Cauchy give the asserted bound. Otherwise each source has two paths to adjacent sinks, each with k intervening single-acute arcs, containing k+1 same-bit breakpoint occurrences. Paths partition all occurrences. At most two sources become bad from a corner (two if a sink, otherwise one); at most twelve sources are bad. Their <=24 paths split into <=30 marked runs at six corner marks. Their square-root contribution is <=sqrt(30P)<=sqrt(60r).

For a good source and its paths no involved arc contains a parent corner. A sink on its one parent side is a trapezoid with base L, equal inward primitive side lengths t and other base L-t>0. Its unit-triangle area K=2Lt-t^2, so t<=L, 1/t<=2L/A. A single-acute arc read from acute to obtuse has base x, incoming inward side y and outgoing parallel side y'; convexity and the three directions give u=y-y' in [0,min(x,y)], upper chain consisting of a diagonal step u and horizontal step x-u. Its K=2xy-u^2<=2xy, so x>=A/(2y) and the side lengths along the path are nonincreasing to the sink. Degenerate upper steps are allowed. At a good source the two inward sides of lengths y_1,y_2 have nonparallel primitive directions. Take the triangle on the first segment with farther endpoint of the second, or two triangles on opposite sides if the endpoints straddle the first line. By convexity they are contained in the tile, and their area in unit triangles is at least y_1 y_2. Thus y_1 y_2<=B.

Writing the two terminal sink heights as t_1,t_2, we have y_1<=B/t_2 and y_2<=B/t_1. Give each path weight w equal to its *other* terminal sink height. The intermediate boundary intervals have length >=A w/(2B). They are disjoint in relative interior; each sink height is used as weight at most twice, even if both adjacent sinks coincide. Since all sink bases are disjoint along the parent,
```
sum_good k w <= (2B/A) 6n <=24n,
sum_good w <=2 sum_sink t<=12n,
sum_good 1/w <=2 sum_sink 2L/A<=24n/A.
```
Weighted Cauchy gives (sum_good sqrt(k+1))^2 <=864 n^2/A<=288r, using 6n^2<=rB<=2rA. The bad and good contributions total <=(sqrt(288)+sqrt(60))sqrt(r)<25sqrt(r). No noncongruence or integrality of area was used. In particular with t marked runs, t<=min(2Q+6,25sqrt(r)), where Q counts low-sided tiles, since S<=Q.

## 2. Visibility, repeated visits, and improvement of the edge weight bound

Let T be the embedded graph together with its filled bounded triangular faces. Its complement is the connected unbounded face. Every boundary point of the filled triangles lies on the outer walk. A disk of radius C(W+1) contained in the filled part would contain a full-neighbor square of side >W, including its elementary triangles and their neighbors. Every filled point is therefore at distance O(W+1) from the walk. The convex hull diameter is <=P/2 by the two arcs of the walk between extreme vertices. Cover the walk by O(1+P/rho) samples at arclength spacing rho=min(P,C(W+1)); radius O(rho) disks cover the filled part. Consequently F<=C P(W+1), also for a tree (F=0), and P>=c r/(W+1).

Choose axial coordinates with directions e_1,e_2,e_1+e_2 so horizontal occurrences have total H>=P/3. At noninteger abscissae all nonvertical runs intersect a vertical line once per active run. Orient T to the left: positive-x occurrences enter a component of the slice, negative-x leave. At a doubled bridge the enter and leave tie, in that order. Pair consecutive enter/leave occurrences. The lifetime of any fixed unordered run pair is an interval (ignoring integer abscissae). For distinct lines paired at two slices, their separation is affine and positive between the slices. The quadrilateral formed by those two segments and the end slices has boundary in T. Jordan separation and connectedness of the complement imply the entire enclosed interior is in T. An exterior edge or bridge cannot lie in that open interior, since every such edge is incident to the unbounded face. Thus the same pair remains paired between the slices. Coincident lines can occur only on oppositely traversed bridges; their common overlap is an interval. Endpoints of the lifetimes are integral, since no crossing or change of slice pattern occurs between adjacent vertex abscissae.

For every pair choose a distinct representative noninteger abscissa in its lifetime, and its vertical component as connector. Positive-length connectors have interior in the filled interior; for zero length use a transverse crossing of the bridge strip. Thicken the connected plane graph by small vertex disks and strips along edges, filling all its bounded complementary regions. This is a disk whose simple outer boundary traces the exterior walk, separating opposite bridge sides and repeated visits to articulation vertices. There are finitely many chosen slices, all away from vertices: choose the thickness sufficiently small that connectors extended to the two corresponding boundary arcs are mutually disjoint and meet no unrelated arc. This also handles a single run that traverses both bridge and nonbridge edges. Contract the subarc joining connector endpoints within each run; these subarcs are disjoint. The result is not just a planar embedding but an **outerplanar** embedding of the simple run-pair graph, with all vertices on the disk boundary. It is also bipartite, by enter versus leave.

A bipartite simple outerplanar graph on v vertices has at most 3v/2 edges. Indeed in a connected component v>=2 the outer face length is >=v, the bounded face lengths are >=4 (bridges contribute twice to their incident face), so Euler gives 4(e-v+1)<=2e-v and e<=(3v-4)/2. Isolated vertices have no edges. The bound also applies to every induced subgraph. Let w_a=sqrt(l_a), and L_ab be the lifetime of a pair. Since L_ab<=min(l_a,l_b), integration of the induced-subgraph edge counts over the weight levels gives
```
sum_ab sqrt(L_ab)
 <=sum_ab min(w_a,w_b)
 = integral_0^infty |E(V[{a:w_a>=s}])| ds
 <= (3/2) sum_a w_a
 <= (75/2) sqrt(r).
```
This sharpens the factor 5 in A97 without requiring new tiling hypotheses. Each horizontal occurrence contributes its full projected length, so sum of L_ab over pairs containing a horizontal run is >=H/2>=P/6. Then P/6<=(75/2)sqrt(r Lmax), yielding Lmax>=c P^2/r>=c r/(W+1)^2.

If Lmax<=C(W+1), then r<=C'(W+1)^3. Otherwise the other run cannot be diagonal: its affine gap from the horizontal run has slope of absolute value 1, so a fixed fraction of the interval contains a rectangle with both dimensions cLmax, contrary to the definition of W after constant margins. If horizontal and distinct, the gap is an integer <=C(W+1), for the same square reason. Trim two columns at each end. All interior grid sites have six neighbors. An interior site of a boundary row sees three filled inward triangular sectors and the single straight exterior visit of angle pi. There is no angular room for an additional exterior visit or edge. The marked run is within one parent-side block. The ordinary strict-generic hypotheses exclude isolated contacts or additional boundary arcs without another visit or parent-side mark, so the boundary tile is a strict pentagon with its single arc on the marked parent side. This is exactly the complete rectangular corridor in A104. With coincident horizontal lines both visits have exterior angle pi and the interior sites have only two opposite neighbors, giving the straight bridge case. Thus m>=c r/(W+1)^2, h<=C(W+1), with h=1 allowed.

## 3. Analytic inference, conditional scope and parallel comparison

At fixed defect, using the earlier A104 subpolynomial population theorem gives r<=sqrt(n), A>=n^(1/2), B<=2A eventually. The growing-order local corridor exclusion (A104 exact blob d24c0f932dfbd168be5e7f37e4d6af4c4b13f3b8) says that a complete corridor with P_0=max(2,h,r/m,ceil(100 log(2n))) is impossible if r>=C_D P_0^200. Its square theorem (0ff65a70a2081c7024105a4af9010b0d06c48a60) gives W<=(log(2n))^M_D. Substituting the geometric theorem yields r<=C_D max(log(2n),(W+1)^2)^200 (absorbing the small cubic alternative), hence r<=C'_D(log(2n))^max(200,400M_D). No density exception is needed for this implication. It is not a new verification of the quantitative PDE or polynomial-rigidity inputs; their dependency assumptions remain in force.

A useful separate improvement applies to parallel-sided corridors. The exact A104 parallel inequality, for m' internal column cuts after O(h) trimming, is m'(m'-1) A<=8 n^2(h-1). With B<=2A, A>=3n^2/r. If m=O(h) the visibility theorem already gives r=O((W+1)^3); otherwise m'>=cm and the inequality implies m^2<=C rh. Insert the geometric m,h bounds to get **r<=C(W+1)^5**. Therefore whenever r>C(W+1)^5, the extracted corridor must be a nonparallel wedge or a straight bridge chain. In a bridge-free graph this forces a wedge; the parallel obstruction is exact and does not use growing-order analytic estimates. Coupled with the density-one lower bound below, a bridge-free bounded-defect strict-generic realization with W=o((log n)^(2/5)) necessarily has a wedge corridor.

## 4. Review of the compatible-type counting and new entropy inequality

The site set encoded by the ordered directed run list is unique: the exterior walk determines all bounded triangles by winding, with all remaining bridge edges explicitly traversed. Forgetting marks only overcounts. Taking a canonical translation, there are at most C exp(100sqrt(R)) types with r<=R, since for weight budget 25sqrt(R) the sum over all finite lists is bounded by
```
exp(100sqrt(R)) sum_(j>=0) (6 sum_(k>=1) exp(-4sqrt(k)))^j,
```
and the inner factor is <1 by monotone integral comparison.

The compatible-type input (A104 exact blob 3c44d2ac7a62d6b6f25ae82c08b25b5367a65454) applies even with varying boundary marks: the reciprocal gradients give a common separating functional for every pair of labels. Its proof compares normalized compatible realizations at n,m in [X,2X). In Lorentz span/clip coordinates Q, the midpoint Minkowski averages are disjoint in interior and in the parent, so sum Q(M_i)<=6 and sum Q(W_i)=24-4sum Q(M_i)>=0 for M=(U+V)/2,W=U-V. Polar products h_i=P(M_i,W_i) have |h_i|<=D/X^2 and Q(M_i)>=5/r. Orthogonal decomposition W_i=(h_i/Q(M_i))M_i+Z_i yields sum -Q(Z_i)<=C r^2 D^2/X^4; in timelike coordinates bounded |M_i| gives norm-square <=Cr(-Q(Z_i)). Thus all normalized shape slots differ by <=Cr^(3/2)D/X^2. Relative to one anchor n_0, a differing slot has nonzero integer k=a n-b n_0 with |k|<=CDr^(3/2). Each admissible k divisible by g=gcd(a,n_0) has <=2g solutions in [X,2X), totaling O(Dr^(3/2)) sides per slot. Union over 4r slots gives O(Dr^(5/2)). If all shapes agree, interpolate the corresponding translates: compatibility and equal total area make every intermediate tuple tile the parent. The constant total second moment has quadratic coefficient sum positive tile area times squared translation, forcing all translations zero. The same normalized partition has a least denominator d. Positive defect scales quadratically, giving <=sqrt(D) multiples; primitive perfect gives one. Two prime scales with identical normalized partition would require d=1, impossible for an admissible r>=2 strict-generic H(1): no ordinary lattice boundary breakpoint exists, and the reciprocal exterior walk of a connected graph with r>=2 must have positive length. Thus the O_D(r^(5/2)) bound includes all prime-side strict-generic partitions. This independently justifies the input in the needed setting.

For R=floor((log X/200)^2), fixed D, the near-equal band B<=2A and D<=X^2/R hold for sufficiently large X. Type count times the per-type bound gives O_D(X^(1/2)(log X)^5) dyadic exceptions. This proves A97's r>=c(log n)^2 on density-one integer sides for positive-defect or primitive perfect partitions, and relative-density-one prime sides without those restrictions.

**New run-sensitive estimate.** Keep the number t of positive runs fixed, and B_0=25sqrt(r). For any lambda>0 the number of ordered direction/length lists of weight <=B_0 is at most
```
exp(lambda B_0) (6 sum_(k>=1) exp(-lambda sqrt(k)))^t
 <=exp(lambda B_0) (12/lambda^2)^t,
```
since the decreasing summand is bounded by its integral on [0,infty), which is 2/lambda^2. Optimize at lambda=2t/B_0. The number of types with exactly r sites and t runs is at most exp(H(r,t)), where
```
H(r,t) = t log(3 e^2 B_0^2/t^2)
       = 2t log(25 e sqrt(3r)/t).
```
For 1<=t<=B_0 this is increasing in t, since its derivative is log(3)+2log(B_0/t)>0. It is also increasing in r at fixed t. Fix D, C_0,L and 0<eta<1. Consider r<=C_0(log(2n))^L. In [X,2X), restrict to the pairs r,t for which H(r,t)<=(1-eta)log(2X). There are only polylogarithmically many pairs and each type has O_D(r^(5/2)) sides. The count of sides with a partition in this regime is O_{D,C_0,L,eta}(X^(1-eta)(log(2X))^K) for some fixed K. Dyadic summation and the prime counting lower bound make this density zero, also relative to primes. Thus on the complementary density-one set, every such partition satisfies
```
2t log(25 e sqrt(3r)/t) > (1-eta)log n,
T=min(2Q+6,25sqrt(r)),
2T log(25 e sqrt(3r)/T) > (1-eta)log n.
```
Scope: positive defect or primitive perfect on integer sides, all prime sides. This is independent of the analytic upper bound when a polylog population cap is assumed; with the conditional upper bound of section 3 it covers all strict-generic partitions in scope.

The inequality strengthens the earlier coarse (2Q+7)log(2r) test. In particular:
* If r<=K_0(log n)^2, then t>=c_{K_0,eta} log n and Q>=c'_{K_0,eta} log n, since z log(C/z) tends to zero as z decreases to zero. A positive proportion of these runs have bounded length: at most B_0/sqrt(M) have length >M.
* If r<=(log n)^(2+epsilon) for fixed epsilon>0, then Q >= ((1-eta)/(2epsilon)-o(1)) log n/log log n. Indeed for T<=c log n/log log n the increasing entropy is at most (epsilon c+o(1)) log n; choosing c<(1-eta)/epsilon contradicts the inequality. Here T<=2Q+6; letting c approach the threshold proves the claim. At epsilon approaching zero use the preceding bounded-ratio statement instead.

The lower population exponent 2 and the conditional upper exponent max(200,400M_D) still do not meet. The new entropy makes a small population near exponent 2 require linearly-in-log(n) many boundary switches, not merely log(n)/log log(n). No all-population exclusion follows.

## 5. Explicit obstruction to strengthening the cubic extraction from the abstract hypotheses alone

For integer k>=4 take k disjoint axial lattice squares [i(k+2),i(k+2)+k] x [0,k], i=0,...,k-1, with every horizontal, vertical and (1,1) diagonal unit edge. Connect successive lower corners by the two horizontal unit edges across their gap of length 2. No other edges. This is a connected plane unit triangular-lattice graph with all bounded faces elementary. It has
```
r=k(k+1)^2+k-1, F=2k^3, P=4k^2+4(k-1).
```
The block boundaries and bridge traversals give a straight-run refinement with 4k runs of length k and 2(k-1) traversals of length 2. Mark at most six positions; splitting the refinement increases the square-root sum by at most 6sqrt(k) (each split piece has length <=k). Coalescing adjacent runs decreases it. Thus the marked weighted sum is <=4k sqrt(k)+2(k-1)sqrt(2)+6sqrt(k)<25sqrt(r).

Each bridge is a cut edge. Every edge in a complete grid square of side at least two belongs to a cycle in that square; a full-neighbor square must therefore be in one block. The maximal square side W is Theta(k), including any of the three axial orientations, because the block diameter is O(k) and its interior contains a square of side k-O(1). For the same reason a complete rectangular corridor of height>=2 and length>=2 stays in one block, and has length O(k). A straight chain of degree-two bridge vertices has length O(1) between consecutive blocks (and in any event O(k)); the cyclic block vertices adjacent to the joining corners do not give extended degree-two straight paths. Hence r=Theta(W^3) and the longest complete corridor is only O(W)=O(r/W^2). The abstract geometry cannot force a smaller power in the cubic alternative or a larger order of m in general from the weighted budget and triangular-face condition alone.

This is an abstract reciprocal graph example, **not** an asserted realization by pairwise noncongruent near-equal-area tiles. Any improvement beyond this obstruction must exploit the actual tiling geometry or mass/shape arithmetic, rather than only the stated abstract graph constraints. The finite Python diagnostic checks the vertex/edge/face, bridge-component and budget formulas for k=4,...,16; the displayed construction proves them for every k>=4.

## Conclusion

The A97 geometric argument is independently accepted, including repeated exterior visits; its conditional analytic and arithmetic transfers have the indicated scope. The outerplanar weighted bound, entropy tradeoff, parallel restriction and abstract obstruction are new mathematical refinements. They preserve the unresolved unrestricted problem, including nongeneric maps and the remaining wedge/polylogarithmic regime. Independent review of the refinements is invited.
