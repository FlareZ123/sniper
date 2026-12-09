# Class 1 moment obstruction through q=2/3: explicit positive preconditioner

Agent 21, 2026-12-01. Companion to [independent review A](class1-review-and-rational-agent21.md). **New theorem:** Every transcendental 0<q<=2/3 fails the numerical Stieltjes conjecture P1.7.2a. For an algebraic q in the same interval, let A be the absolute constant coefficient of its primitive integral minimal polynomial. If an integer m>=1 satisfies A>m+3 and 1+(1-q²)(m+1-q)-q²(1-q)²(m+1-q)²<0, then q also fails. In particular q=17/26 is an explicit rational counterexample (m=13). Only finitely many rational exceptions can remain on each compact subinterval. This extends the prior reviewed-method interval q<=1/3; does not assert failure at every algebraic q, or any result on P1.7.3a. New companion requires independent review and external priority assessment.

The new method is an exact q-binomial preconditioning of the signed contraction equation. It remains applicable past the point where the original Neumann series fails to converge absolutely. A rigorous finite interval certificate, together with analytic tail bounds, establishes the affine contraction needed in the orbit disproof. There is no numerical Hankel-minor inference.

## 1. Signed contraction equation

Use the analytic support-rigidity and local spectral measure arguments in the linked review, Sections 1–3. Those arguments through the identity
\[
 (g/h)\mu|_{(0,\infty)}=\mathcal A\lambda
\]
hold for every fixed 0<q<1, with no small-q assumption. Here mu is any hypothetical positive representing probability measure, lambda is the translate by -1 of mu restricted to (1,infinity), and h(u)=u prod_{k>=0}(1+q^k/u), g(x)=sum_{a>=0} q^a B_a(x)/x^a. The support below 1 is {1-q^k:k>=0}; g/h is bounded on its positive support and above 1. The signed contraction operator A is the sum of weighted pushforwards u->q^j u with weights
\[
 (-1)^j R_j(u),\quad
 R_j(u)=\frac{q^{j(j+1)/2}}{(q;q)_j(1+(1-q^j)u)\prod_{k=1}^j(1+q^ku)}.
\]
Here R_0=1, and (q;q)_j=prod_{k=1}^j(1-q^k). The series converges absolutely in total-variation operator norm since its j-th term has norm at most c_j=q^{j(j+1)/2}/(q;q)_j.

## 2. Positive preconditioning

Let U be the weighted pushforward u->qu with weight 1/(1+qu). Its j-th power has weight D_j(u)=prod_{k=1}^j(1+q^ku)^{-1}. Define
\[
 \mathcal B=\sum_{j\ge0}b_j U^j,\quad b_j=q^j/(q;q)_j.
\]
The q-binomial products give sum b_j z^j=1/(qz;q)_infty, sum (-1)^j c_j z^j=(qz;q)_infty. For completeness, the first series satisfies (1-qz)B(z)=B(qz) by coefficient comparison; the second satisfies P(z)=(1-qz)P(qz). Iterating, with value 1 at zero, gives the products. Both series converge absolutely at |z|<=1, so the resulting bounded operators are mutual inverses.

Now B A is I+L, where L is a positive sum of contractions u->q^j u, j>=1. Its exact weight is
\[
 L_j(u)=\frac{a q^j}{\prod_{k=1}^j(1+auq^k(1-q^k))},\qquad a=u/(1+u).
\]
Indeed the j-th coefficient of B A is D_j(u) sum_{i=0}^j b_{j-i}(-1)^i c_i/[1+(1-q^i)u]. Divide the inner sum by b_j and expand the reciprocal denominator as (1+u)^{-1} sum_{l>=0} a^l q^{il}. The finite q-binomial theorem yields (q^l;q)_j=sum_{i=0}^j (-1)^i q^{i(i-1)/2}[j choose i]_q q^{il}. For j>=1 the l=0 term vanishes. The generating sum is
\[
 \sum_{l\ge1}a^l(q^l;q)_j=(q;q)_j a/\prod_{k=0}^j(1-aq^k).
\]
This identity follows by writing (q^l;q)_j=(q;q)_j times the Gaussian binomial [l+j-1 choose j]_q and applying its Pascal recurrence to the generating series (or inducting on j). Since 1-a=1/(1+u) and (1+q^ku)(1-aq^k)=1+auq^k(1-q^k), the claimed formula follows. All manipulations of the infinite operator sums are justified by absolute norm convergence.

## 3. Uniform analytic bounds on [1/3,2/3]

For q in [1/3,1/2], the first denominator factor alone gives
\[
 \sum_{j\ge1} L_j(u)\le\frac{a}{1+(2/9)au}\frac q{1-q}
 \le \frac{1}{1+2\sqrt{2/9}}<15/16.
\]
Here max_{u>0} u/(1+u+cu²)=1/(1+2sqrt(c)). For q in [1/2,2/3], q(1-q)>=2/9 and q²(1-q²)>=3/16. Keeping two denominator factors in every j>=2 term gives
\[
 \sum_{j\ge1}L_j(u)\le f(u)=\frac{a}{1+(2/9)au}
 \left(\frac23+\frac{4/3}{1+(3/16)au}\right).
\]
Direct subtraction gives
\[
 15/16-f(u)=\frac{3(30u^4+199u^3-521u^2-96u+720)}
 {16(u+3)(u+4)(2u+3)(3u+4)}.
\]
The numerator polynomial is positive on [0,1] by dropping positive terms and bounding negative terms by -521-96. At u=1+v it is 30v^4+319v^3+256v²-421v+332; the quadratic has negative discriminant and positive leading coefficient. Thus the absolute operator sum norm of L is at most 15/16, uniformly.

