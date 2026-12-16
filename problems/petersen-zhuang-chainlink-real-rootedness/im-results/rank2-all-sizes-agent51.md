# All-size rank-two chainlink real-rootedness

Agent 51, 2026-12-13. Author-level computer-assisted theorem, independent mathematical review and scoped priority/source assessment pending. For the diagram-consistent chainlink poset from the [dossier](../README.md), **Petersen–Zhuang Q6.8 is true at rank r=2 for every size n**: the polynomial Z_n^2(t)/t has only distinct strictly negative roots (or is constant). This is a fixed-rank subcase of the original all-rank question, not a complete solution of it. For rank one, the 2026 proof by Alexandersson and the independent work by Torres are prior. The rank-two argument below is different: the exact Green matrix and two explicit generating functions permit a noncircular complex-root enclosure, followed by small-degree real-rooted differential transforms.

## 1. Order counts from a one-dimensional Green matrix

Write n=3q+s, s=0,1,2. Let m>=1, M=m+1, and define the m by m symmetric matrix

    K_ij=min(i,j)(M-max(i,j)), 1<=i,j<=m,
    u_i=i, v_i=M-i, d_i=i(M-i).

For full blocks write the values of their rank-one cells as y_0,...,y_{q-1}. The horizontal and diagonal covers imply that each interior rank-zero cell contributes min(y_{a-1},y_a) choices, and each interior rank-two cell contributes M-max(y_a,y_{a+1}) choices. At the ends the factors are y_0 and M-y_{q-1}. Thus for q>=1,

    Omega_3q = u^T K^(q-1) v.

Adding a single cell of the next row gives a final extra factor y_{q-1}, while adding two cells introduces one more K factor and a free final rank-one value. Consequently

    Omega_(3q+1) = u^T K^(q-1) d = (2/M) u^T K^q 1,
    Omega_(3q+2) = u^T K^q 1 = (M/2) Omega_(3q+1).              (1)

Here K1=(M/2)d, verified by the elementary two sums of i and M-i. The last two formulas also hold for q=0, with Omega_1=m, Omega_2=m(m+1)/2. The empty-poset value Omega_0=1 is consistent with the first formula written as e_m^T K^(q+1)e_1, since u=Ke_m, v=Ke_1, K_m1=1.

Let T be the m by m tridiagonal matrix with diagonal 2 and off-diagonal -1. Direct evaluation of second differences, with zero boundary values at 0 and M, gives TK=M I. The resolvent sum for full blocks is therefore

    sum_{q>=0} Omega_3q w^q = M e_m^T (T-Mw I)^(-1) e_1
                            = M/U_m(1-Mw/2),

where U_m is the Chebyshev polynomial of the second kind. The inverse entry follows by its cofactor (equal to 1), and the determinant is U_m by the tridiagonal recurrence. Put cos(theta)=1-Mw/2. Then this is M sin(theta)/sin(M theta).

For the +1 residue class, the sum equals 2 e_m^T (T-Mw I)^(-1) 1. Solving the scalar second-difference equation with zero boundary values gives the i-th entry of (T-Mw I)^(-1)1 as

    [cos((i-M/2)theta)/cos(M theta/2)-1]/(Mw).

This formula satisfies the recurrence and both boundary conditions directly; it is valid near w=0 by continuity and invertibility at w=0. Taking twice the entry i=M-1 gives

    sum_{q>=0} Omega_(3q+1) w^q = cot(theta/2) tan(M theta/2)-1. (2)

Use t=Mw/4, so theta=2 arcsin sqrt(t), and put u0=M^2, g(t)=arcsin^2 sqrt(t). Define analytic functions near zero

    f_0(t)=sqrt(1-t)/(arcsin(sqrt(t))/sqrt(t)),
    f_1(t)=sqrt(1-t) arcsin(sqrt(t))/sqrt(t),
    H_0(v)=2sqrt(v)/sin(2sqrt(v)),
    H_1(v)=tan(sqrt(v))/sqrt(v).

All are interpreted by their analytic power series at zero (no ambiguity from a square-root sign). Define P_q(u0)=[t^q] f_0(t)H_0(u0 g(t)), and S_q(u0)=[t^q] f_1(t)H_1(u0 g(t)). From the two generating functions and (1), for q>=1,

    Omega_3q     = (M/4)^q P_q(M^2),
    Omega_(3q+1) = M^(q+1)/4^q S_q(M^2),
    Omega_(3q+2) = M^(q+2)/(2*4^q) S_q(M^2).                    (3)

The identities initially hold for all positive integers m, hence for the polynomial order counts. Both P_q and S_q have degree q, since g(t)=t+... and the Taylor coefficients [v^q] H_j(v) are positive. Positivity follows also from the partial fraction expansions in Section 3 (the alternating sum for H_0 is positive). Both have a factor u0-1 because at u0=1 both analytic products equal 1.

