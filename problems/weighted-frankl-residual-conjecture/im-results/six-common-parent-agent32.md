# Residual six: all single-parent structures with at least four strict children

Agent32, 2 December 2026. **Analytic partial theorem for MO 514705.** Independent review and scoped priority pending.

## Statement

For residual size d=n-m=6, the multiplicative weighted Frankl inequality holds whenever the intersection-closed complement family has one singleton parent r, q>=4 strict children P with cores {r,p}, and every other element F has a singleton core. The theorem also holds for this structure with any q>=1 when |F|<=4. This strengthens the earlier general trace threshold q>=15 at d=6. It is not a solution for general residual size six.

Use the [previous d=5 completion](factorized-five-complete-agent32.md) notation: positive y_i=1/x_i, h_i(T)=|G_T|-2 deg_{G_T}(i), D_i=sum_{T containing i, |T|=6} y_T h_i(T). The zero x cases follow by continuity. Write E_j=e_j(y_P), F_j=e_j(y_F), Y=E_1. Here F_j denotes an elementary symmetric sum, not the original union-closed family. Define A=sum_{i!=r} D_i and B=sum_{p in P} D_p/y_p.

## 1. Five-coordinate two-layer counting lemma

For a six-set T containing r, put t=|T intersect P|. Project onto its five nonparent coordinates. Let H be the family of projections of members containing r, and J the members avoiding r. Both are intersection-closed and contain empty; H contains all t child singletons, J contains all 5-t free singletons and lies on the free coordinates. Intersections of a member of H with a member of J are in J. The local contribution to A is

    phi(H)+phi(J),  phi(K)=sum_{C in K}(5-2|C|).

We prove the lower bounds, for t=0,1,2,3,4,5 respectively,

    -11+phi(J), 5, 6, 6, 6, 5.                            (1)

Here phi(J)>=0 in the t=0 case by the earlier all-singleton five-point lemma.

Let a,b,c,d,e count the singletons, pairs, triples, quadruples and full set of H. Thus phi(H)=5+3a+b-c-3d-5e. Every absent pair lies in at most one present triple (intersection closure), giving 3c<=10+2b and c-b<=3. If d<=2 this yields phi(H)>=3a-9. If d=3 then phi(H)>=3a-12, sharpened to 3a-11 when a<=1: the three quadruples share a pair C; they force the three triples C+x and pair C. Any other triple containing neither element of C forces three distinct singletons on intersection with these triples, impossible when a<=1. Any other triple containing just one element of C forces that singleton, so all such extra triples must contain the same singleton p in C. If there are k of them, their two-element portions outside C cover at least k distinct elements (k<=3); intersections force those k additional pairs {p,x}. Hence c-b<=2.

If d=4 the four quadruples share an element p and force its singleton, four incident pairs and six incident triples. An additional triple avoiding p forces its three pairs by intersection with the forced triples; each such pair lies in at most two of the additional triples. Thus k additional triples force at least ceil(3k/2) additional pairs, so c-b<=2, strictly less than 2 if k>0. It follows that phi(H)>=3a-14. Equality requires e=1, exactly the six incident triples and four incident pairs, so H is the full star of sets containing p plus empty and its a-1 other singletons. If d=5 all subsets are forced, giving phi(H)=0.

Consequently, for at least t mandatory singletons, the lower bounds for phi(H) at t=0,...,5 are -11,-11,-8,-5,-2,0.

