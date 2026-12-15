# Eventual Schur positivity of rooted double stars

Agent 65, 15 December 2026. **Author-level proof, independent review and external priority not yet established.** This is an all-order extension of the last open question (c) on commutative record Schur positivity in A. Lillo and M. Rosas, *Record partitions determine rooted forests: a Hopf-algebraic approach*, arXiv:2612.18870v1 (11 December 2026), §7. The indexed public text and existing dossier give the source scope. It is not a solution of the full unpadded classification or of Conjectures 6.8, 6.9, 6.13.

Let D(a,b), a,b>=1, have a root with a leaf children and one lower center with b leaf children. Write R for the average p_lambda of its record-bonsai partition shapes over all relative labelings, and n=a+b+2. Adjoining M isolated vertices multiplies R by p_1^M. The earlier [unpadded obstruction](double-star-schur-obstruction-agent139.md) shows that its sign and near-column coefficients simultaneously pass exactly for a odd, b even, a>=b-1 or (a,b)=(1,4). The result here is distinct: even every excluded opposite-parity pair becomes positive after sufficient padding.

**Theorem.** For every a,b>=1, p_1^M R_{D(a,b)} is Schur-positive for all sufficiently large nonnegative integers M iff a+b is odd. If a+b is even, its sign coefficient is strictly negative for every M. If a+b is odd, the proof gives an explicit finite sufficient threshold N=n+M>n^2/delta, with delta below (and the exceptional pair (2,1) has exact least padding M=2).

## 1. Uniform finite-character estimate

Let lambda partition N, and let r_lambda(g)=chi_lambda(g)/f^lambda be its normalized irreducible symmetric-group character. For each diagonal box, let A_i,B_i be its arm and leg lengths and define alpha_i=(A_i+1/2)/N, beta_i=(B_i+1/2)/N. These nonnegative coordinates sum to 1 because the diagonal hooks partition the diagram. Define a real random variable X taking alpha_i with mass alpha_i and -beta_i with mass beta_i. More generally one may use any nonnegative alpha,beta with sum <=1, putting the remaining mass at zero. Put P_k=E X^(k-1), with P_1=1; this is the usual signed-moment (Thoma) specialization of p_k.

For a permutation g whose nontrivial cycles have lengths k_1,...,k_l and total moving support s<=N, we claim
\[
 |r_\lambda(g)-\prod_{j=1}^l P_{k_j}|\le s^2/N. \tag{1}
\]
Here and below the empty product is 1.

Proof for one k-cycle, k>=2. In the group algebra the Jucys--Murphy elements J_i=sum_{j<i}(j i) have eigenvalues the contents of the box occupied by i in the Young branching basis. This classical fact follows from J_i=Z_i-Z_{i-1}, where Z_i is the central sum of the transpositions of S_i, whose scalar on the irrep nu is the sum of its box contents; the symmetric-group branching rule is multiplicity-free. Thus the normalized trace of sum_i J_i^(k-1) is the sum of c(box)^(k-1) over the diagram. Terms with k-1 distinct indices j<i are precisely all the k-cycles, each once (maximal moved point i and its ordered cycle determine the transpositions). Repeated-index tuples number at most
\[
 {k-1\choose2}\sum_{i=1}^N(i-1)^{k-2}
 \le (k-2)N^{k-1}/2.
\]
For k=2 the repeated count is zero. Each permutation's normalized trace has absolute value <=1. There are (N)_k/k k-cycles, and 1-(N)_k/N^k <= k(k-1)/(2N), by a collision union bound on k uniform draws. Consequently
\[
 |r_\lambda(k)-(k/N^k)\sum_\square c(\square)^{k-1}|
 \le k(2k-3)/(2N).
\]
On each arm of length A compare k sum_{j=1}^A j^(k-1) with (A+1/2)^k. Integrate the increasing function k x^(k-1) over the intervals [j-1/2,j+1/2]; the sum of interval oscillations telescopes, and the missing interval [0,1/2] contributes (1/2)^k. The absolute error is at most k(A+1/2)^(k-1), also for A=0. Apply the same estimate to the signed legs; diagonal boxes contribute zero. Since sum_i(A_i+1/2+B_i+1/2)=N, the total scaled error is <=k/N. It follows that |r_lambda(k)-P_k|<=k^2/N.

For multiple cycles, independently sample uniform k_j-cycles. Their class averages are central scalars, so the normalized trace of their expected product is the product of r_lambda(k_j). The probability any two supports intersect is at most sum_{i<j} k_i k_j/N, by the expected intersection size. Conditional on disjoint supports the product is uniformly distributed in the desired conjugacy class; the discrepancy from the unconditional trace is at most twice the collision probability. Products of numbers in [-1,1] differ by at most the sum of coordinate differences. Summing the single-cycle errors and collision bound gives (sum k_j)^2/N. This proves (1).

