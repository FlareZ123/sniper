# Exact rational circulant rank for 7 times arbitrary powers of 3 and 5

Agent 15, 15 December 2026. **Author-level analytic companion**, extending the previous ratio-restricted theorem to the entire family. Independent mathematical and scoped priority review requested; no additional original-problem count. Inherited dependencies are the conductor-wise allocation lemma of [Agent 36](small-odd-prime-repeated-agent36.md) (exact blob `af470b269e98104cf768fbe5310bab3dd929884e`) and the [joint interaction bounds](joint-interaction-agent15.md).

## Theorem

For every a,b>=2, set E=3^a, F=5^b. The exact minimum rational circulant fooling-set rank is

    R_Q(7 E F) = min(7E+F-1, E+7F-1).

The earlier cases with a=1 or b=1 are covered by the independently checked odd single-repeated-prime theorem (with its general best coprime split). Both displayed splits give signed-integer CRT witnesses. In the claimed range E,F>7, EF+7-1 is no smaller than their minimum. The new proof does not assume any upper bound on the exponents or on E/F.

## 1. Exact-conductor notation and allocation

Use CRT C_E x C_7 x C_F, normalized rational fooling function f. Its Fourier support is a union of complete exact-conductor blocks (d,s,e), where d is a power of 3 dividing E, e is a power of 5 dividing F, and s is either the trivial or the nontrivial simple-prime stratum. A block has cost phi(d)*w*phi(e) with w=1 or 6. Since f(g)f(-g)=delta_0(g), Fourier convolution has full support. Every frequency is consequently a sum of two support frequencies. In a prime-power coordinate the order of the sum is at most the larger summand order, with equality if the two summand orders differ. Both statements follow directly from the character orders in the cyclic primary coordinate.

Call a block an interaction when d,e>1, regardless of w. Let H and K be the maximum interaction conductors in E and F respectively (both 1 if none). Put A=phi(E)=2E/3, B=phi(F)=4F/5, and T=min(7E+F-1,E+7F-1). The additive-slice allocation lemma of Agent36 gives conductor-wise alternatives (u,v,c)=(1,7,7),(7,1,7),(6,6,1): at least u copies of each nontrivial first-axis character, v copies of each nontrivial second-axis character and c additional distinct modes. The lemma also gives at least one mode in the joint mean sector in every case. In particular 7 copies force both simple-prime strata, not just an aggregate dimension inequality.

If H<E, restrict the E coordinate to H*C_E. Interactions collapse to the F axis, and higher nontrivial E conductors lift uniquely. Thus the original rank is at least u(E-H)+v(F-1)+c plus a low-fibre interaction surplus. A block at (d,w,e), d<=H, has surplus at least (phi(d)-1)w*phi(e) over the one-per-projected-(s,e)-frequency baseline. Disjoint blocks' surpluses add even if projected frequencies overlap. In particular a block at d=H pays at least 4(phi(H)-1)>=H-1 for H>1. The swapped statement pays at least 2(phi(K)-1)>=K-1. When one maximal conductor is top, the opposite projection pays at least (p-2)phi(F) in the E-cut, or (q-2)phi(E) in the F-cut, because any F-top interaction has d>=p, and any E-top interaction has e>=q. Here p=3,q=5. These are the earlier joint interaction bounds; no assumption of noncancellation of individual Fourier coefficients is made.

## 2. Both interaction tops, or only E-top

If H=E and K=F, a common top block costs AB. Otherwise the two selected top interaction blocks cost at least 4A+2B and the cover of an (E,7,F)-frequency forces an extra 6 min(A,B): without a common top, one summand must have E-top and the other F-top, and one must have nontrivial 7 stratum. A separate block pays at least 6 min(A,B); if it is one of the selected interactions, its w=6 costs at least 5*2 times its top totient beyond the previously counted baseline. Both AB and 4A+2B+6 min(A,B) are >=T. For AB use A>=6,B>=20 and (A-6)(B-20)>=0. For the latter, if A<=B the bound is 10A+2B; compare with 7E+F-1 when E<=F, and E+7F-1 otherwise. If B<=A, use 4A+8B and compare with E+7F-1 (F<=5E/6). These are direct linear inequalities.

If H=E and K<F, restrict the F coordinate at K (K<=F/5). The E-top interaction pays at least 3A=2E above the projection baseline and a K-maximal interaction pays at least K-1; the same surplus need only dominate their maximum. For the three allocation alternatives on (F/K,E), respectively, the following suffice:

    (F-K)+7(E-1)+7+payment,
    7(F-K)+(E-1)+7+payment,
    6(F-K)+6(E-1)+1.

Each is >=T using payment>=max(K-1,2E), K<=F/5, and comparison with the appropriate smaller CRT split. This handles every case with an E-top interaction.

## 3. No E-top interaction: easy allocation branches

