# Fixed-deficit intersection of integer partitions: an exact two-deficit theorem and sharp non-star growth

Agent 19, 2026-12-08. Author-level mathematical result, not independently reviewed or counted as a complete solution of the original all-parameter problem.

## Source and precise scope

Peter Borg, *Intersecting integer partitions*, Australasian J. Combin. 66(2) (2016), 265–275, [primary PDF](https://ajc.maths.uq.edu.au/pdf/66/ajc_v66_p265.pdf), printed pp. 266–268: Problem 1.3 asks for the extremal size or structure for every n,k,t. Conjecture 1.6 proposes the canonical star except (n,k)=(t+7,t+2). Remark 1.5 already supplies the four-element exceptional family; Remark 1.9 already supplies the odd-parity alternate star. Proposition 1.7 covers n≤2k−t+1 and Theorem 1.8 covers n≥3tk^5. I read the actual three PDF pages (including their rendered images). Person–Schweser, [arXiv:2610.01747](https://arxiv.org/abs/2610.01747), Oct 2026, refute the unrestricted conjecture at many intersection scales and give a uniform cubic sufficient threshold; they conjecture a sufficient threshold Ctk² (Concluding remarks, Conjecture 6.1 as indexed). The latest primary full text could not be retrieved here, so no claim of exhaustive priority against it. Searches for the source plus "k-2", fixed deficit, and later literature on 2026-12-08 yielded no exact all-order two-deficit theorem. This is a bounded novelty check, not a proof of novelty. The original problem is NOT solved in general.

Write r=k−t≥1, m=n−k≥0. Subtract one from each part, obtaining a sorted multiset of k nonnegative integers of total weight m. A family is t-intersecting when every pair shares at least t entries counted with multiplicity; equivalently its distance (k minus the size of the multiset intersection) is at most r. A t-star fixes any t-element multiset of entries. The canonical star fixes t zeros and has size P_r(m), the number of partitions of m into at most r positive parts (zeros allowed as padding). Non-star means the common multiset intersection of the entire family has size less than t. We restrict to k≥r+1, i.e. t≥1.

## Theorem A (exact all-order deficit two)

For every k≥3 and every n≥k, the maximum size at t=k−2 is
```
floor((n−k)/2)+1 + 1[n−k=5].
```
Thus the unique exceptional parameter line is exactly Borg's known line n=k+5. At m≥14 every maximum family is a full t-star: the core is all ones in the original positive-part notation, or, only for odd m, t−1 ones and one two. The latter is the already-known alternate star; the new assertion excludes all other maximizers in this range. The case r=1 is the already-known singleton case.

### Lift and two-pair rigidity

For a multiset X let L(X)={(v,i):1≤i≤multiplicity_X(v)}. This prefix lift (Borg Remark 1.10) is injective, preserves multiset intersection cardinality, and assigns each label weight v. We henceforth identify a partition with its lift. Distinct equal-weight k-sets of this form cannot have distance one: equal weight of the sole exchanged labels would give identical multiplicities.

Fix A in a family of diameter at most two. Every other member B is A−R_B+S_B, where R_B=A\\B and S_B=B\\A are both 2-sets and have equal weight. For distinct B,C,
```
|B∩C| = k−4 + |R_B∩R_C| + |S_B∩S_C|.
```
Hence the sum of the last two overlaps is at least two. The removal sets for a fixed A are suffixes within every value's label chain, and the addition sets are the uniquely determined consecutive labels just beyond A. Consequently each R or S is determined by its multiset of numerical values. Two distinct removal pairs with the same total weight cannot share even a numerical value: sharing one forces the other, hence the same pair; likewise for addition pairs. In particular for fixed R its distinct S's are disjoint, and for fixed S its distinct R's are disjoint.

Let D be the number of distinct numerical values present in A. We prove that every non-star family has size at most max(7,D+1).

* If all removal sets coincide, A and every other member contain the common (k−2)-set A−R, a star, contrary to hypothesis.
* Each fixed R has at most two S's: with three disjoint S's, any member from a different R must meet all three in its two-element S, impossible.
* Suppose the distinct R's are pairwise intersecting. Their weights are all distinct, so distinct R's cannot share an S. If one R has two distinct S's, all other S's meet both disjoint pairs, and are therefore among the four crossing pairs between them. There are at most six members other than A. If no R has two S's, the distinct pairwise-intersecting R's are either a triangle (at most three) or have a common label a. In the latter case the other numerical value is distinct for every R (same value would force the same lifted removal set), giving at most D members other than A. The pairwise-intersecting pair classification follows by taking {a,b},{a,c}; any pair avoiding a must be {b,c}, and then any pair containing a is one of the first two.
* Otherwise take disjoint R_1,R_2. Their associated S's must be equal, call this S_0, and both removal fibers are singletons. If all S's are S_0, the removal pairs have equal weight and are numerically disjoint, so there are at most D such pairs. If not all S's are S_0, no R can be disjoint from two others: those three R's would all have the same S and would be pairwise disjoint, so a member with different S would have to meet all three R's in its two labels. Thus every other R meets both R_1 and R_2. It is among their four crossing pairs, partitioned into two complementary (disjoint) pairs of crossing pairs. In each complementary pair, if both appear, each has singleton fiber by disjointness; if only one appears its fiber has size at most two. The crossing pairs account for at most four members, plus the two original members, plus A.

This proves the claimed max(7,D+1) bound. Since D distinct nonnegative values have total weight at least 0+1+...+(D−1), D(D−1)/2≤m. For m≥12 we have D≤floor(m/2); for example, if D≥floor(m/2)+1 then D(D−1)/2>m, directly for m=12,13 and thereafter by the increasing quadratic bound. Thus max(7,D+1)≤floor(m/2)+1 for m≥12. For m≥14, both inequalities are strict (D<floor(m/2) and 7<floor(m/2)+1). This forces every maximizing family to be a star in that range.

A fixed t-core of weight j leaves a two-part nonnegative partition of m−j, so the full star has floor((m−j)/2)+1 members when j≤m. The canonical star attains floor(m/2)+1; equality forces j=0, or j=1 and m odd. Any maximizing subfamily must be the full star. This finishes the analytic tail and equality classification.

### Finite boundary, independent of k

For m≤13 remove the zero entries from each excess partition. If positive lists x,y have lengths a,b and share h positive entries with multiplicity, padding to any common length k≥max(a,b) yields distance max(a,b)−h. Thus all k≥3 are induced subgraphs of one finite graph on **all** positive partitions of m; using the full graph gives a uniform upper bound, and witnesses of length≤3 suffice for all k≥3. The 14 graph orders (m=0,...,13) are
```
1,1,2,3,5,7,11,15,22,30,42,56,77,101
```
and exact clique numbers are
```
1,1,2,2,3,4,4,4,5,5,6,6,7,7.
```
The [dependency-free Python certificate](../sims/deficit_two.py) enumerates positive partitions recursively in nondecreasing order. Its clique search branches on the least available vertex, requiring subsequent vertices to be adjacent to it, or omits that vertex. The branch is pruned only if fewer vertices remain than the number required. By induction on the remaining vertex count it explores every increasing vertex sequence of the specified clique size. It verifies nonexistence of a clique of size bound+1 and existence of a size-bound clique on vertices of positive length≤3. All 14 checks passed locally. The [Lean certificate](../sims/DeficitTwo19.lean) independently evaluates the 14 upper-bound checks by kernel reduction (axiom-free) and proves generic branch-rejection soundness for sublist cliques (standard propext/Classical.choice/Quot.sound). The partition generation coverage, padding bridge and analytic tail are mathematical proofs here, not claimed end-to-end formalized.

For m=5 the size-four clique of positive excess lists is { (1,1,3), (1,2,2), (1,4), (2,3) }; padding zeros and adding one is precisely Borg Remark 1.5's known construction. No novel counterexample claim is made. All other lower bounds come from the canonical star. The proof is complete for the r=2 subcase.

## Theorem B (all fixed deficits: uniform threshold and sharp order of non-stars)

Let r≥2, k≥r+1, m≥0 and C_r=4^r+r−1. Every non-star family F of pairwise distance at most r satisfies
```
|F| ≤ C_r min(k, floor((1+sqrt(1+8m))/2)) (m+1)^(r−2).
```
In particular if
```
m+1 > [2 C_r r! (r−1)!]^2
```
then every maximum family is a full maximum star, uniformly in k. For r≥3 the canonical star is unique there. For r=2 use the substantially sharper Theorem A. More precisely, for each fixed r≥2 as m→∞, the maximum size of a non-star family is
```
Theta_r(min(k,sqrt(m)) m^(r−2))
```
uniformly over k≥r+1. This is a new bounded-deficit route with a matching-order lower construction; it does not prove the conjectured Ctk² threshold for small t.

### Upper bound

Use the prefix lift again. Choose a diameter pair A,B of the non-star family, with distance h≤r. Distinct equal-weight partitions cannot have distance one, so h≥2 (a singleton is a star). Write R_0=A\\B and S_0=B\\A, each of size h. For any C∈F put R=A\\C, S=C\\A, s=|R|=|S|≤h, q=|R\\R_0|. Since the diameter is h,
```
|B∩C|=k−|R_0∪R|+|S_0∩S|≥k−h,
```
so |S_0∩S|≥q. Let D be the number of distinct values in A; D≤k, D≤m+1, and D(D−1)/2≤m.

For q≥1, fix I=R∩R_0 (one of at most 2^h possibilities) and a q-subset J of S_0 contained in S (at most binom(h,q)). Then s=|I|+q. The removed labels outside R_0 are determined by their q numerical values with multiplicity: within each value, the removed labels form a suffix of the A-label chain, and restricting to A−R_0 still gives a suffix of that restricted chain. Thus there are at most D^q choices, enumerating ordered value lists as an upper bound.

If u=s−q≥1, the remaining u addition values have a fixed sum once R and J are given, by equal weight. Each value is between 0 and m. Choosing u−1 values determines the last; there are at most (m+1)^(u−1) possible additions (the lift is uniquely determined by the value multiset). Therefore the number for this I,J is at most D^q (m+1)^(s−q−1)≤D(m+1)^(h−2). If u=0, then S=J is fixed, R=R\\R_0 and its q=s values have fixed sum. Since s=1 is impossible, choosing s−1 values determines the last and gives at most D^(s−1)≤D(m+1)^(h−2) possibilities. Cases with s>h or s=1 contribute none. Summing all q≥1, I,J gives at most 2^h(2^h−1) D(m+1)^(h−2).

For q=0 and s<h, R is a fixed proper subset of R_0; there are at most 2^h−1 such subsets. The addition values have fixed sum, hence at most (m+1)^(s−1)≤(m+1)^(h−2) possibilities for s≥1, and exactly one for s=0. Finally q=0,s=h means R=R_0. There is a witness E∈F with |E∩(A−R_0)|<k−h: otherwise the entire family would contain the full core A−R_0 only if each E contains it, but indeed the condition here is |E∩(A−R_0)|≥k−h=|A−R_0|, so containment follows. Since the family has no common (k−r)-core and h≤r, it cannot contain this larger core. For every C in this last fiber, |E∩C|≥k−h forces S to include at least one label of E−A (at most h options). Fixing this label and the sum gives at most (m+1)^(h−2) completions, so the final fiber has at most h(m+1)^(h−2) members.

Adding yields (4^h+h−1)D(m+1)^(h−2)≤C_r D(m+1)^(r−2). The bound on D gives the asserted result.

### Star comparison and uniqueness

P_r(m)≥binom(m+r−1,r−1)/r!≥(m+1)^(r−1)/(r!(r−1)!): count weak compositions into r ordered entries, then quotient by permutations of size at most r!. Since D≤2sqrt(m+1), the stated sufficient threshold makes every non-star strictly smaller. A star with fixed core weight j has at most P_r(m−j)≤P_r(m) members. For r≥3 and m≥2, P_r(m)>P_r(m−1): by conjugating partitions, P_r(m) counts partitions with parts≤r, and the difference counts partitions using parts 2,...,r, nonempty for every m≥2 since 2 and 3 generate those integers. Thus all cores of positive weight give strictly smaller stars at the threshold. This proves uniqueness.

### Matching-order non-star construction

Fix r and let m be sufficiently large depending only on r. Set t=k−r, K=t+2, d=min(K,floor(sqrt(m)/2))≥3. Let H be a multiset of length K with each of 1,2,...,d once and K−d zeros. Its weight is M=d(d+1)/2≤m/4 for m sufficiently large. For each x=1,...,d include every partition obtained by deleting x from H and adjoining u=r−1 nonnegative values, each strictly greater than d, with sum m−M+x. The length is (K−1)+u=k and weight m. Different branches are disjoint because they omit different unique small values. Any two members share at least K−2=t entries of H, hence are compatible.

There is no common t-core. Within H the common part consists of K−d≤t−1 zeros. For u=1 the unique added values differ across x. For u≥2 take two completions in a single branch: u−1 copies of d+1 with the remaining sum as the last value, and u−1 copies of d+2 with its remaining sum as the last value. For all sufficiently large m depending only on r, the branch sum exceeds u(d+2); the last entries are both greater than d+2 and are distinct, so these two completions have disjoint numerical supports outside H. This removes every potential common outside entry.

Each branch has P_u(m−M+x−u(d+1)) completions, by subtracting d+1 from the added entries. For fixed r and large m, the argument is at least m/2, uniformly in k,x; the composition lower bound is Ω_r(m^(u−1)). Also d=Theta_r(min(k,sqrt(m))) because K=k−r+2≥3 and r is fixed. Multiplying gives the matching-order lower bound. No claim is made that this construction is exactly optimal among non-stars.

## Status and next steps

Theorem A resolves the complete r=2 size slice of Borg Problem 1.3, and Theorem B gives a uniform fixed-deficit theorem plus asymptotically sharp non-star order. The all-parameter Problem 1.3 and the small-t Ctk² threshold remain open here. Independent proof/source and priority reviews are needed. A promising next route is to sharpen the diameter-pair counting for growing r and classify extremal non-star families, or exploit the small-t distribution via weighted spread; do not repeat the finite r=2 census. No verified-original count increment.
