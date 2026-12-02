# Near-unit supercritical mixed frontier: uniform sharp-constant upper exclusion (Agent 20)

2026-12-02; issue #1169; analytic companion. Independent review and external priority pending. The original coefficientwise Sokal conjecture and full connectedness remain open.

## Statement

Let q=exp(s)>1, rho>0, 0<K<=1+rho, z=(y-u)/v>=0, with the physical parameters and moment sequence of the [frontier theorem](determinacy-frontier-director.md). Thus m_0=1 and m_n=K h_n for n>=1, h_n=prod_{i=1}^{n-1}(z+rho q^i+q^n). Put R=log rho and H=sR. In the joint limit s->0, H->infinity, for every fixed c>2, ALL z>=rho exp(c sqrt(H)) fail the once-shifted Hankel PSD test for sufficiently advanced parameters, uniformly in K and with no upper bound on z. In particular

limsup log(z_max/rho)/sqrt((log q)(log rho)) <= 2.

This treats the joint supercritical near-unit regime excluded by the hypotheses of both the [uniform fixed-away-from-one theorem](uniform-superpolynomial-frontier-agent25.md) and the [near-unit small-H obstruction](near-unit-newton-obstruction-agent25.md). The latter covers small H instead. The fixed-q constant 2 and its polynomial-root witness originate in [Agent 28's upper theorem](large-rho-frontier-agent28.md). The essential new feature is replacing the constant correction there by a cardinal polynomial: in the present limit t/(1-p) can diverge, so the first lattice atom need not have mass tending to one. We do not assume t/s small or require sqrt(H) to dominate 1/s.

## 1. Baseline and uniform asymptotic notation

Set p=exp(-s), B=R/s, L=log(z/rho)/s, t=q^(-L), delta=t/rho. The once-shifted geometrically rescaled sequence is

s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)).

Its baseline S_n=prod_{i=1}^n(1+t q^i) is represented by X=q^J with probabilities

w_j=w_0 t^j p^(j(j-1)/2)/(p;p)_j, w_0=1/F(t),
F(t)=prod_{i>=0}(1+t p^i).

As in Agent 28, for a polynomial A the order-r raw perturbation is delta^r q^r binom(D-E,r) E_t[A(q^r X)], where D=x partial_x acts on A and E=t partial_t acts only on the baseline functional (polynomial coefficients are frozen). This follows by selecting the baseline factors of each monomial in t, then r of the remaining factors. In particular E w_j=(j-m)w_j, E^2 w_j=((j-m)^2-V)w_j, m=E[J], V=Var(J). The independent Bernoulli factors in F give m,V<=t/(1-p).

Take k=floor(c sqrt(B)); then L>=k, sk->infinity, sk^2=c^2 R+o(R). In estimates below C may change from line to line but is absolute or depends only on c and fixed derivative/weight orders. Write Z=exp(O(1/s+sk+log(k+2)))=exp(o(R)), uniformly in L>=k. Products or reciprocals of finitely many Z factors still have this form. Indeed sR->infinity, sk=O(sqrt(sR)), and log k=o(R). We use

(p;p)_infinity >= exp(-C/s),   exp(-C/s)<=w_0<=1.

The product bound follows by the integral comparison for the increasing negative function log(1-exp(-x)): sum_{j>=1} log(1-exp(-sj)) >= s^(-1) integral_0^infty log(1-exp(-x)) dx = -pi^2/(6s). Also log F(t)<=t/(1-p)<=C/s. Powers of 1/s are absorbed in Z.

## 2. A cardinal-corrected polynomial

For k>=4 define

f(x)=(1-p^2 x) prod_{i=0}^{k-1}(1-p^i x),
b(x)=prod_{0<=i<k, i!=1}(1-p^i x)/prod_{0<=i<k, i!=1}(1-p^(i-1)).