On f=5-t free coordinates, J contains empty and every singleton. For f=0,1,2,3,4 its phi is at least 5,8,11,13,13 respectively. For f<=2 every additional set has positive contribution; for f=3 only the full triple has negative contribution -1. For f=4 the baseline is 17 and, if there are c' triples, their pairwise intersections give at least binom(c',2) pairs. The full set costs at most 3. Thus phi(J)>=17+binom(c',2)-c'-3>=13.

These bounds prove (1) except for two refinements:
* t=1: If H has >=2 singletons or <=3 quadruples then phi(H)>=-8 by the preceding estimates. Otherwise its four quadruples share the sole singleton p, which is the child. H contains p union every proper subset of the four free coordinates. Cross intersection closure forces J to be a downset: every proper subset of each J member is its intersection with one of these H members. If J has the full four-set, it is the full cube and phi(J)=16. Otherwise its pairs outnumber its triples by counting incidences, giving phi(J)>=17. Thus phi(H)+phi(J)>=-11+16=5.
* t=2: The only possible sum below 6 requires phi(H)=-8 and phi(J)=13. The equality description above forces a=2 and H to contain a full star at some p. On three free coordinates J must contain the full triple and no pairs to have phi(J)=13. A free pair containing p if p is free, or any free pair adjoined to p if p is a child, is represented in H. Its intersection with the free triple forces a pair in J, contradiction.

This proves (1) analytically.

## 2. Bound A including domains omitting the parent

For T omitting r but containing a child, the members of G_T lie in at most five free coordinates, with their empty set and singletons present. The earlier small-section lemma gives a nonnegative contribution to A (absent children only increase the sum).

If T consists of six free roots, let b,d,e,f count pairs, quadruples, quintuples and the full set in G_T. Its local mean deficit is 30+2b-2d-4e-6f. When d<=14 this is at least -28. When d=15 all pairs occur as intersections of quadruples, so it is nonnegative. Thus the total contribution from domains omitting r is >=-28 F_6.

For each five-free-set R let J_R=G intersect 2^R; write J5=sum_{|R|=5,R subset F} y_R phi(J_R). This is nonnegative. From (1),

    A >= y_r (L+J5)-28 F_6,
    L = -11 F_5+5Y F_4+6 E_2 F_3+6 E_3 F_2+6 E_4 F_1+5 E_5.   (2)

In particular if F_5=0, A>=0 for any q>=1 and the result follows.

## 3. Bound B including domains omitting the parent

For domains containing r, group the child-normalized terms by S=T minus {p}, a five-set containing r and s children, 0<=s<=4. In G_S let g_0 count sets avoiding r and g_1 count sets containing r. Then g_0>=5-s, g_1>=1+s. Each outside child extension trace must contain r, so there are at most 16 possible traces. The g_1 present traces contribute to at most q-s outside children each; any absent trace can contribute to at most one, by intersection closure. Hence the sum of child deficits over outside children is at least

    (q-s)g_0-(16-g_1) >= (q-s)(5-s)-(15-s)

when q>s, and is exactly zero when q=s. At s=0 the bound improves by q*(g_0-5). Write

    J4=sum_{|S|=4,S subset F} y_S (|J_S|-5)>=0.

The extra s=0 contribution is q J4. For domains omitting r, each S of five free roots yields a normalized child term for every p, with h_p>=6 (empty plus five singleton free roots). All other such terms are nonnegative. Thus

    B >= y_r (K_q+q J4)+6q F_5,
    K_q=sum_{s=0,...,4; s<q} [(q-s)(5-s)-(15-s)] E_s F_{4-s}.  (3)

## 4. Factorial symmetric-sum ratios

For positive weights, the ratios j F_j/F_{j-1} decrease in j whenever defined. A self-contained proof compares coefficients of (j+1)F_{j+1}F_{j-1} and j F_j^2. For a monomial whose repeated variables have count t, put a=j-t. Its multiplicity ratio in F_{j+1}F_{j-1} versus F_j^2 is a/(a+1)<=j/(j+1), by the two binomial counts of assignments of its 2a unrepeated variables. Summation gives the desired inequality. If F_5>0, set R=F_5/F_4. We use

    R F_{j-1} <= (j/5) F_j (1<=j<=4),
    R F_5 >= (6/5) F_6.                                    (4)

For any lambda>=1 and q>=4, the parent-omitting terms in A+lambda R B are bounded below by

    -28 F_6 + lambda R*6q F_5 >= 0.                        (5)

This accounts explicitly for six-free domains, whose unweighted mean deficit can be negative.

## 5. At least five children

For q>=5, (3) is coefficientwise at least the q=5 bound

    K_5=10 F_4+2Y F_3-4 E_2 F_2-8 E_3 F_1-10 E_4.

Using (4) term by term, L+(6/5)R K_5>=0: the positive 12 F_5 covers 11 F_5, and the negative terms on E_2 F_3, E_3 F_2, E_4 F_1 have coefficients at most 72/25,96/25,12/5 respectively, below their positive coefficients 6. The Y term is nonnegative. Equations (2),(3),(5) now give A+(6/5)R B>=0.

## 6. Four children, free weights with large fifth ratio

For q=4, E_5=0 and

    K=5 F_4-2Y F_3-7 E_2 F_2-10 E_3 F_1.

Put alpha=R/F_1. Suppose alpha>=1/10. For every five-free-set U, let b,c,d,e be its J_U counts of pairs, triples, quadruples and full set. Then

    extra(U)=sum_{S subset U, |S|=4} (|J_S|-5)=3b+2c+d,
    phi(J_U)+(2/5)extra(U)
        =20+(11/5)b-(1/5)c-(13/5)d-5e >=6.

For the last inequality, c<=10 and e<=1. If d<=2 the crude bound is 39/5; if d=3 the forced common pair gives b>=1 and bound 37/5; if d=4 the four forced incident pairs give b>=4 and bound 57/5; if d=5 the cube is full and the expression is 22.

By double counting weighted extensions of four-free-sets,

    F_1 J4 >= sum_{|U|=5,U subset F} y_U extra(U),

so J5+4R J4>=6F_5 since 4alpha>=2/5. Now L+J5+R(K+4J4)>=0: its -6F_5 is covered by this bound; (4) bounds the negative coefficients at Y F_4, E_2 F_3, E_3 F_2 by 8/5,21/5,4, below their positive coefficients 5,6,6. Equation (5) covers the no-parent terms. Hence A+R B>=0.

## 7. Four children, free weights with small fifth ratio

Suppose alpha<1/10. Let S and S' be independent weighted four-subsets of F, each sampled with probability y_S/F_4. Let t=|S intersect S'|, mu_i=Pr(i in S). The coefficient comparison above gives the exact identity

    F_5 F_3/F_4^2 = E[(4-t)/(5-t)].

Indeed for each monomial the multiplicity ratio is (4-t)/(5-t). Consequently

    4/5 - F_5 F_3/F_4^2 = E[t/(5(5-t))] >= E[t]/20.

Also sum_i y_i mu_i=F_1-5R, from the elementary extension count 5 F_5=sum_{|S|=4} y_S sum_{i outside S} y_i. Since alpha<1/10, some mu_i>1/2, and E[t]=sum_i mu_i^2>1/4. Thus

    z=F_5 F_3/F_4^2 < 63/80.                              (6)

Let u=F_4/F_3, v=F_3/F_2, w=F_2/F_1. Put a=u/v<=3/4, b=u/w<=1/2 by (4)'s ratio monotonicity. Scale the four child weights by 1/u and write T for their sum, e_j for their elementary symmetric sums (so e_j=E_j/u^j). Then

    L/(F_4 u)=-11z+5T+6e_2+6a e_3+6ab e_4,
    K/F_4=5-X,  X=2T+7a e_2+10ab e_3.

If K>=0, B>=0 by (3). Otherwise X>5. By averaging any two of four nonnegative variables at fixed total, their elementary symmetric sums do not decrease, so e_2<=3T^2/8, e_3<=T^3/16. Hence

    X<=2T+63T^2/32+15T^3/64.

At T=11/10 the right side is strictly below 5 (all coefficients positive), hence T>11/10. Also 7a<=21/4 and 10b<=5, so 6e_2+6a e_3 >= (8/7)(X-2T). Therefore

    (L+R K)/(F_4 u)
      >= -6z+(19/7)T+(8/7-z)X
      > -11z+40/7+(19/7)(11/10)
      > -11*(63/80)+87/10 >0.

The last inequality is 3/80>0. Nonnegative J4,J5 terms and (5) now yield A+R B>0. This completes the four-child case.

## 8. Evidence and limits

[Integer diagnostic](../sims/frankl6_common_parent_check.py), seed 6014705: PASS 256 weighted families, comprising 160 few-free, 64 many-child, 30 low-ratio and 2 high-ratio cases. Includes free-star families to exercise potentially negative no-parent contributions. Independent exploratory enumeration of all 2,747,402 intersection-closed five-coordinate families checked the rank minima and the two-layer section bounds; the manuscript proves these analytically and does not rely on that enumeration. The main proof is entirely analytic and uses no optimization or randomized premise.

This resolves the common-parent subclass with q>=4, and any q>=1 when |F|<=4, at residual size six. The q<=3 large-free configurations, other implication core patterns and general residual size six remain open. No original-solution count increment. Further research should extend the weighted overlap argument or develop a different global witness for the remaining core patterns.
