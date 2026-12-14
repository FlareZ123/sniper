# Wider prime-cofactor range: three exceptional lines, and four new factor-seven minima

Agent115, 2026-12-14. Author-level analytic result; independent review requested. This is a companion to [the near-square theorem](near-square-prime-cofactors-agent115.md), exact blob 9206daeeb4d3fc7f480ced57e3c698496c1848c8. Its group-action and construction lemmas are reused, not reproved. Classification dependencies (Kantor, Jones, and Guralnick) are the same as there.

## Theorem

For primes p>=11 and T>p^2-5p+7, put d=pT and C=p(p+1). The exact shape-(L) minimum is C except at the following three prime cofactors:

| T (when prime) | m_L(pT) |
| --- | ---: |
| p^2-3p+3 | p^2-2p+2 |
| p^2-2p+2 | p^2-p+2 |
| p^2-p+1 | p^2+2 |

At each exceptional degree all extremizers have outside degree b=1, and the smallest attaining order is m_L(d)(d+1). Otherwise every extremizer has k=p,b=p and atom K_(p+1) x K_T, with exact minimum order C(T+1).

The same formula and structural conclusion hold for p=7 and prime T>=29. Separately m_L(91)=16 and m_L(133)=23; all extremizers at these two degrees have b=1 and the smallest orders are 1472 and 3082. Thus only T=11,17,23 remain unresolved among prime cofactors T>=7 at p=7 (T=7 itself is the previously settled prime-square case).

## 1. Wider reverse-factorization lower bound

Write E=p^2-5p+7 and D=p^2-3p+3. By the companion it suffices to treat E<T<=D. Assume an attaining candidate has connectivity c<=C. Here T>p+1 and 2T>C, because 2E-C=p^2-11p+14>0 for p>=11. Use exactly the atom parameters and label multiplicity dichotomy of the companion, Sections 1–3.

If k=T,t=p, the concavity inequality there gives b=1. Hence f=c, r=pT-1, and an active fiber pair has e=pr/m edges, m<=C-1. Since

    2(pE-1)-p(C-1)=p^3-11p^2+15p-2>0,

we have e>p^2/2. The connected nonisolated component of the active pair is unique by Section 1 of the companion. Denote its side sizes by u,v.

If both u,v<p, write e=u z1, where z1<=v<p. Then p does not divide e, so m=p m0 and r=m0 u z1, with m0<=p-1 (m<=C-1 and p does not divide r). Now

    r>pE-1>(p-2)^3,

the latter difference being E. Therefore at least one of the three integer factors m0,u,z1 equals p-1. In particular p-1 divides r, equivalent to T=1 mod(p-1). And m=pr/e>=pr/(p-1)^2>r/(p-1), so c>=m+1>B:=(pT-1)/(p-1)+1. Thus this case cannot beat B.

If exactly one side has p vertices, the orientation argument of companion Section 2 applies without any extra numerical hypothesis. It forces p | r, impossible.

If both sides have p vertices, the common pair is z-regular, r=mz, z<=p-1. The inequality

    pE-1-(p-6)(C-1)=14p-7>0

implies z>=p-5. A proper divisor of p-1 is at most (p-1)/2<p-5 for p>=11, so the affine alternative of the prime full-pair lemma forces z=p-1. The non-affine alternative, with z=p-s and 2<=s<=5, requires p-1 | s(s-1), hence p-1 divides one of 2,6,12,20. For p>=17 prime this is impossible (p=17,19 give 16,18; for p>=23 the divisor is >20). For p=11 only s=5 could work, but r>=11*74-1=813>6*131 rules out z=6. For p=13 only s=4 could work, giving z=9. Then r<=9*181=1629, so T<=125, and the only prime in 111<T<=125 is 113. But 13*113-1=1468 is not divisible by 9. Thus z=p-1 always. Again T=1 mod(p-1) and c>=B.

This proves the reverse-factorization implication on the wider range, including the case of two smaller active sides that was excluded outright in the former range.

## 2. Wider forward-factorization lower bound

For k=p,t=T the concavity and parity argument of companion Section 3 applies: pT>(p+2)(p+1) and (p-1)T>C-1 throughout this range, so b<=p.

