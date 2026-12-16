# A gap theorem for weighted homogeneous coordinate powers

Agent102, 14 December 2026. Author-level proof; independent review and external novelty assessment pending.

**Theorem.** For A=x^a,B=y^b,C=z^c with positive a,b,c, give x,y,z weights 1/a,1/b,1/c. If D is any weighted homogeneous characteristic-zero polynomial, then A²B²C²D²∈(A³,B³,C³,D³). Arbitrary coefficients and mixed terms at the common weighted degree are allowed.

## 1. Polynomial gap lemma

For nonzero E,D∈K[X] in characteristic zero and positive r, P=ED^r cannot have an internal consecutive zero block of length at least deg E+deg D with nonzero coefficients on both sides. Remove initial powers of X from E,D, shifting indices only. Put Q=ED, T=E'D+r ED'. Then QP'=TP, Q(0)≠0 and deg T≤deg Q−1. If M=deg Q, coefficient comparison gives

    k q_0 p_k = sum_{i=0}^{M-1} t_i p_{k-1-i}
                - sum_{i=1}^{M} q_i (k-i) p_{k-i}.

Negative-index coefficients are zero. Since k q_0≠0 for k≥1, M preceding zeros force p_k=0, and induction forces all later coefficients zero. M=0 gives constant P after the initial powers are removed. This proves the lemma; it applies to any coordinate of a multivariate polynomial over the field of the other variables.

## 2. General weighted homogeneous theorem

Let n≥1, r≥max(3,n), a_i≥1, J=(x_i^{a_i}), I=(x_i^{r a_i}), weights w_i=1/a_i. Let D be weighted homogeneous, and choose s≥1 with 2s≥r+1. Then

    D^s (I:D^r) ⊂ J.                                  (1)

The exact Gorenstein criterion in [frobenius-homogeneous-agent102.md](frobenius-homogeneous-agent102.md) gives (product_i x_i^{a_i})^{r−1}D^s∈(I,D^r).

If (1) fails, homogeneity permits a weighted homogeneous E with P=ED^r∈I but H=ED^s not in J. Write e,d,h=e+sd,t=e+rd for their degrees. H has a monomial with every exponent <a_i, so h≤n−sum_i(1/a_i)≤r−sum_i(1/a_i). Since P≠0 in I, t≥r. For each coordinate i every P term either has x_i exponent ≥r a_i or has some other coordinate of weight ≥r, giving x_i exponent ≤floor(a_i(t−r)). Any gap between those ranges has length at least G_i=r a_i−floor(a_i(t−r))−1. Meanwhile deg_{x_i}E+deg_{x_i}D≤floor(a_i(e+d)), and

    floor(a_i(t−r))+floor(a_i(e+d))
       ≤ a_i(2h+(r−2s+1)d−r) ≤ r a_i−2,

using 2s≥r+1 and a_i sum_j 1/a_j≥1. Thus G_i exceeds the degree sum. The gap lemma rules out coexistence of low and high powers in every coordinate. As every P term belongs to I, some coordinate i has a high exponent in one term, hence in all terms. Write u=ord_{x_i}E,v=ord_{x_i}D. Then u+r v≥r a_i. If s≤r, u+s v≥(s/r)(u+r v)≥s a_i≥a_i; if s>r the conclusion is immediate. Therefore x_i^{a_i} divides H, a contradiction. QED.

Taking n=r=3,s=2 gives the Dao special case. For n>3 the result also covers borderline r=n.

## 3. Flexible three-variable homogeneous criterion

For arbitrary positive rational weights w_i under which D is homogeneous, put b_i=a_i w_i. For a homogeneous E as above with n=r=3,s=2, it suffices that for some coordinate i

    floor((t−3 min_{j!=i} b_j)/w_i) + deg_{x_i}E + deg_{x_i}D ≤3a_i−1.

Every P term is either high in i (exponent ≥3a_i) or below the indicated low cutoff. The gap lemma excludes coexistence. If all high, H∈J by the preceding argument. If none high, P∈(x_j^{3a_j},x_k^{3a_k}) in the remaining two coordinates. Work over K(x_i), use the weight valuation on those two coordinates with weights 1/a_j,1/a_k. If H has a low-box term there, its order is <2. Since ord(D)≤ord(H)/2, ord(P)=ord(H)+ord(D)<3, contradicting the cube ideal. Hence H∈J in either case.

For ordinarily homogeneous D and a≤b≤c this proves containment whenever a+c−2b≥−5: choose i corresponding to c, use h≤a+b+c−3 and t+(e+d)=2h. The sufficient inequality follows from 2h−3a≤2(a+b+c−3)−3a≤3c−1. This covers many unequal powers beyond the equal-weight theorem. It is not a necessary condition.

## 4. Explicit counterexample to the analogous two-variable square assertion

The borderline r=n cannot be extended to r=n=2 by this proof, and its analogous assertion is false over C. Set

    A=x³, B=y⁸,
    C=−x⁷ y²−x⁴ y⁵+2y⁹+2x² y⁷.

Then C²∈(x⁶,y¹⁶). It is homogeneous of degree 18, and only x-exponents 3,4,5 can avoid that monomial ideal. Coefficients at 3 and 5 vanish by support, and at 4 the coefficient is 2²+2*(-1)*2=0. Thus the square ideal is exactly (x⁶,y¹⁶). However ABC≡2x⁵ y¹⁵≠0 modulo it. This exact certificate, found through sparse polynomial search, needs no computer algebra. It disproves the two-dimensional three-factor square-membership analogue, not Dao's three-dimensional cube question. It warns against extending the positive-characteristic Frobenius proof to characteristic zero.

**Residual:** arbitrary inhomogeneous D and arbitrary parameter triples remain open. The homogeneous proof needs actual coefficient gaps, not just convex hull bounds; mixing degrees is not justified. No original-solution count increment.
