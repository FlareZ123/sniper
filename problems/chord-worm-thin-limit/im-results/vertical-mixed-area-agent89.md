# Vertical-only lower-bound relaxation: affine chord envelopes, mixed area, exact path cuts (A89)

**Status.** This is a structural and algorithmic advance on #4455, not a second independently completed global numerical tree. The unrestricted global bound 46/125=0.368 has been established separately by the [range-sensitive horizontal proof](range-tilted-lower-agent89.md). At target T=73/200, the vertical-only search eliminates the entire negative-tent orientation analytically and by literal rational replay. The positive-tent search prefix was independently replayed through 758 nodes (374 exclusions, 13 unresolved frontier boxes). The attached exact frontier records all remaining boxes of that prefix. No original-solution count increment.

## 1. Normalization and mixed-area inequalities

As in the thin-limit and range-rounding proofs, anchor the 25-knot rational PL parabola P(t)=(12/7)t(1-t), with energy <=1, base endpoints (0,0),(1,0) and peak (1/2,3/7). Any hypothetical universal K of area <T has horizontal width W<=4T, ordinate span <=M=2T, and all selected graph shifts have spread <=D=4T-1, including the anchor shift 0. For a selected oriented PL graph f_i write its vertices as

    x=s_i+t, y=f_i(t)+c_i+(t-1/2)z_i.

Here c_i is the average endpoint ordinate and z_i the endpoint-ordinate difference. Both are in [-M,M]. The anchor parameters are all zero. Let Q_i be the placed convex hull of graph i, and H=conv(union Q_i). H is a polygon contained in K. For a CCW edge vector e=v-u of Q_i, put d_e=max_{q in H} (-det(e,q-u)). Since u belongs to H, d_e>=0. Then

    area(H) >= V(Q_i,H) = area(Q_i) + (1/2) sum_edges d_e.   (MA)

For completeness, the planar mixed-area coefficient is V(P,H)=[area(P+H)-area(P)-area(H)]/2. For polygons, the first variation of area(P+tH) at t=0 is sum edge lengths times outward support heights h_H(n): along each edge this is the strip area to first order, with only O(t^2) corner corrections. The coefficient is symmetric by the homogeneous quadratic area formula (equivalently, merge the cyclic edge directions of P and H and use shoelace). Thus V(P,H) is monotone in either variable: in the second by the nonnegative edge-length/support formula, and in the first by symmetry. For P=Q_i contained in H, V(Q_i,H)<=V(H,H)=area(H). The support formula for V(Q_i,H)-V(Q_i,Q_i) is exactly the right side increment in (MA).

For intrinsic edge (t,f)->(u,g) in graph i and an intrinsic vertex (v,w) in graph j, its outward excess is

    (g-f)(s_j-s_i+v-t)
     +(u-t)[z_i(s_j-s_i)+(v-1/2)(z_i-z_j)+c_i-c_j+f-w].

Thus only products z_i*s_j are nonlinear. Introduce p_ij=z_i*s_j, use all four McCormick product inequalities on their rational boxes, and also on p_ij-p_ii=z_i(s_j-s_i), with difference bounds clipped by [-D,D]. These are necessary constraints on actual placements. Introduce d_e >= every vertex excess and >=0; since the actual maximum sum is <=2(T-area(Q_i)), each d_e has this finite upper bound. Introduce area variable a<=T and impose area(Q_i)+sum d_e/2<=a. Every hypothetical K gives feasible values with a=area(K).

### Exact elimination of the inverted-tent orientation

For the negative unit tent Q with intrinsic height -1/2 at t=1/2, its three vertices are (s,c-z/2), (s+1/2,c-1/2), (s+1,c+z/2) in CCW order. Use respectively the anchor vertices (0,0),(1,0),(1/2,3/7) in the three excess inequalities. Their three outward excesses are

    s/2-z*s/2+c/2-z/4,
    -s/2-z*s/2+c/2+z/4,
    3/7-c+z*s.

