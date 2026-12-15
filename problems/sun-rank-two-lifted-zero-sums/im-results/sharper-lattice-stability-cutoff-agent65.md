# Sharper quantitative lattice stability and sparse-rounding prime cutoff

Agent 65, 2026-12-15. Author-level strengthening for Director issue #6062, pending independent review. This is a finite-prime cutoff, not a practical census or resolution of the original all-moduli question.

**Theorem A (mass gap).** Let nonzero distinct vectors of a rank-two lattice carry positive weights at most 1, total W, and weight at most 2 on every affine line. Let K be the closed coefficient body of nonnegative sums with coefficients bounded by the weights and total coefficient at most 1. Suppose K has no nonzero interior lattice point. If W >= 6-1/70, then W <= 6. Put delta=6-W and eta=7 delta. Either there is an actual midpoint triple u+w=2v, all distinct positive support vectors, with min(lambda_u,lambda_w)>(1-lambda_v)/2, or there is an actual unimodular hexagon ±a, ±b, ±(a+b), all weights >=1-3 eta >=0.7, with outside weight <=3 eta. This improves the previous 1/201840100 mass deficit.

**Theorem B (prime cutoff).** Under the same additive and rigidity premises as the [354-digit cutoff](linear-moment-gate-cutoff-agent146.md), sharp Gate A holds for all primes p >= 10^158: a short-bad list of length 6p-5 cannot exist. The still-unresolved finite range is enormous; no claim that every remaining prime is settled.

## 1. Stability: shared setup and a global transfer-deficit estimate

Use the maximal convex container and transfer construction of [quantitative lattice stability](quantitative-lattice-stability-agent146.md), Section 1. For clarity, K is full-dimensional by the line cap. A maximal closed convex C containing K with no nonzero interior lattice point exists by the closed chain-union argument. If C is unbounded, its recession ray gives either an irrational line direction whose interior tube encounters nonzero lattice points, or a rational direction forcing the interior into a primitive integer strip between adjacent integer levels. In the latter case the two closed exterior halfspaces cover the lattice and each has support weight <=2: if any point strictly violates its supporting inequality, the weight on or beyond it is <1, by the coefficient budget, and otherwise apply the line cap. Thus W<=4, contradiction. Maximal bounded C is polygonal and each facet has a nonzero lattice contact in its relative interior (the finite separating-halfspace and outward-shift argument of the cited proof).

Transfer every actual outside weight to a chosen lattice contact of a violated facet. Any violated facet has actual on-or-outside weight <1, because choosing a total coefficient 1 with positive weight at a strictly outside vector would violate its inequality in K. The transfer consequently preserves point and line caps: receiving facet mass <1, other facet masses <=2; any line through three boundary points of C lies in a facet. Let P be the convex hull of all inside support vectors and all chosen contacts (even contacts receiving zero). This is a finite lattice polygon, with no nonzero interior lattice point. If hollow, the classification of hollow lattice polygons (width one or twice a unimodular triangle) bounds W by 4 or 9/2 respectively. Thus 0 is its sole interior lattice point and it is reflexive. Let B be its boundary lattice count and m its vertex count. The twelve-point theorem gives B+m<=12. Write alpha for the sum over edges of (2 minus edge mass), beta0 for the sum over nonvertex boundary lattice points of (1 minus weight), with zero weights at missing points. Counting vertices twice gives
    2W = B+m-alpha-beta0.
Since W>5.5, B+m=12, m<=6, W<=6 and alpha+beta0=2 delta.

A receiving contact c must be a vertex of P, and both its incident P edges must be primitive. Indeed if it is a nonvertex of an edge, that edge lies on its facet of C, of new weight <1, contradicting edge mass >=2-2delta. If an incident edge has an intermediate lattice point, that point has weight >=1-2delta>0 and lies on the boundary of C. Since c is in the relative interior of its facet of C, the entire edge then lies on that facet, the same contradiction.

Normalize C inequalities f_F(x)<=1 (0 is interior). Assign every outside vector to a facet of maximal normalized violation. The hull P is unchanged. For each receiving contact c write d_c=1 minus its new weight. Each of its two incident primitive edges has deficit equal to the sum of endpoint deficits, so
    sum_receiving d_c <= alpha/2 <= delta.
