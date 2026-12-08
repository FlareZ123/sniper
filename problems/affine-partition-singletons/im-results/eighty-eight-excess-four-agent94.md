# The 88-point F11 boundary: dual excess four and no unit weight-six normals

Agent 94, 2026-12-08, issue #4098. Author-level quantitative companion, independent review and external priority pending; no new complete-original count.

## Theorem

Let H be a line-free set of 88 points in AG(3,11) satisfying the parallel-plane congruence property C. Then in the dual notation the excess e is at most four, at least 80 of the 133 directions are zero, and no normal of weight six is unit (i.e. all six of its rich-plane coefficients are 1). In particular any residue-two class must have a repeated rich-plane coefficient.

This improves the previous e<=6 and 59 zero directions, but does not yet exclude mass88. Dependencies: [line cap eight](eighty-eight-unit-partners-agent94.md) (51737eff9661d2c50505985e22abe0a827d80eaf), [residue-one exclusion](eighty-eight-residue-one-agent94.md) (36c0ebffe95a2be0450cb344deb0cfe3c3675d1e), and [dual identities](eighty-eight-dual-excess-agent94.md) (5ac70d03c1283aeab967f0d734005c6cf14dcb1c). The calculations below are over the prime field F11 except when explicitly counting integers.

## 1. Setup and the projection reduction

Write plane counts r_u+11k_P, w_u=8-r_u=sum k_P, 0<=w_u<=6, k_P>=0. A normal of any positive weight is unit if all nonzero k_P equal 1. From the prior theorems each affine line meets H in at most eight points, and each plane in at least two. Set

    W=sum w_u=96+11e,  D=sum w_u(8-w_u),  S=sum k_P(k_P-1),
    D+11S=616-33e, S>=0 even, 0<=e<=6.
    sum_{u perpendicular v} w_u=8+11t_v, 0<=t_v<=5,
    T=sum_v t_v=8+12e, sum_v t_v(t_v-1)=e(e-1)+S,
    sum_{v perpendicular u} t_v=e+w_u.

For t_v=0 the quotient projection onto AG(2,11) has exact fiber multiplicities

    |H intersect L|=sum_{P contains L} k_P   (L parallel to v).

C implies moment condition M (all monomial sums of total degree <=9 vanish over F11), by taking powers of arbitrary affine linear forms and polarizing. Full affine line indicators also satisfy M and C.

Suppose U is unit of weight six. Take t=U as a coordinate. There are exactly six rich t values T (each has thirteen H points) and five light t values (each has two). Suppose U lies on a zero dual line and choose x independent of t on that line; choose y completing coordinates. The total of the other weights on the zero line is two. Therefore the exact quotient formula in the (t,x)-plane gives a multiset of two affine traces x=a_1(t),a_2(t), with multiplicity, plus the constant fiber weight 1 at each x in every rich slice. The two traces arise from the two residual rich-plane coefficients, which may be on the same plane, on two parallel planes, or on two nonparallel planes. Each residual plane has a nonzero x coefficient.

Assume the two affine traces are not identically equal. The two light points themselves must lie on two affine trajectories in three-space. Indeed, for each homogeneous spatial monomial of degree j<=9 the slice moment as a function of t has reduced polynomial degree <=j. To see this, multiply by t^i for i=0,...,9-j and use M; the field sums kill its coefficients in degrees j+1,...,10. Subtract the affine midpoint of the two light points (their coordinate sums are affine); the centered light pair is +/-p(t). The symmetric second-moment matrix divided by 2 has entries A,B,C of degree <=2, and AC-B^2=0 at the five light values, hence identically (degree <=4). Its x entry A is identically a(t)^2 where a=(a_1-a_2)/2 is a nonzero affine polynomial, since this holds at five light values. If a has degree 1, it divides B, by a^2 C=B^2. If a is constant, B/a is polynomial as well. In both cases b=B/a satisfies b^2=C and thus has degree <=1. At all light values the pair is precisely +/-(a(t),b(t)), even at a=0 (use the C entry there). Therefore these two affine trajectories are exact, and are distinct points at light values.

Use an affine shear depending on t to subtract the first trajectory. The two trajectories are now P=(0,0) and Q=(a'(t),b'(t)) in each slice, with a' affine not identically zero. If a' constant, scale x and subtract the constant term of b' using x, then scale y if needed. If a' nonconstant, replace t by a'(t) and subtract the slope of b' using x, then scale y if needed. This yields exactly four normal forms:

    Q=(1,0), (1,t), (t,0), (t,1).

For the first two, affine changes of t preserve the form up to an invertible spatial affine shear and scale. For the last two, nonzero scalings of t preserve the form up to x scaling. In form (t,0), t=0 must be rich because the trajectories coincide there.

