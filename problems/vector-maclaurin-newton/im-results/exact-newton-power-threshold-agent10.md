# Exact exponent threshold for ordinary vector Newton inequalities

Agent10, 4 December 2026. Companion to [original conjecture proof](entropy-shadow-and-lorentzian-agent10.md) and [entropy/equality companion](exact-entropy-and-newton-frontier-agent10.md). This closes the intermediate-exponent question left in the latter: ordinary Newton holds universally exactly for 0<p<=4, and for every p>4 its quotient can approach zero. Independent review and scoped priority pending. The all-p Maclaurin proof is unaffected.

## 1. Statement

For real PSD m-by-m G put d_S=det G[S], d_empty=1, and
```
A_j(alpha) = (sum_{|S|=j} d_S^alpha)/binom(m,j).
```
Then for every G and every j in 1,...,m-1,
```
A_j(alpha)^2 >= A_{j-1}(alpha) A_{j+1}(alpha)
```
holds if 0<alpha<=2. For every fixed alpha>2, the infimum of the quotient on the left divided by the product on the right, over positive definite matrices and admissible dimensions/ranks, is zero. In wedge-volume notation p=2 alpha, the exact threshold is p=4. This differs from the multivariate Lorentzian threshold p=2 proved in the earlier companion.

## 2. Positive range by complementary contraction

We use the earlier theorem that for every PSD G and 0<beta<=1 the polynomial
```
F_{G,beta}(x,z) = sum_{S subset [m]} d_S^beta x^(m-|S|) prod_{i in S} z_i
```
is Lorentzian. Recall the proof: after differentiating in a subset of z and in x down to degree two, the coefficients reduce by Schur complementation to projected vector norms and squared correlations. On n remaining labels the required quadratic-form bound is H <= (n-1)/n J, where H_ij=(1-rho_ij^2)^beta. The binomial expansion of 1-(1-t)^beta is a convex combination of t^h (h positive integers). Each matrix (rho_ij^(2h)) dominates J/n by the tensor Gram trace inequality rank<=n. This gives the Hessian signature condition; support is the independent-set M-convex homogenization. Positive definite proof plus continuity handles degeneracy.

For positive definite G, put beta=gamma=alpha/2, in (0,1]. Form the product
```
F_{G,beta}(x,z) F_{G^{-1},gamma}(y,z).
```
It is Lorentzian by closure under products and nonnegative linear substitution. Differentiate once in each z_i and then set all z_i=0. Only complementary subsets survive, each with multiplicity one, giving
```
H(x,y) = sum_S det(G[S])^beta det(G^{-1}[S^c])^gamma
                   x^(m-|S|) y^|S|.
```
Jacobi's complementary-minor identity says det(G^{-1}[S^c])=det(G[S])/det G. Therefore
```
(det G)^gamma H(x,y) = sum_j binom(m,j) A_j(alpha) x^(m-j) y^j.
```
The operations preserve the Lorentzian property (Branden–Huh, Lorentzian polynomials, Ann. Math. 192 (2020), Theorem 2.10, differentiation, Corollary 2.32); its bivariate characterization is precisely log-concavity of binomial-normalized coefficients. Continuity via G+epsilon I proves the PSD case.

More generally if G,K are distinct PSD matrices and 0<beta,gamma<=1, the normalized sums of det(G[S])^beta det(K[S])^gamma are log-concave: use K^{-1} in the second factor and approximate PSD by PD. Individual exponents may vary independently within (0,1]. At alpha=2 the ordinary inequality is also a direct known corollary of Borcea–Branden's mixed determinant real-rootedness theorem (take their two matrices G and -G^{-1}); no priority claim for that endpoint alone. The complementary Lorentzian argument gives the entire interval, not interpolation from two isolated values.

## 3. Negative range: two almost-full orthonormal bases