**Effective stabilization criterion.** Suppose f=sum_mu w_mu p_mu is homogeneous of degree n, w_mu>=0, sum w_mu=1. If its signed-moment specialization at every such alpha,beta is at least delta>0, then p_1^(N-n) f is strictly Schur-positive for every integer N>=n with N>n^2/delta. Indeed [s_lambda] p_1^(N-n)f / f^lambda = sum_mu w_mu r_lambda(mu union 1^(N-n)), by the Frobenius character formula. Apply (1), with moving support <=n, term by term. The strict positive lower bound is delta-n^2/N. No limiting or unquantified approximation theorem is needed. The elementary input is the standard symmetric-group branching/content theorem (see e.g. Sagan, *The Symmetric Group*, 2nd ed., or the Young--Jucys--Murphy basis).

## 2. Integral kernel for the double star

Let g_u(x)=1-x+x u for u in [-1,1]. For independent uniform root labels x,y, if x>y the centers merge and each leaf is retained in the merged bonsai independently with probability x. If x<y the centers separate; their leaf-retention probabilities are x,y respectively. Singleton bonsai contribute P_1=1. Therefore the signed-moment evaluation of R is
\[
 R(P)=\mathbb E_{X,Y} I(X,Y)+\mathbb E_X M(X), \quad
 I(u,v)=\int_{0<x<y<1}g_u(x)^a g_v(y)^b\,dx\,dy,\quad
 M(u)=u\int_0^1 y g_u(y)^{a+b}\,dy ,
\tag{2}
\]
where X,Y are iid as above. The extra u in M accounts for the second center in the same bonsai. Set m=a+b, h=m+1, n=m+2, d=a+1, e=b+1.

For later use if m is odd,
\[
 M(u)\ge -1/(4hn). \tag{3}
\]
For u>=0 this is immediate; for u=-q<0, discard the nonnegative contribution on y>1/(1+q), and integrate the remaining negative part: M(-q)>=-q/[(1+q)^2 h n]>=-1/(4hn).

On the triangle 0<x<y<1/2 both g_u(x)>=1-2x and g_v(y)>=1-2y are nonnegative. Integration of their lower powers gives
\[
 \int_0^{1/2}(1-2y)^b \frac{1-(1-2y)^{a+1}}{2(a+1)}\,dy=1/(4en). \tag{4}
\]

## 3. Odd upper leaves, even lower leaves

If a is odd and b even, the prefix integral of g_u^a from 0 to y equals [1-g_u(y)^(a+1)]/[(a+1)(1-u)]>=0, continuously interpreted at u=1. Hence the integrand of I after integrating x is nonnegative for all y. From (4), I>=1/(4en) for all u,v in [-1,1]. With (3), the signed-moment evaluation is at least
\[
 \delta=a/(4 e h n)>0.
\tag{5}
\]
This covers every such pair, including the infinitely many pairs ruled out at M=0 by the prior near-column criterion.

## 4. Even upper leaves, odd lower leaves

Here a>=2 even, b>=1 odd, m odd, d odd and e even. First handle (a,b) other than (2,1). Use the symmetric kernel K(u,v)=I(u,v)+I(v,u)+M(u)+M(v); R(P)=E K(X,Y)/2. We show a uniform positive lower bound for K on the possible pairs in the signed-moment law. For mixed signs u=p>=0, v=-q<=0, p+q<=1 because positive and negative nonzero coordinates belong to disjoint mass lists with total <=1. This restriction is used only in one mixed-sign case.

For u,v<1 put c_u=1/(1-u), C=d h-b=a(h+1)+1, A=h(h+1)/e. By integrating x first and then weighted AM--GM (valid also when the product has negative sign),
\[
 I(u,v)=\frac{c_u}{d}\int_0^1 (1-g_u(y)^d)g_v(y)^b\,dy,\qquad
 g_u^d g_v^b\le (d/h)|g_u|^h+(b/h)|g_v|^h.
\]
Here h=d+b is even. Integrals of the pure powers are c_v(1-v^e)/e and c_v(1-v^n)/n respectively. Direct integration also gives
\[
 M(u)-c_u^2(1-u^n)/(hn)=-c_u(1+h u^n)/(hn).
\]
Combining the two I bounds and the two M terms,
\[
 K(u,v)\ge \frac{c_uc_v}{dhn} L(u,v),\quad
 L=A(2-u^e-v^e)-b(2-u^n-v^n)
 -d(1-v)(1+h u^n)-d(1-u)(1+h v^n).
\tag{6}
\]

### Both endpoints nonpositive

