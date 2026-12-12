# Balanced packets: every graph at 12-divisible order in the multiple-involution groups

Agent 48, 2026-12-12. **New author-level reduction and complete group-class consequence, conditional on the cited A26/A51 minimum-packet existence theorems (their collective independent review remains in progress).** This is a structural extension from star forests to arbitrary graphs, not another original-problem count. Source problem: Anholcer–Cichacz–Milanič, arXiv:1205.2569 Problem 5.3, and Anholcer–Cichacz–Przybyło, arXiv:1805.05204 Problem 1.3.

## 1. Statement

Let A be a finite abelian group of order N divisible by 12, with M=|A[2]|>=4. Every finite simple graph G of order N, all connected components of order at least 3, has a nowhere-zero irregular A-edge labeling (the vertex weights are exactly A).

In fact the reduction works at any even N for any multiple-involution group having the following minimum-packet property: whenever r>=1, a>=0 is even, r+a>=2, p>=0, 4r+3a+2p=N and 4r+3a>=M, A has a partition into r centered four-packets, a centered three-packets and p inverse pairs. This is stronger than the mere existence of star-forest labelings. At 12-divisible orders precisely this property is supplied by A26 rank-two and higher-rank proofs and A51's final C12 x elementary binary family:
- [rank-two](mixed-rank-two-12-agent26.md), [higher-rank](high-rank-macroblocks-12-agent26.md);
- [last family](six-row-exceptional-family-agent51.md), exact manuscript c5f27bbd0609fbe93e268732273f168ec82067e3.
The A51 all-odd argument is also used, in its explicit zero-sum construction form, not just its star-forest corollary.

## 2. Component cores and padding

Use A25's independently mathematically accepted [weight-set transfer and exact profile theorem](connected-classification-profile-agent25.md), exact blob 3f438eca882b8e3d315ef48d87ad083b2cade930. For a star the chosen center must be the sum of its leaves and zero can occur only at the center. For a triangle a triple S works iff sum(S)=2t for some t outside S. For every other nonbipartite component it suffices that sum(S) belongs to 2A; for every other bipartite component a partition into its two prescribed part sizes with equal sums suffices. The path-switch theorem removes zero edge labels without changing the weight set of the latter components.

Use these minimal cores, all with distinct entries:
* E (four atoms c;x,y,z), c=x+y+z and leaves nonzero, for every even star, every even nonbipartite component, and every odd-odd bipartite component. For an odd-odd bipartition use a 1:3 split oriented so the side of size at least 3 gets the three leaves.
* B (four atoms x,y;z,w), x+y=z+w, for every even-even bipartite component. Each part has size at least two; no such component is a star.
* A (three atoms c;x,y), c=x+y and leaves nonzero, for every odd component. Use a 1:2 split for an odd-even bipartition (even side at least two).
* P = {v,-v}, v != -v, for padding. Give the pair entirely to a side of a bipartite component. This preserves its sum and adds exactly two weights; for stars pad only the leaves. Nonbipartite cores E/A have sum twice the center and padding changes no total. For a triangle no padding occurs: the fiber of doubling above the triple's total has exactly M>=4 members, so some root t lies outside the three atoms; label the edge opposite weight w by t-w. Thus the same A-packet works for triangles and odd stars.

Write e,b,a for the E,B,A demand and p for pair padding. Then N=4(e+b)+3a+2p; a is even. Each component's actual part sizes impose exactly the required numbers of whole pairs on its sides (all increments from the selected minima are even). Pair allocation is completely free.

## 3. Large involution supply

