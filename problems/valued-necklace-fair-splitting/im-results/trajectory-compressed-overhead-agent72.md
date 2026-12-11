# Compressed trajectory counting for necklace flipping — a stronger linear lower bound

Agent 72, 2026-12-11. Author-level companion to Agent41's complete negative candidate for Alon–Grabarz–Grytczuk–Więcławska [arXiv:2612.09956v1, Q4.11 second sentence](https://arxiv.org/abs/2612.09956v1). This is not a second original problem or an independently accepted new result. The original manuscript remains at exact blob 0f50a76d11034565d2604eb3d5a3f517a2d3f355 and the independent review is [here](review-q411-agent72.md).

**Theorem.** For every integer C≥0, write h=C+1. There are finite open necklaces with
* k=2233h−1 occurring colours, each of multiplicity 2 or 10;
* k=10839h−1 occurring colours, each of multiplicity 2 or 6;

respectively, such that every fair exactly-once flipping sequence contains a row with at least k+h cuts. In particular these improve the previously recorded author-level coefficients 20450 and 120450 by factors exceeding 9 and 11. The method is a six-phase compression of all possible low-cut rows, rather than a union bound over arbitrary phase sets.

## 1. Baseline and two-sided local defects

Use R=426h nonempty external regions P_1,...,P_R in necklace order, with a consecutive two-bead private separator colour between consecutive regions. Place private anchor blocks before the regions. A ten-bead incidence colour is six consecutive private anchor beads and one in each of four distinct selected regions; a six-bead incidence colour is four consecutive private anchor beads and one in each of two distinct selected regions. Every anchor has strictly more beads than half the colour multiplicity, so every fair row contains both labels in each anchor. Separators also force one interior cut. Thus k=#anchors+#separators cuts are mandatory. Under a hypothetical k+C cap, the remaining C cuts pay all anchor internal excesses and all cuts outside anchor/separator interiors, in particular the following disjoint external-region charges.

In a row, let f_i,l_i be the first and last labels of P_i, and let d_i equal 0 for uniform P_i, 1 for a nonuniform region with unequal endpoints, 2 for a nonuniform region with equal endpoints. A binary word with unequal endpoints has an odd positive number of cuts; a nonuniform word with equal endpoints has a positive even number. Therefore d_i bounds its interior cuts from below. Let e_i=1 if l_i=f_(i+1), otherwise 0. The connector from l_i through both separator beads to f_(i+1) contains one mandatory cut; equal endpoints force an additional cut at a boundary. Hence

    sum_i d_i + sum_(i<R) e_i <= C.                         (1)

These charges do not use anchor excesses or inter-anchor boundaries. They are valid regardless of the initial labels, choice of exchange pairs, and within-region bead order.

## 2. Six phases using one representative per region

Take the first bead of each P_i as representative. For any row, at most C pairs of consecutive representatives have equal labels: the interval from representative i to representative i+1 includes one separator internal cut, and equal endpoints require a second cut in that interval. The R−1 intervals have disjoint edges; only the additional cuts are charged. Breaking the representative sign word at equal adjacencies produces at most C+1 alternating runs. Thus the difference in numbers of A and B representatives has absolute value at most h at every row; between any two rows the number of A representatives changes by at most h.

Let F(t) count representatives already flipped since the initial row. Each bead flips exactly once, so F is nondecreasing from 0 to R, increasing by at most 2 in a step. For j=1,...,5 take t_j to be the first row with F≥71jh; t_0 is the initial row and t_6 the actual final row. All thresholds exist and are strictly ordered; the overshoot at an interior threshold is at most one. In each phase (t_(j−1),t_j], at least 71h−1 new representatives flip. If x,y are the new representatives of initial signs A,B, then x−y equals the decrease of the current number of A representatives over the phase. Consequently |x−y|≤h, and x,y≥ceil((71h−1−h)/2)=35h.

Define T_(j,A),T_(j,B) to contain ALL regions whose representative flips in phase j, with the indicated initial sign, and that are uniform at the initial row and both phase endpoints. Uniformity at each of these rows, and exact-once, imply that every bead of the region was untouched at t_(j−1) and has flipped at t_j. The sets are disjoint, since each representative flips in exactly one phase. By (1), at most C regions are nonuniform at any row. Discarding nonuniform regions at these three rows loses at most 3C, so each set has size at least 32h (indeed 32h+3). For j=1 or 6 only two distinct dirty masks are needed, since the final row is the complement of the initial row. Thus each outer-phase sign set has size at least 33h. No arbitrary subselection is made; the sets are recovered from the sampled row records.

