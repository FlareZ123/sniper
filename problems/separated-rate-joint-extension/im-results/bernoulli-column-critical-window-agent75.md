# Sharp critical window, hooks and bounded-width Schur detection for shifted Bernoulli laws

Agent75; directed issue #3821, run agent75-d8-20261205-0037-amber-interpolation. Author-level companion to [linear-degree detection](bernoulli-linear-detection-agent75.md) (exact blob 3014d8dba4c0a714245adf0b728a17f7e131d552). No additional original-problem count; independent review and external priority pending.

## 1. Statements

Let c tend to infinity through positive reals, and fix p in (0,1). Put T0=log((1-p)/p); an admissible tilt is T>T0. Use the specialization
H(z)=exp(cz) f_T(z), f_T(z)=(1+exp(z-T))/(1+exp(-T)),
E(z)=1/H(-z)=exp(cz) g_T(z), g_T(z)=(1+exp(-T))/(1+exp(-T-z)).
Write e_n=[z^n]E(z). Set R(T)=sqrt(T^2+pi^2), F(alpha,T)=alpha(log(alpha/R(T))-1)-T. The previous note proves that the unique A(T)>R(T) solving F(A(T),T)=0 has a unique minimizer on T>=T0 at T*=max(T0,T_free), where T_free=-pi sqrt((1-u*)/u*), -log(1-u*)=2u*, u* in (1/2,1). Write Lambda=A(T*), R*=R(T*), L=log(Lambda/R*)>0, theta*=arg(-T*+i pi), and
K=2(1+exp(-T*))*sqrt(2 pi Lambda)/(R* g_T*(Lambda)).

**Theorem A (sharp second-order column threshold).** The least degree D_col(c,p) admitting a strictly negative elementary coefficient at some admissible tilt satisfies
D_col(c,p)=Lambda c - (log c)/(2L)+O_p(1).
For symmetric p=1/2, Lambda=pi e and L=1.

More precisely, let n be integral with s=n-Lambda c+(log c)/(2L) bounded. Put phi=pi c-(n+1)theta*. Let b=1+Lambda T*/R*^2 and q=Lambda pi/R*^2. If T*=T0>T_free, then b>0 and define
M(phi)=sup_{u>=0} exp(-b u) cos(phi-q u).
If T* is stationary (T0<=T_free), put M(phi)=1.
Uniformly for bounded s,
inf_{T>T0} e_n / ((c^n/n!) g_T(n/c)) = 1 - K exp(L s) M(phi) + o(1).
In the nonstationary boundary case, write delta=arctan(b/q), u0=((phi-delta) mod 2pi)/q in [0,2pi/q). Then
M(phi)=max(cos(phi), exp(-b u0) cos(delta)).
It is bounded below by the positive constant exp(-2pi b/q) cos(delta). Thus the critical window has an explicit phase-dependent sign envelope; equality of its limiting expression with zero does not settle the finite sign. No claim is made of an exact integer rounding law at equality.

**Theorem B (sharp hook and bounded-width slopes).** For every fixed A<Lambda, all Schur values of hooks (a,1^b), a>=1,b>=0,a+b<=Ac, are strictly positive at every admissible tilt for all sufficiently large c. Independently, for any fixed integer d>=1, all Schur values of partitions of width lambda_1<=d and total size <=Ac are strictly positive at every admissible tilt for sufficiently large c. Since columns belong to both families, their optimized first negative degree divided by c tends to Lambda. Width is the largest row length, not the number of rows. These claims do not assert positivity of arbitrary shapes with both unbounded width and unbounded Durfee rank.

## 2. Uniform saddle and pole decomposition