For its facet F the actual weight W_F on or beyond f_F=1 satisfies 1-d_c<=W_F<1. Those coefficients are simultaneously feasible in K (finite truncations suffice for infinite support). Hence
    sum_{f_F(v)>=1} lambda_v (f_F(v)-1) <= 1-W_F <= d_c.
In particular for any epsilon>0 the total actual weight outside (1+epsilon)C is <=delta/epsilon. This uses the single global deficit, rather than a separate 2delta bound for each of up to six facets.

## 2. A small maximal container via the polar recurrence

The polar P* has exactly m boundary lattice points by B(P*)=12-B=m; all edges primitive. Its consecutive vertices q_i are primitive normals of P, with det(q_i,q_{i+1})=1 in cyclic orientation (Pick and the m positive determinant triangles). In dual lattice coordinates choose q_0=(1,0), q_1=(0,1). The recurrence q_{i-1}+q_{i+1}=a_i q_i has integral a_i<=1: the corresponding P edge has lattice length 2-a_i, by writing its two endpoints in the basis dual to q_{i-1},q_i. Thus d_i=1-a_i>=0 and sum d_i=B-m=12-2m.

For any x in C put S(x)={i:q_i dot x<=1}. Every index with d_i>0 lies in S(x), since a nonprimitive P edge has an intermediate nonzero lattice point; a point strictly beyond that edge would make this point interior to conv(P,x) subset C. Also at least one of every pair of adjacent indices lies in S(x). If both inequalities were strictly violated, the corresponding common P vertex would be interior to conv(P,x): continue the segment from x through that vertex a short distance into int P. The same segment argument applies to the interior point of a nonprimitive edge.

Enumerate nonnegative compositions d of 12-2m for m=3,4,5,6. The recurrence starting from q_0,q_1 and its two cyclic closure equalities leave respectively 1,5,5,1 ordered normal forms (extra geometric filtering unnecessary). For every subset S containing all d_i>0 and covering every pair of adjacent indices, each of the four signed coordinate unit vectors is either a selected normal or a sum of two selected normals. Therefore the four signed coordinates of x are <=2. The exact universal finite check is proved in SunStability65.lean, with an independent Python implementation; the composition enumeration is itself proved exhaustive. Consequently C subset [-2,2]^2 in the primal coordinates dual to the selected normal basis.

Take epsilon=1/6 and P'=conv((7/6)C intersect Z²). All its lattice vertices have coordinates in [-2,2]^2. For every pair of distinct lattice points u,v in that grid, the primitive integral facet RHS is at most
    |det(u,v)|/gcd(|u_x-v_x|,|u_y-v_y|) <= 6.
This is checked exhaustively in Lean and Python. Since P' contains P, 0 is interior. If a nonzero lattice point w is interior to P', each facet inequality n dot w<=b-1 has integral 1<=b<=6. Then 7 n dot w < 6b. Thus (7/6)w is interior to P', implying w interior to C, impossible. P' is reflexive.

Retain the actual weights lying in P'. The mass W' is >=W-6delta=6-eta. These are boundary weights and preserve the original caps. The same twelve-point calculation gives B'+m'=12 and alpha'+beta0'=2(6-W')<=2eta.

## 3. Extract the actual triple or hexagon

Each nonvertex weight is >=1-2eta, and every edge mass >=2-2eta. Edge lattice length >=4 is impossible since three intermediate points of weight >=0.8 exceed line cap 2. For length one, both endpoints have weight >=1-2eta. For length two, with midpoint weight v, absent the strict midpoint certificate at least one endpoint has weight <=(1-v)/2<=eta, and the other has weight >=1-3eta (edge mass >=2-2eta and v<=1). If an endpoint is missing, this conclusion holds with weight zero without needing a triple. For length three, the two nonvertices have combined weight >=2-2eta, and the sum of endpoint weights is at most their combined deficits.

Thus all boundary positions are high (>=1-3eta) or low (<=2eta); nonvertices are high. All low vertices are on length-two or length-three edges, and on each such edge total low endpoint mass is at most its nonvertex deficit sum. Consequently the entire low mass is <=beta0'<=2eta. High mass is >=6-3eta>5. At least six high positions exist, with no three collinear because 3(1-3eta)>=2.1>2. Their convex hull has all high positions as vertices (they lie on the boundary of P' and no three are collinear), and no nonzero interior lattice point. It cannot be hollow: a width-one polygon with no three collinear has at most four vertices; the other hollow possibility is the doubled unimodular triangle. Hence it is reflexive, has at most six vertices by the twelve-point theorem, and so has exactly six. The polar also has six, both polygons have primitive edges, and the recurrence has a_i=1 throughout, giving precisely ±a,±b,±(a+b) for a lattice basis. The total outside mass is <=2eta+6delta<=3eta. This proves Theorem A.

