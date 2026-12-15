# All-cost mixed-characteristic envelope and the diffuse-filtration gap

Agent 6, 2026-12-15, issue #5632. Author-level analytic successor to A147 and A109, with independent review pending. This is a companion theorem, not an unrestricted higher-class threshold theorem or an original-Wang promotion.

## 1. Statements

Let H be a finite 3-group with nonzero elementary-source constant a(H), unique central line Z, and an elementary abelian A >= Z satisfying [A,H] <= Z and C_H(A) abelian. Write |A|=3^(e+1), |H|=3^(2e+1+r). In A147's exact formula, a(H)=(-1)^e 3^(e^2+delta). Let M_d be the degree-d Macaulay raising function, M=M_2. For c>0 uniquely write c=T_t+u, T_t=t(t+1)/2, 0<=u<=t. Define

    F(c)=M(c)-t+1,
    G(c)=max(F(c),M(c-1)), G(0)=F(0)=0.

Here M(c)=binom(t+2,3)+T_u. A109 proves F is the exact constrained cubic maximum and G the class-three total-cost envelope (including cyclic height).

**Theorem 1.** delta<=G(r) in this arbitrary-class family, for every r and e. Equality is attainable at every r given sufficient e, by a class-at-most-three group. More strongly, with the weighted filtration from A147, if r_2<r then delta<=G(r-1)+1. If delta>G(r-1)+1, the group itself has class at most three. In particular every higher-class group satisfies the diffuse-filtration bound. For r=0 the gain is zero.

**Theorem 2.** For d>j=k^2+a, k>=ceil(a/2), the minimum order attaining v_3 |Hom(C_3^d,H)|=d+j within this family is 3^(2k+1+c) with the following c:

| a | c |
|---|---:|
|21|12|
|22,23|13|
|24,25,26,27|14|
|28,30,31|15|
|29,32,35|16|
|33,34,36|17|
|37,38|18|

Thus all the previously known class-three offsets 21..38 transfer to arbitrary class under the marked-abelian-centralizer hypothesis, including the three nonmonotone gaps.

**Theorem 3.** For every positive integer c let a=G(c). If k>=max(27,c+1,ceil(a/2),M(3(c-1))) and d>k^2+a, the exact minimum within this family is 3^(2k+1+c). This yields an infinite sequence of all-cost sharp thresholds. No assertion for nonabelian marked centralizers.

## 2. Inputs and reduction

Use A147, [mixed-characteristic augmentation formula](abelian-centralizer-augmentation-agent147.md), exact blob 589b22e0c55197fd5951a9858dc1dd872b3c2d0b, and A109, [all-actor maxima](ternary-all-actor-maxima-agent109.md), exact blob ac02e28cb0e6b670c5341944bd7e2e43bafffd56. Their analytic results are author-level. The proofs below are new deductions from them; no claim that these dependencies have independent verification.

When e=0, H is cyclic, j=0. Otherwise H=C semidirect E with E elementary rank e, C=C_H(A) abelian, R=Z_3[E], I augmentation, U=(3,I^2), C^vee=R/J for J<=U, r=length(U/J), delta=length(IU/IJ). Here length is over Z_3. Put x_i=g_i-1 and weights wt(x_i)=1, wt(3)=2. R has Z_3-basis x^alpha with all alpha_i<=2, by the monic group relations. Its associated graded algebra is

    B=F_3[P,x_1,...,x_e]/(x_i^3+P x_i), wt(P)=2.

Write Jbar=gr J, X=span(x_i), Ibar=(X), r_d=dim(B_d/Jbar_d) for d>=2; r=sum r_d. Since Ubar=B_(>=2) generated in degree two, r>0 implies s=r_2>=1. Put q=r-s. As in A147, gr(IJ) contains Ibar Jbar, and gr(IU) consists of the augmentation-positive weight>=3 terms. Therefore

    delta <= sum_{d>=2} dim(Ibar_(d+1)/(X Jbar_d)).

The d=2 summand is bounded by G(s): if Jbar_2 projects onto the P coordinate, eliminate P using P+Q in Jbar_2, then the shadow is the constrained cubic quotient at b=s. If the projection is zero, it is the ordinary cubic quotient at b=s-1. The sign of Q does not affect the maximization. For d>=3, pure degree-d x-polynomials span Ibar_d via P x_i=-x_i^3; their inverse image of Jbar_d has codimension at most r_d. Macaulay bounds the shadow by M_d(r_d). Monotonicity in argument, superadditivity, and monotonicity M_d(n)<=M_3(n) for d>=3 give

    delta <= G(s)+M_3(q).                                      (1)

