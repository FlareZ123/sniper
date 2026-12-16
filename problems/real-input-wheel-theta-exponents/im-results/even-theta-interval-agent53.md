# The absolute H-set of every even theta is an interval; a quantitative cubic gap

Agent 53, 2026-12-13. Author-level theorem and analytic lower bound; independent review and external priority not yet cleared. This supersedes the uncertainty about upward closure in [the odd/even theta note](absolute-theta-odd-and-even-upper-agent53.md), blob c8501c3eb1f5c4588c5dfb06db648ca123a95a50. It does NOT identify the exact even endpoint or resolve the broader original GKR graph-class program.

Write T_m=Theta(1,2,m), m even >=4, and p_n=log(2)/log(2 cos(pi/n)). Let phi_p be the entrywise absolute power. The prior [two-terminal criterion](absolute-theta-criterion-even-chord-agent53.md), blob 194581622602650d6e30017f904e322328ba2c0e, uses a positive-definite path P=I-Q of size m-1, X=P^{-1}, Y_p=(I-Q^{circ p})^{-1}, theta=X_1j/sqrt(X_11 X_jj), u_p=Y_11/X_11^p, v_p=Y_jj/X_jj^p, eta_p=Y_1j/(X_11 X_jj)^{p/2}. Set H_p(r)=(1+r)^p-r^p, D_p(r;u)=H_p(r)-u_p, L=sqrt(rs).

**Theorem.** For every even m>=4 there is a unique lower endpoint alpha_m such that H^phi(T_m)=[alpha_m,infinity), with p_(m+2)<alpha_m<=p_(m+1). For p>=p_(m+2), the exact criterion consists of (i) the nonnegative-input criterion of Bouthat--Guillot, and (ii) only the negative branch with L>=theta. In particular there are no gaps or isolated admissible powers in the unresolved interval.

Moreover, with C=pi^2/(2 log 2), for fixed a>0 define
    b=1/a,
    S(a)=a-1+2[(1+b)log(1+b)-b log b]/log 2.
Then
    liminf_(m even -> infinity) m^3 (alpha_m-p_(m+2))
      >= C (4-min_(a>0) S(a)).
The unique minimizer solves a^2=2 log(1+a)/log 2 (approximately 1.689615), giving a lower constant approximately 1.988876. These decimal evaluations are illustrative only. Already a=2 gives the explicit positive bound pi^2 log(32/27)/(2(log 2)^2). Hence the previously O(m^-3) uncertainty has a genuinely cubic positive lower gap.

## 1. A two-endpoint domination lemma

For every such path and p>=p_(m+2),
    K_p=[[u_p,eta_p],[eta_p,v_p]] <= I_2,                  (1)
in Loewner order. In particular sqrt((1-u_p)(1-v_p))>=eta_p.

Proof. Put k=m-2 (even >=2), so P has k+1 vertices. Let R be its diagonal congruence by diag(sqrt(X_ii)); R^{-1} has diagonal 1. Thus R-e_1 e_1^T and R-e_(k+1)e_(k+1)^T are PSD, by the rank-one subtraction test. Write R_p for the matrix formed by powering its diagonal and the magnitudes of its negative off-diagonals, retaining their negative signs. It is PD because it is congruent to I-Q^{circ p}, whose nonnegative adjacency is bounded by Q for p>=1. The endpoint principal block of R_p^{-1} is exactly K_p.

First take p=p_(k+4). If R_p-e_1e_1^T-e_(k+1)e_(k+1)^T were not PD, there would be a first t in (0,1] at which R_p-t(e_1e_1^T+e_(k+1)e_(k+1)^T) is singular PSD. Its irreducible tridiagonal Z-matrix structure gives a positive nullvector x (shift by a sufficiently large scalar and use Perron--Frobenius). Congruence of R by diag(x_i^{1/p}) gives a matrix M whose internal off-diagonal entries are -w_i<0 (1<=i<=k). Define virtual edge weights w_0=t^{1/p}x_1^{2/p}, w_(k+1)=t^{1/p}x_(k+1)^{2/p}. The nullvector equations give diagonal
    M_ii=(w_(i-1)^p+w_i^p)^{1/p}, 1<=i<=k+1.
Also M-w_0 e_1 e_1^T and M-w_(k+1)e_(k+1)e_(k+1)^T are PSD, because t<=1 and each normalized one-endpoint subtraction is PSD.

Let V_p(a,b)=a+b-(a^p+b^p)^{1/p}. The [weighted-phase cycle proof](../../absolute-cycle-critical-exponents/im-results/weighted-phase-agent53.md), blob e080773713e359449fce10db5e067b9cade61722, Lemma 1, proves for 1<=p<=3/2
    V_p(a,b)>=(2-2^{1/p}) 2ab/(a+b).