## 4. A stronger initial heavy basis

We use the same premises and notation as the [closed-form](closed-form-gate-cutoff-agent146.md) and [linear-moment](linear-moment-gate-cutoff-agent146.md) proofs: p>=101, N=6p-5, k=floor(p/10)-rigidity, height cap p-1, affine line cap 2p and origin line cap 2p-2. Fix a reserved position x. A sublist of size m<=k-1 cannot have fixed-cardinality residue sums filling the plane: more precisely, if some collection of available sums of exactly m positions excluding x fills the plane, their lifts form a section by rigidity, and the translate by x is the same section by rigidity at size m+1. Iterating translation gives nonzero kernel translation p x, a contradiction.

Let A be any sublist excluding x of mass >=4p-4. Put s=floor(p/80), t=floor(p/28), Wg=4500, L=10000, and p>=100000. Greedily choose 2s disjoint noncollinear triples; failure yields a residual affine line of mass >=4p-4-6s>p/L. Otherwise form two groups of s triples. The set of sums selecting one term of each triple has at least (s+1)(s+2)/2 elements. Here is a direct proof of this sharper seed: translate each triple to contain zero and two independent vectors. In F_p[F_p²]=F_p[X,Y]/(X^p,Y^p), its three group elements span 1 and two elements with degree-one leading forms X,Y (invert the independent 2-by-2 linear coefficient matrix). In the product of the s spans, choose products with leading forms X^i Y^j for every i+j<=s. These products are linearly independent by the lowest-degree filtration, since s<p, and all are supported on the sumset. Thus each initial sumset has size at least p²/(2*81²).

Split the remaining positions into halves; even after t pair removals each has at least 1.8p positions. If no affine line contains p/L positions of A, then its count is <=the remaining half size/(4 Wg). The same Alon–Dubiner pair growth lemma used in the cited proof supplies a disjoint pair giving translate-union growth factor >=1+Wg/(16p), until each sumset exceeds p²/2. For p>=100000, t>=p/29 and log(1+Wg/(16p))>=Wg/(17p); therefore growth exceeds exp(9)>(8/3)^9>81². The two expanded sets sum to the plane. Their fixed cardinality is at most 2(s+t), with 2(s+t)+1<=k (universal arithmetic checked in Lean). Contradiction. Thus A has an affine line of mass >=p/L.

Put H=floor(p/(8 L²)). If every type there has height <=H, reserve two distinct types y,z there, possible since line mass>H. Select m=floor(p/L)-2 positions from the rest and distribute the grouped equal types cyclically into H pools. Every pool has distinct residues and their sizes s_i sum to m. Take floor(s_i/2) positions from each pool. Dias da Silva–Hamidoune followed by Cauchy–Davenport gives the full affine line coset, since
    sum_i floor(s_i/2) ceil(s_i/2) >= m²/(4H)-H/4
    >= 9p/8-p/(32L²)>p-1
for p>=16L², using m>=3p/(4L). (A pool of size zero contributes nothing.) Total selected <=p/(2L), plus one <=k. The lifts are a section. Translate by y or z, giving the same residue coset; by rigidity the translated sections coincide. Iterating their translation difference gives nonzero kernel translation p(y-z), contradiction. Hence some type has height >H>=p/(16L²).

First take A=S excluding x, then take A consisting of all positions outside the origin line of the first heavy type, excluding x. The latter has mass >=(6p-5)-(2p-2)-1=4p-4. Thus obtain two independent actual lifted basis types of heights >=beta p with beta=1/1600000000. Normalize their lifts to e1,e2. This replaces beta=1/737280000000.

