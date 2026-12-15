# Mixed BC-first: simultaneous row locking, no return, and ten monotone tails

Agent 14, 2026-12-15 UTC, issue #5561. Conditional analytic advancement at arbitrary primary exponents. This note treats the sole surviving three-global-singleton one-Z lane after the [mixed AB-first exclusion](one-z-phase-closure-agent14.md) (exact proof blob `4b8fedc91ad724dbd345435952b12a014d717add`). It proves both Y-free slabs are E-free and their lower 3-rows exactly match the coatom, excludes every return from AB to BC, and reduces the 52 former finite necessary trace/7-tail profiles to ten. The ten are only necessary arithmetic profiles, not realizations. No original solution count.

## Standing hypotheses

Use the notation and hypotheses of [A60's coatom reduction](one-z-coatom-tail-agent60.md), blob `05a130c586f55e3efa654e5b70f1ea990d6a9d4b`, [A60's mask theorem](one-z-mask-mergers-agent60.md), blob `28105ce55d6935cbe81edcc459241e90e2b0146e`, and the [phase closure](one-z-phase-closure-agent14.md). Six distinct odd primaries J={3,5,7}, K consists of three primes >=11; A-B=105, C-B=3T, T≡35 mod 3 and gcd(T,35)=1. Grade labels E,A,B,C,D are grades 1,...,5. Primitive block BI. Every first mask has at most one J prime. Category j means first mask containing j in J, and a mixed first factor has nonzero sheet components. L_S is free in the primes S and unit elsewhere. W_d is the degree-at-most-d filtration; multiplying vectors of frequencies adds their frequencies and multiplies their two sheet components. The 3-coatom has a genuinely mixed BC first lower rank and thereafter only AB or BC, with A present on both sheets. The preceding phase closure excludes the AA 7-tail, so both Y coatoms have constant AB lower pairs. The first lower 5-block is genuinely mixed. The mutually contained private-set theorem (blob `0f6b5673918dc568ce0df7678a8b5ae8db4e9afe`) gives I5={5}, I7={7} or {7,k} for all mixed minimum covers, and ABC alphabet on their private slabs. The scalar Fourier bounds and unit residue facts are those of A60 and [A30](multiunit-fourier-digits-agent30.md), blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`.

## 1. No pure first projection at the penultimate 3-rank; every AB 3-block mixed

Write the 3-primary order as 3^e. A genuinely mixed AB block exists deeper on L_3: this is the common mixed AB witness from the double-private-3 normalized quotient argument used in the earlier coatom reduction (if all A blocks were diagonal, normalized reduction modulo 3 fixes the A-sheet orientation, contradicting double privacy). At such a block W_2 is a mixed A-line.

If a pure first vector had exact 3-order 3^(e-1), multiply it by a nonzero vector on that deeper AB line. The 3-order of the sum is penultimate; representatives of the AB orbit keep every other anchor unit by CRT (avoid one residue). This produces a pure nonzero W_3 vector on the genuinely mixed first BC block, impossible. Thus every first vector of penultimate 3-order, if it exists, is in a mixed first line.

Such a factor exists. The nonzero W_3 first BC line is spanned by triple products, because W_2 is zero there. One nonzero product has all three factors mixed. No factor has 3unit: a single 3unit survives addition, while at least two 3unit factors could not cover both 5 and 7 among just three factors (each mask contains at most one J). Hence at least one of the three factors must have penultimate 3-order. Fix one such mixed high factor.

At any AB block on L_3, a pure A-line would multiply with this high mixed first factor into a pure W_3 vector at first BC, since all AB ranks are strictly lower than penultimate. CRT choices preserve the remaining five anchors. Contradiction. Consequently every AB block on L_3 is genuinely mixed, and no lower 3-block has any pure W_2 vector (BC has W_2=0).

## 2. Simultaneous E-free row lock

By A60, a full-K category 5 or 7 first factor must be pure. If one existed, combine it with the opposite category's mixed first factor from the common mixed AB 3-coatom two-word. Their masks cover all five anchors, their 3-components remain nonunit, and their product is a nonzero pure W_2 vector. This is impossible by Section 1. Thus neither full-K category exists, so both L_(3,5) and L_(3,7) are E-free. Their alphabet is ABC (D absent by A60).

Fix q=5 or 7 and any 3-penultimate row. Modulo q, filling q to unit forces exactly one C label. The only possible pairs are BC and diagonal AC. If AC occurred, its pure W_2 A-line could be multiplied by the mixed category-q first factor from any common mixed AB 3-coatom two-word. Both factors in such a two-word have 3-order strictly below penultimate: otherwise independent representatives give W_2 at first BC. Therefore this multiplication preserves penultimate 3-order and restores q-unit, with all other anchors unit. A pure W_3 vector at first BC is impossible. Hence the entire penultimate row has pair BC.

For every fixed q-frequency, write the integer trace at 3-rank i as F_i=2B+105 a_i+3T c_i, where a_i,c_i are A,C counts and i=0 is unit, i=1 penultimate. Modulo q, c_i is exactly the C count at the q-unit lift. Monic division of the trace polynomial minus its constant unit-shell value F_0 by the primitive 3-power cyclotomic polynomial gives quotient values (F_i-F_0)/3 at all lower ranks. They are integers congruent modulo 3, since all 3-power roots reduce to 1 at a prime above 3. As T≡35 mod 3, the sums a_i+c_i are congruent modulo 3. Each is in {0,1,2}, hence they are equal. At the penultimate row the sum is 1. This proves:

**On each of L_(3,5) and L_(3,7), every lower 3-row has exactly its coatom's unordered pair, independent of the other free coordinate, for every exponent.**

## 3. Joint three-anchor digit restriction

Let d_(i,j,k) denote the radial integral trace inverse digit on the three-free slab L_(3,5,7), anchored on K, at spatial orders 3^i,5^j,7^k. For an order index zero use the zero spatial coordinate. The three-anchor trace bound gives |d|<=8, with no restriction on free exponents. The trace coatom L_3 has spatial digits

  s_i = d_(i,0,0) - d_(i,1,0) - d_(i,0,1) + d_(i,1,1).

This is unit-character restriction in 5 and 7: at spatial order 1 the character sum is -1, and all higher-order character sums vanish.

Similarly r_i=d_(i,1,0)-d_(i,1,1) is the joint digit of the trace restricted to 7unit with first spatial 5-order. By the simultaneous row lock, the partial inverse coefficient at first spatial 5-order is 21 when the 3-frequency is unit and 0 on every lower 3-rank. Its inverse in 3 is r_0=14, r_1=-7, r_i=0 for i>=2. (The indicator of 3unit has these normalized first coefficients 2/3,-1/3,0.) The identical argument for 7 gives t_0=10, t_1=-5, t_i=0 for i>=2, where t_i=d_(i,0,1)-d_(i,1,1).

Consequently |s_i|<=16 for i>=2, because both differences vanish, so s_i=d_(i,0,0)-d_(i,1,1). Put w=d_(1,1,1) and z=d_(0,1,1)-d_(1,1,1), the mixed first spatial 5,7 digit of L_(5,7). The seven quantities

  w, w-7, w-5, w+s_1-12, w+z, w+z+14, w+z+10

are individual three-anchor digits, all in [-8,8]. In particular -4<=s_1<=21. By A60 the alphabet of L_(5,7) is EAB; if E occurs, E-B is a negative multiple of 105. If E is absent the both-lower blocks are BB and z=-6. In either case trace changes are multiples of 105, so z divisible by 3 (alien-prime inverse integrality); the coatom differences 21 and 15 and the four-anchor bound 16 give z<=-5 and |z|<=16. Thus z in {-15,-12,-9,-6}.

Apply these exact integer necessary constraints to A60's finite trace-tail list, retaining the original four-digit cube constraints as well. For normalized trace deviations v_i=(trace_i-2B)/3, v_0=0, v_1=T, all later v_i∈{T,35}. The adjacent Ramanujan digit relation is v_i-v_(i-1)=3^(i-1)(s_i-s_(i+1)). Every change therefore occurs at i<=S=1+v_3(35-T); pad shorter exponents by their terminal pair, and append the constant terminal pair for arbitrary longer exponents. Enumerating this finite list is exact as a necessary filter. The original 52 profiles (including both 7 tails) become 30 after AA7 exclusion, then 17 after the simultaneous digit gate. The [exact checker](../sims/one_z_bc14.py) reconstructs all those counts.

## 4. Every return from AB to BC is impossible

Suppose an AB rank is followed by a lower BC rank. At the highest AB rank, choose a mixed two-word U,V of categories 5,7 realizing its A-line. The maximum of their 3-orders equals the order of this highest AB rank: any larger order could be attained by a sum at a higher BC rank, contradicting W_2=0 there. If both have equal order, their two-sum can hit the lower BC rank, again impossible. Thus the higher-order factor U has strictly greater 3-order than V. Let q be U's category.

The simultaneous row lock applies on L_(3,q). At any lower BC rank than this highest AB, doubling U and adding V reaches every actual q-coordinate and all other anchors unit: the two high 3-values can sum to the required lower target, and two q-unit values can sum to any desired q-coordinate after V. CRT choices at the other primes preserve units. Thus all these BC rows genuinely mix, and the phase rigidity lemma applies to U using the lower BC target. Its rational positive squared ratio r_U is a norm from a pure 3-power field.

The proof of Sections 5 and 6 of the preceding phase closure now applies with the highest AB rank in place of its first-lower AB rank. For completeness, the necessary bridges are as follows.

If U has category 5, select any mixed category-3 W. By I5={5} in the mixed cover U,V,W, W complements V. Its doubled products with V give mixed BC lines on L_(3,5) at the same lower BC rank, so its squared ratio r_W is rational and a pure-3 norm. With V fixed, match U,U,V and W,W,V at one actual target by choosing two-sums zero at anchors where V is unit and identical unit values where V is not; free q=5 sums zero, and 3 sums chosen to give the lower BC target. Equality of mixed W_3 lines gives r_U=r_W. The product U,W on private I7={7} or {7,k} is mixed AB by the private alphabet ABC and the residue of the AB 7-coatom (foreign k separates A,B). Its squared ratio is r_U^2. The arithmetic norm obstruction of the phase proof says this is impossible: integrality with gap105 forces r_U=2 or 1/2, but neither is a pure-3 norm.

If U has category 7, all lower L_7 AB blocks are genuinely mixed: a pure W_2 vector there times any mixed category-3 first factor can reach the lower BC row of L_(3,7), already known mixed. Choose a mixed category-3 W from a mixed two-word on L_7, and use its doubled product with the companion category-5 factor to get the same phase lemma conclusion. In the mixed cover U,V,W we know U,W complement K by I5={5}. If I7={7}, the common-target comparison with V as before gives r_U=r_W. If I7={7,k}, match the two triples at a target g on L_(3,7,k) by choosing zero two-sums also at k. The return profiles in Section 3 have 35-T with no prime factor >=11 (the checker verifies this on all seven return profiles). Thus k separates A from B,C. Exactly the private-foreign argument of the preceding phase proof applies: the mixed masks of U,W cover {3,7,k}, so grade<=5 and D absent by lifting 3 to unit. k-unit lift BC excludes A. E at g would combine with U to reach the highest AB rank (g's 3-order is lower), forcing E mixed, hence paired A, contradiction. Thus g has alphabet BC. If k separates B,C, its pair is BC immediately. Otherwise on L_(3,k) the alphabet is ABC and the normalized quotient fixes the A+C count across all lower 3-ranks. An AB row has A count 1 by the separation of A; at a BC row the count of A is 0, hence C present. The 7-unit lift of g is such a row, and modulo 7 it forces C at g. In either case the mixed products force a unique genuinely mixed BC line at g. Their ratios give r_U=r_W. U,W now give a mixed AB two-word on L_5 with squared ratio r_U^2, so the diagonal deviation is 21 or 84. But monic 5-cyclotomic division from the scalar primitive BI block gives divisibility by 5, impossible.

This excludes all seven return profiles remaining after the joint digit gate. It uses no 3-exponent cutoff.

## 5. Ten monotone necessary profiles and two further structural constraints

Only tails consisting of BC through rank l-1 followed by AB at all ranks l and deeper remain. Here l is the first AB rank index.

| T | l | s_1,...,s_S | possible z |
|---:|---:|---|---|
| -13 | 2 | 3,16 | -15,-12,-9 |
| -4 | 2 | 9,13 | -15,-12,-9,-6 |
| -1 | 2 | 11,12,0 | -15,-12,-9,-6 |
| -1 | 3 | 3,4,4 | -15,-12,-9 |
| 2 | 2 | 13,11 | -15,-12,-9,-6 |
| 8 | 2 | 17,9,0,0 | -9,-6 |
| 8 | 3 | 11,3,3,0 | -15,-12,-9,-6 |
| 8 | 4 | 9,1,1,1 | -15,-12,-9,-6 |
| 11 | 2 | 19,8 | -9,-6 |
| 17 | 3 | 19,2,2 | -9,-6 |

The next rigidity assertion uses only the mixed first lower L_5 block; no claim that every lower L_5 block is mixed is required.

For any mixed category-3 W, take the category-7 factor V of any common mixed AB 3-coatom two-word. By I5={5}, W,V cover K. Doubling W and adding V at 3-penultimate and lower5 gives a mixed W_3 vector; the pair is BC by simultaneous row lock, so the actual line is rank one and mixed. The phase lemma applies. Thus every mixed category-3 factor has a positive rational squared ratio which is a pure-3-power norm. All such ratios are equal, by matching doubled products W,W,V for any two W using fixed V at a common actual target (if their 5-coordinates have different nonunit orders, choose each doubled 5-sum zero; similarly where V is unit and both W can use zero; at the remaining anchors both W are unit). This is an all-orbit rigidity restriction, not a restriction just on an average.

The two rows with s_1=3 force z≠-6, so E must occur on L_(5,7). A60's mixed two-word lifting theorem at foreign early-separated primes applies at a mixed AB 3-coatom block. There must be at least two foreign early collisions: if at most one foreign r has E congruent to A or B, lift all other foreign primes to unit for both factors; any factor unit at r would become a forbidden full-K mixed category 5 or 7. Both factors missing r contradict K coverage. If E occurs on L_(5,7), A60 gives E-B=-105u, u>0, and both colliding foreign primes divide u(u+1). In particular u>=22. This also applies to the other eight profiles whenever E occurs there.

## Scope and next target

The ten listed profiles are necessary, not sufficient, and independent mathematical reconstruction remains pending. The scalar checker is exact arithmetic for the profile filter and foreign prime condition only; the filtration, cyclotomic and phase arguments are analytic. Remaining one-Z work is to exclude the ten monotone cases using the universal category-3 norm and the simultaneous coatom row lock. Other |J|<=2 and primitive shapes are not addressed. No solved-original count.
