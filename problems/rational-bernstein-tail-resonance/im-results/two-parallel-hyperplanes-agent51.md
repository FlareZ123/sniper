# Sharp rational Bernstein bound for two parallel center hyperplanes

Agent 51, 2026-12-13, issue #4265. **Author-level proof; independent mathematical review and external priority pending.** This addresses a new genuinely full-span subclass of the non-half-integral mixed-width problem. It is not a resolution of the unrestricted full-span problem or a new counted original solution.

## 1. Statement

Let d>=2, N>1 be arbitrary real, 1<p<infinity, s>0, beta=d/p and 1/tau=1/p+s/d. Suppose

    F(x) = sum_{i=1}^n a_i (w_i^2 + |x-b_i|^2)^(-N),    w_i>0,

is in L^p(R^d), and the centers lie in the union of two parallel affine hyperplanes. The widths, coefficients (including complex coefficients), positions within each hyperplane, hyperplane separation, and collisions are unrestricted. Only F itself is assumed in L^p. If beta-2N is not a nonnegative integer, then for the source homogeneous annular Littlewood-Paley norm

    ||F||_{B^s_{tau,tau}} <= C(d,N,p,s) n^s ||F||_p.       (1)

The exponent is sharp as a uniform upper bound for this class, since it includes the one-center radial lower construction of A46 (real-rational-finiteness-radial-lower-agent46.md, blob bcf6a9caa78072a71a42672791c5d16d9).

The same proof gives a uniform central estimate near any admissible resonance beta*=2N+K<d, K a nonnegative integer. Use the exact slow-mode mass M of A23 (uniform-logarithmic-resonance-profile-agent23.md, blob b00c92e195e23dff7430dd1fff0bec1ca286b917), with the symmetric enlarged dictionary described below. For beta in a sufficiently small fixed neighborhood of beta*, including beta=beta*,

    c M - C ||F||_p <= ||F||_{B^s_{tau,tau}}
                      <= C (n^s ||F||_p + M).              (2)

For 0<delta=|beta-beta*| this gives the uniform bound C[n^s+(n/delta)^(s/d)]||F||_p. The exact-resonance obstruction is not removed.

## 2. Inputs and scope of the new argument

We use the following existing author-level repository results at the indicated immutable blobs. No priority claim is made for these inputs.

* A71, compressed-variable-gap-degree-agent71.md (1b908e22752dbef695a7ea9d2e23a7926d1d5b33): Whitney partition, good-interval geometry, degree-to-Besov synthesis (including tau<1). The local null-coordinate inverse/real polynomial observation is also used through A87's normal-coordinate formulation.
* A87, sharp-integer-all-d-moving-contours-agent87.md (2a101644989df3ecd1951eca4b53bd1015024ff1): local rational contour truncation and localized Hardy estimate.
* A87, sharp-integer-all-d-geometric-slices-agent87.md (c567902ea2184164043148436a9fb4f2a2d21260): optimized geometric potential G with ||G||_d<=Cn, and comparability on nearest-parameter neighborhoods.
* A87, sharp-real-proper-subspace-endpoint-agent87.md (d02f1009fa8f781d3423c542de06c0debfe35d1e), Sections 1 and 4: weighted analytic estimate for an integer reference and analytic-to-local-Taylor inverse.
* A87, sharp-real-hyperbolic-hyperplanes-agent87.md (31e386d1c54d4930e575faa81559782cba4bcb58), Section 1: collision-uniform local normal inverse for arbitrary real powers, using the affine-power moment recurrence; also the single hyperplane result.
* A23, logarithmic-gap-radial-groups-agent23.md (247b59bdc252035ff0ee501863aa71c1ddba83e9): off-resonance logarithmic-depth gap theorem.
* A23, uniform-logarithmic-resonance-profile-agent23.md (b00c92e195e23dff7430dd1fff0bec1ca286b917): uniform resonance logarithmic-depth gap theorem, exact profile upper/lower, and effective length bound.

The new step is a weighted norm recovery for the difference of two normal translations, followed by a weighted analytic fractional transfer that uses only that recovered derivative, not the norm of the potentially non-Lp projected odd component. Together these give the missing sharp degree budget in the two-layer geometry. The already-established logarithmic-depth gap lemma (not a novelty of this paper) is essential in d=2.

## 3. Cancellation-safe norm recovery from two translations

First consider an arbitrary finite sum on the real normal axis,

    f(r)=sum_{i=1}^m c_i (r^2+A_i^2)^(-P),    A_i>0, P>1.