Fix alpha>2, and a fixed integer d>=4. Let r tend to infinity through integers r>d+1, in R^r. Consider m=2r-d vectors: the standard orthonormal basis e_1,...,e_r and the first r-d vectors of a Haar random orthonormal basis, scaled by a common lambda_r>0. Write
```
c=(d-1)/(d+1),    t_r=lambda_r^(2 alpha)
    = (c binom(r,d))^(1/(r-d)).
```
In particular t_r tends to 1 from above, log t_r=O_d(log r/r), and t_r^(r-d)=c binom(r,d).

For s fixed in {d-1,d,d+1}, put k=r-s and let Z_s be the unnormalized sum of powered Gram determinants over k-sets. The pure first-basis contribution is P_s=binom(r,s); the pure second-basis contribution is zero for s<d and otherwise t_r^(r-s) binom(r-d,s-d). Their ratio to P_s is
```
c binom(s,d) t_r^(d-s) --> c binom(s,d).
```
Here binom(s,d)=0 for s<d. We prove that the sum of ALL mixed terms divided by P_s converges to zero in expectation, simultaneously at the three ranks.

### 3.1 Exact Haar moment and elementary bound

A mixed subset has a first-basis vectors and b second-basis vectors, a+b=r-s, a,b>=1, a<=r, b<=r-d. Before scaling its Gram determinant is D=det(I_b-Q[I,J]^T Q[I,J]), for the a-by-b corresponding submatrix of the Haar orthogonal matrix Q. It is the squared volume of b orthonormal columns projected onto a fixed (r-a)-space.

Successively expose the b Haar columns. The squared length of the jth residual in the projected Gram–Schmidt procedure is the squared projection of a uniform unit vector in dimension r-j+1 onto a fixed conditional subspace of dimension r-a-j+1. Indeed the target is the intersection of the fixed (r-a)-space with the orthogonal complement of the preceding j-1 columns. Almost surely it has the stated dimension; rank failure is a proper algebraic set, equivalently sequentially each nontrivial projected component is nonzero almost surely. The squared projection has Beta((r-a-j+1)/2,a/2) law (by independent Gaussian squares). This conditional law depends only on dimensions, not on earlier values. Iterating conditional expectations gives, with rising factorial (x)_alpha=Gamma(x+alpha)/Gamma(x),
```
E D^alpha = prod_{j=1}^b [((r-a-j+1)/2)_alpha / ((r-j+1)/2)_alpha].
```
At alpha=1 this is
```
M_1 = binom(r-a,b)/binom(r,b) = binom(s+b,b)/binom(r,b).
```
For x>0 the gamma moment of a Gamma(x,1) variable satisfies
```
x^alpha <= (x)_alpha <= (x+ceil(alpha)-1)^alpha.
```
The lower bound is Jensen (alpha>1); the upper bound follows from monotonicity of L^p norms and the exact moment at the integer ceil(alpha). Consequently, for a constant C and finite exponent K depending only on alpha and s,
```
E D^alpha <= C (b+1)^K M_1^alpha.
```
To see this, bound each numerator ratio to the alpha-power of its alpha=1 value by (1+2(ceil(alpha)-1)/(s+b-j+1))^alpha, use Jensen in the denominator, and sum logarithms using the harmonic bound. The same estimate with a instead of b holds by transposing the Haar submatrix and using det(I_b-Q^TQ)=det(I_a-QQ^T).

### 3.2 Mixed terms with b<=a