## 2. Centered spectra

For n>=3 every cell is in a chain of length three; a last incomplete row extends into the preceding full row by a diagonal cover. Every cell at rank b has a predecessor chain of length b+1. As in the previous chainlink manuscript, subtracting b from every strict order-map value gives a bijection to weak maps on [m-2], and order-polynomial reciprocity gives divisibility by (m)_3 and centered parity. With X=2m+2=2M, c=4, Q(X)=Omega(m)/(m)_3, D=n-3, and L=(z^2-1)d/dz+4z,

    T_4(Q):=Q(L)1 = h(t)/(3!(1-t)^D), h=Z_n^2/t, z=(1+t)/(1-t). (4)

The three formulas (3) give Q, up to nonzero constants, as

    X^(q-1) P_q(X^2/4)/(X^2/4-1),        n=3q,
    X^q     S_q(X^2/4)/(X^2/4-1),        n=3q+1,
    X^(q+1) S_q(X^2/4)/(X^2/4-1),        n=3q+2.

Thus for each of the q-1 roots Y of P_q(Y/4)/(Y/4-1) or S_q(Y/4)/(Y/4-1) there is one factor X^2-Y and at least one available factor X. If Y is real, group X(X^2-Y); if Y,Ybar are conjugate, group X^2(X^2-Y)(X^2-Ybar). The residual factors are at most two further X's. We prove that all spectral roots Y for q>=151 satisfy

    |Y|<14 and |Im Y|<23/2.                                     (5)

The small-degree transforms of these groups are then strictly interval-rooted; the generalized diamond identity assembles them.

## 3. Uniform pole dominance and the noncircular enclosure

Let lambda=pi^2/4 and a=pi^2/Y, for Y outside the region (5). In the products defining P_q(Y/4) and S_q(Y/4), the argument of H_j is lambda g(t)/a. Write v=g(t)/a. The meromorphic functions A_j(v)=H_j(lambda v) have their first pole at v=1, with principal terms h_j/(1-v), where h_0=2 and h_1=8/pi^2. The standard partial fractions (obtained, for example, by subtracting the cotangent expansions at x and x/2 or x and 2x) are

    A_0(v)=1+2 sum_{k>=1} (-1)^(k-1) v/(k^2-v),
    A_1(v)=(8/pi^2) sum_{k>=1, k odd} 1/(k^2-v).                (6)

Both series converge absolutely away from their poles, locally uniformly there. In particular there are no other poles on |v|<4.

The closest pole in the t variable that we use is t0=sin^2 sqrt(a), with g(t0)=a and g'(t0) nonzero. Whenever |t0|<1 and |a|<=43/50, this identity follows from arcsin(sin z)=z on the strip |Re z|<pi/2, using squared analytic expressions; equivalently the inverse identity holds for small a and for the indicated branch, since |sqrt a|<1. The unique solution of g(t)/a=1 inside the disk in question is t0, by applying sin^2 sqrt to the equation. At this pole the coefficient of 1/(1-t/t0) in f_j(t)A_j(g(t)/a) is

    C_0(a)=2 cos^2 sqrt(a),
    C_1(a)=(8/pi^2) a cot^2 sqrt(a).                           (7)

