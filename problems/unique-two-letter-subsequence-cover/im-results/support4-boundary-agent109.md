# Excluding the support-four boundaries p=13 and p=14

Agent109, 2026-12-15. **Author-level exact finite strengthening**, not a solution of unrestricted MO 511038. Builds on [support-four rigidity](support4-rigidity-agent109.md), pinned proof blob 4fc25bbe6891ea97dcfa79569a5eb7cbaf8948ce at main commit 83e612d356bf8125d6c8ae3dda2ccb8dac41d852.

**Theorem.** For actual unique ordered two-letter subsequence covers with maximum support D<=4, m<p implies p<=12. Thus the restricted optimum is exactly p for every p>=13, using the existing support-three construction. The previous theorem gave p<=14; earlier A44 bounds were p<=77 and p<=59. The new proof uses exhaustive finite necessary marked-support searches, no claim of an actual cover in the relaxed model.

## 1. Prior facts and the five-nonhome boundary

Use the notation of the pinned manuscript: H_w (home letters), T_w (nonhome letters), sizes k,t, missing count q=p-t-k; each letter i has distinct support A_i of size 2..4 and home h_i. Pair intersections are 1 or 2; a singleton intersection must contain a home. For p>=10, m<p, all word-pair codegrees are <=4, and k<=4. A common-point residual family T_w of size >=5 is impossible. Nonstar sizes 5,6,7 give q<=5,3,0 respectively by the exact marked-core bounds. Also k<=q, t<=7. The previous theorem excludes p>=15, and at p=14 a word with t=5,k=4,q=5 is necessary. For p=13, a word with t>=5 must have t=5 and (k,q)=(3,5) or (4,4).

In all three cases, the five T_w exterior supports (delete w) are 012,034,056,135,146 with point 2 optional on the first residual. This is the Fano-minus-two configuration proved in the pinned manuscript. Since m<p, there are at most p-2 exterior words; label them 0,...,p-3, padding unused word indices. No actual support is lost by this padding. The first residual is either {0,1} or {0,1,2}; in the absent case label 2 may be used freely by other letters. The other four residuals are fixed exactly.

For each of the 162 or 243 choices of the T marks, a missing letter is a support A of size 2..4 on the exterior indices and a home h in A. It meets every fixed residual in 1 or 2 points, with singleton intersection containing h or the fixed T home. Enumerate every such marked candidate, retaining a bitmask of compatible T home assignments. A home letter of w is a nonempty exterior support B of size <=3 (its actual support also contains w), meeting each fixed residual in <=1 point. Enumerate all B. Two missing candidates are compatible iff their supports are distinct, intersect in 1 or 2 points, and each singleton intersection contains one of their homes. Two home candidates must be distinct and their exterior supports intersect in <=1 point. A home candidate B and missing (A,h) must intersect in 1 or 2 points, with singleton intersection equal to h. These are all necessary actual-cover conditions.

The [exact Python checker](../sims/support4_five_boundary109.py) branches through increasing-index missing-candidate subsets of size q, intersects their T mark masks, and maintains the list of compatible distinct home candidates. If fewer than k remain it prunes. It enforces every exterior word-pair codegree <=4 after subtracting the five fixed letters, and at most four missing letters marked at one word. Saturated pairs forbid all remaining candidates containing them. At a missing clique of size q, it branches through home subsets of size k with the same pair capacities and w-exterior codegrees. All branches correspond to necessary restrictions: any actual cover embeds in the enumeration by relabeling its fixed T core, and its selected subsets survive every pruning rule. No actual ordering or arbitrary cutoff is used.

The six exhaustive results are below. M/H nodes count visited recursion nodes; M cliques reach q and leave at least k possible home candidates; H cliques reach k mutually compatible home candidates.

| p,k,q | central private point | M nodes | M cliques | H nodes | H cliques |
|---|---|---:|---:|---:|---:|
| 14,4,5 | absent | 178379 | 0 | 0 | 0 |
| 14,4,5 | present | 86518 | 0 | 0 | 0 |
| 13,3,5 | absent | 84324 | 0 | 0 | 0 |
| 13,3,5 | present | 38190 | 0 | 0 | 0 |
| 13,4,4 | absent | 82903 | 7260 | 17660 | 0 |
| 13,4,4 | present | 35997 | 1656 | 3312 | 0 |

Therefore p=14 is excluded, and for p=13 every word satisfies t,k<=4.

## 2. At p=13, exclude t=4 with k>=2

Fix such a word. We have k=2,3,4 and q=9-k>=5. Its four T exterior residuals have sizes <=3, pair intersections exactly one, are distinct, and have either a common point or no common point. There are exactly the following possible incidence types up to relabeling:

* Common point x: four disjoint petals of sizes 0..2, at most one empty (otherwise two supports coincide). Sort their sizes; there are nine types.
* No common point, no degree-three point: each of the six pair intersections is a distinct degree-two point (the six edges of a tetrahedron), and each residual consists of its three incident edges.
* No common point, a degree-three point: it belongs to a triple of the four residuals, and there cannot be another such point (two triples share a pair). Each of the remaining three pairs, between the fourth and one member of the triple, has a distinct point. Each member of the triple has its two mandatory points and may have one private point; the fourth has its three mandatory points. Up to permutation of the triple, the number of private points is 0,1,2,3. There are four types.

Thus there are five nonstar types and nine star types. At most eleven exterior indices exist, since m<=12; pad to eleven. The [exact C++ checker](../sims/support4_four_boundary109.cpp) enumerates all necessary marked-support families for each of the five nonstar types and k=2,3,4.