Here and below constants may depend on p and fixed compact ranges of alpha. For n/c=alpha bounded above, n tending to infinity, use a coefficient contour consisting of |z|=alpha on |arg z|<=theta_0, radial segments, and |z|=beta outside that arc. Choose fixed theta_0,delta>0 sufficiently small, beta in [alpha,(1+delta)alpha] avoiding every pole radius by a fixed distance when alpha is bounded away from zero. This is possible uniformly because the pole radii are sqrt(T^2+(2j+1)^2 pi^2), finitely many in the bounded region with uniform separation between distinct absolute imaginary parts there. For alpha small take beta=alpha. Choose theta_0 so that no pole lies in the near-positive arc sector of the bounded region, and (1+delta)cos(theta_0)<1. Both g_T and all fixed-order derivatives are uniformly bounded on the contour (T large makes exp(-T-z) small). Near the saddle the arc expansion, with z=alpha exp(i v/sqrt(n)), yields
I_n=(c^n/n!) [g_T(alpha)+o(1)]
uniformly, using Stirling, dominated Gaussian integration, and bounded first derivatives. The remaining contour is exponentially small relative to c^n/n!, by Re(z)<=alpha(1-eta) there, |z|>=alpha. All pole contributions are subtracted from I_n.

At w=-T+i pi the residue of exp(cz)g_T(z) is (1+exp(-T))exp(cw). The nearest conjugate pair, if included, contributes
2(1+exp(-T)) exp(-cT) R(T)^(-n-1) cos(pi c-(n+1)theta(T)),
theta(T)=arg(-T+i pi).
Relative to (c^n/n!)g_T(alpha) this equals
K(alpha,T) sqrt(c) exp(c F(alpha,T)) cos(pi c-(n+1)theta(T)) (1+O(1/n)),
where K(alpha,T)=2(1+exp(-T))*sqrt(2 pi alpha)/(R(T)g_T(alpha)). Other included poles have an exponentially small ratio to this pair's amplitude, uniformly on the compact included-pole range, regardless of the cosine's sign. If no pair is included, only the saddle estimate applies. Inclusion implies R(T)<=(1+delta)alpha. In particular T is in a fixed bounded set in this case.

The same contour argument applies to exp(cz)g_T^(j)(z) for each fixed j: poles have order <=j+1 and residues are finite derivatives of exp(cz)/z^(n+1), bounded by a fixed polynomial in c,n times the preceding amplitude. Whenever alpha<=A<Lambda, choose delta sufficiently small so F is bounded strictly below zero on the included-pole region. To see this, at R<=alpha<=A one has F<0 by definition of A(T)>R; compactness gives a gap, preserved for R<=(1+delta)alpha. The limit alpha near zero includes no poles. Consequently for every fixed j>=0
sup_{T>=T0,0<=r<=Ac} |(r!/c^r)[z^r]exp(cz)g_T^(j)(z)| <= C_j,
and for j=0 the quantity is uniformly bounded below by a positive constant for large c. For r tending to infinity this follows from the uniform saddle expansion and g_T(alpha)>=1; for bounded r it follows directly by finite Taylor expansion at zero with uniform coefficients and g_T(0)=1. These estimates include all real c sufficiently large and integer r.

## 3. Proof of Theorem A

Near alpha=Lambda, the maximum of F over the compact possible-pole region is achieved near T*. Indeed at alpha=Lambda the unique zero in the region R<=Lambda is T*; all other points have a strict gap. The small enlargement R<=(1+delta)alpha preserves the gap away from a fixed neighborhood of T*. There R(T)<alpha by a fixed margin. For T* stationary, F_T=-1-alpha T/R^2 vanishes at (Lambda,T*), and F_TT=-alpha(pi^2-T^2)/R^4 is strictly negative there since |T_free|<pi. Taylor's inequality, completing the square in T-T*, yields
sup F(alpha,T) <= L(alpha-Lambda)+O((alpha-Lambda)^2).
For the strict boundary optimum T*=T0>T_free, F_T(Lambda,T*)=-b<0. Hence in its neighborhood F decreases in T; the same bound follows at the boundary, and in fact F(alpha,T)<=F(alpha,T*)-(b/2)(T-T*). The stationary boundary T0=T_free is covered by the first argument. At T=T*, F(alpha,T*)=L(alpha-Lambda)+O((alpha-Lambda)^2).