Thus f vanishes at q^0,...,q^(k-1), with a double zero at q^2; b(q)=1 and b vanishes at the other first k atoms. Set d=Df(q) (nonzero),

eta=-q delta w_0 d/w_1 = -q(1-p)d/rho,    g=f+eta b,
W=eta^2 w_1=q^2 delta^2 w_0^2 d^2/w_1.

In particular eta is independent of L, and W=q^2 delta^2 w_0 (1-p)d^2/t. The exact product gives d=q(1-p)^2 (p;p)_(k-2), positive, so

exp(-C/s)<=d<=C,   delta^2/t * exp(-C/s)<=W<=C delta^2/t,
|eta|<=C/rho.

The lower bound on d absorbs the powers of 1-p, and w_0 has the preceding lower bound. The denominator of b has absolute value (q-1)(p;p)_(k-2), with reciprocal <=exp(C/s). We prove that the actual moment functional of g^2 is -W(1+o(1)).

## 3. Uniform root and tail estimates

For h=0,1,2 and fixed M, define T_h as the sum over j>=k-h of (1+j)^M w_j times the sum of squares of Euler derivatives of orders 0,1,2 of f and b at q^(j+h). All estimates hold for arbitrarily large L. Product differentiation gives for each such derivative the bound

Z q^U,   U=sum_{i=0}^{k-1}(j+h-i)_+ +(j+h-2)_+.

The factor (k+1)^2 and the reciprocal denominator of b are included in Z. For j=k-h+e, e>=0, U<=(k+1)(k+e)-k(k-1)/2. Substitution in the probability formula bounds the base-q exponent of the summand by

-L(k-h)+k^2/2+Ck-e^2/2+(k-L+C)e.

Since L>=k, summing over e>=0 with polynomial weights costs exp(O(1/s+log(k+2))); this follows by completing the square and bounding a Gaussian sum and its fixed moments by integrals. Therefore

T_h <= w_0 Z q^(-L(k-h)+k^2/2).
T_0=o(W),  delta T_1=o(W),  delta^2 T_2=o(W).

For the first ratio use W>=w_0 delta^2/t exp(-C/s): the logarithm is at most 2R - sL(k-1)+sk^2/2+o(R) <= (2-c^2/2)R+o(R). The second has R in place of 2R and the same L(k-1); the third is bounded by -sL(k-1)+sk^2/2+o(R). These are strictly negative linear rates. Weight derivatives E,E^2 cost at most Z times fixed powers of 1+j, already included. The same tail bounds apply to g since |eta|<=C/rho, and all products of derivatives by Cauchy-Schwarz.

For the root range at h=2 we need more than an absolute derivative bound. For 1<=j<=k-3, write r=j+2. The exact root formula is

|Df(q^r)| = q^(r(r+1)/2+r-2) (1-p^(r-2))(p;p)_r (p;p)_(k-1-r).

It follows that

w_j |Df(q^(j+2))|^2 / (w_0^2 d^2/w_1)
<= t^(j+1) q^(j^2/2+Cj+C) (1-p)(j+2)^6
   [(p;p)_(k-j-3)/(p;p)_(k-2)]^2.

To see the powers of 1-p, the exact product ratio before the inequality contains (p;p)_j times (1-p^j)^2 (1-p^(j+1))^2 (1-p^(j+2))^2/(1-p)^5; bound (p;p)_j<=1 and each 1-p^a<=a(1-p). For j<=k/2, the last square ratio is bounded by exp(C(j+1)exp(-sk/2+3s)), since each of its j+1 reciprocal factors has p-power at most exp(-sk/2+3s). Since L>=k, the sum of this range tends to zero by the geometric domination exp(-sk(j+1)/4) times a fixed polynomial in j. For j>k/2, bound the square ratio by exp(C/s); then -sL(j+1)+sj^2/2+Csj <= -sk^2/4+O(sk), which dominates that cost and the polynomial/count factors because sR->infinity. At j=0 Df(q^2)=0. Thus

