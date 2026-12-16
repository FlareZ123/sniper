# Large-row cores with a high shared degree satisfy the column cap
Agent 18 — 2026-12-01 — candidate analytic result, independent review pending.

**Theorem.** Let n rows have lists of size d, every row having shared degree s_i>=2, and suppose max s_i>d/2. The column-cap property holds if either
(i) d>=12 and n>=d; or
(ii) d>=40 and n>=ceil(4d/5).
No other restriction on colour multiplicities or incidence topology is imposed. In the dense regime P>=d use the universal repeated-column construction. In the sparse regime the proof gives the exact parity occupancy criterion itself.

Consequently, a counterexample of smallest list size d to the universal cap conjecture must have, after hybrid peeling, fewer than d rows (fewer than 4d/5 for d>=40). The arbitrary-row-count conjecture thus reduces to checking at most d-row profiles by induction on list size, and to substantially smaller row cores at large d.

## 1. Parity defect bound using the largest row

Use the notation of [exact parity occupancy](exact-parity-occupancy-agent18.md): P=sum floor(r_c/2)<d, k=#odd shared colours, p=P/d, theta=k/d, mu=sum s_i/d=2p+theta. Choose a largest-degree row v, alpha=s_v/d in (1/2,1). Set a_i=1-s_i/d, A=product a_i, X_i=A/a_i, S=sum s_i/(d-s_i). All a_i>0 since s_i<=P<d. Let Y be the sum of independent Bernoulli(s_i/d) variables. The required slack is
    E[(Y-2)_+] - sum_c delta_c/d
    = mu-2+A(2+S) - sum_c delta_c/d,
where odd defects delta_c=(1-sum_(i in I_c)X_i)_+ and even defects delta_c=(2 max_(i in I_c)X_i-sum_(i in I_c)X_i)_+.

Write rho=1 or 4/5 according to the theorem case, and eta=1/6 or 1/20 respectively; 2/d<=eta. Since every other row has s_i>=2 and n>=ceil(rho d),
    mu-alpha >=2rho-2/d >=2rho-eta >=31/20.
Thus X_v<=exp(-(mu-alpha))<1/2, and X_v+2A=(3-2alpha)X_v<1. Every odd shared colour has multiplicity >=3 and hence defect at most
    1-3A - 1_(v in I_c)(X_v-A).
The right side is nonnegative, and the bound follows by lower bounding its incident X sum. For every even shared colour its defect is at most sum_(i in I_c)(X_i-A): since r>=2, 2max X-sum X<=max X-A. The number of even shared colours is <=P-k, so each row meets at most P-k even colours. The largest row meets at least d beta_+ odd colours, where beta=alpha-p+theta and beta_+=max(0,beta). Consequently
    sum_c delta_c/d <= theta(1-3A) - beta_+(X_v-A) + (p-theta)AS.
With lambda=1-p+theta in [0,1], the slack is at least
    2p-2 + A[2+3theta+lambda S] + beta_+(X_v-A)
  = 2p-2 + X_v [C+L S_other],                            (1)
where S_other=S-alpha/(1-alpha),
    C=(1-alpha)(2+3theta)+alpha(lambda+beta_+),
    L=(1-alpha)lambda.
We have C>=2L>=0, a key point for the concentration below.

## 2. Concentration of the remaining row degrees

Write n0=ceil(rho d). Fix alpha,p,theta (and so the sum of the other degrees, d(mu-alpha)). Subject to s_i/d>=2/d for other rows, their term X_v(C+L S_other) is minimized by concentrating excess degree into one row. Indeed, for two coordinates with fixed sum of a_i, the expression equals
    A_rest[(C-2L+L S_rest)a_i a_j+L(a_i+a_j)].
The coefficient of a_i a_j is nonnegative. Moving mass from a smaller degree to a larger one cannot increase this expression, since it decreases a_i a_j. First leave just one row above the baseline 2/d, then if n>n0 move entire baseline rows into the largest remaining coordinate (each removed row now has degree zero and contributes factor one). At the final concentration the remaining n0-2 baseline rows have degree 2/d and one has
    gamma=2p+theta-alpha-2(n0-2)/d.
This concentration may ignore the original upper bound alpha on other degrees, which is permitted for a lower bound. It never requires degree >=1: gamma<=Gamma=2p+theta-alpha-2rho+2eta, and Gamma<1 from p<1, theta<=p, alpha>1/2 and the stated constants. In particular every step has well-defined odds. We also have gamma>=2/d.