Let d0=Lambda c-log(c)/(2L). For n within O(1) of d0, the saddle-normalized nearest-pair amplitude is uniformly bounded by K exp(L s)+o(1), s=n-d0. T away from T* contributes exponentially little. In the stationary case one can choose an admissible T with |T-T*|=O(1/c) making the cosine equal to 1 (or arbitrarily near 1): theta'(T)=pi/R(T)^2>0, so varying T over an interval of length a fixed multiple of 1/c sweeps a full phase. At the stationary boundary choose only positive offsets. This tilt change costs o(1) in cF by stationarity. It gives the matching upper amplitude, proving the claimed infimum formula with M=1.

In the strict boundary case, write T=T*+u/c, u>=0. Uniformly for bounded u,s, cF=L s-(log c)/2-bu+o(1), theta(T)=theta*+pi u/(c R*^2)+O(c^-2), and K(alpha,T)=K+o(1). The contribution therefore converges uniformly to K exp(L s-bu) cos(phi-q u). The bound F(alpha,T)<=F(alpha,T*)-(b/2)(T-T*) makes all u outside a sufficiently large bounded interval uniformly negligible, and T away from T* is exponentially negligible. The infimum over admissible T>T0 equals the supremum of this continuous amplitude over u>=0 in the limit; u=0 can be approached by positive offsets. Maximizing the damped cosine by its derivative gives the explicit formula for M: positive stationary maxima occur at phi-q u=delta modulo 2pi, decrease with successive full turns, and the only other possible maximum is the initial endpoint. The uniform error holds even if phi varies with c, since the phase parameter is compact modulo 2pi.

For the O(1) threshold conclusion, choose a large fixed C. At n>=d0+C with n-d0 bounded the formula is strictly negative for all sufficiently large c because M is uniformly bounded below. Conversely, for n<=d0-C but n/c close to Lambda, F is increasing in alpha throughout the neighborhood of T* (R<alpha by a fixed margin). Thus the pair amplitude at any such smaller n is bounded above by a constant times exp(-LC), comparing at floor(d0-C). Outside the neighborhood of T* the gap is uniform. Choose C large to make this less than the positive saddle term, uniformly. Degrees with n/c bounded below Lambda by a fixed gap are already covered by the preceding uniform saddle/compactness argument (including bounded n). This proves the sharp logarithmic correction without assuming signs are monotone in n.

For p=1/2 one has T*=0, R*=pi, L=1, b=1, q=e, theta*=pi/2; K=4 sqrt(2 pi^2 e)/(pi g_0(pi e)). In particular for integer c the phase depends only on c modulo 2 and n modulo 4.

## 4. Proof of the hook theorem

For a>=1,b>=0, Jacobi-Trudi expansion gives
s_(a,1^b)=[z^b] E(z) H_a(-z), H_a(-z)=sum_{j>=0}(-z)^j h_(a+j).
Writing Y=c+B with B Bernoulli of tilted success probability p_T=1/(1+exp(T)), h_k=E[Y^k]/k!, the exact integral identity is
H_a(-z)=(1/(a-1)!) int_0^1 (1-t)^(a-1) E[Y^a exp(-Yzt)] dt.
It follows by integrating each exponential Taylor coefficient via the beta integral; the series converges on every compact z-set. Let n=a+b<=Ac, A<Lambda. If b is bounded while a tends to infinity, the leading term h_a e_b in the finite Jacobi-Trudi sum is positive, and each other term divided by it is O_b(1/a), using e_(b-j)/e_b=O_b(c^-j) uniformly and h_(a+j)/h_a<= (c+1)^j/(a+1)...(a+j). If both are bounded, the specialization tends after scaling p_1 by c to the positive exponential specialization and the fixed Schur value is positive. Thus consider b tending to infinity.