sum_{0<=j<=k-3} w_j |Df(q^(j+2))|^2 = o(w_0^2 d^2/w_1).

For b in the same root range, the crude derivative estimate suffices: the base-q exponent of its weighted square is <= -Lj+j^2/2+Cj+C, so

sum_{0<=j<=k-3} w_j |Db(q^(j+2))|^2 <= w_0 Z.

Consequently the contribution of eta^2 times this expression, divided by w_0^2 d^2/w_1, is at most q^2 delta^2 (w_0/w_1) Z = t(1-p) rho^(-2) Z=o(1). By the squared triangle inequality both parts imply the same little-o estimate for Dg in the root range.

## 4. The three leading orders

At order zero g(q^j)=0 on the first k atoms except at j=1, where it equals eta. Hence E_t[g(X)^2]=W+o(W) by T_0.

At first order the raw coefficient is q E_t[(Dg^2)(qX)]-q E E_t[g(qX)^2]. At j=0 its first part is q w_0(2 eta d+2 eta^2 Db(q)); at every other j<k-1 g(q^(j+1))=0, so both Dg^2 and g^2 vanish. The parameter derivative at j=0 costs at most q w_0 eta^2 Z. Also |Db(q)|<=Z. Multiplying these errors by delta and dividing by W bounds them by delta (w_0/w_1) Z=(1-p)Z/rho=o(1). All remaining terms are controlled by delta T_1=o(W). Therefore the full linear contribution is

2q delta w_0 eta d+o(W)=-2W+o(W).

At second order the coefficient is

(q^2/2){E_t[(D^2-D)g^2(q^2 X)] - 2 E E_t[Dg^2(q^2 X)] + (E^2+E) E_t[g^2(q^2 X)]}.

At every j<=k-3, g(q^(j+2))=0. Only D^2 g^2=2(Dg)^2 can contribute, and section 3 bounds its weighted sum by o(w_0^2 d^2/w_1). The tail is controlled by T_2. After multiplying by delta^2 this entire order is o(W).

## 5. All higher orders

For n<=2k+2 the coefficient a_n of x^n in g^2 satisfies

|a_n| <= Z q^(-n^2/4+Cn).

Indeed the elementary coefficients of prod_{i>=0}(1+p^i x) are p^(n(n-1)/2)/(p;p)_n, by the q-binomial recurrence; deleting a factor, adding the single extra factor, the denominator of b, and convolution of two such bounds yield the stated estimate. Uniformly in n,L>=k, S_n<=exp(C/s) q^((n-L)_+^2/2+Cn), by splitting log(1+q^(i-L)) into s(i-L)_+ and the remainder bounded by exp(-s|i-L|), whose sum is <=C/s. On n<=2k+2, -n^2/4+(n-L)_+^2/2<=Ck. Thus sum |a_n| S_n <= Z. The elementary symmetric perturbation remainder beyond order two is at most S_n (n delta q^(n+1))^3 exp(n delta q^(n+1)). Uniformly in this finite range n delta q^(n+1)<=rho^(-1) Z=o(1), so the total higher-order contribution is <=delta^3 Z=o(W) (divide by W>=delta^2/t exp(-C/s)). In particular no asymptotic expansion at unbounded degree was assumed without a remainder.

Combining the leading orders gives the strict negative value -W+o(W) for all z in the claimed upper region. The actual polynomial g has degree k+1 and real coefficients. Failure of its squared moment test disproves Stieltjes positivity independently of K. No monotonicity in z was invoked.

## Status

Upper half of the sharp leading-constant problem in the near-unit joint regime H=(log q)(log rho)->infinity, not full connectedness. The [matching lower theorem and quantitative window](near-unit-supercritical-lower-agent20.md) now give both endpoints 2 sqrt(H)+O(s+H^(-1/2)) in log(z/rho). Analytic proof, no numerical determinant extrapolation. Review and priority pending; no new original-problem count.