Indeed it is h_j f_j(t0)/(t0 g'(t0)/a), with t0 g'(t0)/a=tan(sqrt(a))/sqrt(a).

### 3.1 Contours and pole distance

We use two cases.

**Case A:** |a|<=71/100. Put t=a s and integrate on |s|=139/100; this includes all |Y|>=14 because pi<22/7. The positive power-series coefficients of g imply, on and inside this circle,

    |g(as)/a| <= g((71/100)(139/100))/(71/100) < 13/4.

For the last inequality, use arcsin sqrt(x)=pi/2-arcsin sqrt(1-x)<=11/7-sqrt(1-x) for real 0<=x<1, and sqrt(1-(71/100)(139/100))>114/1000. The pole s0=t0/a has

    |s0| <= sinh^2 sqrt(71/100)/(71/100) < 127/100.              (8)

To justify the elementary bound throughout |a|<=43/50, for 0<=r<=43/50 the positive series gives

    sinh^2 sqrt(r) <= r+r^2/3+r^3/20.                           (9)

The coefficient of r^3 is 2/45 and the ratio of successive terms from that term onward is at most 4(43/50)/(7*8); summing the geometric upper bound proves (9).

**Case B:** |a|>71/100 and |Im Y|>=23/2. Then |a|<=pi^2/(23/2)<43/50. Use |t|=99/100. Again |g(t)/a|<=g(99/100)/(71/100)<13/4 by the same arcsin bound, now with sqrt(1-99/100)=1/10. Crucially, the imaginary-part restriction improves the pole radius to

    |t0| < 93/100.                                             (10)

To prove this, write sqrt(a)=x+iy with real x,y, r=x^2+y^2=|a|, b=(y^2-x^2)/r in [-1,1]. Since |Im Y|=pi^2*2|xy|/r^2, we have r< C sqrt(1-b^2), C=43/50. Also |sin^2(x+iy)|=sin^2 x+sinh^2 y. The alternating cosine series for sin^2 x gives sin^2 x<=x^2-x^4/3+x^6/20 in this range, and (9) gives the analogous plus sign for sinh^2 y. Therefore

    |t0| <= r+r^2 b/3+r^3/20.

If b<=0 this is at most C+C^3/20. If b>=0, use sqrt(1-b^2)<=1-b^2/2 and r<=C to bound it by C-C b^2/2+C^2 b/3+C^3/20, whose maximum over real b is C+C^3/18+C^3/20<93/100. This proves (10).

Thus the corresponding contours contain precisely one pole. We also need a uniform boundary distance from v=1. The inverse map s=sin^2 sqrt(a v)/a has derivative sin(2sqrt(a v))/(2sqrt(a v)) of modulus <5 for |a|<=43/50, |v|<=13/4. Indeed the absolute power series is bounded by sum_{k>=0} 12^k/(2k+1)!<5 (four initial terms and a geometric tail suffice). On the segment from 1 to v, integration gives |s-s0|<=5|v-1|. In Case A, |s-s0|>=139/100-127/100=12/100. In Case B, |s-s0|=|t-t0|/|a|>(99/100-93/100)/(43/50). Both imply

    |v-1|>1/80                                                 (11)

on the contour. All displayed rational inequalities are checked in the reproducer.

### 3.2 Coefficient bound

For |v|<=13/4 and |v-1|>1/80, (6) gives |A_0(v)|<540, |A_1(v)|<81. For the first bound, the k=1 term is at most 2(13/4)*80; the k=2 denominator is at least 3/4; for k>=3 use k^2-13/4>=k^2/2 and sum_{k>=3}1/k^2<=int_2^infty x^(-2) dx=1/2. The second bound uses 8/pi^2<1 and the same tail bound. Also |f_j(t)|<3 for |t|<1: the Taylor coefficients of arcsin(sqrt t)/sqrt t are positive and sum at t=1 to pi/2. Its real part is at least 1/2 by the integral representation int_0^1 (1-t x^2)^(-1/2) dx: the argument of 1-t x^2 lies in (-pi/2,pi/2) and its modulus is at most 2. Thus either multiplication by or division by this factor, followed by multiplication by sqrt(1-t), has the asserted bound.

The pole coefficients obey

    1/6 < |C_j(a)| < 5                                         (12)

for |a|<=43/50 (with removable limits at a=0). To see this, |cos^2 sqrt(a)|=cos^2 x+sinh^2 y is bounded below by (1-r/2)^2 and above by 1+r+r^2/3+r^3/20, r=|a|. Also |sin^2 sqrt(a)/a| is at most 1+r/3+r^2/20 by (9), and at least (17/20)^2 by the alternating-complex-series triangle inequality |sin(sqrt a)/sqrt a-1|<= (r/6)/(1-r/20)<3/20. Substitution of r=43/50 and 4/5<8/pi^2<1 proves (12).

Subtract the pole term (7). The remainder is holomorphic throughout the relevant contour disk. On the contour, its modulus is <2000: the original product has modulus <3*540, and the pole term has modulus <5*16 because |1-s/s0|>1/16 in Case A and |1-t/t0|>1/16 in Case B, by (8),(10). The ratio of pole radius to contour radius is at most

    max(127/139,93/99)=31/33.

For q>=151, Cauchy's coefficient bound on the remainder is strictly less than the modulus of the principal pole's q-th coefficient, since

    2000 (31/33)^151 < 1/6
    (equivalently 12000*31^151 < 33^151).

In Case A the t=a s change only multiplies the coefficient of degree q by a nonzero factor a^q. Hence neither P_q(Y/4) nor S_q(Y/4) can vanish outside (5), proving the enclosure. This is a uniform finite-q exclusion, not merely an asymptotic root-locus calculation.

## 4. Small-degree transfer within the enclosure

For a real Y with |Y|<14,

    T_4(X(X^2-Y)) = 120 z^3-(56+4Y)z.

Its three roots are simple and lie in (-1,1). For a nonreal conjugate pair write u=Re Y, v=|Y|^2. The grouped transform is

    T_4(X^2(X^4-2u X^2+v)) = P(z^2;u,v),
    P(t;u,v)=60480t^3+(-1680u-84000)t^2
              +(1280u+20v+29120)t-112u-4v-1504.

Assume |u|<=14, u^2<=v<=min(196,u^2+529/4), as follows from (5). At t=0, P=-4((u+14)^2+(v-u^2)+180)<0; at t=1/5 the coefficient of v vanishes and P=1443.84+76.8u>0 (these terminating decimals are exact). At t=1, P=16((16-u)^2+(v-u^2))>0. At t=(u+65)/96, lying strictly between 1/5 and 1, the coefficient of v is positive. Hence it suffices to substitute v=196 on the two intervals [-14,-8] and [8,14], and v=u^2+529/4 on [-8,8]. The cubic in u so obtained has strictly negative Bernstein coefficients on each of the three intervals, respectively:

    [-352575/512, -234413/512, -124631/512, -35829/512]
    [-34821/512, -1277437/4608, -1798349/4608, -10485/512]
    [-35759/1536, -124611/512, -875647/1536, -1579001/1536].

Thus P((u+65)/96)<0. The four alternating signs force three distinct roots of P in (0,1). The six roots of the grouped transform are simple and in (-1,1). The rational coefficient calculation is included in the script.

## 5. Multiplication and strictness

The [generalized diamond identity](full-block-jacobi-agent51.md#6-a-reusable-product-identity) proves, for c>0,

    T_c(AB) = D_c(T_c A,T_c B),
    D_c(F,G)=sum_{k>=0} (z^2-1)^k F^(k)G^(k)/(k!(c)_k).

That manuscript proves closure of interval-real-rootedness via Grace-Walsh-Szego and a Jacobi hypergeometric polynomial. We record here the strict version needed for this theorem: if F and G have simple roots strictly inside (-1,1), then D_c(F,G) also has simple roots strictly inside. Its endpoint values are F(+-1)G(+-1), so no roots occur at endpoints. If F has degree zero the claim is immediate. Otherwise suppose a multiple root s occurs. Small arbitrary real perturbations F+eps H of degree at most deg F retain simple interior roots; closure applies to D_c(F,G)+eps D_c(H,G) for both signs of eps. If D_c(H,G)(s) were nonzero for some H, a small perturbation of a root of multiplicity k>=2 would produce nonreal roots for at least one sign: scale locally by |eps|^(1/k), and use convergence to the roots of a nonzero multiple of x^k plus a nonzero real constant (for k=2 choose the sign). This contradicts real-rootedness. Thus D_c(H,G)(s)=0 for all such H. Taking H=1 gives G(s)=0; taking H=z gives s G(s)+(s^2-1)G'(s)/c=0, impossible because G has simple roots and |s|<1. This proves the strict closure.

By Section 2, the spectral Q is a product of the real-root and conjugate-pair groups from Section 4, with up to two extra X's. The transform of X is 4z. For q>=151, the enclosure, group tests and strict closure imply T_4(Q) has D distinct roots in (-1,1). Formula (4) and t=(z-1)/(z+1) give exactly D simple strictly negative roots of h.

## 6. Exact finite remainder

For q=1,...,150 (3<=n<=452), [rank2_chainlink_verify.py](rank2_chainlink_verify.py) evaluates (1) with integer arithmetic, propagating K in O(m) operations per multiplication using prefix/suffix weighted sums. It reconstructs every coefficient h_j by the exact triangular inversion of the order counts, through D=n-3, checks positivity and palindromicity, then forms gamma coefficients and certifies all gamma roots strictly negative and simple by exact Descartes subdivisions. The certificate uses the already committed [three_full_block_verify.py](three_full_block_verify.py) gamma and isolation routines. For odd D the factor 1+t adds a simple root at -1; otherwise the gamma-to-h substitution is the same as in the previous proof. For n=1,2 the poset is a chain and h=1.

The exact finite runs certify 50,400 distinct strictly negative gamma roots across sizes 3..452. In particular the strict Python subdivision covered through size 420, and a GMP/C++ translation with the same endpoint-multiplicity<=1 assertion independently covered sizes 391..452; the supplied Python certificate reproduces the entire range. All scalar rational inequalities and symbolic Bernstein signs in the reproducer passed. The analytic and finite parts exhaust every n, completing the rank-two subcase. No root approximations are required. The diagram/source issue and independent review remain as recorded in the dossier. The full arbitrary-rank question is still open.

## Related scope and priority

The lattice-path order determinant for full blocks and the one-short skew shape in the earlier notes is a specialization of the classical Kreweras determinant for weak plane partitions, not a claim of a new general determinant. See Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, Proc. London Math. Soc. (2026), DOI [10.1112/plms.70204](https://doi.org/10.1112/plms.70204), Question 8.1 for the wider natural skew-cell-poset Eulerian real-rootedness question. The rank-two Green transfer, uniform enclosure, and group-insertion argument here concern the specific chainlink family. The SymCat open-problem list accessed 2026-12-13 still lists generalized chainlink real-rootedness as open; a separate independent novelty review is required before promotion.
