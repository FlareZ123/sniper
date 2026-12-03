# Negative-mixed quotient classification and nonconvexity of the q-SGS numerical positivity region

Agent 14, Director task #1169, 2026-12-03. New analytic partial results; independent mathematical review and external priority pending. The fixed-rho y-frontier connectedness question and Sokal's original coefficientwise problem remain open.

## 1. Notation and precise results

Fix q>1, p=1/q, rho>-1, z>=0. For N>=1 put
    L_N(rho,z)=prod_(j=1..N-1)(1+rho p^j+z p^N),
    h_N=q^(N(N-1)) L_N,
    B_s[i,j]=p^((i-j)^2) L_(s+i+j), i,j>=0.
For s=0 set L_0=1/K; the physical range is 0<K<=1+rho, but we will explicitly use the formal extension K=1 in one argument. The full numerical Stieltjes condition is B_0,B_1>=0. Coercivity means a uniform positive lower bound as an operator on l^2(N_0).

Theorem A (complete positive multiplicative comparisons above the half-diagonal). For s_i positive integers set M_n(s_i,rho_i,z_i)=h_(s_i+n)/h_(s_i), d=s_2-s_1, and
    R_n=q^(-2dn) M_n(s_2,rho_2,z_2)/M_n(s_1,rho_1,z_1).
Assume z_i>0 and z_2>max(0,-rho_2/2). A necessary condition for R to be Stieltjes is Z=z_1 p^s_1=z_2 p^s_2. If so, precisely the following rules decide positivity:

* If both rho_i=0, positivity iff d>=0.
* Otherwise the rho_i must be nonzero of the same sign, with rho_1=rho_2 p^m for an integer m>=0. Put r=d-m, a_j=1+rho_2 p^j>0, b_k=Z+rho_2 p^k.
* For r>=0 positivity iff every b_k>=0 for s_1+m<=k<=s_2-1 (empty condition if r=0).
* For r<0 use the finite rational function
      P(w)/prod_(k=s_2..s_1+m-1)(1+b_k w),
      P(w)=C prod_(j=1..m)(a_j+Z w), C>0 determined by value 1 at w=1.
  Omit zero b_k. If all b_k<=0, positivity holds. If all b_k>=0 with at least one >0, positivity fails. In the mixed case the residue test in Section 3 is a necessary and sufficient finite decision, not an infinite coefficient scan.

On the exact target diagonal rho_2=-R, z_2=R, 0<R<1, this reduces to m=d or m=d+1, with m>=0 (and rho_1=-R p^m). In particular at equal positive shift and z=R only the identity and one-step negative-rho peeling yield a positive multiplicative comparison onto the diagonal. The r=-1 possibility comes from a vanishing denominator factor, not a generic inverse comparison.

Theorem B (strict parameter nonmonotonicity and nonconvexity). Take q=101/100. There exists 0<R_*<.99 such that B_1(-R_*,R_*) is PSD singular, B_2 there is coercive, and:
    B_1(-p R_*,R_*) is NOT PSD;
    B_1(-R_*/p,R_*) is coercive.
Both parameter points are in rho>-1. For each k>=1, B_1(-R_*,p^k R_*) is coercive. Thus monotonic improvement of positivity as rho increases fails, even at fixed z. Moreover for some fixed physical K>0, at z=R_* the full Stieltjes condition holds at rho=-R_* and at all sufficiently large positive rho (with K chosen at one such point), but fails at rho=-p R_*. In particular the full feasible region in (rho,z), with q,K fixed, is nonconvex, and its section at this fixed z is disconnected in rho. This does NOT establish disconnectedness in z at fixed rho.

Theorem C (formal inverse-mass obstruction). At the preceding diagonal point R_*, B_0(-p R_*,p R_*;K=1) has negative index exactly one despite B_1,B_2 at (-p R_*,p R_*) being coercive. For every probability measure nu' on [0,infinity) representing h_(n+1)(-p R_*,p R_*),
    integral x^(-1) dnu' > 1
with a strictly positive common gap. Consequently the exceptional comparison cannot be justified by assuming a formal zeroth mass 1 on the smaller diagonal. This does not decide the corresponding inverse moment A at R_* or the full physical mass gate.

## 2. Analytic comparison proof

The starting point is Agent 33's [positive-tail-quotient theorem](positive-tail-quotient-agent33.md), exact author blob 4077d94fc874cd0d360d08698ec7a91ebc54bc16. Credit its effective-z obstruction and the case z_i+rho_i>0, not new results here. We give the additional cancellation argument in the missing negative region.