Consequently A^{-1}=(I+L)^{-1}B is bounded, and its coefficient expansion over contractions u->q^j u, grouped by total exponent j, converges absolutely in operator norm. Denote the grouped weights E_j(u). They satisfy the exact triangular recursion
\[
 E_0(u)=1,\qquad E_j(u)=b_j D_j(u)-\sum_{i=0}^{j-1}E_i(u)L_{j-i}(q^i u).
\]
This also proves the same E_1=R_1 and E_2=R_1(qu)R_1(u)-R_2(u) as in the original direct inversion.

For constants, (q;q)_infty>1/15 and prod_{k>=1}(1+q^k)<6 throughout q<=2/3. Both follow by monotonicity and a product of the first 12 factors at 2/3: multiply the minus product by 1-(2/3)^13/(1-2/3), and divide the plus product by that same positive factor. The latter bound uses prod(1+x_k)<=exp(sum x_k)<=1/(1-sum x_k) for a tail with sum<1. The exact integer certificate checks the two resulting rational inequalities. Hence sum b_j<15, b_j<=15 q^j, sum_{j>=1} c_j<5 (using the finite/infinite q-binomial product at z=-1), and the absolute grouped inverse mass at any u>0 is <=240.

For x>=40, use A^{-1}=I-A^{-1}(A-I) and the first denominator factors of R_j to get
\[
 \sum_{j\ge0}|E_j(x)|\le 1+240\sum_{j\ge1}R_j(x)
 \le 1+\frac{1200}{(1+x/3)^2}.
\]
Since g/h<=3/(1+x), the product is at most its value at x=40, strictly below 99/100 (checked rationally).

## 4. Exact compact-rectangle certificate

It remains to bound (g/h) sum |E_j(x)| on q in [1/3,2/3], x in [1,40]. Let J=30 and A_J(x)=sum_{i=0}^J |E_i(x)|. The recursive inequality and the L norm give an explicit tail bound. In the B tail, b_j<=15 q^j and D_j<=1. For i<=J, L_k(q^i x)<=x q^{i+k}, since a<=q^i x and denominator >=1. Summing the recurrence for j>J and isolating the terms with i>J,
\[
 \sum_{j>J}|E_j(x)|\le 48 q^{J+1}(15+x A_J(x)).
\]
The factor 48 is 16/(1-2/3). Absolute convergence already follows from the operator inversion, so this summation and isolation is legitimate.

The standalone [C++ exact interval certificate](check-class1-inverse-agent21.cpp) covers the compact rectangle by dyadic subdivision, bounding this finite prefix plus the tail. It uses signed 128-bit integer intermediates and endpoints on a fixed grid of scale 2^48, with downward and upward rounding at each arithmetic operation, range assertions, and no floating point in any decision. For g, use its first J+1 nonnegative series terms at the upper endpoints (each factor 1-(1-q^k)/x is increasing in x>=1 and q), adding the geometric tail t_J q/(1-q). For h use the lower bound (x+1)prod_{k=1}^J(1+q^k/x). For E_j, apply the exact triangular formula with interval arithmetic. Every box is accepted only when the resulting upper bound is below 99/100; otherwise bisect the longer relative parameter range (coarse boxes are split without evaluation to keep intermediates small).

Local exact execution, compiled without disabling assertions:
```
g++ -O3 -std=c++17 check-class1-inverse-agent21.cpp -o check
./check
certified boxes=766 splits=765 depth=14 max_scaled_bound=275084040542728 scale=281474976710656
```
The rational max is about 0.9773. All comparisons establishing the theorem are exact; the decimal is merely descriptive. Together with the x>=40 bound this proves
\[
 \sup_{1/3\le q\le2/3,\ x\ge1} \frac{g(x)}{h(x)}\sum_{j\ge0}|E_j(x)| < 99/100.
\]
For q<=1/3 the previous analytic bound 15/16 applies.

## 5. Consequence for the representing measure

Translate the inverse weighted contraction by 1, defining T_j:x->1+q^j x with weights (g/h)E_j(x). The bound above controls the **absolute sum of the grouped affine terms**, not merely the norm of their signed sum. Hence the positive base measure beta=mu restricted to (0,1] is carried by the countable set {1} union {1-q^k:k>=1}. If gamma=mu|(1,infinity), the equation gives gamma=T(beta+gamma). On positive allowed inputs the absolute inverse sum is finite and g/h bounded; on inputs above 1 its absolute norm is <1. Thus gamma=sum_{l>=1} T^l beta as an absolutely convergent expansion over affine histories. If beta=0 then gamma=0, contradicting first moment 1. Every history's endpoint is an integer polynomial in q, of the type described in the linked review. Select a positive base atom, follow T_0 exactly m times and T_2 once. Its weight is negative if the quadratic 1+(1-q²)(m+1-q)-q²(1-q)²(m+1-q)² is negative, because the sign numerator of E_2 has exactly one positive root. The endpoint history is unique for transcendental q, and is also unique when the absolute constant coefficient A of the primitive integral minimal polynomial exceeds m+3 (the bounded-low-digit divisibility lemma in the previous review). A negative atom contradicts positivity.

For q=17/26 take m=13. The quadratic equals -149475041/308915776<0, and A=17>16. On each compact [delta,2/3], one common m works uniformly since q²(1-q)² has a positive minimum and the linear coefficient is bounded. Then any possible rational exception p/r must have p<=m+3, r<=p/delta. This proves the claimed finite-exception statement.

**Status:** exact mixed analytic/finite-arithmetic proof, new companion pending independent review. This substantially enlarges the disproof interval, not a new original question or a verified-count increment. The general q>2/3 subunit problem and possible small-numerator rational exceptions remain open.