Its coefficients and widths may depend on fixed tangential coordinates. For the one-dimensional proof they are arbitrary constants. Every such f and all its derivatives have finite normal Lp norm, irrespective of integrability in the ambient space.

For any fixed nonnegative integer j, the local normal inverse gives

    ||r^j f^(j)||_{Lp(R,2R)}
      <= C_j (1+m)^j ||f||_{Lp(R/2,4R)}.                  (3)

The same holds for f-c (any constant c) and for f' in place of f. For clarity, set t=r^2. On any sufficiently small fixed-relative interval about t0>0, the function is a sum of powers (1+lambda_i v)^(-P) with |lambda_i| bounded by a fixed small constant; the finite-root moment recurrence, real polynomial observation, Taylor truncation of degree O(m+1), and interior polynomial Bernstein give the estimate (A87 normal inverse cited above). The constant term is simply a node lambda=0. For f', factor out r and apply the same result at P+1, using r comparable to R and the product rule. A finite cover of a dyadic shell proves (3). Multiplying by any weight comparable on enlarged dyadic shells, raising to p and summing proves the corresponding global weighted estimate. All constants are collision-independent. Below write n>=max(m,1), absorbing 1+m into Cn.

Let T_a f(y)=f(y+a). Then, uniformly in a>0,

    ||f||_p <= C n ||(T_a+T_{-a})f||_p,                 (4)
    ||min(a,|y|) f'(y)||_p
             <= C n^4 ||(T_a-T_{-a})f||_p.              (5)

These are one-dimensional Lp estimates. Scaling reduces both to a=1.

For (4), set g_+=T_1 f+T_{-1}f. For R>=4, use
2 f(y)=g_+(y+1)+f(y)-f(y+2) on |y|>=R, and the fundamental theorem of calculus plus Minkowski. The dyadic inverse ||y f'||_p<=Cn||f||_p gives

    ||f||_{|y|>=R} <= (1/2)||g_+||_p + C(n/R)||f||_p.

On [-R,R], iterate f(y)=g_+(y+1)-f(y+2) K times, where K=ceil(R) (one may instead take ceil(2R) to make all endpoints strict). Its residual translated argument lies in the tail, so the central norm is <=K||g_+||_p+||f||_{|y|>=R}. Adding central and tail estimates and taking R=C0 n with C0 large proves (4).