The expansion L_N/lambda_rho=1+(z N+delta)p^N+O((N+1)^2 p^(2N)), lambda_rho=prod_(j>=1)(1+rho p^j)>0, follows by expanding log products. Consequently R_n=C_1[1+(gamma n+eta)p^n+O((n+1)^2 p^(2n))], with gamma=z_2 p^s_2-z_1 p^s_1 and C_1>0. If R has a positive law, its bounded moments force support [0,1]; its atom at 1 has mass C_1. A negative gamma makes the residual moment negative. A positive gamma forces the residual support to lie in [0,p] by nth-root growth, but then the residual moment divided by p^n is bounded, a contradiction. Thus effective Z must agree.

At equal Z>0, factor each term of L_(s_i+n) by 1+Z p^n. Set w=p^n. Exact cancellation against the infinite tails gives the germ
    F(w)=C (1+Z w)^d
         prod_(j>=1)(1+rho_2 p^j+Z w)/(1+rho_1 p^j+Z w)
         prod_(j>=0)(1+(Z+rho_1 p^(s_1+j))w)/(1+(Z+rho_2 p^(s_2+j))w),
where C=L_(s_1)(rho_1,z_1)/L_(s_2)(rho_2,z_2)>0. It has F(p^n)=R_n including n=0. Products converge normally away from -1/Z and discrete denominator zeros; nonzero factors have nonzero tails because the deviations from 1 are summable. No hypothesis on the signs of z_i+rho_i was needed for this identity.

Any positive representing law has support [0,1]. Successive atom extraction at 1,p,p^2,... using the Taylor expansion of F at zero shows that each coefficient is nonnegative: after extracting lower exponents, the residual moments are c_k p^(kn)+O(p^((k+1)n)); a negative c_k is impossible, a positive c_k equals the residual atom at p^k by the nth-root bound and dominated convergence, and c_k=0 forces no atom there. Conversely, if all coefficients are nonnegative and their series converges at 1 with F(1)=1, they give the desired probability law on {p^k:k>=0}.

For a nonnegative-coefficient germ, a finite radius of convergence must be a positive-real singularity. For completeness, if the germ continued analytically through its positive radius t, all derivatives at t equal monotone limits of the nonnegative Taylor derivative series. Expanding about t at t+epsilon within the continuation disk, Tonelli then gives convergence of the original series at t+epsilon, a contradiction.

Under z_2>max(0,-rho_2/2) every positive denominator root has reciprocal magnitude at most (-rho_2)p^s_2-Z<Z, so there is no positive-real singularity in [0,1/Z]. Pringsheim's principle forces Taylor radius strictly greater than 1/Z (possibly infinity). In particular the accumulation point -1/Z must be interior to the analytic disk.

For rho_i nonzero the first product factors have zeros A_i(j)=-(1+rho_i p^j)/Z, approaching -1/Z from its left for positive rho_i and from its right for negative rho_i. The second product roots B_i(k)=-1/(Z+rho_i p^k), k>=s_i, approach from the opposite side; for negative rho_i a finite number may be positive or absent (zero coefficient), which still cannot match A_i. If rho_1,rho_2 have opposite signs, infinitely many A_1 poles approaching -1/Z are uncanceled: A_2 and B_1 are on the opposite side. If rho_2=0 and rho_1!=0 the same pole obstruction holds. If rho_1=0 and rho_2!=0 infinitely many uncanceled A_2 zeros accumulate inside the analytic disk, contrary to F(0)>0. If both rho=0, F=C(1+Zw)^d and the criterion is immediate.

In the same-sign nonzero case only A_2 roots can cancel A_1 poles. For negative rho_1 every A_1 pole lies in the disk of radius 1/Z and must cancel, including j=1. For positive rho_2 there are no positive-real poles anywhere, hence the radius is infinite and again j=1 must cancel. Thus rho_1=rho_2 p^m, integer m>=0. Cancel all the common factors. This gives
    F(w)=C prod_(j=1..m)(a_j+Zw) prod_(k=s_1+m..s_2-1)(1+b_k w)   (r>=0),
and the reciprocal finite B product in Theorem A when r<0. Normalization F(1)=1 remains exact. For r>=0 a negative b creates a positive-real zero, impossible for a polynomial with nonnegative coefficients and positive constant. Otherwise all factors have nonnegative coefficients.