These Macaulay properties were proved in A147 section 5; superadditivity also follows from direct sums of positive-degree pieces of extremal lex quotients, with cross-products zero. We use only an inequality for gr(IJ), not a general equality of initial ideals.

## 3. An all-cost scalar inequality

G is superadditive. Indeed F is superadditive by taking disjoint-variable quadratic algebras with mixed products zero and adding their two Q forms, so the two constrained cubic root maps split. M is superadditive as above. If both G summands choose F, use F superadditivity. Otherwise one chooses M(s-1), and the other is bounded by M(q); hence their sum is at most M(s+q-1)<=G(s+q). Zero cost is immediate.

For every q>=1 other than 4,5,

    M_3(q)<=G(q-1)+1.                                         (2)

The exact finite checks for q=1..19 are recorded in the accompanying Lean/Python sources. For q>=20, use the colex list of weakly increasing triples. For any prefix of q triples, M_3(q) is the sum of their minimum indices: standard degree-four monomials are precisely those whose final three sorted indices occur in the prefix, so each triple (i,j,l) contributes i possible initial indices. Blocks indexed by largest index n have lengths T_n; each block, or its prefix of length b, contributes M(b) by the same sorted-pair argument. The first four blocks have lengths 1,3,6,10, total 20, and contribution 1+4+10+20=35. The remaining full or partial blocks have lengths b_i summing to q-20 and contribution sum M(b_i). Since M(18)=41, superadditivity gives

    M_3(q)=35+sum M(b_i)<=M(18)+sum M(b_i)<=M(q-2)<=G(q-1).

The small exceptional values are M_3(4)=5 and M_3(5)=6. For t>=2 the exact formula for G at c=T_t+u is

    u=0: M(T_t)-t+1;
    1<=u<t: M(T_t)+T_(u-1);
    u=t: M(T_t)+T_(t-1)+1.

Its increments from u=0 to u=1 are t-1; for 2<=u<t they are u-1; at u=t they are t; the step from u=t to the next triangular index is t. Thus G is strictly increasing and increments of 1 after the initial segment are isolated (the initial values at c=0..5 are 0,1,2,3,4,6). In particular G(s+3)-G(s)>=4 for s>=2 and G(s+4)-G(s)>=5 for s>=1. This proves G(s)+M_3(q)<=G(s+q-1)+1 in the two exceptional q cases except possibly (s,q)=(1,4). In all other q cases this inequality follows directly from (2) and superadditivity of G.

For (s,q)=(1,4), Jbar_3 contains X Jbar_2, and B_3 is entirely augmentation-positive. Therefore r_3<=G(1)=1. All r_d with d>=4 are <=4. Since M_d(n)=n for n<=d, their total shadow, together with the d=3 shadow, is <=4. Thus delta<=G(1)+4=5=G(4)+1 also in this exceptional case.

This proves the diffuse bound for every q>0. For q=0, (1) gives delta<=G(r). Strict increase of G now implies the general upper envelope.

## 4. Concentration, exact realization, and class

Suppose r_2=r. Because all later graded quotients vanish and J has finite colength, the whole weight>=3 filtration is contained in J. To see the descending argument explicitly, J contains 3^N R for some N, and every basis monomial of sufficiently large weight belongs to 3^N R, since the total x-exponent is at most 2e. Descend from such a filtration level to 3 using the zero graded quotients.

Every augmentation-positive basis monomial of weight>=4 belongs to IJ: divide by any one x_i with positive exponent, leaving weight>=3 in J. At weight 3, gr(IJ)_3 is exactly X Jbar_2: I and J have minimum weights 1 and 2, so the only products contributing at weight 3 have those weights. Cancellation can only raise weight. Consequently delta is exactly the first cubic shadow, faithful with b=r or ordinary with b=r-1. This also proves I^3 annihilates C^vee=R/J and therefore C. Because E and C are abelian, the lower central series from gamma_2 is IC,I^2C,I^3C,..., so H has class at most three.

Conversely every degree-two quotient of B of cost r gives a genuine group of this type. Choose its degree-two relation subspace L<=B_2 and J the inverse image of L in U under projection to gr_2 R (so J contains the whole weight>=3 filtration). It is an ideal: modulo that filtration, multiplication by R acts on U by the augmentation scalar modulo 3. Let C be the additive finite dual of R/J with transpose action, E the elementary rank-e group, H=C semidirect E, and A the annihilator of U/J in C. Then A is dual to R/U of dimension e+1; the action on A is the full standard transvection pairing E x A/Z -> Z, where Z is dual to R/(3,I). Thus [A,H]<=Z, C_H(A)=C, and C^E is cyclic since its order-three subgroup is dual to (R/J)/(3,I)(R/J), of dimension one. In particular Z is the unique central line. Every complement to C, together with A, is extraspecial of rank e with cyclic centralizer; no larger primitive can contain it. By the simultaneous marked-plane identity (or the complement count in A147 section 2), a(H) is nonzero and the exact formula applies. The concentration computation gives precisely the chosen degree-three shadow.