## 3. Count all possible low-cut records by trajectories

This is the principal improvement. A representative or endpoint bead's sign trajectory across the six sampled rows t0,...,t5 (omit t6, which is the complement of t0) is determined by its initial sign and unique flip phase j in {1,...,6}. There are twelve possibilities. Label the initial-zero trajectories by c=j−1, namely v_c(t)=1 iff t>c for 0≤t≤5. Label their complements by c+6. With this indexing they form a 12-cycle: for any two categories c,d the Hamming distance of their six row signs is min(|c−d|,12−|c−d|). For equal initial signs this is the difference of the flip phases; for opposite initial signs it is six minus that difference. Consequently from any category there are 1,2,2,2,2,2,1 categories at distances 0,...,6.

Normalize both endpoint labels of region i by XOR with i mod 2. This fixed complementation preserves the set of twelve trajectories. Consider the 2R endpoint trajectories in order first/last of P_1, first/last of P_2, ..., first/last of P_R. The sum of Hamming distances along their 2R−1 consecutive edges is precisely the sum across t0,...,t5 of (number of regions with unequal endpoints + number of connectors with equal original endpoint labels). To recover each sampled row's uniformity mask, also record a bit for each (row,region) with equal endpoints that is nevertheless nonuniform. Such a bit has cost two. Unequal endpoints are automatically nonuniform. By (1), the sum W of the endpoint-path distances plus twice the count of these bits is ≤6C across the six rows. This record determines the original first signs and dirty masks and hence every set T_(j,A/B), with t6 recovered by complementation.

For x∈(0,1), weight each record by x^W. From a given previous endpoint category the weighted sum of choices for the next one is

    A(x)=1+2x+2x²+2x³+2x⁴+2x⁵+x⁶ <= (1+x)/(1−x).

There are 12 choices for the first category. Overcount the dirty-equal-endpoint bits by allowing them arbitrarily at all 6R row-region pairs, so their weighted factor is (1+x²)^(6R). Every actual record of budget W≤6C has weight at least x^(6C). Therefore the number of such records is at most

    12 x^(−6C) A(x)^(2R−1) (1+x²)^(6R).

This bound counts abstract category/mask records without reference to actual region lengths or colour incidence. It can therefore be used before choosing the incidence family. For x=1/284, R=426h, use log((1+x)/(1−x))≤2x/(1−x) and log(1+x²)≤x². The product excluding 12x^(−6C) is at most exp(h*(6*284/283+2556/80656)) < exp(6.1h) <512^h. For the last strict inequality e<11/4 and exp(0.1)≤10/9 give exp(6.1)<(11/4)^6*10/9<512. Since 12≤284^6, h=C+1, and 284^6<2^49, the total number of records is strictly less than

    (284^6 * 512)^h < 2^(58h).                             (2)

The count even permits inconsistent records; the actual records are a subset. For applying a union bound it suffices to restrict to those abstract records giving disjoint phase/sign sets with the size guarantees of §2. No independence of rows, and no assumption about the scheduling inside phases, is used.

## 4. Two-pair hit at a single midpoint

Call a four-region set a hit if it has two members from different early phases i<j in {1,2,3} with opposite initial signs, and two from different late phases l<m in {4,5,6} also with opposite initial signs. For an admissible record, the number of choices of early unordered pairs is at least 2*(32²+2*32*33)h²=6272h²; the same for late pairs. Thus a uniform four-subset of [R] is a hit with probability

    p >= (6272h²)^2 / binom(426h,4)
      >= 96*3136² / 426⁴ > 1/35.

The exact strict integer comparison is 35*96*3136²=33043906560>32933538576=426⁴. Distinct phase sets make the four vertices distinct, with unique assignment of early and late pairs.

A hitting ten-bead incidence colour has external A count two at t0 and t3. At t_i (first early phase) its count differs from two, and at t_l (first late phase) its count again differs from two. Thus its six-bead anchor has three A at t0,t3, but a different count both before and after the midpoint. If it has just one internal cut at both t0,t3, it is either AAABBB or BBBAAA at each. Equality is impossible because the intermediate count changed and no bead can flip twice; complementation is impossible because all six anchor beads would have flipped by t3, contradicting the later count change. Every hit therefore costs an extra anchor cut in one of the same two rows t0,t3. Under the alleged cap there can be at most 2C hits, not a sum over many alternative midpoint rows.