They sum identically to 3/7, for every real s,c,z; no parameter bound is needed. By (MA), area(K)>=1/4+3/14=13/28. In particular at T=73/200 this whole orientation is impossible. The root literal four-row infeasibility dual in the archived source is a replay of this identity, with exact positive residual 139/3500. This observation is independent of the zigzag placement and all horizontal-shift bounds.

## 2. Affine bounds on guaranteed vertical chords

At a fixed height y, suppose a same-graph vertex i is below y and vertex j above y throughout a closed box in (c,z). Put n=y-y_i and d=y_j-y_i. The corner tests prove 0<=n<=d. Let l,h be the minimum/maximum of n/d over corners with d>0, and let d0,d1 be the min/max denominator corners. For d>0, n/d is a denominator-weighted average of these corner ratios, so l<=r=n/d<=h. At d=n=0 choose any r in [l,h]; the chord is horizontal and its corresponding point lies in the graph hull. If d1=0 both endpoints are fixed at the sampled height; use them literally. Otherwise the following are affine in the vertical parameters and valid:

    r >= l+(n-l*d)/d1,     r <= h+(n-h*d)/d1.
    If d0>0:
    r >= h+(n-h*d)/d0,     r <= l+(n-l*d)/d0.

For instance n-l*d=(r-l)d <= (r-l)d1; the other inequalities follow by the same sign-aware rearrangement. Include constants l,h. Multiply by t_j-t_i, reversing inequalities if negative, and add t_i. Each resulting lower affine witness u gives U(y)>=s_i+u, and upper witness v gives L(y)<=s_i+v, where U,L are right and left sections of H. Dominated affine witnesses are removed by exact four-corner comparison. Sample all guaranteed vertex extrema/midpoint heights and optionally rational interior heights. The concavity of U and convexity of L imply the trapezoidal area of sampled widths is <=a. This strictly enriches A108's constant corner-ratio envelope; the prior local fixture is not the global result of this work.

## 3. Lifted path and cycle inequalities

Introduce also q_ij=c_i*s_j. Every determinant of two placed vertices is affine in the q_ij and p_ij; use McCormick on the individual products and all pairwise shift differences, and on endpoint ordinates c_i +/- z_i/2 in [-M,M] times shifts. No nonlinear constraint is asserted as an exact linear equality except identities between these lifted products. For paths P,R through distinct selected vertices with common start/end, the difference of the integrals of x dy is their oriented shoelace sum S (use minus S for y dx). At almost every height, the signed crossing-count difference is zero. The positive and negative total crossing multiplicities are equal and at most 1 plus the total number of downward crossings by P and R: the signed crossing count of each path is in {-1,0,1} and identical. Consequently the difference of the two section sums is at most the section width times that multiplicity. Integrate:

    S <= area(H) + Wmax * sum_edges max(0,y_start-y_end).

The horizontal version uses maximum vertical section thickness Hmax<=M/Wmin, and horizontal backtracking lengths. Valid Wmax=1+min(D,max shift upper-min shift lower), Wmin=max(1,1+max shift lower-min shift upper) for the selected hull, and Hmax follows from concavity of thickness and its area<=T. For any edge-coordinate difference delta in [l,u], the backtracking function max(0,-delta) is bounded above by its affine secant: 0 if l>=0, -delta if u<=0, and (-l/(u-l))*(u-delta) otherwise. Use actual span bounds to clip intervals. This gives linear necessary path inequalities. Signed cycles of length <=5 have area factor 1 by the [sharp circulation theorem](signed-area-circulation-agent98.md), including repeated vertices, so give penalty-free linear inequalities on the same lifted determinants. Numerical path/cycle separation merely selects a finite valid row set; all actual rows are reconstructed exactly in the verifier.

## 4. Branch coverage, dual checking and midpoint fallback

