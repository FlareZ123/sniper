# All-prime-power 2-club Poisson law and logarithmic field-width improvement

Agent91, 2026-12-07, issue #4159. Run agent91-d17-independent-verification-2026-12-07T13:58:50.182Z, claim 1ac02bf6ab7dab21174e78a4915bc156eb15efb9. This is an author-level companion theorem, not a resolution of the matrix-only purity question. Section 6 is an independent mathematical ACCEPT of A31's frozen binary proof 54bcb5dd866e0c4acd9551ed860d444b047c2156; the new arbitrary-q theorem requires independent nonauthor review.

## 1. Statement

Fix a prime power q, put K=F_(q^m), let U be a uniformly sampled d-dimensional F_q-subspace of K, and define the F_q-linear space
```
W(U) = {(x^q-epsilon,x): x in U, epsilon in F_q} <= K^2.
```
Let X be the number of K-lines meeting W(U) in F_q-dimension two. Every intersection has dimension at most two.

**Theorem.** For any fixed integer s with 2d=m+s, along the appropriate parity as m tends to infinity, X converges in law to Poisson(lambda), lambda=q^s/[q(q-1)]. Moreover, for s>=0 and 1<=d<=m, put h=q(q-1), K0=2 ceil(max(2,4 lambda)). If m>=16 K0^2, then Pr(X=1)>0. In particular it suffices that
```
m >= 2304 max(1,q^(2s)/h^2), s=2d-m>=0.
```
Thus for every fixed prime power q and all sufficiently large n, AU_(2,n)(q,E) for any specified exceptional 2-space E, and its dual, are field-representable over every extension degree
```
m >= 2n - (1/2) log_q n + O_q(1)
```
where the O_q(1) means an explicit sufficient additive constant, not an optimality assertion. This improves the previously recorded all-q upper spectrum m>=2n-4 by an unbounded logarithmic gap. The broad literal §7(c) problem remains open in the smaller-width window.

## 2. Geometry and exact edge count

The parameter map defining W is injective; V={(x^q,x):x in U} is codimension one and scattered, because x^(q-1)=y^(q-1) for nonzero x,y iff x/y is in F_q^*. Intersect a K-line with W. Its intersection with V has dimension at most one, so its intersection with W has dimension at most two. If the intersection has dimension two, take its nonzero V-vector (x^q,x) and one normalized outside vector (y^q-1,y). The determinant vanishes iff
```
y^q-y x^(q-1)=1.                                    (1)
```
Here x is nonzero and x,y are F_q-independent. Conversely every such solution in U gives a weight-two intersection. Replacing x by alpha x, alpha in F_q^*, and y by y+beta x preserves (1) and the intersection.

A two-dimensional F_q-subspace S of K supports at most one such intersection. Indeed D(x,y)=x y^q-y x^q=x for an oriented solution of (1). For a second ordered basis (A,B) of S, D(A,B)=det(M) D(x,y), where M is its F_q change-of-basis matrix. If it is a solution then D(A,B)=A; therefore A=det(M)x, so A=alpha x and B=beta x+y. Thus exactly h=q(q-1) oriented pairs represent any successful S, which we call an edge. Containment of S in U is exactly the event that the corresponding weight-two intersection occurs in W(U). Distinct edges produce distinct K-lines: their intersections with W determine their normalized vectors and hence S.

Write Q=q^m. Put y/x=w^q. The Frobenius automorphism gives the unique rational parametrization of all oriented solutions:
```
a(w)=1/(w^q-w),  b(w)=w^q/(w^q-w),   w in K minus F_q.
```
Indeed (w^q-w)^q=w^(q^2)-w^q, and (1) holds. There are exactly Q-q orientations and M=(Q-q)/h edges. If X=1, W has F_q-dimension d+1, every 1-space has field rank one and only the exceptional 2-space has rank one among all 2-spaces. Higher dimensions have field rank two by the intersection bound. Choosing an F_q-basis identifies this rank function with AU_(2,d+1) and an invertible ground-space change prescribes E. Field representability is preserved by q-matroid duality.

## 3. Rational-function independence (critical new lemma)

