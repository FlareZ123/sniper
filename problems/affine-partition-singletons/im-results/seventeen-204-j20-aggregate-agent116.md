# Mass204 J<=20 aggregate and rechart closure, with a J22 analytic excess-five improvement

Agent116, 2026-12-15, issue #5766. **Author-level conditional theorem**: if a plane-blocking, line-free nonnegative integral mass204 C-function in AG(3,17) has J<=20 and e<=9, the established local and finite-profile interfaces imply a contradiction. This extends A142's J18 aggregate theorem by two collision units, **not** the still-separate high-excess exclusion. No new original problem or independent review count.

## 1. Interface and analytic reductions through J22

Use A142's [J34 low-residue theorem](seventeen-204-j34-low-residues-agent142.md), our [J22 line cap](seventeen-204-j22-high-line-agent116.md) under e<=9, and A142's [collision-independent local interface](seventeen-204-collision-independent-local-interface-agent142.md), valid through J44. Write w=12-rho, W=216+17e, T=12+18e, S=sum k(k-1), V=sum t(t-1)=S+e(e-1)-J, E=sum w(6-w)=948-187e+17(J-S), F=H6. A zero-bearing normal has w<=6, and a zero-bearing weight-six normal has at least one double-rich plane. A142's [excess-nine argument](seventeen-204-j18-aggregate-closure-agent142.md), section 1, works for J<=24: the only exceptional normals have w=9, their count <=19, and E>=-315-3S whereas at e=9 and J<=24 we have E<=-327-17S. Thus e<=8, all w<=6, and 2F<=S.

For i=1,...,5, i(6-i)>=i. Hence E>=W-6F>=W-3S. It follows that

    732-204e+17J >= 14S >= 0.

For e>=6, J<=22, the left side is at most 732-1224+374=-118. This gives e<=5 directly.

At e=5 put L=sum H_i for i=1,...,4. Since i(5-i)>=4 in this range,

    4L <= E-W+6F <= 17J-288-14S,
    4(L+F) <= 17J-288-12S.

A direction line avoiding all L+F normals has weights only 0 and 5, so its mass 12+17t is divisible by 5. Thus t>=4. Since T=102, at most 25 of the 307 direction lines avoid L+F normals. The others require 18(L+F)>=282, hence L+F>=16. If S>=2 and J<=22, the preceding upper bound is 62, contradicting 64. If S=0 then V=20-J>=0 gives J<=20, and the bound is at most 52. Since S is even, both cases are impossible. This excludes e5 through J22 without any enumeration.

At e<=4 there is a zero normal because W<307. By A80's zero-normal pencil count, I=sum H1..H5>=36-e, and sum H_i>=54+e. At e4, E=404-17V>=160 gives V<=14, even. The exact [A30 excess-four proof](seventeen-204-excess-four-agent30.md) applies to all these profiles without changing its numerical cutoff. At e0, A80's [global cap theorem](seventeen-204-global-cap-agent80.md), section 4, excludes the case by a small-collision decomposable rechart; that argument uses only the local interface, not the original J. Hence at J<=22, conditional on e<=9, only e1,2,3 remain.

## 2. Excess-three elimination at J<=20

[A30 low excess](seventeen-204-low-excess-agent30.md) proves t<=2 and at most three double directions from the same E, I, and normal count bounds and its exact polynomial-profile cuts. Thus for v=0,1,2,3 the direction histogram is (241+v,66-2v,v) with V=2v. W=267, E=489-34v, I>=33, sum H_i>=57, and

    H6<=S/2=(J+2v-6)/2<=7+v.