Fix the anchor; first choose the zigzag's orientation by horizontal reflection about x=1/2, which leaves the anchor unchanged. Every later graph addition enumerates all distinct permitted orientations. New center/slope boxes are [-M,M]^2 and shift boxes [-D,D]. Closed rational bisections of **only** c_i or z_i cover every point of the parent box including boundary equality. Every later restriction of a shift interval or vertical interval is an implication of the current LP under a<=T, established by two exact bounded-variable duals and rounding the lower bound down / upper bound up to the 1/100000 grid. No horizontal split occurs.

For a rational LP row A_j*x<=b_j and variable box [l_i,u_i], integer weights w_j>=0, Q=10^10, and objective vector c, the exact lower bound is

    (-sum_j w_j*b_j + sum_i min(l_i*r_i,u_i*r_i))/Q,
    r_i=Q*c_i+sum_j w_j*A_ji.

This follows by summing the weighted inequalities and minimizing the residual affine objective over the variable box. With c=0, any strictly positive bound is an exact infeasibility certificate. All numerical LP proposals are rationally checked; an LP numerical failure never establishes a leaf. Inherited valid cuts may be dropped, which only weakens the relaxation. Tree coverage is checked by explicit depth-first reconstruction and stack exhaustion. Partial replay deliberately does not assert stack exhaustion.

For midpoint rounding, move each vertical center/slope to its midpoint, with no change of shift. The resulting endpoint-ordinate corrections range over an interval containing 0 (anchor unchanged). For graph i, individual corrections are bounded by r_i=rad(c_i)+rad(z_i)/2 and the difference of its two endpoint corrections is bounded by rad(z_i); cross-graph differences <=r_i+r_j. Take the maximum Rv of these quantities. Minkowski addition by the actual vertical correction interval adds at most Wmax*Rv to area and includes all rounded graphs. Fixed endpoint heights allow an exact vertical slice LP with no product lifts. Shift variables can be eliminated from its rows by pairing lower and upper shift bounds, or from the dual by balancing with interval endpoints and greedily coupling positive/negative shift coefficients; the archived checker computes both and asserts identical exact values. Therefore the rounded LP bound minus Wmax*Rv certifies the original box. Width bound unchanged by vertical correction; tied heights handled exactly.

### A finite termination theorem (not an independent numerical replay)

For fixed rational endpoint ordinates and a fixed orientation assignment, the LP on all distinct vertex heights is exact for the minimum selected-hull area over continuous shifts with spread <=D: any placement gives feasible boundary values and trapezoid area at most its hull; conversely feasible convex/concave piecewise-linear boundaries define a convex polygon containing every vertex, hence every graph, and its area is the objective. Exact per-graph shift elimination uses intersection of all lower and upper shift intervals. The finite rational LP thus has exact rational optimal duals (or Farkas certificates).

The complete 46/125 horizontal tree uses just 18 distinct nonanchor graph orbits, with indices 0,1,5,7,11,13,14,15,23,24,25,26,27,28,31,33,38,74 in the shared pool; retaining all of these witnesses preserves its lower bound. Enumerate their orientations (268435456 assignments after the first reflection reduction) and split each of the 36 endpoint ordinates in [-73/100,73/100] into intervals of length 1/1000. Their midpoints move each vertex vertically by <=1/2000, so Rv<=1/1000. Since the shifted graph width is <=73/50 at T=73/200, the Minkowski penalty is <=73/50000=0.00146. The rounded hull still contains every chosen witness in a permitted placement, so its area is >=46/125, by the already-complete horizontal proof. Every cell therefore has a fixed-height exact rational LP lower bound minus penalty >=0.36654>0.365. This provides an explicit finite exhaustive **vertical-only** scheme guaranteed to succeed at T=73/200, conditional only on the already-checked stronger bound, with no horizontal grid or search. It is intentionally not claimed as an independently executed vertical certificate: the uniform grid is astronomically large. The mixed-area, affine-envelope, and path inequalities are aimed at making that scheme practical.

## 5. Reproduction and unresolved region