For r<0 the remaining denominator factors with nonzero b have distinct simple roots (rho_2!=0). No pole cancels a numerator root: those roots lie on the opposite side of -1/Z from negative B roots, and numerator roots are never positive. If all b<=0 the geometric expansions give positivity; every negative b has abs(b)<1 because rho_2>-1, s_2>=1 and Z>0. If all b>=0 and at least one nonzero, a nontrivial negative pole with no positive pole contradicts Pringsheim. In a mixed case necessarily rho_2<0 and z_2<-rho_2<1 (since b_(s_2)<0), so both positive and negative b have abs(b)<1, ensuring convergence at w=1.

On the diagonal b_(s_2)=0 and b_k increases strictly with k, so b_k<0 for k<s_2 and b_k>0 for k>s_2. For r>0 the numerator includes a negative b and fails; r=0 is allowed. For r<0 only the single zero b is permitted, i.e. r=-1. This proves the claimed exact classification.

## 3. Finite residue criterion for mixed rational cases

With r<0 and mixed signs, do exact real partial fractions
    F(w)=Q(w)+sum_k C_k/(1+b_k w)
over nonzero b. Put t_k=-b_k. For n>deg Q the nth coefficient is sum C_k t_k^n. For each parity epsilon in {0,1} collect by magnitude lambda=abs(t_k):
    A_(lambda,epsilon)=sum_(abs(t_k)=lambda) C_k sign(t_k)^epsilon.
Drop all zero A. If the list is empty that parity tail is identically zero. Otherwise choose the largest remaining lambda_0; if A_(lambda_0,epsilon)<0 positivity fails eventually. If it is positive, let lambda_1 be the next remaining magnitude, and H=sum_(lambda<lambda_0) abs(A_(lambda,epsilon)). With no lower term all sufficiently late coefficients of this parity are positive. Otherwise choose any integer N>deg Q such that
    H (lambda_1/lambda_0)^N < A_(lambda_0,epsilon).
Every n>=N of this parity has positive coefficient. Such a finite N exists. Finally inspect the finitely many earlier Taylor coefficients by rational recurrence. The two parity checks and initial checks are necessary and sufficient. This works also for ties of opposite-sign poles; no assumption of genericity is made.

A simple sufficient subcase matches each positive b to a distinct negative b of magnitude at least b: (1-Aw)^(-1)(1+Bw)^(-1) has coefficient (A^(n+1)-(-B)^(n+1))/(A+B)>=0 when A>=B>0. Unmatched negative factors are positive geometric series. However merely tying the nearest negative and positive poles does not suffice.

Exact example: p=R=99/100, s_1=s_2=1, rho_2=-R, rho_1=-R p^3, z_1=z_2=R(1+p^2)/2. Here m=3, r=-3. Write the denominator (1-Aw)(1+Bw)(1+Aw) with A=pR(1-p^2)/2=1950399/200000000 and B=pR(1-p)^2/2=9801/200000000. Write numerator as positive constant times prod_(j=1..3)(1+u_j w), u_j=Z/(1-Rp^j)>A. The residue at t=A is C_+>0 and that at t=-A is C_-<0; their ratio of absolute magnitudes is
    abs(C_-)/C_+ = ((A+B)/(A-B)) prod_(j=1..3)(u_j-A)/(u_j+A)
                 = (1/p) prod_(j=1..3)(u_j-A)/(u_j+A)>1.
The strict inequality follows by exact rational arithmetic (numerator minus denominator of the reduced ratio is 3255428085012785898858601); a reproducible check is below. Even coefficients are eventually negative despite the nearest-pole tie. This example falls strictly inside the hypothesis z_2>R/2.

## 4. A self-dilation lemma sufficient for the boundary argument

For any positive integer s (or s=0 with any positive finite L_0), the expansion in Section 2 implies B_s=lambda G+E, G[i,j]=p^((i-j)^2) coercive, E compact. The Jacobi triple product gives G=C T^*T, where C=prod_(k>=1)(1-p^(2k)) and T is lower convolution with generating function T(t)=prod_(k>=0)(1+p^(2k+1)t). Both T and its inverse are bounded, the reciprocal coefficients absolutely summable. This can also be seen from their uniformly convergent analytic products on a disk of radius >1 and with no zeros there.

Claim: if B_s>=0, then alpha B_s+beta D_p B_s D_p is coercive for alpha,beta>0 and D_p[i,i]=p^i. This is the nonexceptional self-dilation case of Agent 4's stronger [support rigidity theorem](hamburger-support-rigidity-agent4.md) (blob 2a432a62ce53f397f903d3417ff05b0603a7284a). Here is an independent short argument not requiring the detailed atom asymptotics. For u in ker B_s with u_j=O(p^(b j)), b>=0, the entry estimate gives
    (E u)_i=O((i+1)p^((2+b)i)).
