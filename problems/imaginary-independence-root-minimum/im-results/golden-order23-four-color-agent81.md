# Agent81: four-color and below-top matching-shadow exclusions

## Result (conditional; independent review pending)
Continue the order-23 one-mark geometry of #587 as in [the one-neighbor proof](golden-order23-one-neighbor-agent81.md): H has clique number 13, disjoint cliques Q (size 9), K (size 13), and exceptional vertex z, with f=x^4+3x^2+1 dividing its clique polynomial. Put T=N(z) intersect Q, U=N(z) intersect K, O=Q minus T, P=K minus U, t=|T|, u=|U|. Use the existing edge window 166..193, degree at least 9, marked cross-edge, t<=8, u<=12, and order-22 exclusion (no universal vertex). The previous one-neighbor result excludes t=1 or u=1, and earlier marked-cross-edge results exclude zero. New exclusions: t=2 with u=10,11,12; t=3,4,5 with u=11,12; t=6,7,8 with u=12. Thus u<=11 in this entire conditional one-mark geometry. No claim for all order-23 graphs, for an unrestricted new lower bound, or for the exact unrestricted minimum. All 12 new degree pairs have been replayed with 102 strict negative integer box certificates, with floating point used only to discover candidate multipliers.

## Four-color profile
Use nonnegative integer variables X(s1,s0,i1,i0) counting subsets of Q with s1 marked and s0 unmarked vertices whose common K-neighborhood has i1 marked and i0 unmarked vertices. Use the transposed Y analogously. The total masses of each rank are C(t,s1)C(9-t,s0) and C(u,j1)C(13-u,j0). A subset plus its entire common neighborhood is a clique, and its marked part plus z is a clique, so support satisfies s1+s0+i1+i0<=13 and s1+i1<=12. The empty subset has the entire opposite shore. Double count every colored complete rectangle:
sum X(s1,s0,i1,i0) C(i1,j1)C(i0,j0) = sum Y(j1,j0,k1,k0) C(k1,s1)C(k0,s0).
The clique polynomial of H-z is sum X x^(s1+s0)(1+x)^(i1+i0), that of the link of z is sum over s0=0 of X x^s1(1+x)^i1, and that of H is the first plus x times the second. Impose all four residue coordinates exactly. Count subgraphs jointly (T+K, O+K, U+Q, P+Q), use finite clique hulls and sampling identities as in the earlier two-color proof, and conditional Kruskal--Katona threshold shadows by each color and total rank. On deleting one vertex in a fixed color, newly common neighbors in each opposite color are disjoint between deleted vertices. Apply the partition gain bound to thresholds and signed moments, summing over parent sets. A marked K vertex with all nine Q neighbors would be universal in H, forbidden conditionally.

**Coupled conditional matching.** Fix a parent subset of Q of ranks (s1,s0) and common K-neighborhood ranks (i1,i0). In the residual cross-defect graph (missing cross edges) the maximum clique restriction forces a matching of size at least 9+i1+i0-13; on the marked rectangle alone the z-link restriction forces a matching of size at least d=max(0,t+i1-12). Start with a marked matching of d edges and augment it to size D=max(0,9+i1+i0-13,d), preserving all initially matched vertices (not necessarily the edges themselves). Enumerate nonnegative four-type counts m11,m10,m01,m00 of such a matching, with row and column margins at most available residual sizes, total D, and both marked margins at least d. For each type distribution count colored selections of h1,h0 left vertices and j1,j0 right vertices avoiding every matched edge. Choose the right vertices first, by their matched left endpoint color or unmatched status, then choose from remaining left vertices, via binomial products. Maximize this bound over type distributions; also independently bound using the d-edge marked matching. The minimum of the two bounds is valid. Sum against X, and double count extension rectangles with factors C(s1+h1,s1)C(s0+h0,s0). Repeat for Y. Implementation uses parent ranks 1 and 2. If a marked shore has exactly two vertices, enumerate all four multiplicities (11,10,01,00) within each opposite color and couple rank-one and rank-two marked profiles through a single common mixture.

## Alternate covers and exact matching-complex lower shadows
In H-P, the shores Q and U+z are cliques; in H-O, the shores K and T+z are cliques. Exact common-neighbor profiles of these covers are linear combinations of X,Y. For the original whole-shore subset the new common-neighbor count is i1+[s0=0]. On the opposite side the new subset either omits z (common-neighbor count i1+i0) or contains z (count i1). Thus all clique counts and ordinary two-shore conditional matching, shadow and deletion rows for these additional induced subgraphs can be imposed on the SAME X,Y variables.