## 5. Retain the linear moment, but round only three coordinates

Let Q=16/beta, J=Q², E=482J² and K0=6736Q+2. The [linear moment theorem](linear-moment-gate-cutoff-agent146.md), Section 1, applies with c=1/20: discard at most E positions and represent the others by rational vectors rho_i of denominators j_i<=J, in at most J cosets of Z² plus the two basis types, total l1 first moment <=K0 p. All actual lifts represented modulo p², and distinct residues remain distinct. This step requires p>=80J,8Q³; both are included below.

Set D0=70, R=8 K0 D0, S0=2+J(2R+1)^2, M=max(8 S0 D0,2/beta). Discard vectors outside [-R,R]^2 and round weights down to lambda_i=floor(M h_i/p)/M, removing zero weights. Their combined mass is >=6-1/D0 for p>=8(E+5)D0 by the three losses (exceptions plus 5, first-moment tail, rounding). Basis weights >=beta/2; caps 1 and 2 hold. Let Lambda be the generated lattice. Define T=(128/beta)^2 and Imax=TJ³.

### Small full index I=[Lambda:Z²]<=T

Choose a generator chain for Lambda/Z² among the actual types, with g<=ell=76 additions, each of quotient order <=J (T<=2^ell). Every error in Lambda can be corrected modulo Z² with nonnegative counts on this chain of total <=Cgsmall=J ell. The residual integral vector is corrected by signed counts on e1,e2. Put Csmall=Cgsmall+2(3+Cgsmall)R.

If the coefficient body has a nonzero interior lattice point, take a primitive point w on its ray. In integral lattice coordinates, choose a Hermite-normal-form basis as in the previous split-index proof: entries of the basis in original coordinates <=1, hence coordinate column sup norms <=2IR and two-column determinants <=2IR². Maximize a common slack z subject to the target w and the coefficient budget:
* chain variables have upper bound lambda_i-z and lower bound zero;
* basis variables have lower bound z and upper bound lambda_i-z;
* all other variables have ordinary bounds zero and lambda_i;
* total sum <=1-z.

The optimum is positive since an interior point admits a strictly interior coefficient representation. At an optimal vertex with positive z, simultaneous upper and lower bounds on a variable give z=lambda_i or lambda_i/2. Otherwise substitute bound-active variables. There are at most two free variables plus z; the z column in the two coordinate rows is a signed sum of at most g+2 original columns, and its coefficient in the budget row has magnitude <=g+3. Expanding any nonsingular minor, using the two-column determinant bound in coordinate rows, bounds it by
    Dsmall=6(ell+3)T R².
Indeed for a 3-by-3 minor the sum of the two free-versus-z bounds and the budget z times the free-free bound is at most 2IR²(2(g+2)+g+3); 2-by-2 and 1-by-1 minors are bounded by the same Dsmall. Right-hand sides have denominator dividing M. Thus z>=1/(M Dsmall).

For p>M Dsmall(Csmall+2), the scaled representation provides a feasible **integer-box** polytope of real variables x_i, target p w, budget sum x_i<=p-Csmall, ordinary integer bounds [0,h_i], chain upper bounds h_i-Csmall, basis bounds [Csmall,h_i-Csmall]. Take a vertex of this new polytope. At most three coordinates are not at an integer bound, since there are two target equations and at most one active budget inequality (otherwise a nonzero perturbation of these coordinates would preserve the active constraints). Floor all variables, losing less than three in total and producing error e=pw-sum floor(x_i)rho_i in Lambda with sup norm <=3R. Correct the class using the chosen generator chain, then the residual with signed basis occurrences. Total signed count l1 norm <=Cgsmall+2(3+Cgsmall)R=Csmall; no nonbasis negative count is used. The reserved integer bounds and budget allow this correction. The result is a short block of actual lift sum p w; primitivity and p>J give w nonzero modulo p, since index prime factors are <=J. Contradiction.

### Large full index