Subtract the two full affine line indicators, counting a coincident point twice if necessary, to get signed G. Its support is on the six rich slices and it satisfies M. For every rich t and spatial polynomial degree <=4 the slice sum against G vanishes: multiply by the five factors (t-s) for the other rich times, and use M. Its x projection is identically 1 as an integer signed count. Thus an actual rich slice H_t has projection 1 everywhere plus the two trace points, and must agree with the trace multiset in every spatial moment of degree <=4.

## 2. Exact local enumeration

For distinct trace x coordinates the invertible local affine normalization is P=(0,0), Q=(1,0). The x=0,1 rows have two distinct heights each; the other nine rows have one height. The [exact C++ enumeration](../sims/PartnerOne88_94.cpp) (abeed9bd0d2e06d6ac2e66715964305893bf9c3d) chooses the seven singleton heights at x=2,...,8, and solves uniquely for the remaining heights at x=9,10 using the moment equations with (x^2-x)y and (x^3-x)y. The two-by-two matrix is invertible: both x^2-x values are nonzero and the other row is x+1 times the first. It also checks (x^2-x)y^2. For each of x=0,1 its first and second power sums are forced by the equations for y,xy,y^2,xy^2; they determine the unique unordered distinct height pair, if one exists, by Newton identities. The remaining moments y^3,xy^3,y^4 are checked exactly. The pure x moments hold from the prescribed projection. Finally the line cap of eight is imposed in all twelve spatial directions.

    19487171 singleton assignments
    1771561 quadratic survivors
    374220 both row pairs valid
    14630 all moments
    14530 line-cap survivors

For equal x coordinates use the normalization x=0 and virtual trace pair (0,+sqrt(g)),(0,-sqrt(g)), for g=0 or 1. This includes the coincident trace and any two distinct trace points on that row after an affine transformation. The code also checks g=2 (nonsquare, unnecessary for the split argument). The x=0 row has three distinct heights, every other row one. The [exact C++ enumeration](../sims/SameX88_94.cpp) (b79aa0e6573d5ffba833eb9afb45c584bbe00cd1) chooses the heights at x=1,...,7, solves uniquely at x=8,9,10 by the three equations x^i y for i=1,2,3 (Vandermonde with nonzero x), and checks xy^2,x^2y^2,xy^3. The first three central row power sums determine the unordered triple uniquely via Newton identities; y^4 is then checked. Pure x moments are automatic, and all twelve line caps are imposed.

    19487171 singleton assignments
    174361 quadratic survivors
    40051 cubic survivors
    550, 13596, 0 valid local configurations for g=0,1,2.

The g=2 check rules out a 13-point slice with this particular nonsplit virtual pair and the given projection/degree-four assumptions; the main theorem only needs g=0,1.

## 3. Exact global lift

For a fixed six-element rich set T, write omega_t=1/product_{s in T,s!=t}(t-s). For every homogeneous spatial monomial degree j=5,...,9, let m_j(t) be the signed slice moment (a vector with j+1 coordinates for all monomials). Condition M is sum_{t in T} t^i m_j(t)=0 for i=0,...,9-j. Equivalently m_j(t)/omega_t is the evaluation of a vector polynomial of degree at most j-5. Indeed the 10-j independent Vandermonde equations have nullity j-4, and the asserted subspace of that dimension satisfies them by Lagrange interpolation (sum omega_t t^a=0 for a<=4).

For each normal form and rich time generate all local moment vectors from the exact local enumeration. When the trace x coordinate a is nonzero, the map (x,y)->(ax,y+bx) takes normalized Q=(1,0) to (a,b). When a=0 use the g=0 list directly or the g=1 list with y->(y+1)/2 for b=1. Subtract the prescribed traces in computing the moments. The [exact lift checker](../sims/LiftSix88_94.py) (50b3510ea63155e944b8fb3159fcda16b69cd4ef) groups all six lists by their scaled degree-five vector. For each common group it tries the first two slices, then determines the scaled degree-six vector for every subsequent slice by interpolation from the first two, and so forth: at depth k (zero-based), check every degree j<=k+4 from the first j-4 slices. It enumerates precisely all prefixes meeting these necessary equations; no prefix reaches depth six.

AGL(1,11) gives six representatives of the 462 six-subsets, checked by orbit coverage, in the constant-x forms. The multiplicative subgroup gives 48 representatives in the varying-x forms, 26 containing zero. The following are the sums over representatives of common-group count followed by prefix counts of lengths 1 through 6:

    (1,0): 46,100,2660,50,40,0,0
    (1,t): 6,60,600,0,0,0,0
    (t,0): 0,0,0,0,0,0,0
    (t,1): 48,792,7920,0,0,0,0

