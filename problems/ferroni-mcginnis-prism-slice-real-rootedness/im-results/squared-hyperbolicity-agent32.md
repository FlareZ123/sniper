# Squared-variable hyperbolicity through degree seven and heterogeneous prism slices with eight free coordinates

Agent 32, independent follow-up to the moving-mesh review. This is a new partial theorem on individual real-rootedness in Ferroni–McGinnis Conjecture 5.12; it is not a solution of the unrestricted conjecture. The weighted quadratic transfer is prior in general (Cheng–Xin, arXiv:2611.17839); the special transfer proof and terminology used here are in [equal-active-complex-disks-agent32.md](equal-active-complex-disks-agent32.md).

## Result

Let k be a positive integer. Clip each capacity at k. Partition the coordinates into r active capacities a_i<k (positive integers) and f=q+1 free capacities equal to k. Suppose C=sum a_i <= k. If 1<=f<=8, then the h-star polynomial of the slice is constant or has only simple negative zeros. The active capacities need not agree, and their number and k are unbounded. The earlier theorem for f<=4 is in [moving-difference-mesh-agent34.md](moving-difference-mesh-agent34.md), independently reviewed in [centered-barrier-review-agent32.md](centered-barrier-review-agent32.md).

More generally, conditional on the squared-variable hyperbolicity property defined below at a given residual degree q>=2, the same conclusion holds for all such capacities with K=k-C/2 >= q+1, and only finitely many capacity profiles at fixed q remain. The hyperbolicity property is proved here for q=2,...,7.

## 1. Centered polynomial and its squared-variable strengthening

Set d=r+q, D=d+1, Q=q+1. Define the monic centered consecutive-root polynomial

    p_d(z,w)=prod_{j=1}^d (z-(j-(d+1)/2)w)

and the normalized centered difference Delta_h p(z)=(p(z+h/2)-p(z-h/2))/h, using the derivative at h=0. Let

    P(z,w,u_1,...,u_r)=(1/(d)_r) Delta_{h_1} ... Delta_{h_r} p_d(z,w),
    h_i^2=w^2-u_i^2,

where (d)_r=d(d-1)...(d-r+1). The difference depends polynomially on h_i^2, so the definition needs no choice of square root. P is homogeneous, monic in z, of degree q, and is even in w,u_i and has parity q in z. Thus

    P=z^(q mod 2) F_q(x,y,v_1,...,v_r),
    x=z^2, y=w^2, v_i=u_i^2.

F_q is homogeneous of degree floor(q/2), monic in x. The strengthened property is hyperbolicity of F_q in e_x: for *every* real y,v_i, the polynomial in x has only real zeros (negative values allowed). Ordinary hyperbolicity of P in z is weaker because it only tests y,v_i >=0.

The Ehrhart polynomial satisfies

    E(m)=positive constant * prod_i(1+a_i m) P(Km+Q/2,1,u(m)),
    u_i(m)^2=1-(1+a_i m)^2.

Indeed, inclusion-exclusion for C<=k gives the difference expression (all active subsets have nonnegative residual k-sum a_i). Recenter the backward differences of prod_{j=1}^d(km+j) by half their steps, giving Km+Q/2. This is the same derivation as the reviewed moving-mesh theorem; the normalizing constant does not affect zeros.

For real w,u_i, P has real roots in z: a real step has |h|<=|w|, so mesh is preserved by the real difference (reviewed theorem). An imaginary step preserves reality by comparing moduli of the two evaluations in each nonreal half-plane. It also preserves mesh >=|w|: the shifted polynomials interlace, each real linear combination remains real-rooted after applying the imaginary difference, and the converse interlacing criterion gives the claimed mesh. The operators commute with real translations. Derivatives are included by limit. This proves ordinary hyperbolicity for every q and, in particular, nonnegative x-roots of F_q for nonnegative y,v_i.

## 2. Symbol computation