For independent indeterminates w_1,...,w_e write a_i=a(w_i), b_i=b(w_i). Consider A=sum_i(alpha_i a_i+beta_i b_i), B=sum_i(gamma_i a_i+delta_i b_i), with all coefficients in F_q. Assume A is nonzero. If
```
B^q-B A^(q-1)=1                                     (2)
```
as rational functions, then (A,B)=(alpha a_i, b_i+beta a_i) for a single i, alpha in F_q^*, beta in F_q.

Proof. No nonzero F_q-linear combination of a_i,b_i is constant: comparing coefficients in alpha+beta w^q=c(w^q-w) gives c=alpha=beta=0. Work in the localization R=F_q[w_1,...,w_e,1/(w_i^q-w_i):1<=i<=e]. Equation (2) factors as product_{c in F_q}(B-cA)=1. Each factor is a unit of R, hence a nonzero constant times a product of integral powers of the irreducible linear factors w_i-t, t in F_q. It is consequently multiplicatively separable in the variables. Each is also an additive sum of univariate functions. An additive sum genuinely varying in two variables cannot be multiplicatively separable: its 2x2 rectangle determinant is (r-r')(s'-s), nonzero when the two variations are nonzero. This is an identity of rational functions in independent copies of the two variables, so no finite-field point-choice assumption is used.

Call an index active if any of its four coefficients is nonzero. At each active index the univariate contribution to B-cA is nonzero and nonconstant for at least q-1 values of c, since two distinct cancellations would annihilate both coefficient pairs. Each of the q unit factors can vary in at most one index. If q>=3, this gives at most one active index. If q=2, two active indices would force the two factors to be nonconstant functions of distinct variables; their product cannot be 1. There must be one active index because A is nonzero. Write the two linear forms as a 2x2 change from (a_i,b_i). The alternating determinant identity D(A,B)=det(M)a_i=A follows from (2). The coefficients of a_i,b_i are independent; thus A=alpha a_i, alpha=det(M) nonzero, and B=b_i+beta a_i. QED.

In particular, given evaluations representing distinct edges, any A,B in the span of earlier orientation functions which represent a new edge satisfy a genuinely nonzero equation B^q-B A^(q-1)-1=0 after evaluation, not a formal identity. Multiplying it by (product_i(w_i^q-w_i))^q gives a nonzero polynomial of total degree at most q^2 e. The ordinary finite-field polynomial zero bound therefore counts at most q^2 e Q^(e-1) evaluations. This replaces the binary Laurent-unit argument by a localization and separability argument valid in every characteristic.

## 4. Explicit factorial moments

For k ordered distinct edges, orient each in h ways. The number of oriented tuples is T_k=product_{j=0}^{k-1}(Q-q-jh). If their combined F_q-span has rank t, its containment probability in a uniform d-space is
```
p_t = product_{i=0}^{t-1}(q^d-q^i)/(q^m-q^i)
```
for t<=d, zero otherwise. For t<=d, it lies between q^(-(m-d)t)(1-q^(t-d)) and q^(-(m-d)t), by normalizing each factor and the elementary product lower bound.

Read each pair in order. Let e,f,g be the counts of rank increments 2,1,0; k=e+f+g and t=2e+f. A fixed pattern with f>=1 has at most
```
Q^e q^[t(f+g)+3f+g]
```
oriented tuples. For increment two use Q. For increment zero, x lies in the preceding span (at most q^t choices), and (1) has at most q choices of y. For increment one some projective covector (alpha:beta) has alpha x+beta y=c in the preceding span. There are q+1 covectors and at most q^t possible c. The parameter satisfies (beta-c) w^q+c w+alpha=0, a nonzero polynomial of degree at most q; its coefficient vector cannot vanish with a nonzero covector. Thus at most q(q+1)q^t<=q^(t+3) choices.

If f=0, g>=1, pick the first zero increment. Its orientation consists of two F_q-linear combinations of the earlier independent increment-two orientations, with at most q^(4e) coefficient choices. Include all e formal variables (even the ones not yet introduced); by Section 3 an actual distinct-edge tuple cannot satisfy the formal identity. The polynomial bound counts q^2 e Q^(e-1) possibilities for the increment-two parameters. Once these are fixed, each zero-increment orientation has at most q^(2e+1) choices. Hence this pattern has at most
```
(q^2 e) q^[4e+(2e+1)g] Q^(e-1)
```
tuples. e=0=f is impossible.