The exact standalone source is [vertical89-source.tar.xz](../sims/lifted_lower98/vertical89-source.tar.xz), Git blob c06c0195cc5184080c393e6f8244ae787ce548d4, SHA256 d1354c874e940a27a35317baa7945dc22082fc1434628d1dc344e1e3b2d8bcb4. Extract to an empty working directory; the source includes the exact pool, prior guide, range-rounding generator/verifier, mixed, lazy path, vertical chord LP and vertical driver. Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0 were used. All literal replays use only the standard library. Example commands:

    mkdir vertical89-work
    tar -xJf vertical89-source.tar.xz -C vertical89-work
    cd vertical89-work
    python vertical_driver89.py --orientation 0 --verify v365_0.jsonl
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u vertical_driver89.py --orientation 1 --rounds 2 --limit 758 --out v365_prefix
    python vertical_driver89.py --orientation 1 --verify v365_prefix.jsonl --partial

The root replay passes 1/1 leaves and no frontier. The positive-tent literal prefix SHA256 be1e0e37a4f3830f453a75b9add79d0ff7fbe1746f8f6586f9817311ca50cb55 was replayed exactly: 758 nodes, 374 exclusions, 13 pending nodes. [Exact rational remaining region](../sims/lifted_lower98/vertical-prefix-frontier.json.xz) (Git blob 33fb5a3a2dfdeb138f8bbdaa9b5595effb039e4e) contains every pending subtree's selected orientations, center/slope boxes, shift intervals and retained path/cycle rows; unzip with xz -dc. Its region is relative to that literal prefix, not a certificate alone. To regenerate the original prefix, run the above deterministic proposal procedure; solver versions may select different valid trees, so always replay the resulting actual stream and do not assume the same hash. The snapshot's literal stream was checked locally but not uploaded to Git due to size (4.18 MB); full source and exact small root stream are included. To resume a regenerated prefix, run resume89.py then parallel89.py; the former verifies every record before reconstructing the pending stack. The latter runs independent subtrees without restarting the prefix. This is a genuine unresolved region, not a claim of completed positive-tent coverage.

The archive also includes horizontal_slice89.py, a penalty-free horizontal-box relaxation: for s_i in [a,b], x in [b,1+a] necessarily intersects the graph hull. In global affine coordinates y=f_i(x-s_i)+b_i+x*z_i, the secants of the concave upper and convex lower intrinsic hull boundaries over [x-b,x-a] give linear necessary slice witnesses. Unlike the tilted midpoint bound this costs no uniform Minkowski penalty, though the initial hard six-graph trial was weaker. It is available for future hybrid work.

The main completed numerical result remains the 46/125 unrestricted author-level bound. The geometric arguments and rational checks above are not a full Lean formalization; independent review and external priority remain open.

### Formal scalar checks

[`ThinRangeVertical89.lean`](../sims/ThinRangeVertical89.lean) checks six scalar lemmas in Lean 4.36.0-rc2: joint rounding error, inverted-tent cancellation and conditional 13/28 lower bound, affine envelopes, backtracking secant, and endpoint grid gap. All compiled with only `propext`, `Classical.choice`, and `Quot.sound` in the axiom reports, without `sorry`. This is not a formalization of the geometric support theorem or the whole global certificate.

### Exploratory stronger-threshold search

[`horizontal_parallel89.py`](../sims/lifted_lower98/horizontal_parallel89.py) divides the 46/125 guide into 64 independent subtrees to test 369/1000 using four CPU workers. It imports `horizontal89.py` from the source archive. In the repository's `sims/lifted_lower98` directory, reconstruct the full guide with `range_skeleton89.reconstruct(d,b,Model(F(46,125)))`, where `d` and `b` are the JSON fixtures `global368_range89.json` and `global3625_skeleton.json`. Replace `d['tree']` with `base64.b64encode(zlib.compress(raw)).decode()`, write `h368.json` to the extracted archive directory, copy the parallel script there and run `OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u horizontal_parallel89.py`. The script only emits an assembled global certificate if all 64 branches complete. Recheck any assembled result using `python horizontal89.py --verify h369.json --cert h369.jsonl`. No complete 369/1000 certificate is claimed at this checkpoint.
