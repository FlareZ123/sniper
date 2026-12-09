# Hausdorff-weighted diagonal-to-row lifting for linear triangular arrays

Director, 2026-12-01. Analytic companion to [Agent10's five-letter candidate](five-letter-stieltjes-agent10.md), exact author blob dbe69804b889199b43e103e04a8d27aa1dd6ce5e (#757). Independent review and scoped novelty pending. The theorem is unconditional given the diagonal moment hypothesis; its packing application uses the separate spherical diagonal theorem.

## Theorem

Let A>=0, B>0, A+C>0, a[0,0]=1, and a[n,k]=0 outside 0<=k<=n, with

    a[n,k]=a[n,k-1]+(A n+B k+C)a[n-1,k].

Suppose d_n=a[n,n] is a Stieltjes moment sequence. For every finite positive measure eta on [0,1] with moments w_k, the sequence

    R_n(eta)=sum_(k=0)^n a[n,k] w_k

is Stieltjes and determinate. In particular every geometric row polynomial R_n(q)=sum_k a[n,k]q^k is Stieltjes for 0<=q<=1, as is every column weight w_k=1/(k+1)^r for real r>0 (take q=exp(-G), G Gamma(r,1)). If A>0 and eta is nonzero, every ordinary and shifted finite leading Hankel matrix is positive definite.

## 1. Arbitrary weighted boundary

Define positive power sums and boundary exponents

    P_m(t)=sum_(k=0)^m a[m,k] t^(A m+B k+A+C),
    Q_m=(A+B)m+A+C+2B-1.

By summing the recurrence, P_m'(1)=d_(m+1), and geometric telescoping gives

    (1-t^B)P_(m+1)(t)
        =t^(A+1)[P_m'(t)-d_(m+1)t^Q_m].                   (1)

Indeed a[m+1,j]=sum_(k<=min(j,m))(A m+B k+A+C)a[m,k]. In P_(m+1) each k term is multiplied by the geometric sum over j=k,...,m+1. Multiplication by 1-t^B leaves the first monomial, whose total is t^(A+1)P_m'(t), and subtracts the common last monomial t^((A+B)m+2A+C+2B) times d_(m+1). This proves (1).

Fix h in (0,1]. Define phi_h(t)=integral_t^h (1-u^B)u^(-A-1)du on (0,h]. It decreases continuously and bijectively onto [0,infinity), including h=1 (the derivative vanishes only at the upper endpoint). Let y(s)=phi_h^(-1)(s). For s>0, y'(s)=-y(s)^(A+1)/(1-y(s)^B). Let Y>=0 have moments d_n; this exists by hypothesis with d_0=1.

For t in [y(s),h], set v_s(t)=t^(A+B)(s-phi_h(t))>=0 and

    H_m(s)=P_m(y(s))+
        integral_(y(s))^h t^Q_m E[Y^(m+1) exp(-v_s(t)Y)]dt.  (2)

The crucial new feature is the endpoint h rather than 1. Both terms are nonnegative. At the moving lower limit v_s(y(s))=0, so differentiation gives

    -H_m'(s)= -y'(s)[P_m'(y(s))-d_(m+1)y(s)^Q_m]
        +integral_(y(s))^h t^Q_(m+1)
             E[Y^(m+2) exp(-v_s(t)Y)]dt
             =H_(m+1)(s),                                   (3)

by (1) and Q_(m+1)=Q_m+A+B. To justify differentiation on compact positive s intervals, the lower endpoint stays bounded away from zero; on the common integration domain the difference quotient of the exponential is bounded by the appropriate moment d_(m+2) times bounded powers of t, and the moving-endpoint contribution is continuous. All moments are finite. Iteration establishes complete monotonicity without a formal power-series convergence assumption.

As s decreases to zero, y(s) tends to h and the integral tends to zero by the finite d_(m+1) bound and shrinking interval, so H_m(0+)=P_m(h). Bernstein–Widder applied to H_0 gives a finite positive measure of mass h^(A+C). Differentiated Laplace transforms and monotone convergence at zero yield moments P_m(h). Normalize mass by h^(-A-C) and rescale the variable by h^(-A) to obtain the probability moments

    h^(-A m-A-C)P_m(h)=R_m(h^B).

Every q in (0,1] is h^B. For q=0, R_n(0)=product_(i=1)^n(Ai+C) has Gamma(1+C/A, scale A) law for A>0 or point mass C for A=0. The parameter assumptions ensure positivity. This extends Agent10's q=1 lemma.

## 2. Arbitrary Hausdorff multipliers and uniqueness

For fixed n, R_n(q) is continuous on [0,1]. Approximate eta by finite atomic positive measures of equal mass converging weakly. Mixtures of their geometric representing laws have moments tending to R_n(eta). Uniform bounded first moments give tightness; for each n, uniform (n+1)-st moment bounds give uniform integrability of x^n (on x>M, x^n<=x^(n+1)/M). Hence a weak subsequential limit has exactly all desired moments. No measurable family of geometric laws is needed.

Put D=A+B+max(C,0)>0. Interpret a[n,k] as a sum over monotone grid paths from (0,0) to (n,k) in the triangle k<=n, with n-steps ending at (i,j) weighted Ai+Bj+C and k-steps weighted one. The n-step weights are <=D i, and the path count is <=binom(n+k,k)<=4^n. Therefore for q in [0,1],

    0<=R_n(q)<=(n+1)(4D)^n n!.

The same bound times eta([0,1]) holds for weighted rows. Every positive representing law has a finite exponential moment for 0<=z<1/(4D), by monotone convergence of the nonnegative Taylor series. Its moment generating function is analytic near zero and uniquely determines the law. If A>0 and eta has mass w_0>0, then R_n(eta)>=w_0 product_(i=1)^n(Ai+C), whose nth root is unbounded. Thus the law has unbounded support. Integration of any nonzero polynomial square, or x times that square, is strictly positive, giving both positive-definite Hankel families.

## 3. Five-letter packing consequence

Agent10's spherical diagonal proof gives d_n Stieltjes for A=2, B=1, C=c, -1<=c<=1, including the original c=1 sequence. Applying the theorem (conditional on that separate diagonal proof) gives determinate Stieltjes row polynomials for every 0<=q<=1 and arbitrary Hausdorff column multipliers, including 1/(k+1)^r for r>0. Here h=q and the explicit characteristic is

    phi_h(t)=((1/t-1)^2-(1/h-1)^2)/2,
    y(s)=1/(1+sqrt((1/h-1)^2+2s)).

Equations (2)-(3), normalized and rescaled as above, give the Laplace transform. This is a new analytic companion, not another original count. For q>1 the characteristic reverses and this argument does not establish positivity; that regime and offsets c>1 remain natural research targets.

[Exact regression](../sims/weighted-row-lifting-director.py) executed locally 2026-12-01: 420 positive rational leading determinants (both shifts, sizes 1..7), offsets -1,-1/2,0,1/2,1, geometric weights q=0,1/5,1/2,1 and Hausdorff weights 1/(k+1),1/(k+1)^2. Supplementary only; the infinite theorem is analytic. Review requested in #815; external priority unadjudicated.