Indeed set j=i+l and bound the bilateral Gaussian sum in l, using |L_n-lambda|=O((n+1)p^n). The upper convolution T^(-*) preserves the bound since its coefficients are absolutely summable. From T u=-(lambda C)^(-1) T^(-*)E u, the generating function U of u is meromorphic to radius p^(-(2+b)), with possible simple poles only at -p^(-(2k+1)). Starting with b=0 (u bounded), iterate: either the first surviving simple pole yields u_i=c(-p^h)^i+O(p^((h+epsilon)i)), c!=0, h an odd positive integer and epsilon>0, by subtraction and Cauchy's estimate; or no pole ever survives and u has arbitrarily rapid geometric decay. The latter is impossible for a nonzero kernel of a PSD moment operator. In fact set f_i=u_i/w_(s,i), w_(s,i)=q^((2i+s)(2i+s-1)/2). Hamburger representation for the shifted moment sequence gives a positive measure mu, and boundedness of B_s proves its entire f vanishes in L^2(mu) by Taylor polynomial convergence. Supergeometric decay places f in the weighted coefficient space of every shift s+2k; it still vanishes for the corresponding positive measure x^(2k) mu. Since B_(s+2k) tends in operator norm to lambda G as k grows, it is coercive for large k, forcing f=0. Thus a nonzero kernel has odd leading exponent h. If both u and D_p u lie in the kernel, D_p u would have even leading exponent h+1, contradiction. The mixture is PSD and a compact perturbation of alpha lambda G, so absence of kernel proves coercivity. The same proof applies to a positive dilation power series containing strictly positive coefficients of D_1 and D_p, whenever the series of bounded operators converges: its first two summands already give coercivity.

## 5. Strict nonmonotonicity on the diagonal and a disconnected rho-section

Use Agent 4's [exact diagonal obstruction](negative-diagonal-obstruction-agent4.md), blob 5907f7b9932120cafe550be47d4fad0718babadc, with its integer degree-68 negative witness at (q,rho,z)=(101/100,-.99,.99). This is an exact internal input, not a new scan. For fixed q and R in [0,.99], B_1(-R,R) varies continuously in operator norm by summable Gaussian diagonals and uniform product convergence. At R=0 it is G coercive; at .99 it is non-PSD. Compact perturbation of lambda G and the first boundary argument give R_* in (0,.99) with B_1(-R_*,R_*) PSD singular and B_1(-R,R) coercive for every 0<=R<R_*. Write R=R_*.

Exact cancellation in the product gives, for n>=1,
    L_n(-R,R)=(1-Rp+R p^n) L_n(-pR,R).
Consequently
    B_1(-R,R)=(1-Rp) B_1(-pR,R)+Rp D_p B_1(-pR,R) D_p.
If B_1(-pR,R) were PSD, Section 4 would make the left coercive, contradiction. This proves strict nonmonotonicity, including at a genuine singular shifted Stieltjes point (the next shift is coercive by the radial identity below).

As R<.99<p, R/p<1. Another exact product ratio is
    L_n(-R/p,R)/L_n(-R,R)=(1-R+R p^n)/(1-(R/p-R)p^n).
Its Taylor coefficients in p^n are nonnegative, with strictly positive constant and linear coefficients. The series converges in operator norm as a sum of D_(p^k) B_1(-R,R) D_(p^k) with positive weights (shift s=1 supplies an additional p^k). The first two terms imply coercivity by Section 4. More generally, for z=p^k R, k>=1,
    L_n(-R,z)/L_n(-p^k R,z)
      = prod_(j=1..k)(1-Rp^j+z p^n) / prod_(j=0..k-1)(1+(z-Rp^j)p^n).
Every numerator factor is positive affine, every denominator reciprocal has nonnegative geometric series and converges. The smaller diagonal B_1(-p^k R,p^k R) is coercive, so these geometric anchors are coercive. The anchors do not fill all continuous intervals between them.

To establish a positive point on the other side of the excluded rho=-pR, we give a direct large-positive-rho coercivity estimate at fixed q,z (no extrapolation). For s=1 or 2 and rho>0, let
    m_n=prod_(j=s..s+n-1)(q^j+rho).
These are positive moments of a probability on x_k=rho q^k (k>=0), whose masses are proportional to (q^s/rho)^k / prod_(j=1..k)(q^j-1). The sum and all moments converge supergeometrically. The recurrence (x_k-rho)w_k=q^s w_(k-1) for k>=1 and (x_0-rho)w_0=0 gives m_(n+1)=(rho+q^(s+n))m_n, m_0=1. At z=0,
    h_(s+n)/h_s=q^(sn+n(n-1)/2) m_n.