For (5), set g_-=T_1 f-T_{-1} f and X=||min(1,|y|) f'||_p. Write T=||f'||_{|y|>=R}. Symmetric Taylor integration in g_-/2 cancels the f'' term, with Lp remainder bounded by C||f'''||_{|y|>=R-1}. From (3) for f' and the weight min(1,|y|), this gives

    T <= (1/2)||g_-||_p + C(n^2/R^2)X.                 (6)

For the central derivative use (3) for f-c, summing dyadic shells up to R:

    ||min(1,|y|) f'||_{|y|<=R}
       <= ||y f'||_{|y|<=R}
       <= C n ||f-c||_{|y|<=4R}.

The enlarged shell measures have bounded overlap; the estimate does not require the constant c to be integrable on the whole line. Choose K=ceil(4R), use f(y)=f(y+2K)-sum_{j=0}^{K-1}g_-(y+2j+1) for |y|<=4R, and take c to be the mean of f on J=[3R,15R]. The translated interval is contained in J for R>=4. The one-dimensional Poincare inequality on J gives

    ||f-c||_{|y|<=4R} <= C R (||g_-||_p+T).

Consequently X<=C n R (||g_-||_p+T). Substitution of (6) and R=C1 n^3 with C1 sufficiently large absorb the C n^3/R term, giving (5). Scaling back preserves the factor min(a,|y|). This proof needs no separate ambient integrability of the odd component, and is valid for complex coefficients.

## 4. A weighted analytic fractional transfer on one normal axis

In this section u belongs to R^{d-1}, y is the one normal coordinate, and

    H_P(u,y)=sum c_i (w_i^2+|u-c_i'|^2+y^2)^(-P), P>1,
    A(u)=min_i (w_i^2+|u-c_i'|^2)^(1/2),
    rho_H(u,y)=(A(u)^2+y^2)^(1/2).

The letters c_i and c_i' denote coefficients and tangential centers, respectively. All the centers of H_P are in y=0. Use the optimized potential

    G_H(X)=min_j sum_i
       [w_i+min(|X-b_i'|,|b_i'-b_j'|)] /
       (w_i^2+|X-b_i'|^2),
    b_i'=(c_i',0), L_H=1/rho_H+G_H.

The known potential bound is ||G_H||_d<=Cn. Each summand is comparable, with absolute constants, to
min(rho_i,w_i+|b_i'-b_j'|)/rho_i^2, which decreases as |y| increases at fixed u. Hence L_H(u,r')<=C L_H(u,r) for r'>=r>=0. The potential is comparable on sufficiently small rho_H balls (A87 geometric-slice lemma). We allow the following two weights:

    B(r)=1, P=N;
    B(r)=r min(a,r), P=N+1, a>0.                        (7)

Suppose B(|y|)H_P lies in Lp. We will prove that there exists an even nonnegative envelope E with

    ||E||_p <= C n ||B H_P||_p,                        (8)

and, for r>0 and A(u)<=h<=rho_H(u,r),

    sup_{|Z-(u,r)|<=c h} |H_P(Z)|
          <= C B(r+h)^(-1) exp(C h L_H(u,r)) E(u,r).    (9)

Constants are independent of a and n. The exceptional set where envelopes are not finite may be ignored; statements about complex balls use the analytic branches positive on real points.

### 4.1 Generalized weighted analytic integer reference

Let R_M be the same sum with exponent M an integer, and let S=y^k R_M for a fixed even k<2M. Assume

    |S(u,y)| <= Phi(|y|)|W(u,y)|,    W in Lp,

where Phi is positive for r>0, nondecreasing, and Phi(lambda r)<=C lambda^kappa Phi(r) for lambda>=1, uniformly in any external scale parameter. For 1<q<p let V=(M_HL(|W|^q))^(1/q), with the usual ambient Hardy-Littlewood maximal operator. We claim the following extension of A87 Section 1:

    sup_{|Z-X|<=c h} |S(Z)|
        <= C Phi(r+h) exp(C h L_H(X)) V(X),            (10)

provided h<=rho_H(X)<=C0(r+h), r=|y|. Here constants may depend on C0,k,M,kappa.

We detail the changes to the weighted moving-contour argument to ensure that no weighted global norm of S is required. Choose a minimizing anchor c in the center hyperplane and R0=max(rho_H,|X-c|), A_i(c)=(w_i^2+|b_i'-c|^2)^(1/2), and D=sum_i min(A_i(c)/R0,R0/A_i(c)). The A87 geometric inequalities give D/R0<=CG_H(X), and the sum of inverse rho_i for the active poles is <=CG_H(X). Since r(T)<=|T-c| and |X-c|<=R0, the normalized weighted radial observation

    H=[R0^(-d) int |S(T)|^q
                      (1+|T-c|/R0)^(-B0) dT]^(1/q)

is <=C Phi(R0)V(X), by annular summation with B0>d+q kappa. S is proper rational on the radial lines, with the same poles as R_M: its near Laurent exponents k-2M-j are negative, and the far exponents k+j nonnegative. The exact averaged contour extraction, angular polynomial extrapolation, and retention of active terms in A87's integer proof therefore give a rational model mathcal S, with holomorphic error on the fixed complex ball of radius c R0 about X:

    sup |S-mathcal S| <= C exp(CD) 2^(-J) Phi(R0)V(X),

where J controls the truncated multipole order. This step uses homogeneous polynomials of degree j+k (k fixed), so the angular extrapolation constants are still exponential in j with uniform base. Choose J=ceil(C1[1+D+log(R0/rho_H)]) with sufficiently large fixed C1. The error is <=C Phi(rho_H)V(X) by moderation. A87's localized rational Hardy cutoff for the model on every real line through X, at observation scale h, gives

    sup_{|z|<=c h} |mathcal S(X+z e)|
       <= C exp(C h L_H(X))
          [int h^(-1)(1+|t|/h)^(-B1)
                        |mathcal S(X+t e)|^q dt]^(1/q)

for real unit directions e, integrating on the real line segment in the model neighborhood. This follows with the stated exponent because the retained active poles have inverse-distance sum <=CG_H, while the anchor/polynomial multipole contribution is O(J/R0); the added logarithm costs h log(R0/rho_H)/R0<=C. The error on the real line is <=C Phi(rho_H)V(X). Use Phi(rho_H)<=C Phi(r+h), and
Phi(|y+t e_y|)<=C Phi(r+h)(1+|t|/h)^kappa. Angularly average the q-th power of the resulting localized integral. As in A87 Section 1, for B1 sufficiently large this is bounded by the usual ambient maximal function at X: the radial weight is h^-1 times rapid decay, and the angular integral contributes |T-X|^{1-d}. Dyadic annular summation converges at both 0 and infinity. The Taylor coefficients along real directions are restrictions of homogeneous polynomials, whose values in complex directions cost at most an exponential in their degrees. Cauchy's estimate on the short complex line segments and summing the Taylor series on a sufficiently smaller complex ball prove (10). The holomorphic error itself is already bounded there. This is precisely the weighted integer-reference proof with a moderate profile in place of a single normal power. No constants depend on the location of a breakpoint of Phi.

Divide (10) by y^k, on a smaller ball. If r is at least a fixed small fraction of h, the normal coordinate stays bounded below by c(r+h). Otherwise use the maximum principle in the complex normal coordinate on a circle of radius a fixed small multiple of h around zero, keeping the other coordinates fixed and staying within the larger ball. The rational R_M has no poles in that ball since h<=rho_H. We obtain

    sup |R_M(Z)| <= C (r+h)^(-k) Phi(r+h)
                            exp(C h L_H(X)) V(X).       (11)

### 4.2 Fractional raising and lowering with the odd weight

Put M=ceil(P), b=M-P in [0,1). Define W=B(r) r^(2b) R_M. For b>0 the signed beta identity is

    r^(2b) R_M(u,r)=C_{P,b} int_0^infty
        z^(-b)(1+z)^(-1) [-r' partial_{r'} H_P(u,r')] dz,
    r'=r sqrt(1+z).

It follows termwise by the ordinary beta integral for the derivative of (r^2+A_i^2)^(-P); it is A87's upper-reference identity. Because B is nondecreasing, multiply by B(r)<=B(r'), and use Minkowski, the one-normal-dimensional dilation norm (1+z)^(-1/(2p)), and the weighted dyadic inverse (3) to conclude

    ||W||_p <= C n ||B H_P||_p.                        (12)

The scalar kernel integral converges at 0 and infinity (b<1, p>1). For b=0 simply set W=B H_P. Thus V above has norm <=C n||B H_P||_p, and is even in y.

Take k=2 for the first weight in (7), k=4 for the second. In both cases k<2M, and

    Phi(r)=r^(k-2b)/B(r)

is nondecreasing and moderate: for the second weight its powers are 2-2b for r<=a and 3-2b for r>=a, with matching constants at the breakpoint. In particular constants are uniform in a. The S=y^k R_M hypothesis in (10) holds with equality in absolute value. Formula (11) gives

    sup |R_M(Z)| <= C [(r+h)^(2b) B(r+h)]^(-1)
                          exp(C h L_H(X)) V(X).         (13)

For b=0 this proves (8)-(9) with E=V. For b>0 use the beta lowering identity on complex neighborhoods,

    H_P(u_z,y_z)=C int_0^infty v^(b-1)
                         R_M(u_z,sqrt(y_z^2+v)) dv.     (14)

For |Z-(u,r)|<=c h all original denominators have positive real part for c small, as h<=rho_H; adding v>=0 preserves it, so termwise complex beta integration is valid. Choose the root with nonnegative real part; R_M is even, so the value does not depend on sign. With r'=sqrt(r^2+v), the root differs from r' by <=C sqrt(c) h uniformly in v. Indeed for r>=h factor the difference of squares and use |root+r'|>=r'; for r<h use |root-r'|<=|root+r'|, giving the square-root bound. At (u,r') we have h<=rho_H(u,r')<=h+r', since A(u)<=h; (13) therefore applies at the same scale h. By normal monotonicity of L_H, and monotonicity of B, (14) is bounded by the right side of (9) with

    E(u,r)=int_0^infty v^(b-1)(r^2+v)^(-b)
                          V(u,sqrt(r^2+v)) dv.

Substitute v=r^2 z, r>0, and apply Minkowski in the ambient Lp space with the same one-normal dilation norm. The scalar integral
int_0^infty z^(b-1)(1+z)^(-b-1/(2p)) dz is finite. Thus (8) follows from (12). Extend evenly and define arbitrarily at r=0, a null set. All pointwise observations are used at a.e. real center; for the path arguments below, integrals of envelopes are legitimate a.e. in u by Fubini, and endpoint statements are taken at a.e. translated normal coordinate. This proves the claimed transfer.

## 5. Two-layer parity reduction and weighted analytic observation

Choose coordinates so the hyperplanes are y=+a and y=-a, a>0. Project both layers to y=0, denoting the resulting sums by H_1 and H_2; zero coefficients can be included to use their common list of at most n tangential center/width parameters. Set H_e=(H_1+H_2)/2, H_o=(H_1-H_2)/2, both even in y. The even and odd projections of F are

    F_e(u,y)=H_e(u,y-a)+H_e(u,y+a),
    F_o(u,y)=H_o(u,y-a)-H_o(u,y+a).

Both have norm <=||F||_p. Applying (4)-(5) per tangential fiber and integrating gives

    ||H_e||_p <= C n ||F_e||_p,
    ||min(a,|y|) partial_y H_o||_p <= C n^4 ||F_o||_p.   (15)

The odd H_o itself need not be in ambient Lp.

For each projected parameter include its reflected pair of centers in the original dictionary (at most 2n parameters, unused terms have zero coefficient). Put

    rho(u,y)=sqrt(A(u)^2+min(|y-a|,|y+a|)^2),
    Gsum(u,y)=G_H(u,y-a)+G_H(u,y+a).

This rho is precisely nearest-parameter distance of the enlarged dictionary; ||Gsum||_d<=Cn and Gsum is comparable on small rho balls. At X=(u,y), take h=rho(X), so A(u)<=h<=rho_H(u,|y±a|). The even transfer (8)-(9) gives

    sup_{|Z-X|<=c h}|F_e(Z)|
        <= C exp(C(1+h Gsum(X))) [E_e(u,|y-a|)+E_e(u,|y+a|)],
    ||E_e||_p <= C n^2 ||F_e||_p.                     (16)

For the odd component, partial_y H_o=-2N y K, where K is a projected sum with exponent N+1. Its norm with weight B(r)=r min(a,r) is controlled by (15). Apply the second transfer to K, obtaining

    sup_{|Z-(u,r)|<=c h}|partial_y H_o(Z)|
        <= C exp(C h L_H(u,r)) E_o(u,r)/min(a,r+h),
    ||E_o||_p <= C n^5 ||F_o||_p,                     (17)

whenever A(u)<=h<=rho_H(u,r). Here |y_z|<=C(r+h) on the ball, explaining the cancellation of the factor r+h.

We estimate F_o on the original complex ball by integrating the normal derivative between the two shifted normal arguments. By parity it suffices to take y>=0. Write r1=|y-a|, r2=y+a, h=sqrt(A^2+r1^2), and use a smaller fixed radius c h for the original ball throughout.

* If y>=a, take the straight segment of normal arguments from r1+delta to r2+delta, where delta=y_z-y is complex. The tangential argument u_z is fixed. Apply (17) on balls about (u,r) with r1<=r<=r2, using the same h, since A<=h<=rho_H(u,r). The exponent is bounded by C h L_H(u,r1). This yields an integral of E_o(u,r)/min(a,r+h) over [r1,r2].
* If 0<=y<a and h<=2a, use evenness to write the arguments as r1-delta and r2+delta. Connect by short segments to r1 and r2 and the real normal interval between them (at fixed complex u_z). The same h works on the interval; the short segments cost at most C h/min(a,r_i+h)<=C. Thus one adds just C[E_o(u,r1)+E_o(u,r2)] to the preceding integral.
* If 0<=y<a and h>2a, then A>=sqrt(3)h/2>a. Use the unreflected segment from y-a+delta to y+a+delta and the observation scale A, comparable to h. Along the real base interval |r|<=2a the potential L_H(u,|r|) is comparable to L_H(u,r1), by the summand comparison in Section 4 (all rho_i are comparable since A>sqrt(3)a). The denominator in (17) is a, so the cost is the ordinary normal interval average of the even E_o.

These paths lie in the pole-free neighborhoods in question, after decreasing c by a fixed factor. For a.e. u, estimates along almost every r apply; integration along the real-base paths uses these a.e. bounds and the analyticity of the integrand. Endpoint envelopes are finite for a.e. original X. The middle interval integral in the first two cases is bounded by a constant times

    a^(-1) int_{y-a}^{y+a} E_o(u,|r|) dr
          + int_{r1}^infty E_o(u,r) dr/r.

For r>=a the first average suffices; for r<a use min(a,r+h)>=r. When y<a the reflected interval [r1,r2] is a subinterval of the positive portion of [y-a,y+a]. The normal Hardy tail is bounded in ambient Lp by substitution r'=r1 t, Minkowski and int_1^infty t^(-1/p)dt/t; evaluation at |y-a| has at most two sheets. The ordinary average is convolution with a normalized interval kernel and is Lp bounded. Translated endpoint evaluations are also Lp bounded. We have therefore proved

    sup_{|Z-X|<=c rho(X)} |F_o(Z)|
       <= C exp(C(1+rho Gsum(X))) Ebar_o(X),
    ||Ebar_o||_p <= C n^5 ||F_o||_p.                   (18)

Combining (16) and (18), dividing the sum of the envelopes by n^5 (or (2+n)^5), and absorbing the factor in the exponent gives a nonnegative Hcal with ||Hcal||_p<=C||F||_p such that, for a.e. X,

    sup_{|Z-X|<=c rho(X)} |F(Z)|
       <= C exp(C[1+rho(X) Gsum(X)+log(2+n)]) Hcal(X).  (19)

This estimate holds with arbitrary independent coefficients in the two layers, not just reflection-paired coefficients. It retains global cancellation even if one of the projected components is not Lp.

## 6. Sharp central degree and gap synthesis

Take A71's Whitney partition for the enlarged nearest-parameter distance rho, with cubes Q of side ell_Q comparable to rho(x_Q) up to a sufficiently small fixed factor; enlarged cubes have bounded overlap. The estimate (19) and local comparability imply a complex ball about x_Q of radius C ell_Q on which the analytic supremum is bounded by the same RHS with rho,Gsum evaluated at x_Q and Hcal replaced by essinf_Q Hcal. Here one chooses the Whitney factor small so the common complex ball lies within the balls about every good point in Q. Taylor truncation at degree

    D_Q=ceil(C[1+ell_Q Gsum(x_Q)+log(2+n)])

has uniform small remainder on a smaller polydisk and, by Cauchy, derivative remainder bounds of order ell_Q^(-j). Interior polynomial Bernstein on 2Q and the smooth cutoff then give, for every fixed derivative order j,

    ||partial^j(chi_Q F)||_p <= C_j (D_Q/ell_Q)^j v_Q,
    v_Q=||F||_{Lp(3Q)}+ell_Q^(d/p) essinf_Q Hcal,
    sum_Q v_Q^p <= C ||F||_p^p.

This is A87's analytic-to-Taylor argument; replacing rho by ell_Q costs only the fixed Whitney factor. The integer local inverse is applied only to the reference in Section 4, not to F.

By A23's logarithmic-depth gap theorem on the enlarged dictionary, there are O(n log(2+n)) central cubes, and all noncentral good intervals have degree-one mass estimates with summable ell^tau norm <=C||F||_p. On central cubes use comparability, disjoint interiors and the strong potential bound:

    sum_central D_Q^d
       <= C [n log^(d+1)(2+n)+int Gsum^d]
       <= C_d n^d,                                    (20)

since d>=2. Critical sequence Holder with 1/tau=1/p+s/d bounds the central ell^tau norm of D_Q^s v_Q by Cn^s||F||_p. The compact-piece Besov synthesis of A71, which covers both tau>=1 and tau<1, yields (1). When a=0, the previously established one-hyperplane theorem applies directly.

For (2), use instead A23's uniform logarithmic-depth slow-mode theorem at the chosen admissible resonance. Every estimate (3)-(20) is uniform for p in a sufficiently small compact neighborhood of p*=d/(2N+K), with fixed q<p and fixed derivative order. The deep good pieces have degree one and mass bounded by actual slow-mode shell mass plus arbitrarily small summable error. A23's annular test lower bound applies to the same enlarged dictionary and slow profile (zero coefficients cause no difficulty); its slow-mode geometric effective length estimate is independent of the central degree bound. Replacing the central n^(s(1+1/d)) term by (20) proves (2). All constants are uniform in a. For off-resonance delta>0 the profile bound M<=C(n/delta)^(s/d)||F||_p follows from the O(n) intervals and the effective geometric lengths. No claim is made that every resonant configuration has unbounded quotient.

## 7. Remaining gate

The proof provides the sharp mixed-width exponent on two parallel hyperplanes, including the plane and arbitrary real N. The decisive new recovery (5) controls a derivative with the weight min(a,|y|) while allowing the projected odd component to fail Lp. This bypasses the cancellation obstacle that prevents treating the two shifted layer sums as separately norm-bounded. It does not justify decomposing three or more independent layers by the same parity operation, nor solve arbitrary full-span parameters. Independent checks of (5), the moderate-profile reference extension, and the odd complex path argument are requested. The analytic result is not Lean-verified; no original-problem counter increment is requested.