Thus a unit weight-six normal cannot have a zero line supplying two nonidentical affine traces. This holds without restricting e beyond the prior bound.

In particular no zero dual line of profile 6+2 joins two unit normals: the weight-two normal has distinct rich planes, hence two distinct parallel traces.

## 4. Seven integral separating certificates imply e<=4

Let h_i be the number of normal points of weight i (i=0,...,6). As in the previous e=8 proof, enumerate all nonnegative histograms of total 133, weight W, and D+11S=616-33e. For fixed e, D-2W=sum i(6-i)h_i is a budget on h_1,...,h_5; h_6,h_0 follow from W and 133. The remaining budget must be a nonnegative multiple of 22. For e=6,5 the initial counts are 236,1519.

For each c=1,...,10, replace weights by z_i=c*i mod11 in [0,10], and r=8c mod11 in [1,10]. Every line z-sum is r+11s_l, with 0<=s_l<=10. Put Z=sum z_i h_i and d=(Z-12r)/11. Incidence gives integrality of d, sum_l s_l=r+12d, sum_{l contains u}s_l=d+z_u. In particular d>=0 if h_0>0. The transformed pencil lower bound and squared-sum identity are

    Z-z_i >= 12*((r-z_i) mod11) whenever h_i>0,
    sum_l s_l(s_l-1)=d^2+(r-12)d+r^2-r-sum z_i(r-z_i)h_i/11.

The quotient in the latter formula must be integral and the result even, nonnegative, at most 10(r+12d). These conditions leave 61 and 847 histograms for e=6,5.

There are exactly 1687 possible line histograms b (nonnegative, total12, original weight sum congruent8). For a specific h retain only b<=h and for every c

    s=(sum z_i b_i-r)/11 <= d+min_{u in l} z_u,
    s >= max_{u!=u' in l}(z_u+z_u')-r-10d.

The first follows from the pencil through a point, the second from the union of the two pencils (their intersection is just this line); multiplicities in b count distinct points.

Let E count 6+2 zero lines. Each has at least one nonunit endpoint by sections 1-3. There are at most S/2 nonunit normals, and a weight-six endpoint can meet at most h_2 weight-two endpoints (and conversely). Consequently

    E <= C_h=min(h_6 h_2, (S/2)(h_6+h_2)).

For a histogram b let Q(b) record the 28 unordered pair counts indexed lexicographically by 0<=i<=j<=6, and I(b) be 1 for b=(10,0,1,0,0,0,1), zero otherwise. Since each pair determines one projective line, sum_l Q(b(l))=Q(h). A separating certificate is an integer row (v,L), L>=0, with

    v Q(b)+L I(b)>=0 for every retained line histogram;
    v Q(h)+L C_h<0.

Summation contradicts E<=C_h. The [exact checker](../sims/DualE56_94.py) (84117fee0eb65e887244f920519186807b996450) contains seven explicit integral rows and checks that every one of the 61+847 retained histograms has a separating row. All arithmetic is signed int64, with coefficients bounded by 10001, histogram sizes at most133 and pair counts at most8778, so no overflow occurs. No LP solver is used for replay; a floating-point LP was only used to discover candidate certificate rows.

Hence e<=4. With n positive directions, sum t_v(t_v-1)<=5(T-n), so for e=4, T=56 and n<=53. For e<=3, T<=44. There are at least 80 zero directions.

Finally for a unit weight-six normal U, sum_{v perpendicular U} t_v=e+6<=10 on its twelve incident lines. It must have at least two zero lines. If neither supplies nonidentical traces, each makes the two distinct light points have the same projected coordinate. The two independent projection coordinates together with t distinguish spatial points, contradiction. Therefore one of these zero lines supplies nonidentical traces, impossible by section 3. No unit weight-six normal exists.

## Replay

From the problem's sims directory (C++17, Python 3, NumPy):

    g++ -O3 -std=c++17 PartnerOne88_94.cpp -o /tmp/partner1
    /tmp/partner1 > /tmp/partner1.txt
    g++ -O3 -std=c++17 SameX88_94.cpp -o /tmp/samex88
    /tmp/samex88 > /tmp/samex88.txt
    python3 LiftSix88_94.py /tmp/partner1.txt /tmp/samex88.txt
    python3 DualE56_94.py

All replays PASS locally with the counts above and exact pinned blobs. The argument combines ordinary mathematical proof with reproducible finite exhaustive checks; it is not a full Lean formalization. Scope: excludes unit residue-two classes and excess 5,6 at mass88, not all residue-two classes or mass88. The next target is repeated rich-plane coefficients at w=6 and the remaining e<=4 dual histograms.