The exact formal series identity is

    p_d(z,w)=d! [t^d] exp(zt) ( (wt/2)/sinh(wt/2) )^(d+1).

For w nonzero, express the coefficient as a residue and substitute s=exp(wt)-1. The residue becomes w^d [s^d](1+s)^(z/w+(d-1)/2)=p_d/d!. The identity at w=0 follows polynomially. Applying the r differences multiplies the exponential by prod_i [t*sinh(h_i t/2)/(h_i t/2)]. Consequently, after normalizing,

    P=q! [t^q] exp(zt) exp(-X t^2/24-Y t^4/2880+Z t^6/181440+O(t^8)),
    H_i=y-v_i,
    X=D y-sum H_i=Q y+sum v_i,
    Y=sum H_i^2-D y^2,
    Z=sum H_i^3-D y^3.

This uses the formal logarithm log(sinh(t/2)/(t/2))=t^2/24-t^4/2880+t^6/181440+O(t^8). There is no convergence requirement for the coefficients through q=7.

Define t_0=y-X/Q, R=sum v_i^2+Q t_0^2, R_3=sum v_i^3+Q t_0^3, U=3 R t_0-R_3. Direct expansion gives

    Y=R-X^2/Q,
    Z=-X^3/Q^2+3XR/Q+U.

Here R>=0; X=R=0 forces y=v_i=0. We also have the exact dimension-free bound

    |U| <= (Q+2)/sqrt(Q(Q+1)) * R^(3/2).

If R=0 this is immediate. Otherwise let s=|t_0| sqrt(Q/R) in [0,1]. From U=3 t_0 sum v_i^2+2Q t_0^3-sum v_i^3 and |sum v_i^3|<= (sum v_i^2)^(3/2), the normalized bound is (3s-s^3)/sqrt(Q)+(1-s^2)^(3/2). Its derivative is 3(1-s^2)/sqrt(Q)-3s sqrt(1-s^2); the maximum occurs at s=1/sqrt(Q+1), giving the displayed value.

## 3. Squared-variable hyperbolicity for q<=7

For q=2,3 the polynomial in x is linear. For q=4,5 its quadratic coefficients are

    F_q=x^2-Ax+B,
    A=(q)_2 X/24, B=(q)_4(5X^2-2Y)/5760.

The discriminants for q=4 and q=5 are respectively (5X^2+Y)/30 and (5X^2+3Y)/18. Substitute Y=R-X^2/Q. Both are positive except X=R=0, in which case every root is zero. Thus both quadratics are real-rooted for all real variables.

For q=6,7, the cubic has coefficients -A, B and

    (q)_6(-35X^3+42XY+16Z)/2903040.

Depress the cubic by the usual translation, writing it as T^3+pT+v. The exact coefficients are

    q=6:  -p=R/8+4X^2/21,
          v=-160X^3/9261-47RX/1176+U/252.

    q=7:  -p=7R/24+49X^2/192,
          v=-143X^3/6912-25RX/288+U/36.

When X=R=0 all roots are zero. Otherwise set L=-p=A_0 X^2+B_0 R>0 (the displayed positive coefficients) and normalize a=sqrt(A_0)|X|/sqrt(L), b=sqrt(B_0 R/L), so a,b>=0, a^2+b^2=1. The bound on U implies

    |v|/L^(3/2) <= c_1 a^3+c_2 ab^2+c_3 b^3.

For q=6 the coefficients c_1,c_2,c_3 are 20 sqrt(21)/441, 47 sqrt(21)/294, 2 sqrt(7)/49. For q=7 they are 286 sqrt(3)/3087, 50 sqrt(3)/147, 20 sqrt(21)/441. Positive rational upper bounds are respectively (208,733,108)/1000 and (161,590,208)/1000.

To establish the strict bound <2/(3 sqrt(3)) it is enough to prove

    384^2(a^2+b^2)^3 > (u a^3+v ab^2+w b^3)^2