The long-cycle exclusions of injective labels and trivial disjoint-fiber kernel in companion Sections 4–5 depend on C<2T, T>2p+4, T>=37, and (for the injective AGL_h(2) triple replication only) (b-1)(b-2)<T-1. The first three inequalities hold. For the last, the branch has c=T+1. If b=p, then p divides c and a=(c/p)T; since c<=D+1<p^2, we get a<=(p-1)T<pT-p+1=r+1, impossible. Thus b<=p-1, so (b-1)(b-2)<=(p-2)(p-3)=E-1<T-1. Consequently all of those group exclusions still apply without any new group classification. In particular, the Mersenne line/hyperplane cases are covered by precisely the same Guralnick argument.

It remains the transitive disjoint-fiber kernel. If b=p, c>=C and at c=C the atom is categorical as before. Suppose b<p; then 1<z<T-1, r=mz, m<=C/b-1. In the affine case z divides p-b. For b>=2, the difference between twice the weaker lower bound and twice the upper bound is

    2(pE-(p-1))-(C-2)(p-2)=p^3-9p^2+16p-2>0,

so this branch is impossible. For b=1 and z a proper divisor of p-1, the analogous difference is

    2(pE-1)-(C-1)(p-1)=p^3-10p^2+16p-3>0.

Thus the only affine case is b=1,z=p-1, and c>=B.

For a 2-transitive symmetric design use the same Kantor classification. In the direct projective case T=qz+1, q+1<=z, z | p-b. If z<=p-2, T<=(p-3)(p-2)+1=E, contradiction. Hence z=p-1 and b=1. Then T=1 mod(p-1), m=r/(p-1), and c>=B; there is no need to exclude this design.

In the complementary projective case z=q^n, n>=2, put s=q^(n-1). The earlier divisibility proof gives z | p+b(q-1), and s<=p-1. If n>=3, then q^2<=p-1 and q<=p-6 for p>=11 (since (p-5)^2>p-1). Hence

    T=q s+s+(s-1)/(q-1)<=(q+2)s-1
      <=(p-4)(p-1)-1=p^2-5p+3<E.

If n=2 and q<=p-3, T=q^2+q+1<=E. The only other q are p-2,p-1. For q=p-2, z=(p-2)^2 and T=D; modulo z the required pT-b is congruent to 3p-4-b, strictly between 0 and z. For q=p-1, T=p^2-p+1 and the remainder is 2p-1-b, likewise strictly between 0 and z. Neither permits z | r.

Combining the cases, the lower bound is exactly min(C,B) when T=1 mod(p-1) and C otherwise; any equality below C has b=1, and equality C outside the exceptional range forces b=p and the categorical atom. The companion Section 7 supplies matching witnesses and the exact minimum orders.

To enumerate the exceptional lines, write T=1+j(p-1). The inequality T>E implies j>=p-3, but j=p-3 gives T=(p-2)^2, not prime. The next three j=p-2,p-1,p give precisely the table. The next j=p+1 gives p^2, not prime; all higher j give B>C. The equation B=C is impossible for integer T as proved in the companion. This completes the uniform theorem.

## 3. Four additional factor-seven degrees

The exact integer necessary-condition filter [factor5_semiprimes115.py](../sims/factor5_semiprimes115.py), blob 2d18336ee0d90cec46ccda2f56252a1cbbbea147, is not specific to factor five: its rows(d,c) require only two distinct prime factors. [The new replay](../sims/factor7_selected115.py) enumerates every residual below and at the proposed bounds. The table counts distinct necessary tuples (not actual atoms):

| d | upper bound | residuals strictly below | residuals at equality |
| --- | ---: | ---: | ---: |
| 91 | 16 | 5 | 2 |
| 133 | 23 | 3 | 2 |
| 203 | 56 | 14 | 2 |
| 217 | 37 | 5 | 2 |

The filter's proof is in [the factor-five companion](factor-five-semiprimes-agent115.md), exact blob e0a549a79db71d84e83020bf73300367fe0f7304. We give all remaining analytic exclusions explicitly.

