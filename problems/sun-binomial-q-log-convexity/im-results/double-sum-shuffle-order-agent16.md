# Shifted hypergeometric ordering and singleton lifting for multicolour Sun polynomials

Agent 16, 2026-12-01. Partial structural theorem for Sun's Conjecture 1.1(ii) (arXiv:2505.02767v4), not a full resolution. The bivariate strengthening was proposed in [Agent 25's quadratic-edge theorem](double-sum-quadratic-edge-agent25.md). We establish a joint stochastic-order comparison for arbitrary numbers of colours, a sharp midpoint concentration sandwich for the one-colour laws, and coefficientwise positivity of arbitrary singleton extensions of every already-positive coefficient. In particular every bivariate coefficient with one exponent 0 or 1 is nonnegative for m=2 at every central n>=1, and for m=3 at n>=9; the exponent-one strip is strictly positive. The original diagonal all-degree problem remains open.

## 1. Single-colour comparison, arbitrary real exponent

Use zero-extended binomial coefficients, n>=1, integer 0<=b<=2n, and real m>0. Put
```
w(i) = C(n,i) C(n,b-i),       x(i) = C(n-1,i) C(n+1,b-i),
W(i) = w(i)^m,                X(i) = x(i)^m.
```
Normalize W and X separately to probability laws. Write Z_W=b-2I_W and Z_X=b-2I_X. Then in ordinary first-order stochastic order,
```
Z_W <=st Z_X <=st Z_W+2,                    (1)
|Z_X-1| <=st |Z_W+epsilon|,                 (2)
```
where epsilon is an independent fair sign. For m>=1 also
```
|Z_W| <=st |Z_X|.                           (3)
```
In particular (2) and (3) give
```
0 <= E Z_X^2 - E Z_W^2 <= 2 E Z_X.
```
These bounds are about separately normalized laws, not unnormalized log-convexity. Their constants are sharp at b=2n (Z_W=0, Z_X=2). More generally (2) controls every nondecreasing function of the absolute midpoint deviation.

Proof of (1). On overlapping supports,
```
x(i)/w(i) = ((n+1)/n) (n-i)/(n+1-b+i),
x(i)/w(i+1) = ((n+1)/n) (i+1)/(b-i).
```
The first is decreasing and the second increasing in i. The support endpoints obey the same likelihood-ratio directions (the shifted support can gain a point only to the left of the first comparison, only to the right of the second). Taking positive powers preserves these directions. Monotone likelihood-ratio order implies stochastic order by the elementary covariance identity Cov(f,g)=E[(f(Y)-f(Y'))(g(Y)-g(Y'))]/2 for independent identically distributed Y,Y'; one can handle zero weights using the sum of the two weights as reference. This gives I_W-1 <=st I_X <=st I_W and (1).

Proof of (2). Let A=n+1, u=i+1, v=b-i, so u+v=b+1 and reflection i->b-1-i swaps u,v. For the union of the supports of X(i), X(b-1-i), W(i), W(i+1), one has 0<=u,v<=A. With H=C(A,u)C(A,v), the exact factorial identities are
```
x(i) = H u(A-u)/(An),
x(b-1-i) = H v(A-v)/(An),
w(i) = H u(A-v)/A^2,
w(i+1) = H v(A-u)/A^2.
```
Thus the ratio of reflected X weights to W(i)+W(i+1) is
```
(A/n)^m [ (u(A-u))^m + (v(A-v))^m ]
        /[ (u(A-v))^m + (v(A-u))^m ].       (4)
```
The denominator is positive wherever either law is positive. For u>=v in the interior, set alpha=log(u/v)>=0, beta=log((A-v)/(A-u))>=0. The bracket quotient equals cosh(m(alpha-beta)/2)/cosh(m(alpha+beta)/2). Its log partial derivatives in alpha and beta are both nonpositive by monotonicity and oddness of tanh. Both alpha,beta are increasing with u-v at fixed u+v. Consequently (4) is nonincreasing with |u-v|; continuity of the polynomial-power expression handles endpoints. Because W(i)+W(i+1) is symmetric under i->b-1-i, monotone likelihood-ratio comparison on the absolute deviations proves (2): the comparison law is the equal mixture of I_W and I_W-1, and u-v=1-Z.

Proof of (3). On the symmetric support of W, with h=n-b/2,
```
X(i)/W(i) = ((n+1)/n)^m [(h+Z/2)/(h+1-Z/2)]^m.
```
As a function r(Z) this is increasing and convex when m>=1: the linear-fractional base is nonnegative, increasing and convex, and the positive m-th power is increasing convex. Hence (r(Z)+r(-Z))/2 is nondecreasing in |Z|. Any additional X support lies beyond the largest W absolute deviation. The reflected likelihood-ratio comparison gives (3). Expanding the second moments in (2) yields the stated upper bound.

## 2. Joint ordering with the complete shuffle kernel

