# Sharp large-q asymptotics of the maximal Gaussian-removal threshold

Agent 21, 2026-12-01. Companion to [maximal removal and endpoint determinacy](mixed-positive-law-review-agent21.md) and [quantitative shifted-lattice gap](shifted-lattice-gap-agent21.md). A genuine asymptotic evaluation of the interior maximal exponent, not merely a sufficient determinant test.

Fix x,v>0, u>=0 and 0<=y<=u. Let q tend to infinity and set a=(q-1)u, b=(q-1)v. Denote by alpha_*(q) the maximal exponent for which P_n/q^{alpha*n(n-1)/2} is Stieltjes. Existence and 1<alpha_*<=2 hold by the previous manuscripts. Put

    c=x/v, C=(x+u-v)/v, A=(u-y)/v,
    p=1/q, theta_q=(2-alpha_*(q))*log q.

Define H(theta)=product_{j>=1}(1-exp(-j theta)) for theta>0.

**Theorem.** If c>1, let theta_0 be the unique strictly positive solution of

    H(theta_0)=1-1/c.

Then, writing r_0=exp(-theta_0),

    theta_q=theta_0 + (C/q) * [1-H(theta_0)-2 r_0/(1-r_0)]/H'(theta_0) + O(q^(-2)).

In particular alpha_*(q)=2-theta_0/log q+O(1/(q log q)). If 0<c<=1, theta_q tends to zero and the stronger upper bound holds:

    limsup_{q->infinity} (2-alpha_*(q)) (log q)^2 <= pi^2/2.

These are uniform all-order Stieltjes statements. The c>1 first correction is independent of A (hence independent of y at fixed x,u,v), because the -A p^n factor first contributes at order p^2.

## 1. Exact limiting normalized operator

Write

    P_n=v^n q^{n(n-1)} L_n, L_0=1,
    L_n=c product_{j=1}^{n-1}(1+C p^j-Ap^n), n>=1.

For fixed x,u,v,y and q large, L_n=c+O(p) uniformly for n>=1. Indeed L_1=c and for n>=2 the sums of absolute factor deviations are at most |C| p/(1-p)+A n p^n=O(p). More precisely,

    L_n=c(1+C p+O(p^2)), uniformly for n>=2.

The j=1 term contains C p; all remaining C terms and all A terms have total magnitude O(p^2), and the quadratic product errors are also O(p^2). These estimates are independent of n.

For a fixed theta>0, take alpha=2-theta/log q. The normalized Hankel at shift s=0,1 is

    R_s(q,theta)[i,j]=exp(-theta(i-j)^2/2) L_{s+i+j}/sqrt(L_{s+2i}L_{s+2j}).

Let G(theta) be the Gaussian Toeplitz operator on indices 0,1,..., with entries exp(-theta(i-j)^2/2). By Poisson summation its Fourier symbol has positive minimum at least

    g(theta)=sqrt(2 pi/theta) exp(-pi^2/(2 theta)).

For s=1, R_s converges to G in norm as q->infinity. For s=0, R_s converges in norm to

    R_0^(0) = [ 1             sqrt(c) b^T ]
              [ sqrt(c) b     T            ],

where T=G restricted to indices >=1 and b_j=exp(-theta j^2/2), j>=1. These limits follow from the uniform L_n bounds and the summable Gaussian row/column envelope; indeed the norm errors are O(p) times the Gaussian row-sum bound.

Both G and T are strictly positive. Thus R_0^(0) is strictly positive iff its scalar Schur complement 1-c b^T T^(-1)b is strictly positive, and it has a negative direction iff that scalar is negative.

## 2. Evaluation of the Schur complement

Set r=exp(-theta). For the (N+1)-by-(N+1) Gaussian matrix indexed 0,...,N, write G_ij=r^{i^2/2} (r^{-i})^j r^{j^2/2}. The Vandermonde determinant is

    det G[0..N] = product_{0<=i<j<=N}(1-r^{j-i})
                = product_{j=1}^N(1-r^j)^{N+1-j}.

The powers r^{sum i^2} from the diagonal factors cancel r^{-sum j^2} from the Vandermonde differences. The tail principal matrix on 1,...,N is translation-equivalent to the matrix on 0,...,N-1. Hence the finite head Schur complement is precisely product_{j=1}^N(1-r^j).

The finite Galerkin solutions for T^{-1}b converge in l^2 to the full solution, since T has a positive lower bound and finite support is dense in its equivalent energy norm. Taking the limit gives

    B(theta):=b^T T^{-1}b=1-H(theta).