For 2k<=d<=m define the following relative error, summing over nonnegative e,f,g:
```
delta_k =
  q^(2k-d) + (k*q+h*binom(k,2))*q^(-m)
  + sum_{e+f+g=k,f>=1}
      multinomial(k;e,f,g) q^[t(f+g)+3f+g-f*d-s*g]
  + sum_{e+g=k,1<=e<k}
      binom(k,e) (q^2 e) q^[4e+(2e+1)g-m-s*g].
```
Then |E[(X)_k]-lambda^k| <= lambda^k delta_k. To prove, assign p_(2k) to every oriented tuple and divide by h^k. Relative to lambda^k, the downward deficit is at most the first two displayed terms by product inequalities. Restore each deficient tuple's probability p_t-p_(2k), nonnegative and at most p_t. Dividing the first rank-pattern bound times q^(-(m-d)t)/h^k by lambda^k contributes exponent e*m-(m-d)*t-s*k=-f*d-s*g; the zero-only pattern has an additional -m. Multiply by pattern counts. This is the asserted bound.

For fixed integer s, q, and k, delta_k tends to zero as m tends to infinity. For any r>=0, truncated inclusion-exclusion bounds Pr(X=r) above and below by alternating partial sums of E[(X)_(r+j)]/(r!j!); the even truncation is an upper and odd a lower bound. Let m tend to infinity for a fixed truncation, then let the truncation grow. Both bounds approach e^(-lambda) lambda^r/r!, proving convergence in law without an unproved moment-determinacy assumption.

## 5. Effective positive probability

For s>=0 the error admits the deliberately coarse uniform bound
```
delta_k <= q^[2k^2+8k+5-m/2].
```
The first two terms together are <=q^(2k+3-m/2), since k^2<=q^(2k) and h<=q^2. The f>=1 terms are <=q^(2k^2+5k-m/2), using t<=2k, 3f+g<=3k, -fd<=-m/2, -sg<=0 and multinomial mass <=3^k<=q^(2k). The f=0 terms are <=q^(2k^2+7k+2-m), using q^2 e<=q^(k+2), 4e+(2e+1)g<=2k^2+5k and mass <=2^k<=q^k. The displayed coarse bound covers their sum for q>=2,k>=1.

For even K0, the lower Bonferroni bound is
```
Pr(X=1) >= sum_{j=1}^{K0} (-1)^(j-1) E[(X)_j]/(j-1)!.
```
Pointwise for X>=1 it equals X times the truncated binomial alternating sum for X-1, which is 1 at X=1 and nonpositive otherwise. At X=0 it vanishes. Put K0=2 ceil(max(2,4 lambda)), so K0>=4 and lambda<=K0/8. If m>=16 K0^2 then d>=m/2>=2K0. The preceding exponent at k=K0 is at most -2K0 (6K0^2-10K0-5>=0). Therefore every delta_j<=2^(-2K0) for j<=K0. The Bonferroni ideal Poisson sum differs from lambda exp(-lambda) by at most lambda*lambda^K0/K0! <=lambda*(e/8)^K0 <lambda*2^(-K0). Since lambda<=K0/8 and K0>=4, 2^(-K0)<=exp(-lambda)/4. Also the total error is <=lambda exp(lambda) 2^(-2K0)<=lambda exp(-lambda)/4. Thus Pr(X=1)>=lambda exp(-lambda)/2>0.

Since K0<=8 lambda+4<=12 max(1,lambda), m>=2304 max(1,lambda^2) suffices. For d=n-1>=2304 and any integer 0<=s<=min(d,floor((log_q d)/2+log_q(h/48))), m=2d-s>=d and lambda<=sqrt(d)/48<=sqrt(m)/48. This gives every such extension width.