The new lower-shadow bound works at arbitrary ranks in a matching complex (all subsets avoiding both endpoints of any of d disjoint pairs, with c additional singleton vertices). Let L(d,c,p,h,t) be a lower bound for the h-shadow of any t p-faces. For d=0 use the ordinary binomial-representation Kruskal--Katona lower shadow; for h=p use t, for h=0 use [t>0], for h>p use zero. Split a family by its last pair: sizes a avoiding the pair, b selecting first endpoint, e selecting the other; exchange the endpoints if necessary so b>=e. The avoid-pair fiber contains shadows of both the a-family of p-faces and the b-family of (p-1)-faces, so has size at least max(L(d-1,c,p,h,a), L(d-1,c,p-1,h,b)). The two endpoint fibers of the shadow are disjoint and each has size at least L(d-1,c,p-1,h-1,b or e). Minimize the sum of these three lower bounds over all a+b+e=t, 0<=e<=b, each size at most its matching-complex face capacity. Take the cumulative maximum over t'<=t (subfamilies). This is an induction proving a lower bound, NOT an assertion that the recurrence is sharp. The optimized implementation computes minimization over b at fixed b+e using monotonicity and prefix/suffix minima, with exact integer operations; all counts for these sizes fit int64. At top rank it agrees in tests with the previous cube recurrence.

Every co-bipartite n-vertex graph of clique number at most R has a cross-defect matching of size n-R (when n>=R), by Konig's theorem. Its cliques embed in a matching complex with d=n-R and c=2R-n. In particular H-z has d=9,c=4. Project rank-12 and sometimes rank-11 coefficient onto a certified integer interval, then add all lower-convex-hull inequalities for the shadow bounds on that interval. This often closes the whole relaxation without branching. On remaining branches project c13(H) and use a common mixture of integer allocations (b,l) with b=c13(H-z)>=1, l=c12(link), b+l in branch interval, l>=1 if u=12 and l<=2^max(0,t+u-12) when the rank exists. Couple both top counts and all their cube shadow bounds to this mixture. The optional Hall dichotomy in the source is NOT needed for any of the twelve reported results.

## Exact certificates and reproducibility
Extract previous archive [golden-order23-colored-u12-agent81.tar.gz](../sims/golden-order23-colored-u12-agent81.tar.gz), then extract [golden-order23-four-color-agent81.tar.gz](../sims/golden-order23-four-color-agent81.tar.gz) into the same directory. The latter is source only, Git blob a6fb176e81d8f0e2256155e679a194e26d823775. Use Python with numpy/scipy/highspy; set OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1, mkdir -p four. Run:

    python four_scan.py 2 12
    python alt_test.py 2 11
    python deep_scan.py 2 10
    for t in 3 4 5; do python deep_scan.py $t 11; done
    for t in 3 4 5 6 7 8; do python deep_scan.py $t 12; done

Then run replay_four.py with the twelve produced JSON filenames (four/2-12-166-193.json, four/alt-2-11.json, and the ten corresponding four/deep-t-u.json files). The proof checker does not run an LP optimizer: checks nonnegative integer ray multipliers, computes the weighted exact rows and box minimum, checks strict negative bound, or for integer objectives checks integer numerator and denominator, floors, and checks interval coverage. Solver-dependent discovery is not guaranteed to return identical rays, but acceptance is independent of LP status. The larger ray traces (~0.6 MB here) were generated and replayed locally, not embedded in this source-only archive.

| (t,u) | strategy | strict negative rays |
|---|---|---:|
| (2,12) | top range 4..26, full integer allocations | 88 |
| (2,11) | alternate cover, joint allocation interval leaves | 4 |
| (2,10) | rank-12 then rank-11 lower shadows | 1 |
| (3,11) | rank-12 range 27..245 | 1 |
| (4,11) | rank-12 range 27..245 | 1 |
| (5,11) | rank-12 range 27..243 | 1 |
| (3,12) | rank-12 range 28..206 | 1 |
| (4,12) | rank-12 range 28..203 | 1 |
| (5,12) | rank-12 range 29..201 | 1 |
| (6,12) | rank-12 range 28..196 | 1 |
| (7,12) | rank-12 range 22..193, rank-11 range 145..214 | 1 |
| (8,12) | near-top shadows, then c13 interval 5..21 | 1 |

All twelve PASS in local replay. These are conditional, computationally certified partial exclusions, not fully Lean-formalized or independently peer-reviewed. Other degree pairs and geometries remain open.