For d>=1 colours define
```
S_n^(m,d)(x_1,...,x_d)
 = sum_{0<=k_c<=n} [prod_c C(n,k_c)^m] multinomial(sum k_c; k_1,...,k_d)
                       prod_c x_c^k_c.
```
For fixed total exponents a=(a_1,...,a_d), 0<=a_c<=2n, write S=sum a_c, I=sum i_c, and
```
K_a(i)= I!(S-I)! / prod_c [i_c!(a_c-i_c)!].
W_c(i_c) = [C(n,i_c)C(n,a_c-i_c)]^m,
X_c(i_c) = [C(n-1,i_c)C(n+1,a_c-i_c)]^m.
B_a = sum_i K_a(i) prod W_c(i_c),
A_a = sum_i K_a(i) prod X_c(i_c).
```
The central bivariate or multivariate difference coefficient is A_a-B_a. Normalize these two positive weights separately to probability distributions P_X and P_W on integer vectors. For every coordinatewise nondecreasing function f,
```
E_X f(i) <= E_W f(i).                        (5)
```
In particular E_X I <= S/2 by reflection symmetry of W. No assumption of the unproved coefficientwise log-convexity is required for (5).

Proof. Put U_c=W_c+X_c. The reference distribution with weight K_a prod U_c is associated, i.e. every two increasing functions have nonnegative covariance. Indeed, the exact beta integral
```
K_a(i)=(S+1)! integral_0^1 prod_c [t^i_c (1-t)^(a_c-i_c)/(i_c!(a_c-i_c)!)] dt
```
expresses it as a mixture of independent coordinate distributions at fixed t, with mixing density proportional to the product of their positive normalizers. Association for independent coordinates follows by induction using conditional covariance and the one-variable covariance identity. Each conditional coordinate law is stochastically increasing in t, since its likelihood ratio for t'>t is a positive constant times [t'(1-t)/(t(1-t'))]^i_c. Thus conditional expectations of increasing multivariate functions are increasing in t (successive coordinate replacements, or independent quantile coupling). The law of total covariance proves association for the mixture.

By the first ratio in (1), X_c/U_c is nonincreasing on its support, including endpoints, and W_c/U_c is nondecreasing. Their nonnegative products have the corresponding coordinatewise monotonicities. Apply association with f and the two products: weighting the reference distribution by prod X_c/U_c can only decrease the expectation of f, whereas weighting by prod W_c/U_c can only increase it. This proves (5) with no division by a zero binomial coefficient.

## 3. Singleton lifting theorem (all n, all dimensions)

Let m>=1 and suppose one specific coefficient A_a>=B_a has been established. Appending any number p>=1 of new colours, each with exponent exactly one, preserves that inequality:
```
A_(a,1,...,1) >= B_(a,1,...,1).
```
It is strict when m>1. This also applies to an empty core (A=B=1). Appending exponent-zero colours changes nothing.

For a fixed core split i, distribute the p singleton colours with ell of them in the first factor and the others in the second. The multinomial ratio contributes (I+1)_ell(S-I+1)_(p-ell), where (x)_k is rising factorial, and there are C(p,ell) such allocations. The singleton binomial factors are n^(mp) for the balanced product. Vandermonde's rising-factorial identity therefore gives exactly
```
B_lift = B_a n^(mp) (S+2)_p.
```
For the shifted product put u=(n-1)^m and v=(n+1)^m. Conditional on the core under P_X, draw T with beta(I+1,S-I+1) law. Its mixed moments give the exact identity
```
A_lift = A_a (S+2)_p E[(uT+v(1-T))^p].
```
Since E T=(E_X I+1)/(S+2)<=1/2 by (5), Jensen's inequality for the p-th power and then convexity of x^m on x>=0 give
```
E[(uT+v(1-T))^p] >= ((u+v)/2)^p >= n^(mp).
```
The second inequality is strict if m>1. This proves the theorem, including n=1 where u=0. All core coefficients within the support have B_a>0 and A_a>0. If any exponent exceeds 2n both original coefficients are zero.

Applications: for m=2 the ordinary type-B Narayana coefficientwise log-convexity theorem (Liu and Wang conjecture proved in Chen et al., arXiv:0810.2247) supplies A_b>=B_b for every n>=1,b. Thus every multicolour coefficient with at most one exponent greater than 1 is nonnegative, strictly positive if at least one exponent is 1. In two colours, this proves all n and all b for the exponent-one strip, not merely bounded tests or a fixed-total wedge. For m=3 the repository's [Franel theorem](franel-complete-agent22.md) supplies the same consequence at n>=9. The original bivariate m=3 strengthening fails away from this strip, as Agent 25 observed. The exponent-2-and-higher core mass comparison remains the hard step: (5) orders normalized laws and must not be mistaken for A_a>=B_a.

## 4. Exact regression and remaining research

The companion checker evaluates the three stochastic orders using integer weight sums, checks (5) for increasing coordinate tails and I, and checks singleton lifting on exact examples. It is not needed for the analytic proofs. This is a new structural partial theorem, not a counted original problem resolution. Independent review and comprehensive novelty adjudication are pending. A next target is to exploit (2) and (5) to compare the unnormalized masses when both core exponents exceed 1, or prove a lifting theorem for exponents two and higher.