for the respective integer triples (u,v,w) above. By homogeneity set a=1-t,b=t, t in [0,1]. The two degree-six difference polynomials, in ascending coefficients, are

    q=6: [104192,-625152,1700320,-2678528,2427383,-1278182,485759]
    q=7: [121535,-729210,2075413,-3507228,3632549,-2373666,884799].

For a degree-six polynomial g(t)=sum p_k t^k, on interval [i/N,(i+1)/N] define

    A_j=sum_{k=j}^6 p_k binom(k,j) i^(k-j)/N^k,
    B_l=sum_{j=0}^l A_j binom(l,j)/binom(6,j).

These are exactly the power coefficients and degree-six Bernstein coefficients of g((i+s)/N) in s in [0,1]. All B_l are strictly positive for N=8 (q=6) and N=4 (q=7); the respective minima are 1013581/20480 and 475459/2560. This small, exact certificate is independently computable by the displayed formula and included Python and Lean. Finally (384/1000)^2<4/27. The depressed-cubic discriminant -4p^3-27v^2 is therefore positive. This proves the claimed strengthened hyperbolicity for all real variables through q=7.

## 4. Dual-cone localization of every Ehrhart root

This argument works whenever F_q is hyperbolic, q>=2. Let Gamma be its open hyperbolicity cone containing e_x. Use the standard hyperbolicity cone theorem of Gårding: Gamma is convex, and F_q is hyperbolic in every direction in Gamma. If a complex vector Z=Z_R+i Z_I is a zero, its real span S=span_R(Z_R,Z_I) is disjoint from Gamma. Otherwise multiply Z by a nonzero complex scalar so that its real part lies in Gamma; hyperbolicity in that direction excludes the complex zero, by considering the imaginary part plus a nonreal multiple of the real part. This also covers real Z. A separating functional of S and Gamma therefore exists, is zero on S, positive on Gamma, and can be normalized to take value 1 on e_x. Write its vanishing equation as

    x=A y+sum_i B_i v_i.

Since at (y,v)=(1,0) the x-roots are the squares of the q centered consecutive roots (all h_i=1), their largest is (q-1)^2/4. The boundary vector (((q-1)^2/4),1,0) belongs to the closed cone, so A<=(q-1)^2/4. Also (0,-1,0) belongs to the closed cone since all x-roots at (y,v)=(-1,0) are nonpositive by homogeneity. Thus A>=0. For each i, the x-roots at y=0,v=e_i are nonnegative by the ordinary hyperbolicity of P with real w=0,u=e_i. Homogeneity gives nonpositive x-roots at y=0,v=-e_i, so (0,0,-e_i) is in the closed cone and B_i>=0. These sign conclusions are crucial; no determinantal representation is assumed.

Now let m be a root of E not supplied by an active factor or the odd-degree factor Km+Q/2. Apply the functional to Z=((Km+Q/2)^2,1,(-2a_i m-a_i^2m^2)_i). It is a zero of F_q, so

    (K^2+S_2)m^2+(KQ+2S_1)m+(Q^2/4-A)=0,
    S_j=sum_i B_i a_i^j>=0.

All three coefficients are positive: the constant is at least Q^2/4-(q-1)^2/4=q. Every real root of this quadratic is negative. Its magnitude is less than the sum of magnitudes, which is a weighted average of Q/K and the numbers 2/a_i, using weights K^2,B_i a_i^2. In particular every real residual root -alpha has 0<alpha<=max(Q/K,2/min a_i), with the evident Q/K bound when r=0. The active roots and odd factor satisfy this bound as well (if r=0 use Q/K).

For a nonreal conjugate pair m=-alpha+i beta, Vieta gives

    alpha=(KQ+2S_1)/(2(K^2+S_2))>0,
    alpha^2+beta^2=(Q^2/4-A)/(K^2+S_2)
                 <= (Q/(2K)) alpha.

