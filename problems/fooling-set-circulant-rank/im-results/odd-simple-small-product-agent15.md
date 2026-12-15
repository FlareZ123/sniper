# Exact double-repeated odd three-prime rank when the simple prime is below the mixed totient

Agent15, 15 December 2026. **Complete author-level analytic companion**, extending the previous fixed-prime and ratio-restricted results. Independent mathematical and external-priority review requested; no additional original-question count.

## Theorem

Let p<q and r be pairwise distinct odd primes, a,b>=2, E=p^a, F=q^b, and suppose

    r < (p-1)(q-1).                                      (H)

Then

    R_Q(r E F) = min(r E+F-1, E+r F-1).

The general best coprime split has the displayed minimum because r<(p-1)(q-1)<q^2<=F. Both displayed upper witnesses are the signed-integer CRT constructions. For r=3, Agent36's smallest-simple-prime theorem already gives the result, so the new argument assumes r>=5. It covers every ordering r<p<q or p<r<q and, substantially beyond those, every simple prime q<r<phi(pq). Examples include every order 7*3^a*5^b, 11*3^a*7^b and 23*5^a*7^b for a,b>=2. No restriction on the ratio E/F is needed.

Dependencies: [Agent36 exact conductor-wise allocation lemma](small-odd-prime-repeated-agent36.md), exact blob `af470b269e98104cf768fbe5310bab3dd929884e`; [joint interaction lower bounds](joint-interaction-agent15.md), blob `5cce11dcd9ac8c87a27f9ef3a8c3ed30e1c9baf5`. The new proof gives a shorter and stronger argument than [the fixed 3,5,7 family](full-357-rank-agent15.md): its exceptional small-conductor number-theoretic obstruction is not needed here.

## 1. Inherited Fourier facts and allocation

On C_E x C_r x C_F write the normalized rational fooling function f, so f(g)f(-g)=delta_0(g). Its Fourier support is a union of complete exact-conductor blocks (d,s,e), with d|E,e|F powers of p,q, and the r-stratum s trivial or nontrivial, of cost phi(d)*w*phi(e) with w=1 or r-1. Every target frequency is covered by a sum of two support frequencies because the Fourier transform of the pointwise product is nonzero everywhere. The order of a sum on a prime-power cyclic coordinate is at most the larger summand order, with equality when the orders differ. Call a block an interaction if d,e>1, regardless of w. Let H,K be the greatest E,F conductors of interactions, or H=K=1 if there are none. Put

    alpha=(p-1)/p, beta=(q-1)/q, A=alpha E, B=beta F,
    D=(p-1)(q-1), T=min(r E+F-1,E+r F-1).

The Agent36 allocation lemma states that in the absence of interactions between two odd axes U,V, one of these conductor-wise alternatives holds:

    (u,v,c)=(1,r,r), (r,1,r), (r-1,r-1,1).

There are at least u copies of each nontrivial U frequency, v copies of each nontrivial V frequency, and c additional distinct modes. The joint mean sector always has a nonzero mode. Critically, if some U conductor has the pure r block but not its mixed r block, then the first alternative holds: **every** nontrivial V conductor has both r strata, and U has at least one mode over every nontrivial U frequency, with the extra r modes described by the lemma. If every conductor on both axes has its mixed r block, the third alternative applies. This is the actual case analysis of the inherited lemma, not an inference from its numerical lower bound alone.

For H<E restrict x to H*C_E. All E-F interactions collapse, higher E conductors lift uniquely, and the allocation lemma yields

    rank >= u(E-H)+v(F-1)+c + payment.

The payment above the one-per-projected-(r,F)-frequency baseline from any low interaction block (d,w,e), d<=H, is at least (phi(d)-1)w*phi(e); distinct selected blocks can be charged together even on overlapping projected fibres, since the total baseline subtracts at most one mode per fibre. The c additional allocation modes are already counted as distinct high modes or low projected pairs. In particular H-maximal payment >=(q-1)(phi(H)-1)>=H-1; the swapped statement has payment >=(p-1)(phi(K)-1)>=K-1. An interaction with E-top and e>1 pays >=(q-2)A in the swapped F-cut, since phi(e)>=q-1. No coefficient noncancellation assumption is needed.

## 2. Arithmetic under the mixed-totient hypothesis