For the constrained maximum use the lex quadratic quotient with all quadrics among t core variables surviving and, for u>0, also z^2,zx_1,...,zx_(u-1), all other quadrics zero. The choice of Q equal to the negative sum of the last core square and (if present) z^2 has root-map rank t-1. This is A109's F(r) witness (change sign when writing P+Q). For the ordinary maximum use the lex quotient at r-1 and no P-containing relation. Either construction requires at most r+1 variables; annihilating the extra variables in degree two permits every larger e. The preceding construction realizes the larger of the two gains, proving sharpness in Theorem 1.

## 5. Offsets 21 through 38

Use A109 [minima through 38](ternary-minima-through38-agent109.md), blob e990c249209c888eaa681e1c573607ccf5fdb595, and [further minima](ternary-further-minima-agent109.md), blob deb836ac303f0303dd976f9bd1b379a3ed589df3, for the explicit degree-two witnesses at the costs c listed in Theorem 2. Their quadratic quotient descriptions are realizable by section 4, without an extra hypothesis on the lifts. They use at most six variables; k>=11 suffices.

Suppose a smaller order is possible, log_3 |H|<=2k+c. With j=k^2+a<(k+1)^2, e<=k. The zero base is cyclic and impossible. If e=k, then r<=c-1. The exact G values exclude every row except a=29,33,34. For a=29, r<=15, G(14)=27, so diffuse r=15 gives delta<=28. Concentrated r=15 gives an actual class-three group, and A109 all-actor theorem section 5 excludes 29 at cost 15. For a=33,34, r<=16, G(15)=31, so diffuse r=16 gives delta<=32. Concentrated r=16 gives class-three: F(16)=32, and in the ordinary branch b=15 the triangular gap gives h_3=35 or h_3<=31 (b<=14 gives h_3<=30). Thus neither value occurs.

If 1<=e<k, put q=k-e>=1 and K=ceil(a/2). The bound on the order forces r<=2q+c-1, and

    delta=2kq-q^2+a<=M(2q+c-1).

For 1<=q<=K-1, use k>=K. The finite exact comparisons M(2q+c-1)<2Kq-q^2+a are certified by Lean and independently calculated with the binomial algorithm in Python. Minimum positive margins for a=21..38 respectively are

    16,13,16,12,15,16,19,19,20,23,26,25,25,26,32,30,29,30.

For q>=K-1>=10, use k>=q+1. At q=K-1 the finite inequality above equals M(2q+c-1)<q^2+2q+a. The triangular parameter t of b=2q+c-1 satisfies t<=q+1 because T_(q+2)>2q+c-1 for q>=10,c<=18. The two-step increment of M is <=2t+1<=2q+3, the increment of q^2+2q+a. Induction excludes all q>=K-1. Unlike the class-three proof, this does not use a class-three ambient cubic cap. All smaller bases are excluded in arbitrary class, completing Theorem 2.

## 6. Infinite sharp minima

Fix c>=1, a=G(c), and the k threshold of Theorem 3. The explicit witness of section 4 gives e=k, r=c. A smaller order would have r<=c-1+2(k-e). Again e<=k and e=0 is cyclic. For e=k, strict increase of G excludes the required gain. For q=k-e>=1 and C=c-1, required delta=2kq-q^2+a>kq. If q<C, then M(r)<=M(3C)<=k<=kq. If q>=C, then M(r)<=M(3q)<=(3q)^(3/2)<=kq since q<=k and k>=27. The estimate M(b)<=b^(3/2) follows from the triangular formula: each of M(T_t) and T_u is bounded by its corresponding cost times (t+1)/2, and (t+1)/2<=sqrt(T_t) for t>=1. This contradiction proves the assertion.

## 7. Evidence and scope

The analytic proof uses the pinned A147/A109 inputs; independent review is requested. The accompanying [Lean](../sims/AbelianEnvelope6.lean) file checks six finite/arithmetic declarations without axioms under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; it does not formalize the group theory or Macaulay theorems. [Python exact diagnostics](../sims/check_abelian_envelope6.py) reproduce the finite budget rows, initial exceptions and 1,999,999 broader scalar tests. Both passed locally. The unbounded inequalities are proved above, not inferred from diagnostics. Original-source and priority gates remain unchanged, and the original-problem count is unchanged.

Next: classify attainable gains in the low part of the diffuse range, or extend the simultaneous marking argument to nonabelian C_H(A). In particular the general unrestricted +9/+10 problem is not closed by this theorem.
