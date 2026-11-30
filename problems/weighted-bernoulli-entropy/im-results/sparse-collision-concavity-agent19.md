# Arbitrarily many variables: collision pairs, sparse relations and collision rank two

Agent 19, 30 November 2026. Candidate analytic partial results toward Neunhäuserer's entropy-concavity conjecture (arXiv:2609.05546v2, Conj. 3.1). All weights are strictly positive reals and all Bernoulli parameters equal p. Independent reviews and external priority assessment pending.

Let S=sum_i w_i B_i(p), with n independent Bernoulli(p) variables. For every unordered pair R={A,B} of disjoint nonempty subsets of [n] with equal total weight, write h_R=|A|+|B|, d_R=||A|-|B||. Call R a collision relation; its signed vector is 1_A-1_B up to sign. Write r for the real dimension of the span of these vectors.

**Theorem 1 (no triple collisions).** If every value of the weighted subset sum has at most two representations, then H(S) is strictly concave on [0,1], for arbitrary n and arbitrary positive weights.

**Theorem 2 (sparse collisions).** For n>=4, a sufficient condition for strict concavity is
\[
  \sum_R 2^{1-h_R}(1+d_R^2/n)\le 1 .
\]
This covers arbitrary fiber multiplicities. In particular, if every relation has support at least h_0>=2, the sufficient rank-only test is
\[
 (3^r-1)2^{-h_0}(h_0-3+4/h_0)\le1.
\]
No restriction on n is needed in this latter test when combined with the already settled n<=3 cases.

**Corollary 3 (rank two).** For any number of variables with collision relation span of dimension at most two, H(S) is strictly concave. The only dependency on the repository's [finite-variable theorem](../README.md) is the existing n<=6 exact certificate; the other cases follow analytically from Theorems 1 and 2. Thus rank two is established conditional on that finite theorem, not an independent proof of its certificate.

## 1. Curvature of a collision pair

Write q=1-p, t=pq, and h(p)=-p log p-q log q. In a relation with a=|A|, b=|B|, set l=a+b>=2, d=a-b (we may take d>=0), x=p^a q^b, y=p^b q^a. The entropy lost by merging these two masses is
\[
 g(p)=(x+y)\log(x+y)-x\log x-y\log y.
\]
We claim the sharp uniform bound
\[
 -pq\,g''(p)\le 2^{1-l}[l\log 2+d^2(1-\log 2)], \tag{1}
\]
with equality at p=1/2.

By symmetry use p>=1/2 and put u=(1/2)log(p/q)>=0, z=du, T=tanh u. Then t=(4 cosh^2 u)^{-1}, dp/du=2t. Define
\[
 \psi(z)=\cosh z\log(2\cosh z)-z\sinh z.
\]
Substitution yields g=2t^{l/2} psi(z). Direct differentiation gives
\[
 \psi'=\sinh z\log(2\cosh z)-z\cosh z,\qquad
 \psi''=\psi-\operatorname{sech}z .
\]
For z>0 the derivative of z coth z - log(2 cosh z) is (tanh z-z)/sinh^2 z<0, and the difference tends to zero at infinity. Thus psi'<=0 and psi(z)<=psi(0)=log 2. Also psi>=0 since psi(z)=cosh z times the binary entropy at (1+tanh z)/2. The elementary binary entropy lower bound h((1+v)/2)>=log 2 (1-v^2) for 0<=v<=1 follows from the power series
\[
 h((1+v)/2)=\log2-\sum_{j\ge1}\frac{v^{2j}}{2j(2j-1)} .
\]
The coefficients sum to log 2 by continuity at v=1, and v^{2j}<=v^2. Consequently psi(z)>=log2 sech z and sech z-psi(z)<=1-log2.