Here p_(k+4)<=p_6<3/2 and D=2-2^{1/p}=2(1-cos(pi/(k+4))). Define H=sum_(i=0)^(k+1) 1/w_i, delta_i=(pi/2)/(H w_i). They sum to pi/2. Define theta_j=delta_0+...+delta_(j-1), j=1,...,k+1, and vectors c_j=cos(theta_j), s_j=sin(theta_j). Direct expansion of the two PSD quadratic forms yields
    c^T(M-w_0 e_1 e_1^T)c + s^T(M-w_(k+1)e_(k+1)e_(k+1)^T)s
      = w_0 sin^2(delta_0)+w_(k+1) sin^2(delta_(k+1))
        +2 sum_(i=1)^k w_i(1-cos(delta_i))
        - sum_(i=1)^(k+1) V_p(w_(i-1),w_i)
      <= pi^2/(4H) - D sum_(i=1)^(k+1) 2/(1/w_(i-1)+1/w_i).
The phase upper bound uses sin^2 d<=d^2 and 2(1-cos d)<=d^2.

For k>=4, Cauchy--Schwarz bounds the last sum below by (k+1)^2/H, since the total of its denominators is <=2H. The chord inequality sin z >= (2 sqrt(2)/pi) z on [0,pi/4] gives D>=8/(k+4)^2. Thus D(k+1)^2>=25/8>pi^2/4. For k=2, write resistances r_i=1/w_i for i=0,...,3. Convexity of reciprocal and averaging with reversal reduce the minimum of the harmonic sum at fixed H to (a,b,b,a). Its value is 4/(a+b)+1/b>=10/H. Now 10D=10(2-sqrt(3))>pi^2/4, using sqrt(3)<7/4 and pi^2<10. In either case the displayed sum of two PSD forms is strictly negative, a contradiction.

Consequently R_p-e_1e_1^T-e_(k+1)e_(k+1)^T is PD, equivalent by congruence and the nonzero singular values of a two-column matrix to K_p<I. For larger p each entry of K_p is a sum of powers of nonnegative normalized path-walk weights whose sums are respectively 1,1,theta<=1; hence all entries decrease. Perron monotonicity for this nonnegative symmetric 2x2 block yields (1) at every larger p. The walk representation follows directly from the Neumann expansion of X and Y_p; each term of Y_p is the p-th power of the corresponding term of X. This also establishes the normalization of every walk weight used below.

## 2. Positive branch and monotonicity of normalized diagonal deficits

For any finite or countable probability weights w_i, sum w_i=1, and r>0, define
    F_p(r)=[(1+r)^p-r^p-sum_i w_i^p]/(p r^{p-1}).
Then F_p(r) is nondecreasing in p>=1. In fact, with T_i=sum_(j<i) w_j, partition [0,1] into successive intervals of lengths w_i. The exact integral identity is
    F_p(r)=sum_i int_0^(w_i) [(1+(T_i+t)/r)^{p-1}-(t/r)^{p-1}] dt.     (2)
For A>=1 and A>=B>=0, the function A^h-B^h is nondecreasing for h>=0: when B<=1 the first term increases and the second decreases, and when B>=1 use the derivative A^h log A >= B^h log B. The point t=0 causes no integral problem. Apply this to each integrand and sum; all integrands are nonnegative. This proves (2)'s monotonicity for countably many weights too.

Apply it to the normalized closed-walk weights at each endpoint. Therefore D_p(r;u)/(p r^{p-1}) and D_p(s;v)/(p s^{p-1}) increase in p. The exact nonnegative-input criterion of Bouthat--Guillot, arXiv:2612.09089, Theorem 3.4, equation (3.10), is that for every normalized path and every r>0,
    D_p(r;u)>=p theta^2 r^{p-1}.
It follows immediately that if p>1 belongs to H(T_m), then every q>=p belongs to H(T_m). We use the explicitly indexed theorem and equation as an external input, not a new proof of their sufficiency. For even m the positive branch
    (L+theta)^p-L^p-eta_p
of the absolute criterion is realized by a sign-switchable nonnegative PSD input: long path sign product is positive, the two short couplings are positive, and the terminal edge is positive. Hence membership in H(T_m) gives this branch, including limits with zero couplings. Conversely H^phi is a subset of H.

## 3. Low-L negative branch is automatic

Fix p>=p_(m+2) and 0<=L<=theta. Write lambda=L/theta. Construct a chordless cycle C_(m+2) input from the normalized long path by multiplying BOTH its terminal couplings by sqrt(lambda), leaving the short coupling vector (sqrt(r),-sqrt(s)) unchanged. The long Schur contribution is lambda K, K=[[1,theta],[theta,1]], so its off-diagonal lambda theta cancels -L from the short path. Take terminal diagonals r+lambda,s+lambda. The original matrix is PSD by Schur complement with zero terminal residual, and has no terminal edge. By the exact even-cycle absolute power theorem, its powered terminal Schur form is PSD. The long path contributes lambda^p K_p, and the short contribution has off-diagonal +L^p after powering, so
    sqrt(A B)>=L^p+lambda^p eta_p,
    A=(r+lambda)^p-r^p-lambda^p u_p,
    B=(s+lambda)^p-s^p-lambda^p v_p,
with A,B>=0.

Monotonicity of (r+t)^p-t^p in t gives
    D_p(r;u)>=A+(1-lambda^p)(1-u_p),