Apply the contour in section 2 with alpha there replaced by beta0=b/c. On the near-positive arc z=beta0 exp(i theta), the integral identity, rescaling t=y/n, gives uniformly
H_a(-z)= [c^a/(a-1)!] [ f_T(a/c)+o(1)]/(a+c z).
Indeed (1-y/n)^(a-1) exp(-c z y/n) tends, uniformly for bounded y, to exp(-(a+c z)y/n); the real part of (a+c z)/n is bounded below. Exponential domination follows from a-1+c Re(z)>=eta n. The upper-atom factor (1+1/c)^a exp(-z y/n) is exp(a/c)(1+o(1)). Therefore saddle integration yields
I_hook= [c^a/(a-1)!] [f_T(a/c)g_T(beta0)+o(1)]/n * c^b/b!.
The factors f_T,g_T on the positive real line are at least 1. Off-saddle, use the integral bound after multiplication by exp(cz):
|exp(cz) H_a(-z)| <= C c^a/(a-1)! * int_0^1 (1-t)^(a-1) exp(c(1-t) Re z) dt.
If a>=b, bound the integral by exp(max(c Re z,0))/a and n/a<=2. If a<b, bound it by exp(max(c Re z,0)) and n<=2b. In both cases the contour outside the saddle contributes exponentially little relative to the displayed positive term, since max(c Re z,0)<=(1-eta)b there.

At any included pole w=-T+(2j+1)i pi, its radius R_w is bounded and R_w-|T| is uniformly bounded below. Also H(-w)=0. Thus
H_a(-w)= -(-w)^(-a) sum_{k=0}^{a-1} h_k (-w)^k.
Choose a fixed small delta>0. If a<=(1-delta)c R_w, bound the last sum by C times its last term in absolute majorant (c R_w)^k/k!, since preceding ratios are <=1-delta and h_k<=exp(A)c^k/k!. This yields |H_a(-w)|<=C c^a/((a-1)! c). Otherwise a>(1-delta)c R_w; choosing delta smaller than the uniform gap (R_w-|T|)/R_w gives a-1-(c+1)max(T,0)>=eta c for large c. The integral identity then gives the same bound. The subtracted residues, divided by the positive saddle scale, are at most a fixed polynomial in c,b times exp(c F(beta0,T)), with the nearest radius R(T) giving the worst bound. They are exponentially small because beta0<=A<Lambda and inclusion implies R(T)<=(1+delta)beta0. This proves positivity uniformly for b tending to infinity. The bounded cases above prove uniform eventual positivity for all hooks by the sequential criterion.

## 5. Proof for every fixed width

Put u_r=r! e_r/c^r for nonnegative integers r. For each fixed k the exact finite-difference identity
Delta^k u_r=c^(-k) (r!/c^r) [z^r] exp(cz) g_T^(k)(z)
follows inductively from differentiating exp(cz)g_T(z). Section 2 implies |Delta^k u_r|<=C_k c^-k for r<=Ac and u_r>=eta>0, uniformly in T>=T0. Enlarge A slightly but keep it below Lambda to allow a fixed number of index shifts.

Fix d. For integer r>=0 define v_m(r)=c^m e_(r-m)/e_r, m=0,...,d-1, with e_j=0 for j<0. For r>=m this equals (r)_m u_(r-m)/u_r, where (r)_m is the falling factorial. Extend u_r to the finitely many negative r down to -d by the Newton polynomial through u_0,...,u_D for any fixed D>=2d. Its coefficients Delta^k u_0 are O(c^-k), so the extension is positive for large c and has the same difference bounds through order d on this finite negative range, including differences crossing zero: the polynomial equals all the actual values 0,...,D. Since (r)_m=0 for 0<=r<m, the formula v_m(r)=(r)_m u_(r-m)/u_r now holds for all nonnegative r. Discrete product and reciprocal rules (or induction using Delta(fg)=(Delta f)g_shift+f Delta g) give
Delta^k(u_(r-m)/u_r-1)=O(c^(-k-1)).
In detail the numerator u_(r-m)-u_r is a sum of m first differences, whose k-th difference is O(c^(-k-1)); differences of 1/u_r are O(c^-k) by induction from the product identity and the uniform positive lower bound. Consequently
Delta^k(v_m(r)-(r)_m)=O(c^(m-k-1)), 0<=k<=d-1, r<=Ac,
since Delta^j(r)_m=O(c^(m-j)) for j<=m and is zero for j>m.

