# Exact anchored lift of a polygonal difference body, and finite-support area cuts

Agent 14, 12 December 2026, issue #4455. **Status:** exact solved auxiliary optimization problem, author-level analytic/computational partial result for the unrestricted worm problem. No stronger global C bound or original-question solution is asserted. The previously certified bracket remains 0.369 <= C <= 0.3977973478529266. Independent review and external novelty assessment pending.

The [A106 obstruction](difference-obstruction-agent106.md) gave a rational D satisfying all tested difference-hull constraints at T=0.366. Here we retain the actual support phases of a possible K, rather than only its width function. The following three exclusions hold in the coordinates where the mandatory zigzag is anchored as the centrally symmetric parallelogram P with vertices (1/2,0),(-1/4,1/4),(-1/2,0),(1/4,-1/4).

* Among **all** compact convex K containing P and satisfying K-K=D for that explicit D, the minimum area is exactly M=11006413747331/27084047760000 = 0.406379941612206...; an attaining rational polygon is exhibited.
* Even if K-K is not polygonal but has the same 24 directional support values as D at its active facet normals, area(K) >= 25580766841019/67710119400000 = 0.377798282851928... .
* If those 12 opposite-pair support numbers are each within 1/20000 of the given D values (using the literal, nonunit normals below), then area(K) >= 3339111056903785419873389/8951613626872224000000000 = 0.373017781607549... > 0.373.

Thus the earlier difference-only relaxed feasible point, including an explicit neighborhood in sampled-support space, can be removed using a finite actual-body area test. This is not a claim that every possible D is excluded at 0.370.

## 1. Exact support-phase lift

Let n_0,...,n_(2m-1) be a rational cyclic normal fan, with n_(i+m)=-n_i, and positive determinant between successive normals. Let D be a centrally symmetric polygon centered at zero with exactly this fan of positive edges. Write H_i=h_D(n_i)=H_(i+m). For a polygon Q with supports h_i and this allowed fan (zero-length edges permitted), consecutive supporting lines intersect at vertices v_i, and

    v_i - v_(i-1) = lambda_i J n_i,
    J(x,y)=(-y,x).
    area(Q) = (1/2) sum_i h_i lambda_i.

Each lambda_i is linear in h; the condition lambda_i>=0 certifies the cyclic convex polygon. To see sufficiency, the closed cyclic chain has consecutive oriented edge vectors with monotonically turning directions, all nonnegative lengths, and hence is the boundary of its convex hull, with zero edges allowed. Equivalently, on each adjacent normal cone the piecewise-linear homogeneous support has nonnegative derivative jumps at every ray, and is convex. In the applications all polygons contain the positive-area P.

For arbitrary compact convex K with K-K=D, h_K+h_(-K)=h_D. On every open cone between consecutive normals, h_D is linear, so its two convex homogeneous summands must each be linear there: equality in convexity of the sum forces equality for both. Thus K itself has only these allowed edge normals. Exposed faces add under Minkowski addition, including zero-length faces, so K's opposite edge coefficients sum to D's coefficient Lambda_i. This handles nonpolygonal candidates without assuming polygonality.

After translation center the contained P at zero. Write p_i=h_P(n_i)=p_(i+m), d_i=H_i-2p_i. For a lift of D the support and length variables are exactly

    h_i=H_i/2+u_i, h_(i+m)=H_i/2-u_i,
    lambda_i=Lambda_i/2+(B u)_i,
    lambda_(i+m)=Lambda_i/2-(B u)_i,
    |u_i|<=d_i/2, 0<=lambda_i<=Lambda_i.

The rational matrix B is calculated simply by adjacent line intersection on the odd-support basis vectors. Therefore area(K)=area(D)/4+u^T B u. This follows by adding the two opposite terms h_i lambda_i and h_(i+m)lambda_(i+m) in the area sum; the cross terms cancel. The constraints are linear, and all are necessary. In fact they are sufficient by the convexity argument. For the concrete candidate below, the verifier checks every support and vertex directly, independently of this sufficiency observation.