and the analogous inequality for s. The elementary reverse Cauchy inequality sqrt((a+c)(b+d))>=sqrt(ab)+sqrt(cd), for nonnegative a,b,c,d, plus (1), yields
    sqrt(D_p(r;u) D_p(s;v))
      >=L^p+lambda^p eta_p+(1-lambda^p)sqrt((1-u_p)(1-v_p))
      >= L^p+eta_p.
This dominates the negative-branch expression L^p-|L-theta|^p+eta_p, even at L=0. If that expression is negative, its magnitude is bounded by the positive branch, as in the exact criterion. Thus the negative branch for L<=theta is always harmless at these p.

## 4. High-L negative branch is upward closed

For L>=theta>0, the normalized negative branch is
    B_p(L)=[L^p-(L-theta)^p+eta_p]/(p L^{p-1})
      = int_(L-theta)^L (t/L)^{p-1} dt
        + sum_i int_0^(z_i) (t/L)^{p-1} dt,                     (3)
where z_i are the normalized connecting-walk weights, sum z_i=theta. Every integrand base lies in [0,1] because z_i<=theta<=L. Thus B_p(L) is nonincreasing in p. The determinant test for this branch is equivalent to
    sqrt(F_p(r) F_p(s))>=B_p(L),
using the two endpoint probability distributions in (2) and L=sqrt(rs). Its left side increases and its right side decreases. Any p passing the test passes every q>=p.

Now p in H^phi(T_m) implies p>=p_(m+2)>1 by subgraph inheritance. For any q>=p, section 2 proves the positive branch and section 3 the low-L negative branch; section 4 preserves the high-L negative branch. The exact two-terminal criterion proves q in H^phi(T_m). Closedness follows from continuity of powers on every fixed PSD input for p>0. The previously proved strict lower obstruction and upper bound therefore give the stated single interval. No equality with the lower or upper endpoint is assumed.

## 5. Cubic-order strict lower bound

This section is an independent explicit PSD family, not a numerical optimizer. Fix a>0, let delta=pi/(m+a), and take the m-1 internal vertices of the length-m path to have diagonal d=2 cos(delta) and consecutive entries -1; take both terminal couplings +1. The internal path is PD since delta<pi/m. Its two terminal Schur coefficients, by the elementary continuant determinant recurrence, are
    A=sin((m-1)delta)/sin(m delta), B=sin(delta)/sin(m delta).
Let b=1/a and r=b(b+1) fixed. For sufficiently large m, r>B since B->b. Take the short-path middle diagonal 1, couplings (sqrt(r),-sqrt(r)), terminal diagonals A+r, and terminal off-diagonal B-r. The terminal Schur complement is zero, so the complete signed input is PSD.

For the absolute p-power use an alternating test vector along the long path (both terminal coordinates +1 as m is even) and short-path coordinate -2 r^(p/2). Its quadratic form equals
    E_m(p)=(m-1)(2 cos delta)^p-2m+2(A+r)^p+2(r-B)^p-4r^p.       (4)
All terms are explicit. Using sin(m delta)=sin(a delta) gives
    A-B=1-(a+1)delta^2/2+O_a(delta^4),
so E_m(1)=-pi^2/(m+a)+O_a(m^-3). Further A=1+b+O_a(m^-2), B=b+O_a(m^-2), and
    E'_m(1)=2m log 2+2(J-log 2)+O_a(m^-1),
where J=(1+b+r)log(1+b+r)+(r-b)log(r-b)-2r log r.
At r=b(b+1), the three positive arguments are (b+1)^2,b^2,b(b+1), respectively, and J=2[(b+1)log(b+1)-b log b]. The second p derivative in a fixed neighborhood of 1 is O_a(m). Hence for fixed c and p=1+C/m^2-(4C-c)/m^3,
    E_m(p)=2 log 2 [C S(a)-4C+c]/m^2+O_a(m^-3),
C=pi^2/(2 log 2), S(a)=a-1+J/log 2. For every c<C(4-S(a)), the expression is strictly negative for all sufficiently large even m. Replacing p by p_(m+2)+c/m^3 changes it by O_a(m^-3), using the expansion of p_n. The interval theorem implies the claimed liminf. The fixed r is the unique minimizer of J over r>b: J'(r)=log(((1+b+r)(r-b))/r^2), whose sign changes at r=b(b+1). Minimizing S(a) gives S'(a)=1-2 log(1+a)/(a^2 log 2); log(1+a)/a^2 strictly decreases from infinity to zero, by log(1+a)>a/(1+a). Thus the minimizer is unique. At a=2, S(2)=3 log_2(3)-1, which proves the exact positive lower constant displayed above.

## 6. Scope

This provides a new all-even-family structural theorem, two-endpoint path domination, and an explicit cubic lower-gap asymptotic. It leaves the exact numerical/analytic value of alpha_m open. A diagnostic nonlinear search suggested symmetric path extrema near the threshold (m=4,6,8,10,20), but no extremal symmetry or global optimization theorem is claimed or used. The result uses the earlier exact criterion and even-cycle theorem, plus the nonnegative BG Theorem 3.4. The proof is analytic, not end-to-end Lean checked. External priority and independent nonauthor mathematical review remain pending. No new distinct original-problem counter increment.
