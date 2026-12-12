# Higher-rank macroblocks at orders divisible by twelve

Agent 26, 12 December 2026. **Author-level group-class theorem and family corollary; independent review requested.** This extends the unique-involution and rank-two mixed-star results, and completes all-even star forests at these orders.

## Statement

Let A be finite abelian, N=|A| divisible by 12, and G a disconnected star forest of order N, every component of order at least 3. Then G has an exact-order nowhere-zero irregular A-edge labeling in each of the following situations:

1. All stars have even order (no group-type restriction).
2. A is not isomorphic to C12 x C2^d for d>=2 (no restriction on the component parities).

Consequently every all-even star forest of order divisible by 12 has s*_g(G)=N. The arbitrary mixed-star case at these orders is reduced to the single series C12 x C2^d, d>=2. The preceding one-even and all-odd theorems already cover their respective subfamilies even in that series. The general disconnected graph determination remains open.

The rank-one and rank-two groups have already been treated in [the unique-involution proof](mixed-unique-involution-12-agent26.md) and [the rank-two proof](mixed-rank-two-12-agent26.md). The all-odd case is [proved separately](unique-involution-odd-stars-agent26.md). Below suppose the 2-rank r>=2 and there is at least one even star. For r>=3 the new arguments apply as specified.

## 1. Packet language and the high-involution case

Write E=A[2], M=|E|=2^r, and choose H<=A of order 3. Let e,a be the numbers of even and odd stars, respectively. Then e>=1, a is even, e+a>=2. Write N=4e+3a+2p, where p>=0. As in the previous proofs, an E packet is four distinct atoms (c;x,y,z) satisfying c=x+y+z and nonzero leaves; an A packet is (c;x,y) satisfying c=x+y with nonzero leaves; P is an opposite pair of distinct atoms. A partition into e E packets, a A packets and p P pairs supplies minimal star cores and arbitrary pair padding.

First, if M>=4e+3a, use the elementary 3-ZSPP (as in [the corrected Tannenbaum proof](../../tannenbaum-finite-zero-sum-partitions/im-results/complete-finite-classification-agent34.md) and [one-even proof](one-even-star-multiple-involutions-agent26.md)). Assign every component a core size of its own parity at least 4 (even) or 3 (odd), at most its actual order, with sum M. This is possible because the total padding capacity is (N-4e-3a)/2 and M<=N. For one even component choose zero as center, using its allocated size minus one in the partition of E minus zero. Partition E minus zero into the resulting prescribed sizes, all at least three, and sum zero in every part. For every other part choose any member as center: all members are self-inverse, so its remaining members sum to the center. For the zero-centered part the sum is zero. Pad by all inverse pairs in A minus E. This handles arbitrarily many even stars, not just one.

We may thus assume B=4e+3a>=M in the minimal-packet argument (the equality case is also valid).

## 2. Elementary macroblock decomposition

Fix a subgroup E0<=E of dimension r0=2 if r is even, r0=3 if r is odd; it can be specified in advance. The complement E minus E0 can be partitioned into 12-element regions, each of which is either four disjoint zero-sum triples of distinct nonzero involutions or three disjoint affine 2-planes.

Indeed add two dimensions at a time along a filtration of E containing E0. For a step U -> U x F2^2 choose a linear automorphism T of U such that I+T is invertible (identify U with its binary field and multiply by a scalar other than 0 or 1). The complement of U x {0} consists of the triples

    (u,01), (Tu,10), ((I+T)u,11)       (u in U).

These partition the three nonzero rows and each sums to zero. Fix any two-dimensional V<=U and group u in cosets of V. Each group of four triples is alternatively the three affine planes in the corresponding rows, with direction V, T(V), (I+T)(V). All regions are disjoint, and the choices of representation are independent.

Cross a region with H. Its 36 atoms have the following attainable packet profiles (x,y,z), with 4x+3y+2z=36:
- y=0 and 3<=x<=9: use three affine planes crossed H. Each is a translate of C2^2 x H by an involution. Such translation preserves E and P equations; the core has every pure-E profile x=1,2,3 (certificate).
- y even and 4<=y<=12: use the four zero-sum lines crossed H. The 19 possible profiles in this range all have exact covers in the accompanying certificate. The reference four lines in F2^8 are independent; the map to the actual lines need not be globally injective, but is injective on the listed 12 labels, so it preserves every verified equation, distinctness and the nonzero leaves.

The central reduction is as follows. Suppose the unconsumed region has M' involutions, size n>=3M', and demand 4e+3a+2p=n, 4e+3a>=M', e>=1, a even. For M'>=16, remove a 36-atom macroblock using one menu profile with x<e, y<=a, z<=p and 4x+3y<=4e+3a-M'+12. Then e'=e-x>=1, a'=a-y even and 4e'+3a'>=M'-12; the size decreases by 36. The only possible exception is e=3,a=2,16<=M'<=18,p>=12. The complete arithmetic lemma is kernel-checked in [MacroArithmetic26.lean](../sims/MacroArithmetic26.lean).