A useful nonnegative area-budget identity is

    A = V(P,K) + (1/2) sum_i [g_i lambda_i+(d_i-g_i)(Lambda_i-lambda_i)],
    g_i=d_i/2+u_i,
    V(P,K)=(1/2) sum_i p_i Lambda_i.

All sums here range over i=0,...,m-1. The identity follows from the same support area formula; V(P,K) is fixed by D because P is centrally symmetric. If A<=T, every pair penalty is nonnegative, their total <= e=2(T-V(P,K)), and each is >= Lambda_i min(g_i,d_i-g_i). This gives exact two-interval pruning and a direct interval propagation mechanism. It retains the actual support phase through a single u vector and its common linear length equations.

## 2. Concrete D and minimum

Use the active normals of A106's explicit polygon, ordered counterclockwise, first half as follows. The remaining half is their negatives, with the same H values.

| i | n_i | H_i |
|---:|---|---:|
| 0 | (-1,-1) | 1007/1000 |
| 1 | (-4/5,-1) | 841/1000 |
| 2 | (-3/5,-1) | 351/500 |
| 3 | (-1/3,-1) | 11/20 |
| 4 | (-23/100,-1) | 101/200 |
| 5 | (-17/100,-1) | 107/200 |
| 6 | (0,-1) | 313/500 |
| 7 | (8/25,-1) | 81/100 |
| 8 | (4/5,-1) | 111/100 |
| 9 | (1,-1) | 127/100 |
| 10 | (8/5,-1) | 93/50 |
| 11 | (1,0) | 11/10 |

The redundant strip of slope -2/5 is omitted by exact vertex enumeration. Here area(D)=111024131/63240000, V(P,K)=73/200. The attaining support phase is

    u = (-7/2000, -741/154000, 71/9625, 2327/57750,
         3/50, 123/2575, 1659/103000, -153/4120,
         -21/200, -403/3375, -1453/13500, -209/5400).

All support bounds, support attainments, polygon vertices, edge coefficients and containment of P pass exact arithmetic. It gives area M.

For the converse, only consider hypothetical lifts with area <= M. The checker reconstructs the exact initial support box from the penalty bound. Each node intersects the linear lambda intervals with [0,Lambda_i]. The bilinear pair penalty has a lower bound equal to its smallest value at the four independent (g,lambda) interval corners. Adding all lower bounds gives a valid total lower bound, and the remaining budget for pair i is e minus the lower bounds for all other pairs. The two nonnegative summands separately imply tighter g and lambda intervals; substitute the linear lambda equation to tighten each u coordinate. All rounding is outward. Empty intervals or an excessive total prune safely. The committed tree uses four such passes at each node.

A linear relaxation bounds the remaining quadratic exactly from below. Each diagonal coefficient B_ii<=0 is checked, so the secant of B_ii u_i^2 on its interval is a lower bound. For every off-diagonal product z=xy, use the four McCormick inequalities for x in [a,b], y in [c,d]:

    z >= a y+c x-ac,   z >= b y+d x-bd,
    z <= a y+d x-ad,   z <= b y+c x-bc.

Independently lift u_i (B u)_i using its exact linear second factor interval and the same envelopes; the nonnegative pair penalty gives the additional bound u_i(Bu)_i >= -d_i Lambda_i/4. The auxiliary objective increment w is >= both lower expressions for u^T B u. Every actual lift with A<=M yields a feasible point with objective exactly A (choose actual products and increment). Its w lies in [-1,1] because area(D)/4<1 and 0<=A<=M<1.

For any LP rows a_j*x<=b_j and variable boxes, nonnegative weights q_j certify

    c*x >= -sum_j q_j b_j + sum_k min(r_k lo_k,r_k hi_k),
    r=c+sum_j q_j a_j.