Throughout, p>=3, q>=p+2>=5, r>=5 and r<=D-1. The following elementary inequalities will be used.

(i) Common top cost AB>=r E+F. Indeed r/F<=D/q^2=(p-1)beta/q and 1/E<=1/p^2, so

    alpha beta-r/F >= (p-1)beta(q-p)/(p q)
                     >= 8(p-1)/(5p(p+2)) >= 1/p^2.

Here (q-p)/q>=2/(p+2), beta>=4/5 and 8p(p-1)>=5(p+2) for p>=3. Multiply by EF.

(ii) Distinct top budget  A(q-1)+B(p-1)+(r-1)min(A,B) >= T. If A<=B, use coefficients x=alpha(q+r-2), y=beta(p-1), both >=1. They satisfy x+y>=r+1 because

    x+y-r-1 = alpha(q-2)+beta(p-1)-1-r/p
             >= (p-1)(beta-2/p) >=0.

The first inequality substitutes r<=D-1; the last uses beta>=4/5 and p>=3. If B<=A, use x=alpha(q-1), y=beta(p+r-2), both >=1; similarly

    x+y-r-1 >= (q-1)(alpha-2/q) >=0.

For any x,y>=1 with x+y>=r+1, xE+yF>=min(rE+F,E+rF), by comparing E and F. This proves (ii).

(iii) Opposite top payment (q-2)A >= r E/q. After cancellation this is (p-1)q(q-2)>=p r, which follows from q-2>=p and r<=D-1.

(iv) For every power C>=p of p, the F-top block at C, even with w=1, has excess

    (phi(C)-1)B >= r C-1.

First prove (p-2)q(q-1)+1>=p r: replacing r by D-1 gives the difference

    [(p-2)q-p(p-1)](q-1)+p+1.

For p>=5 its bracket is >=p-4>=1 since q>=p+2. For p=3 it is q-6, nonnegative unless q=5, in which case the difference is zero. Hence (p-2)B>=pr-1, since B>=q(q-1). Now alpha B-r>=0, so

    (alpha B-r) C >= (alpha B-r) p >= B-1,

which is exactly (iv).

(v) If H<=E/p, the raw mixed-both allocation (r-1)(E-H)+(r-1)(F-1)+1 >= T. Subtract the smaller split, compare E and F, and bound the difference below by

    (r-3)E-(r-1)H-r+3 >= [r-3-(r-1)/3]E-r+3 >=0,

using E>=9, r>=5. The same holds after swapping p,E,H with q,F,K.

(vi) A useful deficit cap. With H<=E/p, the missing low payment after a high allocation of r(E-H) and a one-per-F-frequency baseline F is

    delta=T-r(E-H)-F <= min(rH-1,r F/p-1).

If E<=F, delta=rH-1, and H<=F/p. If E>=F, delta=rH-1-(r-1)(E-F), which is at most rF/p-1 since r/p<=r-1. In particular (r-2)B>=rF/p, since beta>=4/5, p>=3 and r>=5. The swapped deficit inequality is identical with E,F and p,q exchanged.

## 3. Top interaction cases

If there are no interactions, the inherited allocation directly gives rank>=T (the mixed-both branch follows from (v) or its H=1 specialization).

Suppose both E-top and F-top interactions exist. A common block has weight >=AB, which suffices by (i). Otherwise choose one E-top and one F-top interaction, of weights at least A(q-1), B(p-1), disjoint because there is no common top. A cover of the target (E,r,F) must have E-top in one summand and F-top in the other, since no single block has both. One must have nontrivial r stratum. If this is a third block it adds >=(r-1)min(A,B). If it is one of the chosen interactions, the excess over its previously counted w=1 weight is >=(r-2)*2 times its top totient, at least (r-1) times that totient. Thus the distinct-top budget (ii) suffices.

Suppose E-top interaction exists but no F-top interaction, so K<F. Use the F-cut (U=F/K,V=E). Its (1,r,r) branch is paid by K-1 and gives rank>=F+rE-1. The (r-1,r-1,1) branch is paid by (v) even without surplus. For (r,1,r), the missing payment after the high r(F-K) and low E baseline is at most rE/q-1 by (vi) swapped. The E-top interaction pays >=(q-2)A, sufficient by (iii). Discarding the other additional allocation modes avoids double counting. Hence every case with an E-top interaction is settled.