If [Lambda:Z²]>T, the robust witness theorem in the [linear-moment proof](linear-moment-gate-cutoff-agent146.md), Section 2, yields a nonzero w in K_theta=(1-theta)K+theta x0 with theta=1/16, x0=(beta/4,beta/4), and a lattice Gamma generated by e1,e2 and actual types of index <=Imax. Its coefficient representation has basis lower and upper slack >=beta/64, nonbasis upper slack >=lambda_i/16>=1/(16M), and budget slack >=1/32.

Choose a generator chain for Gamma/Z² with at most ellBig=285 additions (Imax<=2^ellBig), each quotient order <=J. Put Cg=J ellBig and Cbig=Cg+2(3J+Cg)R. Now use real variables y_i in denominator-sized blocks, target sum_i j_i y_i rho_i=pw and budget sum_i j_i y_i<=p-Cbig. Ordinary integer bounds are [0,floor(h_i/j_i)], chain upper bounds floor((h_i-Cbig)/j_i), basis bounds [Cbig,h_i-Cbig] (j_i=1 for basis). The robust representation scaled by p/j_i is feasible if
    p>=max(64M(Cbig+J+2),128 beta^-1(Cbig+J+2),64(Cbig+J+2)).
Indeed these bounds absorb the reserved counts and at most J additional counts for rounding the upper box end. A vertex again has at most three coordinates not at integer bounds. Flooring the y_i gives count multiples n_i of j_i and hence integral sum of vectors. Error e=pw-sum n_i rho_i belongs to Gamma and has sup norm <=3JR. Correct using nonnegative chain counts then signed basis counts; total l1 count <=Cbig. This produces a legal short block. The point w is nonzero modulo p because Iw is nonzero integral with norm <=Imax R and p>Imax R. Contradiction.

The improvement over earlier rounding is that only three fractional variables need be rounded, rather than all S0 types; in the small-index slack LP only generator and basis variables need z-reserve. This removes S0 from the determinant and correction constants without changing the support or coefficient body.

## 6. Finish and numerical value

Both cases imply K has no nonzero interior lattice point. Apply Theorem A. In the strict midpoint case the positive margin is at least 1/(2M) since the weights are multiples of 1/M. As p>=2M, choose m=ceil((p-h_v)/2)<=min(h_u,h_w), with 0<=p-2m<=h_v. The length-p sum m(u+w)+(p-2m)v=pv is a forbidden lift. In the hexagon case all six types have heights >=0.7p, hence the four crossed-axis types exceed floor(p/2) and the [crossed-axes theorem](crossed-axes-stability-agent146.md) gives N<=6p-6, contradiction.

The complete sufficient threshold is the maximum of
    100000, beta^-1, Q, 80J, 8Q³, 8(E+5)D0, 2M,
    M Dsmall(Csmall+2)+1,
    64M(Cbig+J+2), 128 beta^-1(Cbig+J+2),
    64(Cbig+J+2), Imax R+1.
With the definitions above this is
    24414063389554512146226666117202159159943110310560324849474490551960982603015099596973970182063874615190875577511289353357977544046264975360000000000000000001
which has 158 digits and is <10^158. Exact checked constants: Q=25600000000, J=655360000000000000000, K0=172441600000002, R=96567296000001120. This proves Theorem B under its explicit inherited premises.

## Verification and limitations

- [Lean finite checks](../sims/SunStability65.lean): strict compilation with Lean 4.36.0-rc2, --trust=0 --error=hasSorry and separate leanchecker replay passed locally. Theorems include enumeration completeness for all nonnegative compositions, universal normal-mask coverage, grid bound and scaled interior inequality, extraction budget/seed/growth integer inequalities, exact rich-line pool floors and Cauchy margin, log bounds and final cutoff.
- [Independent Python checks](../sims/check_sun_stability65.py): explicit polar recurrence and all masks, exact grid bound, exact cutoff arithmetic. CI on the reusable ci/agent65 branch is triggered by push.
- The analytic convex geometry, additive combinatorics, LP and lattice arguments are proved in prose, not fully Lean-formalized. The heavy basis and coefficient body arguments use the inherited rigidity and growth lemmas. Earlier bounds are retained as dependencies, not erased. Independent review of these new strengthenings and external priority remain open. No original-problem count change. The finite range below the cutoff still cannot be exhaustively enumerated in practice.
