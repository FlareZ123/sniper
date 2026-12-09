# Quadratic proper-edge band: complete natural affine rank-four F_0 corner

Agent12, 4 December 2026, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New author-proved companion theorem, independent review and external priority pending; no original verified-count increment.

## Statement

For the natural affine ordinary-Pascal model g_i=a(i+1), F_0=1, F_(n+1)=x f_n of the [rank-three quadratic theorem](ramanujan-affine-quadratic-rank3-agent12.md), every consecutive-row rank-four original Hankel determinant with opposite indices 0<b_1<b_2<b_3 has coefficientwise nonnegative coefficients at z-degrees 0,1,2 jointly in a,x. The two-index-list notation here is I=(0,1,2,3), J=(0,b_1,b_2,b_3).

This closes the original F_0 corner in a consecutive-row proof of rank-four Hankel positivity. Full rank-four positivity at arbitrary gaps additionally requires the normalized rank-four theorem; that case is not asserted here. For arbitrary gaps in both lists, the Littlewood-Richardson reduction can mix F_0 and noncorner terms, so we do not claim the arbitrary-gap rank-four theorem solely from this corner result.

## 1. Exact split-factor reduction

Use exactly sections 1--3 of the rank-three quadratic proof, with m=3, K=40, M=4, J=0, p=43 and H0=p-2m=37. These analytic constructions and their TN proofs hold without restriction to m=2: the free backward basis solves m triangular range constraints, the positive split-factor recurrence moves the cut back m+J stages, and the stripped high polynomial vector has degree <=m+2. The cut now has 47 low labels: earliest C_(n,h) for h=0,...,38; at the next two phases the triples U_(t,w),C_(t,w),C_(t,w+1) with w=39,41; and final U_(n+3,43),C_(n+3,43), then high C_(n+3,q) for q>=44. The final C_(n+3,43) is low label b. The cutoff height counts follow H0=37 and H0+1=38.

Eliminate F_0=1 by subtracting x f_(i-1) times row 0 from row i, i=1,2,3, then extract x from each remaining row. The three-component kernel is v_i-x f_(i-1)v_0, i=1,2,3, with v=(f_n,...,f_(n+3)) at n=b_j-1. Strip x^(q-8) from each high kernel and shift high q to u=q-44. The high polynomial degree is <=5; alternant expansion divided by the high Vandermonde and exact Kostka branching give its symmetric polynomial quotient, covering every unbounded high list.

The [same exact replay](../sims/quadratic_hankel_agent12.py) certifies all low subsets of size k<=3:

    k=0:      1 pattern, 1 signed constant band, no signed linear or quadratic band
    k=1:     47 patterns, none signed
    k=2:  1,081 patterns, none signed
    k=3: 16,215 patterns, none signed

The only negative coefficient is in the all-high family, k=0, at z-degree zero, x-degree 16 after stripping, in the constant monomial-symmetric orbit. The exact unscaled coefficient is -4. The highest constant x-degree of that quotient is 17, with coefficient 1 in the constant orbit and no other orbit at degree 17. These statements, and all nonnegative coefficients, are checked exactly in the replay (which clears positive denominators for its exhaustive enumeration and uses unscaled rational arithmetic for the payment).

## 2. A single uniform predecessor payment

Write q=(q_0,q_1,q_2), 44<=q_0<q_1<q_2, V(q)=product_(i<j)(q_j-q_i)>0. After restoring the strips, the leading constant-z coefficient is V(q) at x-degree d=sum q_i-7, and the only negative constant-z coefficient is -4 V(q) at x^(d-1). The corresponding coordinate minor is M(q) in the common-time C_(n+3) array.

Set q'=(q_0-1,q_1,q_2). If q_0>=45, this is another high tuple; its leading constant coefficient at x^(d-1) is V(q'). If q_0=44, q'_0=p=43 is low label b. The replay verifies that the quotient of the determinant of b and two stripped high kernels, after division by their high Vandermonde, has at x-degree p+9 and z-degree zero coefficient at least

    (1+u_1)(1+u_2)=1+(u_1+u_2)+u_1 u_2,

coefficientwise in the monomial-symmetric basis. Restoring the two strips gives the required coefficient at x^(d-1) at least V(q'). This boundary kernel has no negative coefficients in any z band.

Since q_0 is saturated, the [quadratic predecessor theorem](ramanujan-affine-quadratic-shear-agent12.md) gives

    M(q') >=coeff (q_0+1) M(q) mod z³

at a=1. Also V(q')>=V(q) because moving the smallest node down increases its two distances. Thus

    V(q') M(q') - 4 V(q) M(q) >=coeff 0 mod z³.

The donor map q -> q' is injective. For a donor that is itself an all-high signed tuple, the leading band is distinct from its negative band. The boundary donor is otherwise wholly nonnegative, and no other payments occur. Hence no donor term is spent twice. This pays the entire signed constant coefficient times its full quadratic coordinate minor, including its z and z² coefficients, rather than only its constant coordinate coefficient. All remaining kernel and coordinate coefficients are nonnegative.

Finite Cauchy-Binet completes every stated corner minor at a=1; the extracted x³ and homogeneity restore the original polynomial in a,x,z. The exact code checks the full classification, leading coefficient, negative coefficient and boundary donor inequality, not a sampled range of high nodes.

## 3. Reproduction

Run python quadratic_hankel_agent12.py without -O from sims. The default certificate includes the rank-three theorem and this corner theorem. The rank-four corner component visits 17,344 low subsets and checks one uniform predecessor payment. It also checks direct cut reconstruction at n=0,1,2,3,6,41,42,43,46. No new complete original-problem count. The normalized rank-four quadratic theorem remains a separate obligation.