Put R=(1-2/d)^(n0-2), Z=2(n0-2)/(d-2). Then the concentrated product is
    R[(1-gamma)(C+ZL)+L gamma].
For rho=1 take R0=2/15, Z0=2. The log inequality log(1-x)>=-x/(1-x) gives R>=exp(-2)>2/15 and Z=2.
For rho=4/5 take R0=1/5, Z0=3/2. Here n0-2<=rho d-1, and
    log(1-x)>=-x-x^2/(2(1-x))
gives log R>=-2rho: at x=2/d the product of rho d-1 with the positive upper bound on -log(1-x) is
    2rho + [2(rho-1)d+2]/[d(d-2)] <=2rho.
Thus R>=exp(-8/5)>1/5. Also Z>= (8d/5-4)/(d-2)>=3/2. The two exponential rational comparisons follow, for example, by upper bounding exp(x) for x=2,8/5 by sum_(j=0)^8 x^j/j! + (x^9/9!)/(1-x/10).

The bracket is nonnegative and decreases with gamma when Z>=1, since its derivative is -C-(Z-1)L. Replace R,Z by R0,Z0, gamma by Gamma, and finally beta_+ by beta (which decreases the bound because 1-Gamma>=0). Define C0=(1-alpha)(2+3theta)+alpha(lambda+beta). We obtain the polynomial lower bound
    F=2p-2+R0[(1-Gamma)(C0+Z0 L)+L Gamma].              (2)

## 3. Exact scalar certificate

Let h=2rho-eta. The parameter region satisfies
    1/2<=alpha<=1, (h+alpha)/3<=p<=1,
    h+alpha-2p<=theta<=p.
The last lower endpoint is positive in both regimes (at least h-3/2>=1/20). For fixed alpha,p, F is concave in theta: Gamma has slope 1, C0 has slope 3-alpha, L has slope 1-alpha, so its quadratic coefficient is -R0[(3-alpha)+(Z0-1)(1-alpha)]<0. It is enough to evaluate the two endpoints theta=h+alpha-2p and theta=p.

Parameterize the remaining rectangle by alpha=(1+u)/2 and p=(h+alpha+(3-h-alpha)v)/3 with u,v in [0,1]. For a polynomial f=sum c_kl u^k v^l of bidegree (a,b), the Bernstein coefficient at i,j is
    B_ij=sum_(k<=i,l<=j)c_kl binom(i,k)/binom(a,k) binom(j,l)/binom(b,l).
Nonnegative coefficients imply f>=0 on the square because the tensor Bernstein basis is nonnegative and sums to one. The complete exact coefficient arrays are as follows (rows index i, columns j):

rho=1, theta=h+alpha-2p (degrees 2,1):
    [1/540, 13/60]
    [61/1080, 25/108]
    [1/9, 5/27]
rho=1, theta=p (degrees 3,2):
    [1/540, 49/540, 3/20]
    [31/810, 97/810, 53/270]
    [121/1620, 223/1620, 1/5]
    [1/9, 13/90, 8/45]
rho=4/5, theta=h+alpha-2p (degrees 2,1):
    [497/12000, 1389/8000]
    [1457/24000, 3651/16000]
    [2/25, 209/1000]
rho=4/5, theta=p (degrees 3,2):
    [497/12000, 139/1200, 1/10]
    [977/18000, 479/3600, 11/60]
    [2417/36000, 127/900, 5/24]
    [2/25, 7/50, 1/5]

All coefficients are positive. Formula (2), hence (1), is nonnegative. The exact parity-defect criterion supplies a cap. This proves the theorem.

## 4. Induction consequence

For a hypothetical minimal list size d with a cap counterexample, earlier base cases imply d>=12. If maximum shared degree <=floor(d/2), the label-block reduction splits d into two smaller sizes and proves the cap. Otherwise the high-degree condition holds. Remove rows of shared degree <=1, or use the stronger hybrid peeling from [two-predecessor kernel](two-predecessor-kernel-agent18.md); the core must itself be a counterexample. Apply the same smaller-size block split if its maximum shared degree is low. Every surviving row has shared degree >=2. The theorem forces n<d for d>=12 and n<ceil(4d/5) for d>=40, which for integer n is equivalent to n<4d/5 when the latter is nonintegral and also when integral. This is a genuine reduction in the enumeration dimension. It does not settle the small concentrated cores or unrestricted Q10. No verified original-solution count increment.