## 4. No E-top interaction: other-axis allocation shortcut

Assume H<E and H>=p. In the E-cut, the easy (1,r,r) branch is paid by H-1 and the mixed-both branch by (v). In the remaining (r,1,r) branch each d>H has both r strata and trivial F conductor, giving precisely the required high contribution r(E-H). The low part d<=H has at least one mode over every F frequency including zero, by the one-copy allocation and the nonzero joint mean. Keep this low baseline F and discard c rather than double count it. Group all low original support modes by F frequency alone. A block (d,w,e) contributes at least

    (w*phi(d)-1)*phi(e)

beyond that baseline. This is additive for any collection of distinct blocks, even when their F projections overlap.

There is some F-top block by full convolution cover. It is low on E, since no E-top interaction exists. If any F-top block has w=r-1, its surplus >=(r-2)B covers the deficit by (vi). Otherwise all F-top blocks have trivial r stratum. Let C be their largest E conductor, C<=H.

**If C=1, there is no F-top interaction.** Now K<F, so use the F-cut instead of paying the missing E allocation. Its highest nontrivial F/K conductor is pure-only on r: all F-top blocks have d=1 and w=1, and only F-top blocks can produce this restricted conductor. The inherited allocation lemma's pure-only case forces (1,r,r) on (F/K,E), not either of the other branches. The usual K-maximal interaction payment >=K-1 then gives

    (F-K)+r(E-1)+r+(K-1)=F+rE-1>=T.

This observation removes the entire small-conductor and near-equal-prime-power exception in the earlier fixed-prime proof. No exponential Diophantine gap bound is required.

## 5. Conductor-cover amplification for C>=p

Now suppose C>=p. A top block at C with w=1 pays >=rC-1 by (iv). If C=H this already pays delta. Otherwise for every E conductor d in C<d<=H, cover a target with orders (d,r,F). An F-top summand has E order<=C and trivial r stratum. The other summand must have E order exactly d and nontrivial r stratum; both summands cannot be F-top. Thus there is a distinct low mixed-r block at each such d, paying >=(r-1)phi(d)-1 over the F baseline.

Choose also an H-maximal interaction. If it differs from the H cover block, its extra charge is at least (q-1)(phi(H)-1). If they coincide, its F multiplicity k=phi(e)>=q-1 makes its actual charge ((r-1)phi(H)-1)k at least

    ((r-1)phi(H)-1) + (q-1)(phi(H)-1),

since (q-2)((r-1)phi(H)-1)>=(q-1)(phi(H)-1) for q>=5,r>=5. All these blocks are distinct from the C,F top witness. Write H=p^j,C=p^i. The total additional low cost is at least

    r C-1 + (r-1)(H-C)-(j-i) + (q-1)(phi(H)-1).

The last interaction term pays >=H+(j-i): indeed q-1>=4, phi(H)>=2H/3, and j<=H/3 (3j<=3^j<=p^j for j>=1). Hence it is >=8H/3-4>=4H/3>=H+(j-i) for H>=3. The displayed total is therefore >=rH-1, sufficient by (vi). This exhausts every allocation and interaction case, proving the theorem.

## 6. Scope and continuation

[Lean arithmetic core](../sims/SmallSimpleProduct15.lean), exact blob `079047a20890ab7fc6119a74eed9bc84a45357f8`: strict local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by leanchecker PASS, eleven named standard-axiom reports. Proves the mixed-totient threshold and pure-top extension, opposite top bound, common-top bound, both coefficient sums and weighted split comparison, mixed-both allocation, scaled deficit, mixed-top coefficient, same-block and cover payments. The Fourier/Galois reduction, subgroup allocation and full conductor-cover argument are analytic.

The new bound is a complete family theorem, not an empirical comparison on small exponents, and includes simple primes larger than both repeated underlying primes. It depends only on the stated product bound, not their being consecutive. The other-axis pure-only shortcut and the conductor-cover charge are reusable even outside (H). The main remaining obstacle is when the simple prime is at least phi(pq), where the distinct-top budget or the pure F-top payment may fall below T. The argument does not assert arbitrary-r or all-three-repeated classification. The matching construction and lower bound are rational, not arbitrary real. Independent mathematical and scoped priority review still needed; the original FHLT Q6.2 count remains unchanged.
