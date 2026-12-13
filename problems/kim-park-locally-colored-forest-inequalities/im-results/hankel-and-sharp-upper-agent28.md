# Agent 28 companion: linear-size Hankel positivity and the exact extremal limiting ratio

Author-level mathematical theorem, 2026-12-13. This builds on the verified Kim–Park inequalities, the moving-cap critical-point analysis (exact proof blob `d802ca88ed043141ee4848e2f8ffac3b275af1f7`), and the independently accepted signed-forest slit-disk argument of Agent 120 (exact blob `4858ddc7f6daf36b83151242d6afbc86bc8a0615`). Independent review of the new companion is requested. It is not an additional original-problem count.

## Statements

Let f_n^(m), t_n^(m) be the locally colored forest and tree counts, cap m in {1,2,...,infinity}. Let rho_m be their common convergence radius and y_m=F_m(rho_m). Write rho=rho_infinity, y=y_infinity. For either coefficient sequence c_n=f_n or t_n let H_(n,r)=(c_(n+i+j))_(0<=i,j<r), the consecutive Hankel matrix of dimension r.

**Theorem 1 (linear-size Hankel positivity).** There is an absolute integer L such that H_(n,r) is positive definite for both sequences, every cap including infinity, and all n>=L*r. For signed trees and forests (m=2) one may take **L=55**. This implies simultaneous positivity of all their principal minors in those windows, a substantially stronger property than ordinary eventual log-convexity. Nevertheless **no shift of either signed sequence is a Stieltjes moment sequence**. The generating functions have a genuine singularity at the negative real point -sqrt(rho_2): square-root for trees and order 3/2 for forests.

**Theorem 2 (exact extremal limiting ratio).** Set C_m=1/(rho_m*y_m). For every finite m, y_m>y and C_m<C_infinity. For m>=2, uniformly over all caps,

    t_(n+1)^(m)/f_n^(m)
       = C_m*(1-kappa_m/n+d_m/n^2+O(n^-3)),

where kappa_m>=3/16 and d_m is uniformly bounded. Consequently there is one threshold N independent of m such that for every m>=2, including infinity, t_(n+1)/f_n is strictly increasing in n and strictly below C_m for n>=N. For m=1 this ratio is exactly 1. In particular

    sup_m lim_(n->infinity) t_(n+1)^(m)/f_n^(m)
      = lim_(n->infinity) sup_m t_(n+1)^(m)/f_n^(m)
      = C_infinity,

and the supremum of the limiting ratios is attained only by the unrestricted cap (for finite caps it is a strict, unattained supremum). The certified bracket is

    2.3218642645 < C_infinity < 2.3218642647.

For the optimal **all-size** uniform upper constant this reduces the remaining obligation to finitely many size/cap pairs. The threshold N here is not effective, and a finite computation at an arbitrary cutoff does not establish the all-size sharp constant.