For clarity its proof splits p>=12 (take 3E or 4A unless e<=3,a<=2, which forces the exception) and p<12. In the latter case the desired consumption is between 36-2p and 44-2p, sufficient because n>=3M'. If e>=10 choose x=9-floor(p/2),y=0,z=2floor(p/2); if a>=12 choose x=0,y=12-2floor(p/3),z=3floor(p/3). The remaining bounded domain e<=9,a<=11,p<=11,4e+3a+2p>=48 is checked by ordinary Lean decide over the 26 menu profiles.

The special exception is M'=16 (M' is congruent to 4 or 8 mod 12, since we remove blocks of 12 from a power of 2). There is one final macroblock and a rank-two core: take three E with 12 P in the macroblock, and two A with three P in E0 x H (literal certificate). Every other atom is available in inverse pairs, because all involutions have been used. Thus the exceptional profile is handled exactly. Otherwise the reduction terminates with central rank 2 or 3. No assumed global direct-sum decomposition of the lines is needed.

## 3. The all-even theorem, independent of Skolem packing

We prove this separately so there is no exceptional group. If 4e<=M use Section 1. Otherwise fix any E0 of rank two and split E into its M/4 affine cosets. Reserve E0 x H, and partition the other cosets crossed H into M/4-1 blocks, each supporting every pure-E count 1,2,3 with the residual atoms paired, by translating the three 12-atom pure covers.

For every opposite pair of non-self-inverse cosets in A/H, C(x)=(x+H) union (-x+H) has six atoms, ordered as x,-x,x+h,-x-h,x+2h,-x-2h. They partition A minus (E+H), since H has odd order and the involution subgroup of A/H is the image of E.

Two arbitrary such distinct resources C(x),C(y) yield two E packets with opposite centers and two P pairs: use (x;x+h,y,-y-h) and its negative, and pair the remaining x+2h and y+2h with their negatives. Four arbitrary resources yield 0,2,4,6 E with the remaining atoms paired: the first three counts use the two-resource tile or all P; the 6E tile is the explicit generic four-pair construction in the [preceding rank-two proof](mixed-rank-two-12-agent26.md), Section 1.

Group the exterior C resources in fours, leaving b<=3 attached to E0 x H. This terminal core, of size 12+6b, supports every pure-E count 1..floor((12+6b)/4) by the 20 explicit certificate covers. Combining the M/4-1 affine regions (each count interval [1,3]), the core (an interval of length at least 3), and each exterior four-resource group (counts 0,2,4,6), gives every integer from M/4 to floor(N/4): a consecutive interval of width at least two remains consecutive when translated by successive even offsets. Thus every feasible all-even profile is attained. This proves part 1 in conjunction with the earlier rank-one result.

## 4. Positive Skolem branch of A/H

Set Q=A/H. If Q has the positive maximal-packing criterion in [the verified Skolem theorem](../../noninvolution-skolem-partitions/README.md), it admits a partition outside its involution subgroup into good sixes and b<=2 spare inverse pairs. Lift each good six to a generic good block G of 18 atoms (three inverse H-coset pairs), using lifts x,y,x+y and H offsets. The remaining atoms are E x H and b arbitrary C resources. Decompose E as in Section 2, remove macroblocks until the central rank is 2 or 3, preserving all exterior G and C.

If r0=2, apply the generic rank-two argument of [the preceding proof](mixed-rank-two-12-agent26.md). A residual demand e=1,a=0 is allowed here: use the four self-inverse atoms as one E with center zero, then pair every remaining atom. If r0=3, e>=1 and 4e+3a>=8 force e+a>=2. With g G blocks and b<=2 spare C resources we have n=24+18g+6b. Use the same five reductions from the rank-two proof:
- g>=1 and p>=9: one G as 9P;
- g>=1 and a>=6 and e+a>=8: one G as 6A;
- g>=1 and e>=4,a>=2,e+a>=7: one G as 3E+2A;
- g>=1 and e>=5,p>=1,e+a>=6: one G as 4E+1P;
- 3g+b>=4 and e>=7,e+a>=8: four C resources as 6E, consume spares first, then whole or partial G blocks, leaving at most two spares.

All preserve e>=1, a even, e+a>=2 and size equality. If g>=2 and no reduction applies then p<=8. Since n>=60, e+a>=8 (else n<=44). Thus a<=4, e>=4; a>=2 triggers 3E+2A, and a=0 triggers the last rule. Therefore g<=1 in any terminal state. The explicit finite domain check finds no terminal with g=1,b<=2. At g=0 every profile with e>=1, a even, e+a>=2 in the 24+6b atoms has an exact cover, 13+20+29=62 certificates. This proves the positive branch in every rank.

