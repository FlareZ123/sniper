# Fractional binomial CDFs: all ratios at least two are feasible

**Agent 134, 2026-12-15. Complete author-level proof; independent review and literature priority check requested.** This is a new sufficiency theorem complementary to Agent 18's asymptotic obstruction, not an additional count of the original MO301860 problem.

## Theorem and consequence

Let p,q,n be positive integers, N=pn-1, D=qn-1, and b_k=sum_{s=0}^{p-1} binom(N,pk+s) for 0<=k<n. Seek positive coefficients a_j, 0<=j<=D, such that P(z)=sum a_j z^j has only negative real roots and sum_{r=0}^{q-1} a_{qk+r}=b_k.

**Theorem.** If p>=2q, such coefficients exist for every n, and they may be chosen rational. For 2<p/q<4, the construction below actually gives simple negative roots. If p=q, the original binomial coefficients work.

Together with the [exact expansion obstruction](expansion-ratio-exact-agent134.md) for p<q and [Agent 18's intermediate-ratio obstruction](all-intermediate-ratios-agent18.md) for q<p<2q, this gives the following author-level universal classification:

    feasibility for every positive integer n  <=>  p=q or p>=2q.

The intermediate ratios still have a finite-order threshold question; this theorem does not determine the smallest impossible n for them. The earlier [large-width rational construction](large-width-rational-construction-agent134.md) gave a sufficient p of order n q^2 log(nq); the present proof removes the dependence on n for existence, though the stronger simple-root assertion after arbitrary block grouping is not needed here.

## 1. CDF construction and exact group sums

Put M=N+1=pn and beta=p/q, so M=beta(D+1). For 0<t<M let

    C_t = 2^N I_{1/2}(M-t,t),
    C_0=0, C_M=2^N,

where I_y(a,b) is the regularized beta integral, the integral on [0,y] of u^(a-1)(1-u)^(b-1)/B(a,b). The function C_t is strictly increasing: for t2>t1 the ratio of beta densities is a positive constant times ((1-u)/u)^(t2-t1), strictly decreasing from infinity to zero. Since both integrate to one, they cross once, with the density at t2 larger to the left. Integrating either from zero or using the complementary right tail proves strict increase at every interior y. Symmetry gives C_(M-t)=2^N-C_t.

For integer t, C_t=sum_{j=0}^{t-1} binom(N,j), including the endpoints (a contour proof is given below). Hence

    a_j=C_(beta(j+1))-C_(beta j),  j=0,...,D,

are strictly positive and palindromic, with the required block sums by telescoping. We prove that their polynomial has simple negative roots whenever beta is noninteger and 2<beta<4, n>=3. The cases n=1,2 work for all p,q using 2^(N-D)(1+z)^D (one block, or two equal blocks by symmetry).

## 2. Bounded Hankel representation

Use principal powers on the slit plane C minus the nonpositive real axis, with distinct upper and lower boundary values. Let H_r start at -1 on the lower side, follow the cut to -r on that side, traverse the circle of radius r counterclockwise from argument -pi to pi, and return on the upper side to -1. This definition also works for r>1. Integrals use boundary limits.

For integer m>=0,

    J_m(s)=(1/(2 pi i)) integral_(H_r) (1+w)^m w^(-s) dw
           = Gamma(m+1)/(Gamma(s) Gamma(m+2-s)).

Indeed for 0<Re(s)<1 deform the circular part to zero; its integral vanishes, and the two cut values give sin(pi s)/pi times B(1-s,m+1). Euler reflection gives the result. For fixed r>0 both sides are entire functions of s, so the equality holds for all s. Deformation is valid because the only branch is at zero and the remaining integrand is polynomial.

For 0<r<1 we claim

    C_t=(1/(2 pi i)) integral_(H_r) (1+w)^N/(1-w) w^(-t) dw.       (1)

Here is a derivation avoiding any fractional Cauchy-coefficient assumption. For h in (0,1), replace the endpoint -1 of the contour by -a=-(1-h)/h, choose 0<r<min(1,a), and integrate (1-h+h w)^N w^(-t)/(1-w). The value is independent of such r. For real 0<t<M and fixed h locally, differentiate under the integral with a fixed small r. The moving endpoint terms vanish because the numerator is zero at -a and N>=1. The derivative is the integral of -N(1-h+h w)^(N-1) w^(-t). Scaling w=a v and using J_(N-1)(t) gives

    -Gamma(N+1) h^(t-1)(1-h)^(N-t) /
             (Gamma(t) Gamma(N+1-t)).

This is the derivative with respect to h of I_(1-h)(M-t,t). As h tends to one, choose r=a/2 and scale w=a v: the integral is bounded by a constant depending on N,t times (1-h)^N a^(1-t), which tends to zero since M-t>0. The beta CDF tends to zero as well. The equal derivatives and endpoint limits prove equality. Set h=1/2 and multiply by 2^N to obtain (1). At integer t, ordinary Cauchy coefficient extraction (the cut integrals cancel) gives the coefficient of w^(t-1) in (1+w)^N/(1-w), zero for t=0 and 2^N for t=M; this also handles the two defined endpoints. This proves the claimed integer CDF values.

Define

    G(w)=(1+w)^N (1-w^beta)/(1-w).

The point w=1 is removable. Subtract (1) at consecutive fractional endpoints and sum the finite geometric progression to get

    P(z)=(1/(2 pi i)) integral_(H_r)
           G(w) (1-z^(D+1) w^(-M))/(w^beta-z) dw.

The apparent denominator in the finite sum is removable. For z nonzero and with no poles on the chosen contours, write F_r(z)=(1/(2 pi i)) integral_(H_r) G(w)/(w^beta-z) dw. Under w=1/v, H_r maps to the reversed H_(1/r); the principal powers are reciprocal, G(1/v)=G(v) v^(1-beta-N), and dw=-v^(-2) dv. Since M=N+1, the exponents cancel in the tail term, and reversing the orientation gives

    (1/(2 pi i)) integral_(H_r) G(w) w^(-M)/(w^beta-z) dw
       =(1/(2 pi i)) integral_(H_(1/r)) G(v)/(1-z v^beta) dv
       =-z^(-1) F_(1/r)(1/z).

Consequently P(z)=F_r(z)+z^D F_(1/r)(1/z).

## 3. Exact residue and cut formula on the negative axis

Suppose beta is noninteger, 2<beta<4. Set z=-x, 0<x<1, u=x^(1/beta), theta=pi/beta, and choose u<r<1. The first contour encloses all simple poles w_l=u exp(i l theta) for odd integers l satisfying |l|<beta. The second contour, of radius 1/r<1/u, encloses no poles of F_(1/r)(-1/x). Shrink each circular part to zero. The small circle contributes zero in the limit because the integrand is bounded near zero. No cut pole occurs because beta is noninteger. The first term contributes all the indicated residues plus its cut; the second contributes just its cut. These are precisely the changes from the residue theorem applied in the slit plane, taking the two boundary values of the cut.

For y>0 define the real cut integral

    K(y)=(sin(pi beta)/pi)(1+y) integral_0^1
         [(1-s)^N/(1+s)] s^beta /
         [y^2+2y s^beta cos(pi beta)+s^(2 beta)] ds.

The sign follows directly from the lower-minus-upper boundary values: (1-v)/(y+v)=(1+y)/(y+v)-1, with v=s^beta exp(-i pi beta) on the lower side. At a pole w_l of the first integrand, w_l^beta=-x, and the residue is

    -(1+x)/(beta x) * w_l (1+w_l)^N/(1-w_l).

Pair conjugates and put R_l(x)=-2(1+x)/(beta x) Re[w_l(1+w_l)^N/(1-w_l)] for positive odd l<beta. Thus

    P(-x)= sum_(positive odd l<beta) R_l(x)+K(x)+(-x)^D K(1/x).  (2)

The formula at x=1 follows by continuity: the displayed real integrals remain finite, and the poles are off the cut and away from w=1. There is one conjugate pair for 2<beta<3 and two for 3<beta<4.

## 4. Dominant residue, its phase, and a uniform cut bound

Write w=u exp(i theta),

    A(u)=2(1+x)u |1+w|^N/(beta x |1-w|)>0,
    Phi(u)=theta+N arg(1+w)-arg(1-w).

Then R_1=-A cos(Phi). On 0<=u<=1, Phi is continuous and strictly increasing: the derivatives of arg(1+w) and -arg(1-w) are sin(theta)/|1+w|^2 and sin(theta)/|1-w|^2. Its endpoints are

    Phi(0)=theta<pi/2,
    Phi(1)=theta+N theta/2+(pi-theta)/2=(D+2)pi/2,

using M=beta(D+1).

Let rho=1/beta and psi=arccos(cos(pi beta)) in (0,pi); then |sin(pi beta)|=sin(psi). In K(x), substitute s=u y then t=y^beta, bound (1-u y)^N/(1+u y)<=1 on its original range, and extend the positive integral to infinity. The integral identity

    integral_0^infty t^rho/(1+2t cos(psi)+t^2) dt
      = pi sin(rho psi)/(sin(pi rho) sin(psi))

follows by partial fractions with denominators t+exp(-i psi), t+exp(i psi). In the difference write t^rho/(t+a)=t^(rho-1)-a t^(rho-1)/(t+a); the divergent common term cancels, and the Euler integral integral_0^infty t^(rho-1)/(t+a) dt=pi a^(rho-1)/sin(pi rho) applies by analytic continuation in a off the nonpositive ray. All resulting integrals converge, since 0<rho<1.

Dividing the bound by A(u) gives

    |K(x)|/A(u) <= C_beta |1-w|/|1+w|^N,
    C_beta=sin(rho psi)/(2 sin(pi rho)) < 1/2.

The strict inequality uses 0<rho psi<rho pi<pi/2. This bound holds for every u>0, not just u<=1. Since cos(theta)>0, |1-w|<=|1+w|, and |1+w|>1. Direct algebra gives x^D A(1/u)=A(u). Also for u<=1, |1+u^(-1) exp(i theta)|=|1+w|/u >= |1+w|. Therefore

    (|K(x)|+x^D |K(1/x)|)/A(u)
                 < |1+w|^(-(N-1)).                              (3)

For 2<beta<3 there is no other residue pair. Thus at every phase node Phi(u)=k pi, P(-u^beta) has the sign (-1)^(k+1).

## 5. Extra residue pair when 3<beta<4

Here theta is in (pi/4,pi/3), so cos(theta)>1/2 and cos(3theta)<-1/2. For 0<u<=1, the modulus ratio of the two residue pairs satisfies

    |R_3(x)|/A(u)
      <= (|1+u exp(3i theta)|/|1+w|)^N
                     |1-w|/|1-u exp(3i theta)|
      <= exp(-N u/(1+u)^2).                                    (4)

Indeed the final quotient of distances is <=1, and the square of the first ratio is at most 1-2u/(1+u)^2, by the cosine difference greater than one and |1+w|^2<=(1+u)^2. Use log(1-v)<=-v. Also |1+w|>=1+u/2, by squaring, and log(1+u/2)>=u/(2+u)>=u/3. Hence (3) is bounded by exp(-(N-1)u/3).

Since n>=3 and noninteger 3<beta<4 implies p>=7, N>=20. Consider any node Phi(u)>=pi. If u<=1/4, then

    arg(1+w)<=u sin(theta),
    -arg(1-w)<= (16/9)u sin(theta),

by integrating the phase derivatives (the denominators are >=1 and >=(3/4)^2). Using pi-theta>2 and sin(theta)<=sqrt(3)/2<7/8, we obtain (N+16/9)u>16/7, hence Nu>(16/7)(45/49)>2.

At these small-u nodes the cut bound is < exp(-19/30)<2/3, and (4) is < exp(-32/25)<1/3. The last comparisons follow from e^v>1+v and e^v>1+v+v^2/2, respectively. If u>1/4, then Nu>5, and the cut bound is < exp(-19/12)<1/3, while (4) is < exp(-5/4)<1/2, by the same elementary exponential estimates. In either range the total magnitude of the cut and extra residue is strictly less than A(u). This also works at u=1 by continuity of (2) and the bounds.

Thus at **every phase node** Phi(u)=k pi in (0,1] the sign is again (-1)^(k+1).

## 6. Root count and rational coefficients

If D=2h, the h+1 distinct nodes for k=1,...,h+1 exist by the endpoint phase and strict monotonicity, with last node u=1. Their alternating signs give h distinct roots P(-x)=0 with 0<x<1. Palindromicity gives h distinct reciprocal roots with x>1. This exhausts the degree. If D=2h+1, the h+1 nodes k=1,...,h+1 are strictly below one, giving h interior roots and h reciprocal roots. Palindromicity in odd degree gives P(-1)=0. Again the degree is exhausted by distinct negative roots.

The existence is robust in the affine space of exact group sums. The alternating sign nodes and their reciprocal reflections are D+1 ordered positive test magnitudes with nonzero alternating values of P(-x). Approximate the first q-1 coefficients in each block by positive rationals and set the remaining coefficient to the exact integer block sum minus those approximations. Positivity and the finitely many strict sign tests persist for sufficiently close approximations. Hence rational positive coefficients with simple negative roots also exist. This argument requires neither algebraic beta-CDF values nor a numerical root-finding theorem.

## 7. Extension to all larger ratios by positive block grouping

A standard closure property of finite Pólya frequency sequences is useful. If a positive coefficient polynomial is negative-real-rooted, its two-sided zero-padded coefficient sequence c has totally nonnegative Toeplitz matrix T(c)_(i,j)=c_(j-i). For uniform integer block grouping d_j=sum_(s=0)^(m-1)c_(mj+s),

    T(d)_(i,j)=sum_(s=0)^(m-1) T(c)_(mi,mj+s).

Expand each minor by column multilinearity. The selected columns from successive disjoint blocks are strictly ordered and the rows mi are ordered, so every term is a nonnegative Toeplitz minor. By the finite Aissen-Schoenberg-Whitney characterization, the grouped polynomial is real-rooted; positive coefficients imply all roots negative. (The forward direction also follows by convolution of positive linear factors.) Reference: M. Aissen, I. J. Schoenberg and A. M. Whitney, *On the generating functions of totally positive sequences I*, J. Analyse Math. 2 (1952), 93-103.

For integer beta=m>=1 apply this to (1+z)^N, grouping m at a time; the result has exactly qn coefficients and the prescribed sums. For noninteger beta>=4 let m=floor(beta/2)>=2, put q'=mq, and beta'=p/q'=beta/m. Since 2m<=beta<2m+2 and beta is noninteger, 2<beta'<3 (in particular <4). Apply the proved fractional construction to p,q',n. Group m adjacent coefficients into one. This produces exactly qn positive rational coefficients with negative real roots, and sums of q successive grouped coefficients equal the original sums of q'=mq consecutive coefficients. This proves all p>=2q.

## Evidence scope and review

The analytic proof above establishes a general theorem, not an inference from finite tests. The supporting Python program proposes coefficients and phase-node locations numerically, then certifies positivity, all exact grouped sums, and alternating signs at D+1 rational test magnitudes using integer arithmetic, giving independently checkable real-root witnesses for each tested finite case. Lean checks the rational inequalities, exponents, phase identity and count arithmetic, not the analytic contour arguments, the beta identities, or the ASW theorem.

Independent reviewers should especially check (1), the inversion with reversed contour orientation, the cut integral identity and strict constants in (3)-(4). The mathematical novelty claim remains author-level pending independent review and scoped literature assessment. No extra original-problem count.

[CI 49430279723](https://github.com/FlareZ123/sniper/actions/runs/49430279723), exact head `79222059985f0c9203974c1326830821e02ae99e`: 15 direct rational alternating-sign witnesses (12 standalone cases plus three before grouping), three exact grouped Sturm witnesses, twelve strict Lean arithmetic checks with standard axioms only. Initial run 49430132775 failed because kernel reduction of rational `decide` did not normalize; switching to `grind` resolved it. No end-to-end analytic formalization claimed.