Hence the baseline Hankel normalized by its own positive diagonal square roots is the Schur product of the correlation matrix of m with the Gaussian G'[i,j]=p^((i-j)^2/2). This Gaussian has lower bound g>0 and finite absolute row-sum S=sum_(l in Z)p^(l^2/2), by the same triple-product argument with p replaced by sqrt(p). The normalized baseline is >=g I and its entries have magnitude <=G'[i,j]. Indeed the finite Schur product theorem applied to G'-g I and the correlation matrix proves the lower bound on every finite section.

At positive z, h_N(rho,z)/h_N(rho,0) lies in [1,exp(z p/(rho(1-p)))], because sum_(j<N) z p^N/(1+rho p^j) <= (z/rho) sum_(j<N) p^(N-j). Normalize the perturbed Hankel by the unchanged baseline diagonal square roots; its difference from the baseline has operator norm at most
    S [exp(z p/(rho(1-p)))-1]
by the absolute row-sum estimate. Choose rho so large that this is <g. This implies coercivity also in the B_s normalization, since the intervening diagonal sqrt(L_(s+2i)(rho,0)) is bounded and bounded below (the L values converge to a finite positive lambda). Thus B_1 and B_2 are coercive at sufficiently large positive rho.

At the singular diagonal B_2 is coercive because the exact radial descent
    B_2(-R,R)=(1-Rp)B_1(-pR,pR)+R p^2 D_p B_1(-pR,pR)D_p
has a coercive first summand. In B_0 the lower-right infinite block after removing i=0 is exactly B_2. The coupling column is in l^2 by Gaussian decay, so for each of the two PSD B_1 points at rho=-R and at one sufficiently large positive rho, taking the common 1/K large enough makes the scalar Schur complement of B_0 strictly positive. Also impose 0<K<=1-R, so K is physical at both points and at the intermediate -pR. Thus the full Stieltjes condition holds at two points of the horizontal rho-section z=R and fails at an intervening point. The section is disconnected and the two-parameter region nonconvex. This theorem is about rho, not fixed-rho z-connectedness.

## 6. The formal mass obstruction

For n>=0 the exact identity
    L_(n+1)(-R,R)=(1-Rp+R p^(n+1)) L_n(-pR,pR)
holds if we set the right formal L_0=1: at n=0 both sides equal 1, and at n>=1 cancel the first product factor. Thus
    B_1(-R,R)=(1-Rp) B_0(-pR,pR;K=1)
               +Rp D_p B_0(-pR,pR;K=1) D_p.
The left is PSD singular, so the right-hand base B_0 cannot be PSD by Section 4. Its tail block is B_2(-pR,pR), coercive by the radial identity from p^2R; hence its negative index is exactly one (one scalar negative Schur complement). The shifted B_1 at pR is coercive by construction. Since B_1,B_2 are positive, the shifted moments h_(n+1)(-pR,pR) admit positive Stieltjes representing laws, with probability mass h_1=1.

Non-PSD of the formal B_0 gives a real polynomial f with quadratic moment value Q<0 for formal h_0=1. Necessarily f(0)!=0, since its tail block is positive. For any positive representing probability nu' of the shifted moments with finite inverse moment J_1,
    0<=integral f(x)^2/x dnu'=Q+(J_1-1)f(0)^2.
Thus J_1>=1-Q/f(0)^2>1 uniformly; infinite inverse moments satisfy the same strict conclusion. This is a true inverse-mass obstruction at the smaller diagonal, not an inference that A at R itself exceeds 1. The exceptional pair A=1 from Agent 4 remains unresolved.

## 7. Exact replay for the tied-pole example

Python standard-library rational arithmetic:
    from fractions import Fraction as F
    p=R=F(99,100)
    z=R*(1+p*p)/2
    Z=p*z
    A=p*R*(1-p*p)/2
    B=p*R*(1-p)**2/2
    ratio=(A+B)/(A-B)
    for j in range(1,4):
        u=Z/(1-R*p**j)
        assert u>A
        ratio *= (u-A)/(u+A)
    assert ratio>1
    assert ratio.numerator-ratio.denominator==3255428085012785898858601

All three theorems are exact analytic deductions. The only inherited computational input to Theorems B/C is Agent 4's integer certificate on the diagonal; the rational example above was replayed locally. Neither this example nor nonconvexity in rho is a counterexample to the fixed-rho connectedness question. The novel contributions here are the above-half-diagonal complete quotient decision, strict rho nonmonotonicity/disconnected section, and formal inverse-mass obstruction. No original-solution count increment.