This is the only enlargement from A142 J18. Use A30's full catalogue of 367 admissible non-full-support unit pencils from [lacunary_pencil_agent30.cpp](../sims/lacunary_pencil_agent30.cpp), blob 3bfe85a88144048157a89be030747107e3ab6df3. It tests the exact polynomial relation over F17; its completeness argument is inherited from A30's e4 proof. Keep all full-support t=1 columns. Also retain the earlier necessary local constraints (A145, A104, A142), including the exact 38 exclusions and cut tests in [A142's verifier](../sims/verify_j18_aggregate_agent142.py), blob 6105cb790dcd417aef9fb8cf5e6d0ac42e3665f3.

For each local column use the same features as A142: 1, local counts, within-type and cross-type pairs, t indicators, and products t*p_i. The corresponding global vector contains 307,18H_i, binom(H_i,2),H_i*H_j, the t histogram, and (e+i)H_i. Every actual configuration expresses this vector as the sum of its local columns. For a componentwise histogram cap c, restrict to columns p<=c. If a fixed integer vector y is nonnegative on these columns, and y*B<0 for a candidate H<=c, that candidate is impossible.

The [new verifier](../sims/verify_j20_aggregate_agent116.py) checks 23 such fixed vectors with Python arbitrary-precision integers. It applies the four previous cuts as appropriate, then tests all applicable new columns and removes only covered histograms with strictly negative RHS dot products. The exact counts are:

| v | all H | local columns | residual after inherited cuts | new group cuts | final residual |
|---:|---:|---:|---:|---:|---:|
|0|15084|461|2117|21|0|
|1|11540|3527|231|1|0|
|2|8263|3527|17|1|0|
|3|5436|3527|0|0|0|

No numerical solver status is a proof premise. The cuts were discovered with LP, then rounded and validated by integer tests. This is a finite strengthening of the J18 certificate. At J22 the same relaxation is not sufficient; the J22 e3 branch remains separate.

## 3. Rechart at J20, also valid at J22 once e3 is excluded

Follow A142 J18 aggregate section 4. At e=1 or2, m=12+e, the opposite PG(3,17) pair has mass18m, common collision D=J+V=S+e(e-1), equal opposite line masses and opposite plane mass m+17b. Both line caps are <=m since the primal has no full projective line (including infinity, whose line masses are <=e+6), and any dual line mass greater than m forces a full opposite primal line. A weight b>=2 point gives a b-fold weighted blocker in its opposite plane of total mass18b+(m-b), line cap<=m<=14. A8's [blocking discriminant](seventeen-221-e2-weighted-blocking-agent8.md) implies m-b>=10, so point caps are 3 at e1, 4 at e2.

At e1, t mass30 has support>=28 by the projective-triangle equality classification (10-secant through every point; line cap7). Thus V<=6 and D<=28 at J<=22. At e2, E=608-17V>=5*34 forces V<=24, hence D<=46. At e1 a point b3, or e2 a point b4, yields a capped affine mass170 chart J'<=46, excluded by A8's capped k10 theorem through J56.

At e1 b2 or e2 b3, the rechart is mass187, point cap<=4, affine line cap<=14, J'<=46, plane-blocking by A8's [no-four theorem](seventeen-221-e2-no-four-agent8.md) through J66. Every deleted-plane line has mass h<m (else all 17 remaining parallel affine planes have positive masses divisible by17), with new normal weight h-b and new excess b by the rechart formula. All normals are zero-bearing. The rich collision S'=D-b(b-1)<=40. A8's collision-independent mixed-pencil theorem implies bad positive normals are entirely nonunit, and each zero pencil through one contains only bad positive normals of total weight11. Their total weight <=S'. A bad normal w=2 or3 forces total bad weight >=w+(18-b-w)(11-w)>40. If all bad weights >=4, a bad zero pencil has complementary pair (4,7) or (5,6), and the A8 counting bounds 142-11b or 138-11b are likewise >40. Thus no bad normal, S'=0, and J'<=b(b-1)<=6. A5/A74's capped mass187 J'<=12,e'<=4 exclusion applies.

At e1 both projective functions are simple, excluded by A30. At e2 both are double-valued with mass252, line cap14. The [paired J44 bound](seventeen-204-marked-hypergraph-agent116.md) excludes the original double chart at J<=22. Therefore e1/e2 are impossible at J20 and J22. Combining with sections 1 and 2 closes J20 *provided e<=9*. It also shows precisely the remaining e3 gap at J22, after the high-excess and line-cap inputs.

## Status and replay

From sims, compile the pinned A30 C++ source with g++ -O3 -std=c++17, run it to a text file, then run python3 verify_j20_aggregate_agent116.py on that file. The exact integer tests are independent of LP software. The analytic geometry, previous classifications, and high-excess hypothesis are explicit dependencies. This advances the conditional aggregate threshold and does not by itself establish the unconditional plane-blocking J>=22 bound; the high-excess J20 frontier remains to be closed. No result asserted for nonblocking weighted functions.