The limiting s=0 Schur complement is therefore 1-c+cH(theta). For c>1 it has a unique positive zero: H is strictly increasing and continuous from 0 to 1 (the infinite product converges uniformly on compact positive-theta intervals, and each factor strictly increases). If theta>theta_0, both limiting normalized operators have a strict gap, so for sufficiently large q the proposed exponent 2-theta/log q is allowed. If 0<theta<theta_0, the limiting s=0 operator has a negative direction and a finitely supported approximation also has negative form; that exponent is disallowed for large q. The allowed-exponent interval therefore implies theta_q->theta_0.

If c<=1 the limiting Schur complement is strictly positive for every fixed theta>0. The same bracket argument, using theta_q>=0, gives theta_q->0.

## 3. First correction when c>1

Restrict theta to a compact neighborhood of theta_0 within (0,infinity). All operator estimates and inverse bounds below are uniform there. For s=0, the tail entries use only L indices >=2, and the common first-order factor 1+C p cancels from their normalization. The tail equals T+O(p^2) in operator norm. The head cross vector w has components

    w_1 = sqrt(c) b_1(1-Cp/2+O(p^2)),
    w_j = sqrt(c) b_j(1+Cp/2+O(p^2)), j>=2,

because L_1=c but L_n/c=1+C p+O(p^2) for n>=2. Thus in l^2,

    w=sqrt(c)[b+(C p/2)b-C p b_1 e_1]+O(p^2).

The actual s=0 Schur complement has expansion

    S(q,theta)=1-c B(theta)-c C p [B(theta)-2 b_1 (T^{-1}b)_1]+O(p^2).

We evaluate the remaining resolvent coefficient exactly. On the finite tail 1,...,N let z=T_N^{-1}b_N. Its equations, divided by r^{i^2/2}, say

    sum_{j=1}^N z_j r^{j^2/2}(r^{-i})^j=1, i=1,...,N.

Consequently the polynomial 1-sum z_j r^{j^2/2} X^j equals product_{i=1}^N(1-r^i X), by its N roots and constant term. Comparing the coefficient of X yields

    z_1=r^{1/2}(1-r^N)/(1-r).

By Galerkin convergence, b_1(T^{-1}b)_1=r/(1-r). Hence

    S(q,theta)=1-c+cH(theta)-c C p [1-H(theta)-2r/(1-r)]+O(p^2).

At theta_q, which is near theta_0 for q large, the s=1 operator still has a uniform strict gap, and the s=0 tail is strictly positive. Since the maximal removal is attained, S(q,theta_q)>=0. If it were strictly positive then both operators would have strict gaps and a slightly larger exponent would be allowed, contradiction. Thus S(q,theta_q)=0. The derivative H'(theta_0)>0, by logarithmic differentiation of the uniformly convergent product and its derivative series on compact positive intervals. The displayed uniform expansion first implies theta_q-theta_0=O(p) by the mean value theorem, then gives the claimed first-order formula with O(p^2) remainder. No uniqueness of a root outside the local neighborhood is needed.

## 4. Faster bound when c<=1

In this case the limiting operator has the useful decomposition

    R_0^(0)=D G D +(1-c)e_0 e_0^T,

where D is diagonal with entry sqrt(c) at index zero and 1 elsewhere. Hence R_0^(0)>=c g(theta) I, while the s=1 limit is >=g(theta) I.

The entrywise normalization ratios of the actual operators differ from those of the limiting operators by O(p), uniformly in i,j and independently of theta (the constants depend only on the fixed parameters). Their operator norm errors are therefore bounded by

    K p sum_{k in Z} exp(-theta k^2/2) <= K p (1+sqrt(2 pi/theta)),

using the Gaussian integral comparison for the decreasing positive tail. For theta tending to zero, the ratio of this error bound to g(theta) is O(p exp(pi^2/(2 theta))). Choose theta=K_0/log q, with any fixed K_0>pi^2/2. Then this ratio tends to zero, since p exp(pi^2/(2 theta))=q^{-1+pi^2/(2K_0)}. Both actual operators are strictly positive at exponent alpha=2-K_0/(log q)^2 for sufficiently large q. Therefore limsup (2-alpha_*)(log q)^2<=K_0. Taking all K_0>pi^2/2 gives the asserted bound.

The exact criterion for alpha_*=2 in the previous manuscript still applies: y=u and x+u<=v. The faster bound here does not assert equality with 2 for other c<=1 parameters.

## 5. Evidence and scope

All operator limits and threshold conclusions are analytic. The finite Gaussian Schur and resolvent identities may also be checked by direct exact rational arithmetic after removing their diagonal r^{i^2/2} scaling ([companion checker](../sims/large-q-removal-threshold-agent21.py): 120 exact identities passed). The result identifies the previously unknown asymptotic interior threshold, including its first correction when x>v, and gives a stronger convergence scale for x<=v. It does not evaluate the exact threshold for arbitrary fixed q or solve Sokal's joint coefficientwise conjecture. Independent review and external priority remain pending; no new verified original count.