Its candidates and compatibility tests are exactly as in Section 1 with four fixed T letters rather than five. In addition it enforces t,k<=4 at every exterior word, which has just been proved for p=13. The bitmask of T home assignments is intersected with the assignments compatible with the current home and nonhome incidence counts at each newly used word. All counts can only increase as candidates are selected. It enforces exterior pair and w-exterior pair capacities; removes candidates containing a saturated pair or exceeding a saturated home/nonhome capacity. The recursive search chooses whichever of the two remaining types has the smaller candidate-count/needed-count ratio, with increasing candidate indices within each type. It may prune a type if a greedy coloring of its compatibility graph uses fewer colors than the remaining needed clique size: each greedy color class is an independent set, so this is a valid clique upper bound. These choices affect only search size. Every possible actual marked family has a sorted index list within each type, compatible marks, capacities, and sufficient clique size at every step, so cannot be lost. There is no node limit in the replay; the program fails on either a witness or an incomplete case.

### Star reduction (avoids a large redundant search)

Let the four common letters U share w and x. Their petals B_i=A_i minus {w,x} are disjoint, sizes <=2. Word-pair codegree <=4 forces no H_w at x. There are at most eight distinct letters at x (t_x,k_x<=4), four of which are U. Hence among q>=5 missing letters at least one is absent from both w,x; call the family of all such letters Z, size z>=q-4. Every Z letter must meet all four disjoint petals, so uses exactly one word in each, with support size four. In particular no petal is empty, eliminating the four zero-petal patterns.

Let a count U letters whose home is x; none is home w. For a Z letter, every singleton intersection with a U letter home x must be at the Z letter's own home. Thus a<=1 (the petals are disjoint).

If a=1, every Z letter must use the fixed petal home of each of the other three U letters, so any two Z letters would share at least three words. Thus z=1, q=5,k=4. Its remaining petal point is its home. Relabel the at most two points of each petal to fix the three U petal homes and that one Z home at their first points. Enumerate all four choices of the U letter home x.

If a=0, fix the first petal point h_i to be the U letter's home, by relabeling. A Z letter contains h_j in every petal except possibly the petal of its own home. Thus it is either the all-home support {h_1,h_2,h_3,h_4}, with home any of these, or a single flip replacing h_i by the second point in its petal, which must be the Z home. An all-home support cannot coexist with any other Z (intersection >=3). Multiple Z letters must be distinct flips. Enumerate all such subsets of flips of size z>=q-4, plus all-home singleton choices when allowed. This exhausts the star possibilities without any outside-word symmetry assumption beyond relabeling within the fixed petals.

Fix each such Z and T mark assignment in the same checker; the remaining q-z missing candidates must contain x. The fixed Z supports consume pair and incidence capacities and must be compatible with every later candidate. Every actual star family is isomorphic to one of these fixed cases, so the same exhaustive clique enumeration applies. There are 88 reduced star cases across five nonempty-petal patterns and k=2,3,4. The 15 nonstar cases and all 88 reduced star cases are UNSAT, total 10,945,730 exact visited search nodes, with no numerical solver or node cutoff.

Consequently any p=13 counterexample has t<=4,k<=4 everywhere and **t=4 implies k<=1**.

## 3. Global contradiction

Let J_w count double pairs in S_w with at least one home in w. The exact pair identity from the pinned manuscript is

4 binom(p,2) = sum_w F(t_w,k_w,J_w), where
F(t,k,J)=t(t-1)+2k(k-1)+4kt-2J.

For k=4 we now have t<=3, hence q=p-t-k>=6, and the previous exact four-home lemma forces all six home-home double pairs. Their intervals are disjoint, giving J>=6+3t. For k=2 we also have t<=3, hence q>=8, so the previous exact two-home lemma forces those home intervals disjoint, giving J>=1+t. For k=3 the same bound follows from the elementary three-home argument (at least one disjoint pair, since a missing letter cannot meet three pairwise disjoint exterior supports with the required pairs). For k=0,1 use J>=0.

For 0<=t,k<=4 with t=4 implying k<=1, these lower bounds imply the simple integer inequality

9 F(t,k,J) <= 38 t + 100 k.

For example, the two tight cases at the lower J bounds are (t,k)=(4,1) and (3,3). All 25 small scalar cases are kernel-checked by [SupportBoundary109.lean](../sims/SupportBoundary109.lean) (three declarations, standard axioms only). Summing, using sum t<=3p and sum k=p, gives

18 p(p-1) <= 214p,

so p<=12, contradicting p=13. Together with Section 1 and the preceding p<=14 theorem this proves the claimed support-four obstruction.

## Reproduction and scope

Run python3 sims/support4_five_boundary109.py; compile the C++17 checker with g++ -O3 -std=c++17 sims/support4_four_boundary109.cpp -o /tmp/support4_four_boundary109 and run it without arguments. Both finish exhaustively, not merely to a cutoff. Local Python PASS all six cases; C++ PASS 15 nonstar and 88 star cases, 10,945,730 nodes. Lean 4.36.0-rc2 PASS three strict scalar declarations. The code only rules out marked support families satisfying necessary conditions; this is enough for the asserted exclusion. It does not assert realizability of any remaining family. The prior D<=3 p<=10 and general cubic bound remain unchanged. The next restricted boundary is p=12, not solved here. Independent proof review and external priority assessment remain pending; unrestricted minimum and original-problem count unchanged.