**Theorem 3 (critical-ratio cap gap).** With the constants D,M,lambda from the moving-cap theorem, put A=(1/rho+B'(rho))/y, so D=A+E'(rho). For every rho^2<eta<rho,

    y_m-y = lambda*y^2/(1+y)*(D-rho*A)*rho^(m+1) + O_eta(eta^(m+1)),
    C_infinity-C_m = C_infinity*lambda*(1+y/(1+y)*(D-rho*A))*rho^(m+1)
                          + O_eta(eta^(m+1)).

In particular C_m is strictly increasing in m for all sufficiently large m. No claim of adjacent-cap monotonicity for every small cap is made.

## 1. A quantitative moment-matrix lemma

Suppose a real sequence a_k has representation

    a_k = int_q^1 y^k h(y)dy + e_k,   |e_k|<=M q^k,

where 0<q<1, h>=0, and h>=h0>0 on [a,b] with q<a<b<1. Put ell=b-a and C=1+2(2+a+b)/ell. Then the r by r Hankel matrix with entries a_(n+i+j) is positive definite whenever

    (M/(h0*ell))*r^3*C^(2r-2)*(q/a)^n < 1.                    (1)

Proof: For any real vector v=(v_0,...,v_(r-1)) let p(y)=sum_i v_i*y^i. With P_k the Legendre polynomial on [-1,1], the polynomials

    L_k(y)=sqrt((2k+1)/ell)*P_k((2y-a-b)/ell)

are orthonormal on [a,b]. The usual Legendre orthogonality and norm follow from Rodrigues' formula by k integrations by parts: P_k is orthogonal to lower degrees, has leading coefficient 2^-k binomial(2k,k), and int P_k(t)t^k dt=2^(k+1)(k!)^2/(2k+1)!, giving norm 2/(2k+1). Its three-term recurrence is (k+1)P_(k+1)=(2k+1)tP_k-kP_(k-1), obtained by expanding tP_k in the orthogonal basis and comparing leading coefficients and norms. For a polynomial write ||.||_1 for the sum of absolute coefficients. The affine polynomial (2y-a-b)/ell has norm (2+a+b)/ell, and multiplication is submultiplicative. The recurrence and induction give ||P_k((2y-a-b)/ell)||_1<=C^k: the new norm is bounded by 2*(2+a+b)/ell*C^k+C^(k-1)<=C^(k+1). Expanding p in the orthonormal basis and applying Cauchy-Schwarz, with coefficient 2-norm <= coefficient 1-norm, gives

    ||v||_2^2 <= (int_a^b p(y)^2dy) * sum_(k<r) ((2k+1)/ell)*C^(2k)
               <= (int_a^b p(y)^2dy)*r^2*C^(2r-2)/ell.

Therefore the moment part of the quadratic form is at least

    a^n*h0*ell/(r^2*C^(2r-2))*||v||_2^2.

The error part in absolute value is <=M*q^n*(sum_i |v_i|)^2<=M*r*q^n*||v||_2^2. Inequality (1) gives strict positivity. This proof also applies to complex vectors with conjugation, or by reducing to real and imaginary parts. For fixed q,a,b,h0,M there exists an integer L giving (1) for every n>=L*r: increase L until the r=1 bound is <1 and 8*C^2*(q/a)^L<1, and use ((r+1)/r)^3<=8 to propagate.

## 2. Uniform application to every cap, and an effective signed bound

The moving-cap analysis proves a common slit neighborhood of the positive critical point and an off-critical continuation collar after normalizing x=rho_m X, uniform over large m; finitely many smaller caps have individual collars and can be included by decreasing the common size. More explicitly, its local Puiseux inverse is analytic in sqrt(1-X) on a uniform disk, and its off-critical implicit branch is analytic on a uniform neighborhood of the rest of the closed unit disk. By choosing a sufficiently small epsilon>0, the union contains the entire disk |X|<1+epsilon cut along [1,1+epsilon). The local Puiseux chart covers the excluded outward wedge; branches agree by the same uniqueness argument as in that proof. Uniform boundedness holds on the outer circle and on both banks of the cut. The first square-root coefficient is negative, real, and bounded away from zero uniformly in m, for both F_m and T_m. All other Puiseux coefficients are uniformly bounded on a smaller chart, and integer powers have real boundary values. Thus, for 1<s<1+epsilon,

    Im G_m(rho_m*s+i0) >= c*sqrt(s-1)

uniformly, after decreasing epsilon. (The upper x-bank corresponds to sqrt(1-X)=-i sqrt(s-1).) Let q=1/(1+epsilon), and deform the coefficient contour onto the cut and outer circle. Boundedness makes both endpoint indentations vanish. For g_n=[x^n]G_m,

    rho_m^n*g_n = int_q^1 y^n*h_m(y)dy + e_(m,n),
    h_m(y)=Im G_m(rho_m/y+i0)/(pi*y)>=c' sqrt(1-y),
    |e_(m,n)|<=M q^n,

with uniform c',M. This representation uses only positive real points of the short cut. Fix a,b between q and 1 and apply (1) with a uniform lower bound h0. The normalized Hankel matrix is rho_m^n*D H_(n,r) D with D=diag(1,rho_m,...,rho_m^(r-1)), a positive diagonal congruence, so the raw matrix is positive definite too. This proves the non-effective all-cap statement.

For m=2 the independently checked slit-disk argument yields q=3rho_2<0.81, M=3 and h(y)>=sqrt(1-y)/20. We improve the scalar radius bound to rho_2<257/1000 as follows. In that proof g(x)=xF(x^2)+2 sum_(j>=2)T(x^j)/j and rho is the positive solution x exp(1+g(x))=1. At r=257/1000, the lower polynomial

    g0 = r*sum_(i=0)^6 f_i*r^(2i) + 2*sum_(i=1)^6 sum_(j=2)^6 t_i*r^(ij)/j

satisfies r*sum_(k=0)^5 (1+g0)^k/k!>1 by exact rational arithmetic (see the independent signed certificate). All omitted terms are nonnegative. Hence q<771/1000. Choose a=19/20, b=99/100, ell=1/25, C=198, and h0=1/200. Condition (1) becomes

    15000*r^3*198^(2r-2)*(771/950)^n < 1.

For n>=55r use the two exact scalar comparisons

    15000*(771/950)^55 < 1/6,
    198^2*(771/950)^55 < 5/12.

The bound is then <r^3*(5/12)^(r-1)/6, which is <1 at r=1,2,3. Thereafter its successive ratio is <=(4/3)^3*(5/12)=80/81<1. This proves the explicit 55r statement. The finite exact Hankel sign scanner computes all exceptional shifts for each requested dimension R using the Desnanot-Jacobi determinant identity, with exact Bareiss fallback if the divisor vanishes. The analytic 55r theorem makes that enumeration exhaustive, not just empirical. For example forest dimension 3 has negative determinants exactly at n=2,5 and a zero at n=0, whereas tree dimension 3 has negatives exactly at even n=0,2,...,14. These are author-level computational consequences, not independently reviewed.

## 3. No Stieltjes-moment tail in the signed case

A positive definite family of growing finite Hankel windows is not the same as a Stieltjes moment sequence. We locate a genuine negative-axis singularity.

Use the signed proof's notation F,T,E,g,v,w, with w=xF(x)^2 and w*exp(-w)=v=x exp(g). Let r=sqrt(rho_2), s=-r. On the negative interval (s,0), all x^j for j>=2 are in the convergence disk, so g is analytic and real. The inverse branch w at v<0 is real negative and analytic, with derivative w/((1-w)v), hence this formula continues the original F,T along the interval. At x=s, all substitutions x^j for j>=3 remain strictly inside the disk; only x^2=rho_2 is critical.

Put z=x^2 and epsilon=1-z/rho_2, and approach s from the right. At z=rho_2 the branch w(z) has the expansion

    w(z)=1-alpha*sqrt(epsilon)+(alpha^2/3)*epsilon+O(epsilon^(3/2)), alpha>0.

Indeed log w-w=log v and v has positive derivative at its critical point; expanding the logarithm gives the displayed second coefficient. Let u=sqrt(w(z)) with the positive branch, so

    u=1-(alpha/2)*sqrt(epsilon)+(alpha^2/24)*epsilon+O(epsilon^(3/2)).

Because x=-sqrt(z), xF(z)=-u. Also T(z)=log F(z)-E(z)=log u-(1/2)log z-E(z). In the outer g(x) the j=2 term of 2E(x) is T(z). Thus g(x) equals -u+log u plus a function analytic at s. The leading square-root singularity **cancels**, but the next odd term does not: since log w-w=log v,

    -u+log u = (u-1)^2/2 - 1/2 + (log v(z))/2.

The coefficient of epsilon^(3/2) is -alpha^3/48, nonzero. The remaining analytic terms, including log v(z), cannot cancel it. The outer w(x) is an analytic function of x and g(x) near (s,g(s)), since its value is negative and 1-w(s)>0. In F(x)=exp((g(x)+w(x))/2), the derivative with respect to g at fixed x is F/(2(1-w)), nonzero. Therefore F has a genuine epsilon^(3/2) term at x=s. The tree function T(x)=xF(x^2)/2+w(x)/2=-u/2+w(x)/2 has a nonzero square-root coefficient alpha/4. Both are nonanalytic at s; epsilon has a simple zero there, so these are genuine negative-real branch singularities.

If any shift c_(n+k) of either sequence were Stieltjes moments of a nonnegative measure on [0,infinity), the bound c_j<=4^(j-1) for j>=1 would force support in [0,4]: positive mass on [4+delta,infinity) contradicts the bound as n grows. The OGF of the shifted moments would then be int(1-xu)^(-1)dmu(u), holomorphic on C minus [1/4,infinity), in particular along the entire negative axis. But shifting a sequence replaces its OGF G(x) by x^(-k)(G(x)-a polynomial), preserving every nonzero negative singularity. Analytic uniqueness along (s,0) contradicts the just-proved branch point. This proves the asserted non-Stieltjes property of every tail.

## 4. Every finite cap has a strictly smaller critical ratio

Use H_m(x,z)=sum_(j=0)^m [u^j] exp(u z+sum_(j>=2)u^j(F_m(x^j)-1)/j), z=F_m-1, and E_m=sum_(j>=2)T_m(x^j)/j. For clarity write h_m(x,Y)=H_m(x,Y-1), and use h_(m,k) for the same function with only the root cap changed to k while all descendant series remain F_m. Differentiation gives (h_m)_Y=h_(m,m-1), and the corresponding second and third derivatives are h_(m,m-2), h_(m,m-3) when defined, with zero beyond degree m. At infinity h=exp(Y-1+B(x)) and all Y derivatives are h. The critical equations give

    log y_m=rho_m*h_m(rho_m,y_m)+E_m(rho_m),
    1=rho_m*y_m*(h_m)_Y(rho_m,y_m).

Consequently the leading singular-amplitude ratio of [x^n]h_m(x,F_m(x))=t_(n+1) to f_n is C_m=(h_m)_Y=1/(rho_m*y_m).

First record useful elementary bounds. The compression and upper injections of the verified Kim–Park proof apply also to unlimited colors and imply t_n,f_n<=6^(n-1) for n>=1. For the unrestricted positive critical solution rho<1/4 without relying on a numerical approximation: if rho>=1/4 then E(rho)>=rho^2/2+rho^3/3>=7/192. The identity log y-1/y=E gives y>9/5, because log(9/5)<59/100 and 59/100-5/9<7/192. The log bound follows from the first five terms of exp(59/100)>9/5. But then rho*y*exp(y-1+B)>=(9/20)*exp(4/5)>1 (the first five exponential terms already exceed 20/9), contradiction.

For real 0<q<=1/16, the pointed high-vertex deletion injection from the moving-cap proof bounds the difference of unrestricted and capped tree series. The pointed residual tree has total generating mass <=sum_(n>=1)n*6^(n-1)*q^n=q/(1-6q)^2<=4/25. The removed multiset of at least m+1 nonempty forest groups has mass <=q^(m+1)/(1-q)*M(q), with

    M(q)=prod_(s>=2)(1-q^(s-1))^(-f_s),
    log M(q)<= (1/(1-q))*sum_(s>=2) 6^(s-1) q^(s-1)
             <= (16/15)*(3/5)=16/25<log 2.

Here log 2>2/3 from its atanh series. The same canonical pointed injection applies to every uncapped tree that violates the cap somewhere. Multiplying the two masses yields

    0<=T_infinity(q)-T_m(q) <= (128/375)*q^(m+1) < (1/2)*q^(m+1).

Apply at q=rho^j, j>=2, all <=1/16. Then

    E_infinity(rho)-E_m(rho)
       <= (1/4)*rho^(2(m+1))/(1-rho^(m+1))
       < rho^(m+1).

At the critical point of a finite cap m, the extra exact-m root cardinality term is >=rho_m^m (all m groups consist of one leaf). Thus

    h_m/h_(m,m-1)-1 >= rho_m^m/h_(m,m-1)=rho_m^(m+1)*y_m.

From the critical equations,

    log y_m-1/y_m
      = E_m(rho_m)+(h_m/h_(m,m-1)-1)/y_m
      >= E_m(rho_m)+rho_m^(m+1)
      > E_infinity(rho).

The last step uses rho_m>=rho and nonnegative coefficients of E_m and the preceding strict bound. Since Y->log Y-1/Y is strictly increasing, y_m>y. With rho_m>rho this implies C_m<C_infinity for every finite cap, as claimed. This comparison controls **descendant** cap effects, rather than treating the root truncation in isolation.

## 5. Uniform eventual ratio monotonicity and approach from below

All derivatives below are evaluated at (rho_m,y_m). Write rho0=rho_m, Y=y_m, h=h_m, and

    R=h_YY/h_Y,  S=h_YYY/h_Y,  b1=h_xY/h_Y.

For m>=2, R>0, S>=0 and 0<R<=1. Moreover Y*R>=1: the cardinality H_(m-1) of forests including empty slots has an injection into an ordered pair of one forest and a multiset of m-2 forests, by choosing any fixed maximal member, so h_(m,m-1)<=Y*h_(m,m-2). This holds at the actual critical series values. The infinity case has R=S=1. By differentiating the subordinate terms in the cardinality generating function,

    b1 <= sum_(j>=2) rho0^(j-1)*F_m'(rho0^j).

Indeed the factors h_(m,m-1-j) on the finite-cap right-hand side are at most h_(m,m-1), and at infinity this is equality. For m>=2, rho0<=rho_2<27/100, the latter already following from x exp(1+g(x))=1 and g(x)>=x+x^2 (or the stronger signed certificate above). Thus z0=6*rho0^2<1/2 and rho0<1/3. Using f_n<=6^(n-1),

    rho0*b1 <= sum_(n>=1) n*f_n*rho0^(2n)/(1-rho0^n)
            <= (1/6)/(1-rho0)*z0/(1-z0)^2 < 1/2.

Also Y<3: the critical identity gives rho0*Y^2<=1 since h_Y>=Y, and rho0>=1/6 by the growth bound. The unrestricted h_Y=exp(Y-1+B)>=Y has the same property.

Let F_m(x)=Y+a*sqrt(u)+b*u+c*u^(3/2)+..., u=1-x/rho0, with a<0. Put Phi=log Y-x h_m(x,Y)-E_m(x) as an implicit function of x,Y. At critical,

    Phi_YY=-(1+Y*R)/Y^2,
    Phi_YYY=(2-Y^2*S)/Y^3,
    Phi_xY=-(1+rho0*b1)/(rho0*Y).

Matching the u^(3/2) coefficient in Phi(x,F_m(x))=0 gives

    b=(rho0*Phi_xY-Phi_YYY*a^2/6)/Phi_YY
     = [Y*(1+rho0*b1)+(2/Y-Y*S)*a^2/6]/(1+Y*R).

Now h_m(x,F_m(x)) has square-root coefficient h_Y*a and order-u^(3/2) coefficient h_Y*c+h_YY*a*b+h_YYY*a^3/6-rho0*h_xY*a. The transfer coefficient ratio between u^(3/2) and u^(1/2) is -3/(2n)+O(n^-2) because Gamma(-1/2)/Gamma(-3/2)=-3/2. Dividing the two Puiseux coefficient asymptotics therefore gives

    kappa_m=(3/2)*(R*b+S*a^2/6-rho0*b1)
      =(3/2)*[Y*R-rho0*b1+(2*R/Y+S)*a^2/6]/(1+Y*R)
      >= (3/2)*(1/2)/4=3/16.

This is a uniform, positive lower bound; no assumption on log-convexity was used. The common Delta-domain and uniform all-order transfer in the moving-cap proof give the expansion through n^-2 with bounded d_m and uniform O(n^-3); the leading amplitudes are uniformly bounded away from zero. For h_m(x,F_m(x)) use the same local analytic composition, or divide T_m by x (the zero at x=0 is removable). This proves the stated asymptotic ratio. Its successive difference is C_m*(kappa_m/(n(n+1))+O(n^-3)), uniformly positive eventually; the ratio is below C_m eventually by the same bound. The m=1 case has T=xF identically. Taking suprema and using uniform convergence proves both extremal limiting identities. The numerical bracket follows by interval division from the axiom-free prior critical brackets rho in (0.23868564645,0.23868564646), y in (1.80441683103,1.80441683104). It is not a premise of the comparison proof.

## 6. Sharp cap-gap expansion

In the moving-cap proof the pure-cap perturbation near (rho,y) is

    Phi_m-Phi = M_0(x,Y-1)*x^(m+2)/(1-x) + O_eta0(eta0^(m+1)),

where M_0(x,z) is the leaf-pole residue and rho^2<eta0<eta. Its Y derivative is M_0*x^(m+1)/(1-x) because (M_0)_z=M_0/x. The analytic remainder has the same bound for derivatives on a smaller neighborhood by Cauchy's estimate. Write Delta x=rho_m-rho, Delta Y=y_m-y. The previous critical perturbation gives Delta x=rho*lambda*rho^(m+1)+O_eta(eta^(m+1)); both shifts are O(R0^(m+1)) for some R0>rho with R0^2<eta. Expanding the second critical equation Phi_(m,Y)=0, retaining only terms linear in the shifts, yields

    0= -A*Delta x - (1+y)/y^2*Delta Y
              + (M/(1-rho))*rho^(m+1) + O_eta(eta^(m+1)).

The quadratic Taylor terms and changes in the perturbation at the shifted point are O(R0^(2(m+1))), as established in the moving-cap proof. Since M/(1-rho)=D*lambda, solving gives the stated Delta Y. Expanding C_m=1/(rho_m*y_m) now gives the cap-gap formula. Its leading coefficient is strictly positive because D-rho*A=(1-rho)*A+E'(rho)>0. The difference of the gaps at m and m+1 is the positive leading coefficient times (1-rho)*rho^(m+1) plus O_eta(eta^(m+1)), so eventual adjacent-cap strict increase follows.

## Scope and next obligation

Theorem 2 establishes the exact optimal **limiting** constant and a uniform eventual upper bound by it, not a fully effective all-size upper bound. An effective uniform contour/transfer estimate and finite closure (or a new direct injection) remain necessary to prove that no small-size pair exceeds C_infinity. Theorems 1 and 3 supply additional reusable analytic structure. All complex analytic and combinatorial arguments here are prose proofs. The signed finite recurrence certificate and rational checks are kernel-verified separately; the new general Hankel and ratio theorems are not claimed as fully Lean formalized. Independent mathematical review and scoped novelty assessment requested; no extra original count.