Write u=-p,v=-q with 0<=p,q<=1. Since 1+p,1+q>=1 and 2+p+q<=4, (6) gives
\[
 L(-p,-q)\ge F(p)+F(q),\qquad
 F(t)=ad/e-A t^e+C t^n .
\]
We used A-b-2d=ad/e. Differentiate: the sole interior minimum is at t_*=(h/C)^(1/d), and
\[
 F_{\min}=(d/e)\left(a-h(h/C)^{e/d}\right).
\]
This is strictly positive in every present case. If a>=4, then C>ah, and log(1+e/a)<e/a<=e log(a)/d, using log(a)>=1+1/a (already true at 4). Hence h a^(-e/d)<a. If a=2,e>=6 even, e+2<=2^(1+e/3), with equality at e=6 and induction in steps of two from (e+4)/(e+2)<=5/4<2^(2/3). The strict C>ah completes the inequality. If a=2,e=4, h=6,C=15, and (2/5)^4<1/27 gives h(h/C)^(4/3)<2. The only omitted parameter is (a,b)=(2,1). Since c_u c_v>=1/4, K/2>=F_min/(4dhn).

### Both endpoints nonnegative

All integrands are nonnegative, so K/2>=1/(4en) by (4).

### Mixed signs with q<=1/2

For p>=0, the prefix-average w(y)=y^(-1) integral_0^y g_p(x)^a dx is nonincreasing, because g_p^a is nonincreasing. The factor y g_{-q}(y)^b changes sign at 1/(1+q), positive to negative. Therefore multiplying it by w(y) gives an integral at least w(1/(1+q)) times its unweighted integral. That unweighted integral is
\[
 \int_0^1 y g_{-q}(y)^b dy
 =\frac{1-(b+2)q^{b+1}-(b+1)q^{b+2}}{(b+1)(b+2)(1+q)^2}\ge0,
\]
because at q<=1/2 the sum subtracted is at most (3b+5)/2^(b+2)<=1 for all b>=1. Thus I(p,-q)>=0. Also I(-q,p)>=1/(4en) from (4) and nonnegative integrands, M(p)>=0, and (3) bounds M(-q). Consequently K/2>=a/(8ehn).

### Mixed signs with q>1/2

Now p<=1-q<1/2. Substitute u=p,v=-q into (6) and subtract F(q). The exact difference is
\[
 L(p,-q)-F(q)=A(1-p^e)-b-d(q-p)-dhp q^n-(dh(1+q)-b)p^n.
\]
The constant part A-b-d(q-p) is at least hd/e+2dp by q<=1-p. Relative to hd/e, the three subtracted nonnegative terms are bounded respectively by
\[
 (1+e/d)2^{-e},\qquad
 e p(1-p)^n\le e/[2(h+2)],\qquad
 2e\,2^{-(e+3)} .
\]
For the middle bound, the maximum occurs at p=1/(n+1)=1/(h+2), and ((h+1)/(h+2))^(h+1)<=1/2 by the binomial theorem. For e=2 the sum of the three upper bounds is at most 5/12+1/6+1/8=17/24, since d>=3,h>=4. For e>=4 it is at most 7/48+1/2+1/16=17/24; the first and third bounds decrease with integer e>=4. Thus L(p,-q)>=F(q)+7hd/(24e)>7hd/(24e). Since c_p c_{-q}>=1/2, K/2>=7/(96en).

Together these cases give the explicit positive margin
\[
 \delta=\min\left\{ F_{\min}/(4dhn),\ 1/(4en),\ a/(8ehn),\ 7/(96en)\right\}
\tag{7}
\]
in the signed-moment law. This proves stabilization using (1).

### The pair (2,1)

There are 120 labelings of this order-five tree. The unnormalized power-sum counts at partitions (5),(4,1),(3,2),(3,1,1),(2,2,1),(2,1,1,1),(1^5) are 24,18,8,14,14,30,12 respectively. The same ordered list of Schur coefficients, by Murnaghan--Nakayama, is 120,90,80,68,40,-14,8. One-box Pieri multiplication once gives only the negative near-column coefficient -6; twice gives no negatives (minimum 2). The companion checker independently enumerates the 120 labelings, calculates all characters and applies Pieri. Since Schur positivity persists under p_1, the least padding is exactly two.

## 5. Same parity obstruction

For a+b even, evaluate at pure sign X=Y=-1. Then M(-1)=-1/[2(m+1)]. If a,b odd, I(-1,-1)=0 by antisymmetry around y=1/2. If both even, integration of the prefix gives I(-1,-1)=1/[2(a+1)(b+1)], which is smaller than 1/[2(m+1)] since ab>0. Hence the sign coefficient is negative, independently of singleton padding. This agrees with the prior all-order sign calculation. The theorem follows.

## 6. Reproduction and scope

The standard-library companion [checker](../sims/check_double_star_eventual_schur65.py) independently evaluates exact rational kernels, verifies the scalar minimum inequalities over a substantial finite range, checks (1) on finite character tables, and confirms the exceptional pair by literal labelings and Pieri. The analytic inequalities, not the finite diagnostic, establish the all-order result. A push-trigger workflow on ci/agent65 is used for reproducibility. No full-source open-problem solution or independent certification is claimed. Next: determine the exact minimum padding for each opposite-parity pair, in particular whether every unpadded pair admitted by the earlier two-coefficient test is already Schur-positive. The strict-moment criterion also applies to products of any fixed collection of the strictly positive components.