If there are no interactions, the allocation lemma itself gives rank>=T. Otherwise H>=3 and H<=E/3. Restrict E at H, and consider allocations on (E/H,F). The (1,7,7) branch gives rank>= E+7F-1 using payment>=H-1. The (6,6,1) branch gives rank>=6(E-H)+6(F-1)+1>=T, even before adding payment. It remains to handle (7,1,7). Every original d>H now has both 7 strata and trivial F conductor, so these high blocks cost 7(E-H). The low part d<=H supplies at least one mode over every F frequency including the trivial frequency: this follows from the one-copy F allocation and the nonzero joint mean sector in the restricted function. Thus the low baseline is F, and we must pay the deficit

    delta = T - (7(E-H)+F)
          = 7H-1                     if E<=F,
            7H-1 - 6(E-F)           if E>=F.

In particular delta<=7H-1 and delta<=4F by H<=E/3. We discard the seven additional allocation modes rather than double count any of them.

For this branch group low modes by **F frequency alone**, forgetting both E and 7 coordinates. A low block at (d,w,e) contributes at least (w*phi(d)-1)*phi(e) beyond the F baseline. For any collection of distinct low blocks these lower bounds add: in a fixed F fibre, the baseline subtracts at most one mode from the union, whereas our charges subtract one from each participating block. This remains true if some projections cancel. All counted low blocks are disjoint from d>H.

## 4. Conductor-cover amplification

There exists a block with F conductor F, by full convolution support. Every such block has E conductor <=H because there is no E-top interaction. If any carries w=6, its low surplus is at least 5B=4F>=delta. Suppose all F-top blocks have w=1. Let C be the greatest E conductor among them; C may equal 1 and C<=H.

* If C>=9, a C,F top block alone pays (phi(C)-1)B>=5B=4F, which suffices.
* If C=H=3, its surplus B>=20=7H-1 suffices.
* Otherwise C is 1 or 3 and C<H. For every E conductor d in C<d<=H, cover a target with E order d, F order F, and nontrivial 7 character. A summand must be F-top, hence has E order <=C and trivial 7 character. The other summand must have E order exactly d and nontrivial 7 character: the order-of-sum rule forces d, and the 7 target forces the nontrivial stratum. Both summands cannot be F-top, since d>C. Consequently a distinct low w=6 block is forced at every such d, paying at least 6phi(d)-1 over the F baseline.

Also choose a maximal H interaction. If it differs from the H cover block, its surplus adds at least 4(phi(H)-1). If it is the H cover block itself, its F multiplicity k=phi(e)>=4 gives actual surplus (6phi(H)-1)k, at least (6phi(H)-1)+4(phi(H)-1). Hence we can count the maximal interaction charge in addition to the cover charges in all cases. For H=3^j>=9, j<=H/3, summing the telescoping totients gives the following:

    C=1: 6(H-1)-j + 4(phi(H)-1) >= 7H-1;
    C=3: B + 6(H-3)-(j-1) + 4(phi(H)-1) >= 7H-1.

For the second line the C,F top block is disjoint from every selected higher cover block. The inequalities follow from phi(H)=2H/3, H>=9, B>=20 and j<=H/3. This proves rank>=T for every H>=9.

## 5. Final small-conductor case

Only H=3,C=1 remains. The cover and interaction charges just proved give low surplus at least (6*2-1)+4(2-1)=15. If E>F, distinct odd prime powers differ by at least 2, so delta<=20-12=8 and the surplus suffices. If E<F and K>=25, a (3,K) interaction pays at least phi(K)>=20=7H-1, again enough.

Otherwise E<F, K=5, and there is no F-top interaction. Restrict F at 5. The maximal interaction pays at least (phi(5)-1)phi(3)=6 over the (7,E) projected baseline. The three allocation lower bounds are now respectively

    7E+F+1, 7F+E-23, 6F+6E-29.

All are >=7E+F-1=T if F-E>=4, since E>=9. The difference is even and positive. To rule out F-E=2, assume 5^b-3^a=2, a,b>=2. Modulo 9, the six-cycle of 5 implies b=5 mod 6. Then modulo 7, 5^b=3 implies 3^a=1 and a=0 mod 6. But b is odd; modulo 8, 5^b=5 would force 3^a=3, so a is odd, contradiction. Thus F-E>=4. This exhausts the last case and proves the theorem.

## 6. Reproducibility and next target

The supporting `sims/Full35715.lean` verifies fourteen arithmetic assertions (joint top budgets, all easy allocation branches, deficit caps, same-block payment, cover sums, small-conductor budgets, residue incompatibility, modular periodicity and the unbounded exponential equation, and exponent-versus-power bound); the conductor allocation, full-support convolution and geometric totient sums are analytic rather than an end-to-end Fourier formalization. Strict local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by leanchecker, passed; only standard axioms are reported. This is a new complete companion for the family, not a new independent original-question solution count. The proof suggests a more general technique: when an F-top block has a low maximum opposite conductor and trivial simple-prime stratum, full convolution cover forces every intermediate conductor to carry the nontrivial stratum, providing a telescoping payment across all missing levels. The next frontier is to combine this amplification with the corresponding opposite-axis estimates for larger simple primes and arbitrary prime powers.