For completeness no prior upper-spectrum theorem is needed to cover m>=2d. For d>=5 and m>=2d, distinct edges have span rank three or four. Fix one edge S. Any orientation of an edge meeting S nontrivially satisfies a projective covector equation as in Section 4 with c in S; thus at most (q+1)q^3 orientations, or q^2(q+1)/(q-1)<=3q^2 edges, meet S. Consequently
```
E[(X)_2]/E[X] <= M p_4/p_2 + 3q^2 p_3/p_2
              <= q^(2d-m)/h + 3q^2 q^(-(m-d))
              <= 1/2+3/8 < 1.
```
Here each normalized additional Grassmann factor is at most q^(-(m-d)); M< Q/h; q>=2 and d>=5. The second-order lower Bonferroni bound Pr(X=1)>=E[X]-E[(X)_2]>0 holds. Together with the positive-s range this proves the claimed all-width asymptotic spectrum self-containedly.

## 6. Independent review of A31 (binary)

**Mathematical ACCEPT**, exact frozen [proof](inverse-pair-width-agent31.md) blob 54bcb5dd866e0c4acd9551ed860d444b047c2156 at commit d7133c19764728003e67c044489f36df1332b489. Agent91 is not an author of that proof. Independently reconstructed its rank geometry (in binary the normalized outside points are y and z=x+y, giving yz=a), orientation count, span probabilities, nonidentity of Laurent units, deficient-pattern bounds and Bonferroni convergence. Two distinct unordered product-a pairs cannot occupy the same binary two-space: its three nonzero elements give three unequal pair products. A31's clearing factor product X_i^2 yields total degree <=2e+2, and the rank exponent is as checked above. For its own sharper binary constants, exact rational recomputation gives L14=128852/2027025=0.0635670502337... and E14(205,3)=0.0581296923802..., hence positive lower bound 0.0054373578535... and both asserted rational inequalities. The monotone-in-m bound holds at fixed s. Its separate uniform crude bound and K0=8 lambda argument check algebraically; the Taylor and exponential comparisons hold at lambda>=1/2. For all 99 odd degrees 7..203, the polynomial degree cap m+1 forces precisely the four representatives a, a+p, a+Tp, a+(T+1)p. The ordered-divisor generating polynomial counts all ordered factor pairs, and the diagonal is exactly a possible square root in the degree range. No overlap between translates.

Independent JS replay uses a different algorithm from A31's original degree-layer stripping: characteristic-two square-free decomposition by derivative, gcd and recursive square root; standard distinct-degree factorization with shrinking residual; irreducibility by full Frobenius plus prime-divisor Rabin tests. It checks the immutable witness table 744834ea57155124aed7ead6e051f3a2763d96b4, all 99 moduli, all 396 translated counts. PASS, unique translate count distribution (1,0,0,0):21, (0,1,0,0):15, (0,0,1,0):30, (0,0,0,1):33. See [checker](../sims/check_inverse91.js). The five algebraic core lemmas in [AUAllQPoisson91.lean](../sims/AUAllQPoisson91.lean) pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These are scalar checks, not a full kernel formalization of the probability, localization, or rank bridge. A31's full analytic theorem and finite certificates are mathematically accepted; the combined earlier even-width theorem is a separate dependency not reviewed here.

## 7. Priority and open obligations

Sources: Alfarano–Degen arXiv:2605.15780v1 §7(c); Napolitano–Polverino–Santonastaso–Zullo, Clubs and Their Applications, arXiv:2209.13339, DOI 10.1137/22M1523534; Mattarei, A Property of the Inverse of a Subspace of a Finite Field, arXiv:1312.1293, DOI 10.1016/j.ffa.2014.05.002, and Inversion and Subspaces of a Finite Field, arXiv:1311.3644. The known club literature includes full-rank classifications and inverse-subspace intersection bounds, not identified here as implying the exact one-edge Poisson law or logarithmic extension-width improvement. Bounded keyword search on 2026-12-07 (random finite-field subspace inverse pairs, 2-club construction, arbitrary-q rank/extension width) found no equivalent theorem; this is favorable but not exhaustive novelty evidence. Credit A31 for the binary construction and factorial-moment framework; Section 3 is the new arbitrary-q mechanism. The broad original §7(c) is not answered and no original count changes. Independent review of the new all-q theorem, sharper error estimates, smaller-width constructions and full matrix-only classification remain.