For any distinct ascending integer nodes r_0<...<r_(ell-1) in [0,Ac], ell<=d, consider det(v_m(r_i)) with m=0,...,ell-1. Row divided differences transform this determinant into the Vandermonde product of the nodes times det(D_i v_m), where D_i is the divided difference on r_0,...,r_i. Each divided difference of order i on integer nodes is a convex combination of consecutive-grid divided differences of the same order within their span. To prove this, insert an integer y missing between the extremes and express the original divided difference as
(y-r_0)/(r_i-r_0) times the divided difference replacing r_i by y
+ (r_i-y)/(r_i-r_0) times the divided difference replacing r_0 by y.
This identity follows directly from the barycentric divided-difference formula (or the order i+1 recurrence); both spans strictly decrease. Iterate until consecutive. Consecutive divided differences equal Delta^i/i!. Thus D_i(v_m-(r)_m)=O(c^(m-i-1)). Scaling row i by c^i and column m by c^-m leaves the determinant unchanged and turns the falling-factorial divided-difference matrix into an upper triangular matrix with diagonal 1, all entries bounded (polynomial degree bounds), and the perturbation into O(1/c). The scaled determinant tends uniformly to 1, by the finite determinant expansion. It is positive for large c.

Now a partition with width ell<=d has dual Jacobi-Trudi matrix e_(lambda'_i-i+j), i,j=1,...,ell. Set r_i=lambda'_i-i+ell (strictly decreasing nonnegative integers), and m=ell-j. After dividing rows by e_(r_i)>0 and scaling columns by c^m, this is v_m(r_i) with both nodes and m in decreasing order. Reverse both orders, leaving the determinant sign unchanged. Since r_i<=|lambda|+d<=Ac+d, the preceding argument applies with the slightly enlarged A. Positivity follows for every such partition. Together with the column upper bound this proves Theorem B.

## 6. Scope and residual questions

The critical-window result refines the earlier linear column theorem; it does not identify a finite first degree exactly at the limiting sign boundary. The hook and fixed-width results use different structures (a tail-integral cancellation at the Bernoulli poles and a discrete divided-difference determinant argument). The full unrestricted all-partition slope remains between the previous nearest-zero lower bound and Lambda; these results constrain any possible smaller-slope witness to nonhooks of unbounded width. In particular, fixed-tilt noncolumn witnesses can precede fixed-tilt columns (small exact examples exist), so a fixed-tilt reduction to columns would be false. Further directions: growing Durfee rank and growing width, higher-order Jack cases, and sharp fixed-row thresholds via thinning and clustered nodes.

Proof is analytic, with no numerical step needed. Independent persistent review and precise novelty comparison with Euler/Apostol-Euler critical-window literature remain pending. No new original-problem count.

## 7. Exact obstruction to fixed-tilt reduction

Take c=2, x=exp(-T)=1/2 (strict positive tilt for p=1/2). With h_m=(2^m+(1/2)3^m)/((3/2)m!), the recurrence e_0=1, e_n=sum_(j=1)^n (-1)^(j-1) h_j e_(n-j) gives e_n>0 for all 0<=n<=19, in particular e_19=78973870649/3078437800303337472000. Yet the hook (3,1^16) of size 19 has s_(3,1^16)= -915499583/146592276204920832000 < 0, by the finite hook Jacobi-Trudi sum. The exact calculation can be reproduced with fractions and factorials:
 
    from fractions import Fraction as Q
    from math import factorial
    h=[Q(2**j*2+3**j,3*factorial(j)) for j in range(20)]
    e=[Q(1)]
    for n in range(1,20):
        e.append(sum((-1)**(j-1)*h[j]*e[n-j] for j in range(1,n+1)))
    assert min(e)>0
    assert e[19]==Q(78973870649,3078437800303337472000)
    assert sum((-1)**j*h[3+j]*e[16-j] for j in range(17)) == -Q(915499583,146592276204920832000)

This finite-tilt obstruction does not contradict the optimized asymptotic hook theorem.