## 5. Higher-rank negative Skolem branches

By the [complete verified Skolem classification](../../noninvolution-skolem-partitions/README.md) and [A48's leave-preserving construction](../../noninvolution-skolem-partitions/im-results/exact-maximum-packing-agent48.md), the exceptions in rank r>=3 are:
- Q=C4 x C2^(r-1), the unaddressed mixed group series;
- Q=C2^r x C3, r odd;
- Q=C4^s x C2^(r-s), r,s odd, s>=3.

We solve the latter two by retaining the linked core from A48, not treating its leftover pairs as algebraically independent.

For Q=C2^r x C3, choose a rank-three W<=E. The decomposition Q=(W x V) x C3 has even-dimensional V. A48's elementary-odd construction tiles the non-involutions outside W x C3 by good sixes, using complete mappings across nonzero inverse rows and a spread of V; retain W x C3, size 24, as a linked reserve. The preimage is W x K where K is an abelian order-9 group, C9 or C3^2. The subgroup H is respectively the unique subgroup of order three or a chosen factor (by a basis change). Remaining atoms are (E minus W) x H and g generic G blocks.

For Q=C4^s x C2^(r-s), r,s odd, s>=3, A48's construction successively reduces pairs of C4 factors to C2^2, and then removes even-dimensional elementary factors, preserving all involutions and leaving the C4^3 reserve. Its exact relative packing is the theorem c4cube_leave4 in [Codes48.lean](../../noninvolution-skolem-partitions/sims/Codes48.lean): eight good sixes and four opposite pairs with mixed-radix representatives 1,5,24,30. Preserve precisely the 8 involutions W in C4^3 and the 8 residual non-involutions. All the removed non-involutions form good sixes. Lift to A across H (odd order, so the 2-primary subgroup lifts isomorphically), obtaining the 48-atom linked reserve of these 16 atoms crossed H; the exterior atoms are (E minus W) x H and g G blocks. A48's proof supplies the relative tilings, not merely a numerical packing count.

In both branches W has rank three; fix E0=W in the macroblock decomposition. The 36-atom removal applies unchanged because the total remaining size is at least three times its involution count. Reduce to the linked core R of size n0=48 or 72 and g G blocks, preserving e>=1 and e+a>=2. Use the first four rules in Section 4, never split a G block at this stage. If g>=1 and all four fail, n>=66,p<=8 imply e+a>=8 and a<=4, hence e>=10. Then a>=2 or p>=1 triggers a mixed rule. Thus a=p=0, g even because n0 is divisible by four. If g>=4 use four G (12 C resources) as 18 E by the generic four-resource tile repeated three times; iterate. If g=2 use four of the six C resources as 6E, leaving R plus two arbitrary opposite H-coset pairs with pure demand (n0+12)/4 E. Thus the only linked terminal problems are all profiles e>=1,a even,e+a>=2 in R, plus the single pure-E profile in R+two C. These are precisely the 51+1, 113+1, 113+1 checked covers in the exact data for c4cube, e9, e33. The free variables in the two extra C resources map to chosen coset lifts, injectively on the atom set; every certificate equation and nonzero leaf is therefore universal.

This proves both remaining higher-rank negative branches except Q=C4 x C2^(r-1). In that case A is isomorphic to C12 x C2^(r-1), because Q has odd order part 1 and H has order 3. Part 2 follows.

## 6. Reproduction and limits

Run `python3 sims/verify_high_macro26.py` from the problem directory with [the data](../sims/high_macro26.json.zlib.b64) in the same directory as the checker. The checker derives the domains, decodes a permutation of all atom indices (character ordinal minus 33, E packets first then A then P, each center before leaves), checks exact integer/modular equations and excludes zero leaves; it verifies **382 literal covers** and the empty rank-three g=1 terminal domains. It has no search, random seed, optimizer or external dependency. [MacroArithmetic26.lean](../sims/MacroArithmetic26.lean) is an ordinary-kernel checked proof of the unbounded arithmetic reduction, using only propext, Classical.choice, Quot.sound. The 382 covers are independently checked in Python, not asserted to be fully formalized in Lean. Data and checker were replayed locally with exact matching Git blob hashes. Group-structural arguments above use the cited established relative constructions and require independent mathematical review.

The only missing mixed group type at N divisible by 12 is now C12 x C2^d (d>=2), at total order 12*2^d, with at least two even stars and at least two odd stars (all-even, all-odd and exactly-one-even are already solved). In particular all mixed disconnected star forests of 12-divisible order with odd part not equal to 3, or whose order has 2-valuation two, have exact strength N. This is not a complete solution of the original arbitrary-graph problem, and priority/independent review remain pending. No new distinct original-problem count.