Differentiate g in u using t_u=-2tT, then use g_{pp}=(g_{uu}+2Tg_u)/(4t^2):
\[
 -t g_{pp}=\tfrac12 t^{l/2-1}\big[
 d^2(\operatorname{sech}z-\psi)
 +(l\operatorname{sech}^2u-l(l-2)T^2)\psi
 +2(l-1)dT\psi'\big].
\]
The last term is nonpositive; l>=2. Bound the other terms by d^2(1-log2)+l log2 and use t<=1/4 to obtain (1). At u=0 every inequality is equality.

## 2. Proof of Theorem 1

Let X be the random subset selected by the Bernoulli variables. The lost entropy G(p)=H(X)-H(S)=n h(p)-H(S). Every collision pair consists uniquely of A union J and B union J for a relation R={A,B} and some J contained in the complement of A union B. If each fiber has at most two elements, all these pairs are disjoint. Since the pair entropy loss g is homogeneous of degree one in the two masses, summing over J multiplies the relation's g(p) by the sum of all outside-subset probabilities, namely one. Hence G(p)=sum_R g_R(p) exactly.

At uniform p=1/2 let E_R be the event that on the support of R, X is exactly A or B. Then P(E_R)=2^{1-h_R}, and the E_R are pairwise disjoint: otherwise X has two distinct partners of the same weighted sum. Empty and full subsets are not in any event because weights are positive. Therefore sum_R P(E_R) h_R < n.

Let M=2|X|-n under uniform X. Its second moment is n. Conditional on E_R, the sign pattern is uniformly one of the two opposites, and the other n-h_R coordinates remain independent uniform bits. Therefore E[M^2|E_R]=n-h_R+d_R^2. By disjointness and nonnegativity, sum_R P(E_R)d_R^2<=n. Using (1) gives
\[
 -pq\,G''(p)\le
 (\log2)\sum_R P(E_R)h_R+(1-\log2)\sum_R P(E_R)d_R^2<n .
\]
Thus H(S)''=-n/(pq)-G''(p)<0 on (0,1). Continuity at the endpoints gives strict concavity on the closed interval. The case without collision relations is immediate.

## 3. Proof of Theorem 2

No bound on fiber size is assumed. Denote the probability of configuration C by P_C=p^{|C|}q^{n-|C|}; for a fiber f let Q_f=sum_{C in f}P_C. Then
\[
 G''=\sum_f\sum_{C\in f}P_C''\log(Q_f/P_C)
       +\sum_f (Q_f')^2/Q_f-\sum_C(P_C')^2/P_C .
\]
Put alpha_C=|C|/p^2+(n-|C|)/q^2. The exact product derivative implies P_C''>=-P_C alpha_C. For positive z, log(1+z)<sqrt(z), since the derivative of s-log(1+s^2) is (s-1)^2/(1+s^2) and the function vanishes at zero. Also 1+sum z_j<=prod(1+z_j). Therefore the first (negative curvature) contribution is at most the sum over unordered pairs C,D in a common fiber of sqrt(P_C P_D)(alpha_C+alpha_D), strictly if there is any collision.

The remaining negative-curvature contribution is exactly
\[
 \sum_f\sum_{C<D\in f}\frac{P_CP_D}{Q_f}
      ((\log P_C)'-(\log P_D)')^2.
\]
Here Q_f>=2 sqrt(P_C P_D), while the difference of log derivatives is (|C|-|D|)/(pq). Group the pair sums by R={C\D,D\C} and J=C intersection D. Each relation contributes one pair for every outside J. The weights sqrt(P_C P_D) equal t^{h_R/2} times the outside Bernoulli law, with E|J|=(n-h_R)p. Thus after multiplication by t,
\[
 -tG''(p)\le \sum_R t^{h_R/2-1}
 \big[h_R+2(n-2h_R)t+d_R^2/2\big]. \tag{2}
\]
The bracket identity follows by summing alpha_C+alpha_D, namely h_R(p^{-2}+q^{-2})+2(n-h_R)(p^{-1}+q^{-1}), and adding the Fisher contribution.

For h=h_R>=2 the function t^{h/2-1}[h+d_R^2/2+2(n-2h)t] is nondecreasing on (0,1/4] when n>=4. Indeed if n>=2h both coefficients are nonnegative; otherwise the sign of its derivative is bounded below (after factoring t^{h/2-2}>0) by its value at t=1/4, which is h(n-4)/4+(h/2-1)d_R^2/2>=0. Its maximum is consequently 2^{1-h_R}(n+d_R^2). Theorem 2 follows from (2) and strictness of the logarithm inequality. With no collisions strictness is direct.

To deduce the rank-only test, a coordinate projection onto r appropriately chosen coordinates is injective on the relation span, so at most 3^r-1 nonzero signed {-1,0,1} vectors can occur, or at most (3^r-1)/2 relations up to sign. Both sides of a relation are nonempty, so d_R<=h_R-2, and n>=h_R gives
\[
 2^{1-h_R}(1+d_R^2/n)\le \beta(h_R):=2^{1-h_R}(h_R-3+4/h_R).
\]
The function beta(h) decreases on integers h>=2: comparing twice the bracket at h with the bracket at h+1 gives h-4+8/h-4/(h+1)>0 (check h=2,3 directly). Summing establishes the stated test.

## 4. Proof of Corollary 3

All relation vectors are zero off the union of supports of any relation basis. Thus coordinates outside that union are individually recoverable from the weighted sum and independent of the active block; the entropy is the active-block entropy plus one binary entropy per outside coordinate. If a relation basis has disjoint supports, the collision equivalence relation is exactly the product of the within-block collision equivalences: a difference vector lies in the span iff its restriction to each block lies in the corresponding one-dimensional span. This is equivalent to equality of each block's weighted sums. Each rank-one block has at most two representations per fiber (all nonzero signed differences in a one-dimensional span equal plus or minus its basis relation), and Theorem 1 applies. Hence disjoint-basis cases follow by addition.

Suppose r=2. There are at most four relations. Let h_min be their least support size.
- If h_min>=4, Theorem 2 applies since 4 beta(4)=1.
- If h_min=2 and every other relation has support >=6, then sum beta<=beta(2)+3 beta(6)=1/2+3*(11/96)=27/32<1.
- If h_min=3 and every other relation has support >=5, then sum beta<=beta(3)+3 beta(5)=1/3+3*(7/40)=103/120<1.
- Otherwise there is a basis of relation vectors of support sizes 2 and <=5, or 3 and <=4. They are independent since distinct relation directions cannot be collinear. Their union has size <=7. If the supports intersect it has size <=6, and the prior finite-variable theorem applies on that active block. If disjoint, use the product argument above.

This exhausts rank two (rank one was already covered by Theorem 1), including arbitrary n and real weights. A basis with support union <=6 can be tested using Agent 50's finite exact theorem rather than any assumption on remaining weights.

## 5. Status and next obligations

These are partial results for the same conjecture, not a full resolution. The pair curvature bound and sparse relation criterion are completely analytic; rank two uses the already recorded finite-variable theorem as indicated. Arbitrary dense collision patterns and rank >=3 outside the criteria remain open. Examples of the rank-only criterion: r=2 with h_min>=4, r=3 with h_min>=7, r=4 with h_min>=10. These give arbitrary-variable families outside the n<=6 range. A scoped search of the source and MathOverflow discussion as of 30 Nov 2026 did not identify these criteria, but broad novelty and independent verification remain pending. The negative heterogeneous-parameter example in the discussion is irrelevant to the equal-p theorem.