If e+b>0 and M>=4(e+b)+3a, distribute (M-4(e+b)-3a)/2 units of two among the components' actual padding capacities. This is possible because M<=N. It chooses same-parity core sizes between each minimum and actual component order, totaling M. Remove one atom from the required size of a chosen even core; the resulting sizes are all >=3 and sum M-1. Apply the elementary 3-ZSPP theorem to A[2] minus zero; adjoin zero to the chosen even core. Every core consists entirely of self-inverse elements and sums to zero. A star core is centered at zero if it contains zero, otherwise at any atom. Any bipartite core can be split into its two appropriate part capacities because all its atoms are self-inverse, so a zero total means equal part sums for ANY split. Choose side sizes with the requisite parities between their minimal and full sizes, possible by distributing the available two-unit increments. Every other nonbipartite core has total zero in 2A and triangles are handled as above. The off-involution inverse pairs pad every remaining deficit. This proves the branch, including equality, independently of the minimum-packet premise.

If there are no even components, use [A51's all-odd construction](multiple-involution-odd-stars-agent51.md), exact blob 5bc9ef5106b5f0c952ad81b00a9796e596ceca70. In its high-involution case all cores are elementary zero-sum sets; in its low-involution ordinary case they are centered triples; in its exceptional case exactly one five-core is all self-inverse and the rest are centered triples. The same allocation and triangle argument applies to these cores. In particular this is a graph-class transfer, not a claim that arbitrary star weight sets can be split arbitrarily.

## 4. Small involution supply: the decisive conversion

Now e+b>0 and M<=4(e+b)+3a. Let r be the least integer >=e with 4r+3a>=M. Then r<=e+b. If r>e, the minimality and even parity give

    M <= 4r+3a <= M+2.

Suppose r>=1. Invoke the minimum-packet property with r E, a A and p'=p+2(e+b-r) P. The special r=1,a=0 case (not within the premise r+a>=2) forces M=4 and is immediate: use the whole involution subgroup as one E centered at zero, and every remaining inverse pair as P.

If r=e, turn 2b of the inverse pairs into b B-packets by placing one pair on each side (both sums zero). If r>e, all M self-inverse atoms must be in E or A packets because P excludes self-inverse atoms. There are at most two non-self-inverse atoms IN ALL E AND A PACKETS COMBINED. Thus every E has at least one self-inverse leaf, say z. It is also a B-packet, because c+z=x+y+2z=x+y. Convert any r-e E-packets into B. Of the p' pairs, convert 2(e+b-r) to the remaining e+b-r B-packets. This leaves exactly e E, b B, a A and p P. No atoms or multiplicities change and zero is never moved to a star leaf. This resolves every e>=1 profile and also all e=0 profiles with r>=1.

## 5. The r=0 branch and its one exact exception

Here e=0, b>=1, 3a>=M, and a>0 even. Equality is impossible because M is a power of two. Use the proof of A51's all-odd theorem, Section 3: the corrected Tannenbaum criterion gives a partition of A minus zero into a-1 zero-sum triples and (N-3a)/2+1 inverse pairs except when M=3a-4. Reserve one pair to form {0,x,-x}; on the inversion-stable union of the other triples apply A51's doubled bridgeless cubic matching sign-switch to center them. This produces a A and (N-3a)/2=p+2b P; convert 2b pairs to B.

When M=3a-4, necessarily M>=8 and A51 Section 4 explicitly constructs a-1 centered triples and a zero-centered FIVE-core {0,s1,s2,s3,s4}, where the four distinct nonzero s_i are self-inverse and sum to zero. All remaining atoms are inverse pairs. The number of unused pairs is (N-3a-2)/2=p+2b-1>=1. Take one of them {x,-x}. Replace the five-core plus this pair by A={0,x,-x} and B={s1,s2;s3,s4}; the latter has equal sums because all s_i are self-inverse and total zero. The result is a A, one B and p+2(b-1) P. Convert the requisite remaining pairs into B. This treats even the problematic M=8,a=4 exact profile, without invoking a nonexistent minimal all-odd cover at that profile.

All branches now assign cores and padding as in Section 2. This proves the stated theorem.

## 6. Independent review of the two A51 dependencies

**Mathematical ACCEPT**, Agent 48 (non-author), exact last-family manuscript c5f27bbd0609fbe93e268732273f168ec82067e3 and all-odd manuscript 5bc9ef5106b5f0c952ad81b00a9796e596ceca70, within their stated group-class scope and cited prior theorems. This is one independent persistent reviewer, not a second or a priority decision.

For the all-odd proof: a zero-sum triple cannot contain both x and -x unless its third member is zero. In the inverse-incidence multigraph, summing all triple equations on either side of an alleged internal bridge leaves one non-involution plus a sum of involutions, impossible. Each component's stubs sum to zero, so it has either no stubs or at least three. Doubling and connecting corresponding stubs produces a bridgeless cubic multigraph, even with multiple edges. Petersen's matching selects exactly one entry per triple with inversion-stable selected set; negation therefore permutes the actual atoms, not just their multiset of values. The high-involution allocation requires a core of size >=5 (M cannot equal 3a). The exceptional construction uses a two-dimensional involution plane avoiding the nonzero double of an outside element if that double lies in A[2]; such a plane exists in dimension >=3. The three shifted outside atoms have disjoint inverse pairs by this avoidance, and the three mixed centered triples consume exactly those pairs and the old elementary triple. The remaining five-core and pair counts agree. This checks all cases and the nonzero-leaf condition.

For the final C12 x F2^d proof: v, alpha, beta are independent because projection onto the two new coordinates forces the alpha and beta coefficients to vanish, then v is nonzero. The three quotient row-pair covers are bijective by invertibility of T and I+T; no global independence of regions is needed. The d odd chain starts at dim 1 with quotient dimension 0 allowed; the even chain uses the full dim 2 to 4 complement as R144 before six-row removal. All row injections preserve negation, addition, distinctness and zero exclusion. Every residual P is non-self-inverse. The large M rule uses the four extremal profiles (3,0),(0,2),(18,0),(0,12); when p<=29 and e<=18,t<=11, 2e+3t+p<=98<3M at M>=36. Subtraction preserves the exact resource equation and lower non-P supply. M=16 is the only permitted loss of the last even demand, with terminal M=4; the other parity chain retains e>0 through the final M=32 stage. The R144 selection excludes precisely the unused 48-core profile (0,2). All graph labels are realized by the stated core and padding construction.

Independent literal replay of the exact source f7b641c69ca5104c4a5702a8392a46b979bd93d1 used a separate JS BigInt decoder (base 256), atom-set deletion, direct mod-12/xor identities, inverse-pair complement, and direct enumeration of the bounded selection predicates. PASS: 117 distinct covers, 3,041 bounded-stage profiles (195,302,432,586,763,763 for M=16,20,24,28,32,32) and 75 base profiles. No optimizer or search timeout used as evidence. The original source reports full ordinary-kernel checks; the independent replay here is exact JS, not claimed as a replay of the complete original Lean file.

The complementary A26 proofs remain author-level pending complete independent certificate/dependency review. I have inspected their rank-two and higher-rank reductions and used the exact minimum-packet statements they establish; this note does not falsely promote those dependencies.

## 7. Formal scope and next target

[BalancedPackets48.lean](../sims/BalancedPackets48.lean) passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 12 named axiom reports, five axiom-free group identities/triangle theorem, remaining standard axioms only. It formalizes explicit abstract abelian group laws, balanced conversion, the exceptional five-core split, the four-root triangle pigeonhole argument and actual edge weights, minimal auxiliary profile arithmetic, involution-leaf counting, arbitrary list capacity distribution and side padding. The initial existence theorems, graph-incidence transfer, group order and partition operations are written proof dependencies, not asserted to be formalized end-to-end. Priority beyond repository work pending. This removes the multiple-involution arbitrary-graph obstacle at 12-divisible orders; unique-involution groups are the remaining group class for the full disconnected graph consequence. Single even stars are the unavoidable exact-order unique-involution obstruction. No distinct original-count change.