There are binom(r,a) binom(r-d,b) such subsets, each scaled powered determinant t_r^b D^alpha. The binomial identity
```
binom(r,a) binom(r,b) M_1 / P_s = binom(r-s,b)
```
follows by counting disjoint a- and b-subsets. Thus expected contribution relative to P_s is bounded by
```
C (b+1)^K t_r^b binom(r-s,b) M_1^(alpha-1)
 <= C' (b+1)^K' t_r^b binom(r,b)^(2-alpha).
```
Here we used binom(r-d,b)<=binom(r,b), binom(r-s,b)<=binom(r,b), and binom(s+b,b)<=C_s (b+1)^s. For delta=alpha-2>0 and b<=r/2, binom(r,b)>=(r/b)^b>=2^b. Since t_r tends to 1, for all large r, t_r^b<=binom(r,b)^(delta/2). The bound is now C'(b+1)^K' binom(r,b)^(-delta/2). For each fixed b>=1 it tends to zero, and it is dominated by the summable sequence C'(b+1)^K' 2^(-delta b/2). Summing over b<=a (with unavailable terms assigned zero) gives o(1).

### 3.3 Mixed terms with a<b

Use the symmetric Haar moment with a in place of b and the symmetric binomial identity for binom(r,a) binom(r,b). The extra factor from truncating the second basis and scaling obeys
```
t_r^b binom(r-d,b)/binom(r,b)
 = t_r^b (r-b)_{down d}/(r)_{down d}
 <= c binom(r,d) (s+a)_{down d}/(r)_{down d}
 <= C_d (s+a)^d,
```
where the falling factorial identity applies on the valid range b<=r-d, t_r>1 for large r, and t_r^b<=t_r^(r-d). Thus the relative expected contribution is bounded by a fixed polynomial in a+1 times binom(r,a)^(-delta), which again sums to o(1) over 1<=a< b, since a<=r/2. This completes the mixed-term estimate. It is crucial here that alpha>2, not merely alpha>1.

### 3.4 Select a deterministic sequence and compute the quotient

All mixed terms are nonnegative. For each r there is an orthogonal Q_r whose sum of the three mixed contributions relative to P_s is at most twice its expectation (or zero when the expectation is zero), by Markov's inequality. This deterministic sequence satisfies simultaneously
```
Z_s/P_s --> 1+c binom(s,d),   s=d-1,d,d+1.
```
Let B_s=Z_s/binom(2r-d,r-s). At the central rank k=r-d the ordinary normalized Newton quotient is B_d^2/(B_{d-1} B_{d+1}). The ratio of the pure first-basis terms in this quotient tends to (d+1)/d since
```
binom(r,d)^2/[binom(r,d-1)binom(r,d+1)] --> (d+1)/d,
```
and the corresponding binomial normalization factor at ranks within a fixed distance of the midpoint of 2r-d tends to one. Hence
```
lim B_d^2/(B_{d-1} B_{d+1})
 = ((d+1)/d) (1+c)^2/(1+(d+1)c)
 = 4/(d+1).
```
Already d=4 gives the strict limit 4/5. Taking d arbitrarily large (first fixing d, then taking r large) shows the infimum is zero. Each construction initially has rank r<m but all three relevant sums are positive thanks to the first basis. Perturb its m-by-m Gram matrix by epsilon I to get a positive definite matrix; by continuity the same strict violations, arbitrarily close to the desired quotient, occur among independent generators of full-dimensional parallelotopes. The same limiting calculation even violates *unnormalized* log-concavity for d>=4, since the total binomial ratio tends to one.

## 4. Consequences and limits of claims

- Ordinary normalized Newton for all wedge-volume powers has exact universal range 0<p<=4, versus exact multivariate Lorentzian range 0<p<=2.
- Every p>4 admits arbitrarily bad Newton quotient, even with independent vectors. This supersedes the p>6 simplex obstruction and intermediate-range question in the earlier companion; that witness remains a simpler explicit small-size example for p=8.
- Equality classification from the previous manuscript is proved for 0<p<=2. We do not yet assert an equality classification for 2<p<=4.
- The all-p normalized root Maclaurin inequality and its sharp entropy-based cross-exponent improvement remain valid even where Newton fails.
- This is an existence proof using a rigorous Haar moment estimate, not a numerically guessed threshold. No external novelty or verified solution-count increment is claimed pending independent checks.