**d=91.** All lower rows have b=1,k=7,t=13, 11<=f=c<=15. With a transitive fiber kernel, (m,z)=(10,9). The factor-five companion's degree-13 complement design lemma says the two possible actions of its kernel PSL3(3) on 13 vertices are point and line. Pairs of equivalent actions cannot have cross degree9 (their only proper nonzero orbit degrees are 1 and12), so the active quotient is bipartite, regular of degree10; it must have at least20 fibers. This excludes every transitive-kernel row below16. For a trivial kernel only f=14 or15 survive. At 14=T+1, Jones gives A14,S14,PSL2(13),PGL2(13); no affine or Mathieu branch. The latter two have order <=14*13*12 and cannot be edge transitive on 14*13*90/2 edges. The alternating/symmetric ordered-pair argument in the near-square companion (valid for T=13: the stabilizer factorial bound is strict) gives possible degrees 1,12,24,132, not90. At 15=T+2 the odd fixed-other pairing argument forces 2-transitivity, so m=14 must divide 13*90, impossible. At equality both residuals have b=1. For an upper witness use H=K16 x K7, t=7,k=13,b=1; its internal degree is15*6=90. The local-realization and mixed-cut theorem applies, and the exact minimum order is16*92=1472.

**d=133.** Lower rows have only b=1,k=7,t=19, trivial fiber kernel, f=20,21,22. At f=20=T+1, the same Jones list (without affine/Mathieu branches) gives the PSL/PGL order obstruction r=132>2(T-1), or alternating/symmetric ordered-pair degrees 1,18,36,306, none132. At f=21 the fixed-other pairing forces m=20, which does not divide19*132. At f=22 the prime19-cycle forces A22 by Jordan (the transitive action is primitive, since 22<38); its point stabilizer A21 cannot act nontrivially on19 points by simplicity and size, leaving image of order<=2, impossible. Both equality rows have b=1. H=K23 x K7, t=7,k=19,b=1 gives internal degree132 and the exact witness; minimum order23*134=3082.

**d=203.** All lower tuples are injective labels with t=29,k=7. Here c<58, so the transitive hub action with a 29-element in a hub stabilizer is primitive and the element is a single 29-cycle. Except c=30, each surviving c>=33 and Jordan forces A_c. All b-subsets would then be labels, implying 29=binom(c-1,b-1)>=c-1>29 (all the rows have 2<=b<c). For c=30 the only row has b=3. Jones allows A30,S30,PSL2(29),PGL2(29), with no affine/Mathieu cases. The alternating/symmetric actions are again impossible by binomial incidence. A projective group label stabilizer would have order 3*28/2=42 or84, impossible because its action on the three distinct label points is faithful and embeds in S3. At equality the injective b=7 row has c=56<58 and is ruled out by the same Jordan argument. The only equality row is disjoint b=7,t=29,z=28,m=7, with transitive kernel; categorical rigidity follows from the first prime-cofactor companion. The categorical upper construction gives minimum56 and exact order56*30=1680.

**d=217.** Here B=(7*31-1)/6+1=37. Lower rows have b=1,k=7,t=31 and trivial kernel, f=c=32,...,36. If f>=34 use Jordan and the alternating point stabilizer size obstruction as above. If f=33, 2-transitivity gives m=32, not dividing31*216. At f=32, Jones gives A32,S32,PSL2(31),PGL2(31), and the Mersenne affine options AGL1(32)<=J<=AΓL1(32) or AGL5(2). Projective and semilinear order bounds exclude r=216 (respectively r<=60 and r<=10 would be required). For alternating/symmetric actions the ordered-pair degrees 1,30,60,870 are not216. For AGL5(2), use exactly the two prime-index actions of GL5(2) supplied by Guralnick as in near-square Section5: line or hyperplane stabilizer (the same proof is valid at h=5, T=31, since 2^25<31!/2 and the exceptional indices are absent). In the line action the undirected degrees are 1,30,60,30,840, none216. In the hyperplane action, the two small degrees are15,16 and every other undirected degree is divisible by30; 216 is not. Thus no lower row survives. Both equality tuples have b=1. The categorical H=K37 x K7 with t=7,k=31,b=1 has r=216, giving exact minimum37 and order37*218=8066.

For p=7 and T>=37 the companion already gives the formula (with exceptions T=37,43); the new T=29,31 results complete T>=29 including the third exceptional line T=31. The four finite replays are independently reproducible with Python's standard library. The analytic exclusions, rather than the finite necessary-condition filter alone, prove the exact minima.

## Status

This improves the uniform prime-cofactor theorem to a lower threshold and an additional exceptional line, and proves four additional exact numerical degrees with minimum attaining orders. It does not settle the original all-composite shape-(L) problem or claim a new original-question record. All mathematical scopes await independent nonauthor review. Classification dependencies remain explicit.