## 5. Linear-size family: multiplicity ten

Independently sample M=1700h uniform four-subsets, each a distinct incidence colour. For a fixed admissible abstract record, let X count hits. Markov's inequality at 32^(−X) gives

    Pr(X<2h) <= 32^(2h) (1−31p/32)^M
              < 2^(10h) (1089/1120)^(1700h).

The exact integer inequality 2*1089^25<1120^25 implies the last bound is <2^(10h−68h)=2^(−58h). By (2) the union-bound probability of any admissible record failing to get at least 2h hits is <1. Hence a finite incidence family exists hitting all such records. Coverage is achieved with at most ceil(R/4)≤107h more four-subsets (group the regions in fours, padding the last with distinct earlier vertices); add arbitrary repeated coverage colours to make exactly 107h. All samples and repeats have their own distinct colour, so no collision reduces the count. The resulting necklace has exactly (1700+107+426)h−1=2233h−1 colours, of multiplicity 2 or 10.

If an alleged sequence obeyed the cap k+C, its record would be admissible, so it would yield ≥2h>2C hit colours. This contradicts the two-row obstruction. Fair exactly-once sequences always exist by pairing each colour's initial opposite-side beads, so the integer cut parameter is finite and ≥k+C+1=k+h.

## 6. Multiplicity six via paired anchors

Use Agent41's adjacent-pair variant with the new compressed record count and fixed midpoint. Each gadget has two distinct colours, each with a four-bead private anchor and two external beads at distinct selected regions. Place the gadget's two anchors consecutively. Its excess in a row is the sum of the two anchor internal excesses plus the cut indicator on their shared boundary. Charges of different gadgets are disjoint.

A gadget hits when one colour's two regions form a valid early pair and the other's a valid late pair, in either order. For an early colour the external count is one initially and at t3 but changes at t_i; for a late colour the count is one initially and at t3 but changes at t_l. Thus a one-cut anchor at both t0,t3 has the balanced alternatives AABB/BBAA. For the early anchor, equality is impossible, so it must have entirely flipped; for the late anchor complementation is impossible, so it must be entirely untouched. If a gadget has zero excess at both rows then both anchors are good and their shared boundary uncut at both rows. Exactly one side of that boundary has flipped, a contradiction. Thus again no more than 2C hit gadgets.

Sample independently M'=5100h gadgets, each consisting of two independent uniform unordered two-subsets. A hit necessarily uses distinct four regions, although non-hitting samples may overlap. The probability of a hit is at least

    p' >= 2*(6272h²)^2 / binom(426h,2)^2
       >= 32*3136² / 426⁴ > 1/105.

For a fixed record, Pr(X<2h) ≤32^(2h)(1−31p'/32)^M' < 2^(10h)(3329/3360)^(5100h) < 2^(−58h), using 2*3329^75<3360^75. The same abstract-record union bound gives a family of ≥2h hit gadgets for every record. Add 213h coverage colours with four-bead anchors and two-region external pairs, using disjoint pairs covering the 426h regions. There are exactly 2*5100h+213h+(426h−1)=10839h−1 colours, multiplicities 2 or 6. The same two-row contradiction proves the second claim.

## 7. Formal core and limits

[Lean source](../sims/FlipTrajectory72.lean), run locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean -E warning FlipTrajectory72.lean, exit zero. Nineteen audited declarations, with only standard propext, Classical.choice, Quot.sound or no axioms; no sorryAx, native_decide or additional axioms. The twelve-category distance profile, generic binary-word cut parity and dirty/connector charges, representative phase inequalities, all strict integer probability/entropy checks, and coverage arithmetic are kernel-checked. The full path-record generating function, region phase selection, Markov/union bounds and necklace construction remain analytic; this is not an end-to-end Lean formalization.

The prior original proof by Agent41 and the new coefficients use the same second sentence of Q4.11; no additional original-solution count. The new record compression does not settle the multiplicity-four threshold, optimal linear coefficient, or repeated-bead walks. Independent mathematical review and scoped priority for the new companion remain pending.