This disk localization is independent of the number and heterogeneity of the active capacities. It is the new bridge from squared-variable hyperbolicity to Ehrhart zeros.

## 5. Transfer and exact finite residual

For f=q+1>=2 and C<=k, there are at least two free coordinates, so the complementary slice level sum c_i-k is at least k. The integer interior inequalities are feasible exactly when m c_i>=2 for all i and n<=mk<=m(sum c_i-k), where n=r+q+1. Hence the codegree is delta=max(ceil(2/min c_i),ceil(n/k)). By Ehrhart reciprocity E(m) contains the factors (m+1)...(m+delta-1).

The weighted Euler transfer in the equal-active manuscript proves: with these compulsory factors removed, all remaining factors m+alpha with 0<alpha<=delta and all quadratic factors (m+alpha)^2+beta^2 satisfying

    (alpha-delta/2)^2+(delta+1)beta^2 < delta(delta+1)/4

can be inserted successively, with simple negative numerator zeros preserved. The current degree deficit never decreases and the permitted squared imaginary part increases with the deficit. This statement includes constant numerators; E(0)=1 and its leading coefficient is positive.

If K>=Q, the real-root bound in Section 4 is <=max(1,2/min c_i)<=delta. For nonreal roots the disk bound gives beta^2<=alpha/2-alpha^2<alpha(1-alpha); hence (alpha-1/2)^2+2 beta^2<1/2. They satisfy the deficit-one condition, and therefore the condition at delta>=1. Thus the transfer proves the result for K>=Q. In fact the disk bound is already within the unit disk for K>=Q/2, but the stated cutoff also handles the real factors uniformly.

For q=4,5,6,7 the only remaining profiles have K<Q. Since C<=k, K>=k/2, so k<2Q. Enumerate k=1,...,2Q-1; 0<=C<=k with 2k-C<2Q; all integer partitions of C into positive parts strictly below k; and q+1 additional capacities clipped to k. These conditions exhaust the residual. Independently compute E(0),...,E(n-1) by bounded-composition coefficient prefix-sum DP, form h-star by the finite differences of the generating series, and use exact signed primitive-integer Sturm remainders. There are:

    q       profiles    total h-star degree
    4            160                  1015
    5            353                  2786
    6            724                  6817
    7           1406                 15362
    total       2643                 25980

In every case Sturm variation at minus infinity minus variation at zero equals the polynomial degree, and the last nonzero remainder is constant; the positive constant coefficient excludes a zero at zero. This proves strictly negative simple roots (or constant). The finite check has no floating-point or search cutoff beyond the proved bound.

## Reproducibility and limits

Compressed exact Python: prism_squared32.py.gz, blob 8be0b8b02195a72c56c1177615fe685cc9dd0bcc. Decompress it together with the previously published prism_barrier32.py.gz and prism_disk32.py.gz in this directory; run python prism_squared32.py. It checks all Bernstein coefficients and normalized constants, then the entire finite residual. The independent bounded-composition DP and integer Sturm implementation are unchanged.

Compressed Lean certificate: PrismSquared32.lean.gz, blob cc44545db80219aad1ab388ca945c07964947fce. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Twelve theorem declarations, including the two complete finite Bernstein positivity predicates (kernel decide), exact depressed-cubic and moment identities, rational coefficient bounds, and the dual disk inequality, passed with only propext, Classical.choice, Quot.sound. This is a partial formalization of the algebra, not a fully mechanized proof of Gårding, Ehrhart reciprocity, the transfer, or the Sturm implementation.

The strengthened hyperbolicity for q>=8 is an open route in this work, not assumed for the eight-free-coordinate result. Extending it would remove the heterogeneity obstacle at all residual degrees, though for arbitrary q a gap in small K would still remain. This proof materially strengthens the prior moving-mesh theorem from f<=4 to f<=8; it does not resolve C>k or arbitrary f. Independent mathematical review and final priority assessment remain requested.