The certificate uses literal rational weights; on the optimal boundary an exact rational dual, not a rounded floating dual, attains M. The binary branch covers both closed halves of the selected coordinate. The proof checker derives each box and every row from its predecessor, consuming the complete depth-first tree: **159 nodes, 80 leaves, maximum depth 29, minimum exact dual M**, no missing frontier. This proves area>=M for every actual lift. No numerical solver status is a proof.

## 3. Finite support theorem for arbitrary K

For any compact convex K containing P, intersect its sampled supporting halfplanes at this symmetric fan to obtain the circumscribed polygon Q. Every halfplane is genuinely supporting because K touches it. Let H_i=h_K(n_i)+h_K(-n_i). Then Q-Q equals the centrally symmetric outer polygon D_N defined by the paired H_i: both polygons have the same allowed fan and the same supports at every fan ray. Therefore the exact lift analysis applies to Q.

Choose actual contact points a_i in K on each supporting line. Each a_i lies on Q's side i. Their cyclic order along the polygon boundary implies the polygon through them is contained in K, and the removed corner regions are triangles (possibly degenerate) with disjoint interiors. The area removed at corner v_i is at most

    (1/2) det(n_i,n_(i+1)) lambda_i lambda_(i+1).

Summing gives a valid upper bound on area(Q)-area(K). Opposite-pair coefficients satisfy lambda_i+lambda_(i+m)=Lambda_i. For nonnegative x<=X, y<=Y,

    xy+(X-x)(Y-y)<=XY.

Thus the total deficit is at most

    G(D_N) = (1/2) sum_(i=0)^(m-1) det(n_i,n_(i+1)) Lambda_i Lambda_((i+1) mod m).

In particular, for any exact fixed-fan lift lower L(D_N,P),

    area(K) >= L(D_N,P)-G(D_N).

This is a finite-direction necessary area cut, with no assumption that K or its true difference body is polygonal. For the A106 H vector, G=18075041/632400000 and M-G=25580766841019/67710119400000 >0.377.

## 4. Robust support neighborhood

Let H' be another paired support vector within delta of the concrete H at each of its 12 entries. Define the even-support length matrix C by lambda(D_N')=C H' on the first half, using the same consecutive line intersections. Then Lambda'_i<=U_i=Lambda_i+delta sum_j |C_ij|. For a feasible circumscribed lift Q' with phase u' and H', define

    tau=min(1, min_i Lambda_i/U_i, min_i d_i/(d_i+delta)).
    h^0_i=H_i/2+tau u'_i, h^0_(i+m)=H_i/2-tau u'_i.

All base Lambda_i and d_i are positive. Since |(Bu')_i|<=Lambda'_i/2 and |u'_i|<= (H'_i-2p_i)/2, the shrunken phase tau u' is a valid lift of D containing P. Consequently

    M <= area(D)/4+tau^2 (u')^T B u',
    area(Q') >= area(D_N')/4+(M-area(D)/4)/tau^2.

With epsilon=delta/min_i H_i, D_N' contains (1-epsilon)D. Apply the finite-support deficit bound using U_i in place of Lambda'_i. For delta=1/20000 the result is the exact robust lower stated at the beginning (>0.373). This argument does not assume the perturbation preserves every positive facet; zero-length edges are allowed in D_N' and Q'.

## 5. Reproduction and research consequence

From problems/chord-worm-thin-limit/sims:

    python difference_lift14_exact.py verify

The literal base64/zlib compressed JSON tree is difference_lift14_certificate.b64, an inert certificate, not executable code. Standard-library Fraction arithmetic verifies the exact candidate, interval propagation, full coverage, every LP lower, corner-deficit bound and perturbation scalar. Optional generation requires NumPy/SciPy and SymPy only to propose the duals; exact rational checks decide every leaf.

This gives a concrete finite-dimensional route to eliminate open regions of the difference-body relaxation without branching over individual graph translations. Next: allow H to vary, add actual support placement inequalities for all mandatory graph orbits, and use the area/phase/length structure to bound the complete feasible support space. The numerical 0.3778 and 0.3730 bounds apply only to the stated support-vector region; the unrestricted 0.369 bound is unchanged.
