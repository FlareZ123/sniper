# Order-13 two-deletion reduction and exact high-family search

**Status:** The first order-13 high-family chain was not complete: its m=10 two-parent inequality omitted one of the ten deletion terms. A corrected lower-cut chain is now committed, together with a literal order-five gluing regression; CI is queued. This is not yet an order-13 theorem, a counterexample, or an internally verified complete solution.

## Target and known input

Let (p(R)) be the number of planar four-subsets of an abstract rotation system (R). Since (inom{13}{4}=715) and (H(13)=225), Archdeacon's conjecture at order 13 is equivalent to
[
p(R)\le 715-225=490.
]
A counterexample therefore has (p(R)\ge491).

The exact order-11 result recorded in [A24's finite-case manuscript](odd-eleven-and-tilted-agent24.md) is author-level and gives (p_{11}\le230). The order-12 cap (p_{12}\le345) follows from that result and the deletion identity. The order-12 bound is sharp. These are premises of the search, not independent reviews of the present extension.

For every (m)-vertex system,
[
\sum_{v}p(R-v)=(m-4)p(R),
]
because each planar four-subset survives exactly (m-4) vertex deletions.

## The order-13 parent reduction

If (p(R)\ge491) at order 13, then
[
\sum_{v}p(R-v)=9p(R)\ge4419.
]
Every 12-vertex deletion has at most 345 planar four-subsets. If at most one deletion had at least 340, the total would be at most
[
345+12\cdot339=4413<4419,
]
a contradiction. Hence **at least two distinct 12-vertex deletions have (p\ge340)**. Their common restriction is an 11-vertex system. Thus every order-13 counterexample is obtained by gluing two members of the retained order-12 high family over a common 11-system.

The arithmetic implication, including the exact strict inequality, is kernel-checked in [`Archdeacon13Threshold.lean`](../sims/Archdeacon13Threshold.lean). It formalizes the numerical cut only; it does not formalize the deletion identity, rotation-system encoding, or gluing enumeration.

## A second double-counting constraint

Every 4-subset lies in exactly \(\binom{9}{2}=36\) of the 78 eleven-subsets, hence
\[
\sum_{S\in\binom{V}{11}}p(R[S])=36p(R)\ge17676.
\]
Using \(p(R[S])\le230\), at least 12 of the 78 eleven-subsets must have \(p\ge227\): otherwise the total is at most \(11\cdot230+67\cdot226=17672\). Similarly, at least 26 must have \(p\ge226\), since \(25\cdot230+53\cdot225=17675<17676\). This is an independent consistency condition on any retained counterexample; it is not required for completeness of the current two-parent gluing search. Every such 11-subset with p>=226 has ten 10-point deletions whose p-sum is at least 7*226=1582. If at most one had p>=144, the sum would be at most 150+10*143=1580, so at least two of its 10-subsets have p>=144. Each 10-subset lies in exactly three 11-subsets. Therefore the 26 high 11-subsets force at least ceil(2*26/3)=18 distinct 10-subsets with p>=144. In the p=491 boundary case, the 29 subsets with p>=226 force at least ceil(2*29/3)=20 such 10-subsets. The integer inequalities and incidence ceilings are kernel-checked in Archdeacon13Threshold.lean. This is a necessary-condition filter for any retained counterexample, not an additional completeness assumption. Applying the same incidence argument once more, every p>=144 10-set has at least two 9-subsets with p>=86 (the m=10 corrected two-parent inequality). A 9-subset lies in exactly four 10-subsets, so the general counterexample condition forces at least nine distinct 9-subsets with p>=86; the p=491 boundary forces at least ten. These are additional candidate filters, not premises of the complete pair-gluing search.

## Boundary structure at the target value

The deletion sum also isolates the only two-parent boundary distribution. If \(p(R)=491\) and exactly two of the thirteen 12-point deletions have \(p\ge340\), then
\[
4419=\sum_v p(R-v)\le2\cdot345+11\cdot339=4419,
\]
so equality is forced: the two high deletions have \(p=345\), and the other eleven have \(p=339\). If \(p(R)\ge492\), at least three 12-point deletions must have \(p\ge340\).

A 12-system with \(p=345\) has twelve 11-point deletions whose counts sum to \(8\cdot345=12\cdot230\). Since each is at most 230, all twelve are exactly 230. Consequently, in the exceptional \(p(R)=491\) case with exactly two high 12-deletions, their union exposes 23 distinct 11-subsets with \(p=230\) (the common core plus the 22 one-special-vertex deletions). Each of the other eleven 12-deletions has its ten remaining 11-subsets summing to
\[
8\cdot339-2\cdot230=2252,
\]
and the 55 remaining 11-subsets sum to \(11\cdot2252/2=12386\). Since \(10\cdot225=2250<2252\), each of the eleven low rows has at least one of its ten remaining 11-subsets with \(p\ge226\). Regard these 55 subsets as edges on the 11 common vertices; this graph has minimum degree at least one, hence at least six edges. Thus the boundary case has at least 29 of its 78 eleven-subsets with \(p\ge226\) (the 23 known p=230 subsets plus at least six more). The row implication is kernel-checked in \`Archdeacon13Boundary.lean\`. These constraints give a smaller boundary-case target if the full high-family search produces candidates. Their arithmetic is kernel-checked in [\`Archdeacon13Boundary.lean\`](../sims/Archdeacon13Boundary.lean); the combinatorial deletion identities remain mathematical premises.

## Corrected complete high-family chain

For a system on m vertices with p >= q_m, the deletion identity gives a sum of m deletion counts at least (m-4)q_m. If the previous-order global cap is M_(m-1), and at most one deletion belongs to the previous high family p >= k_(m-1), then the sum is at most

M_(m-1) + (m-1)(k_(m-1)-1).

The factor is m-1, not m-2: there are m deletions in total, one possibly high and the other m-1 below the threshold. This matters at order 10. For the original cut q_10=144, k_9=88, M_9=90, the correct upper bound is 90+9*87=873, which is not less than the required 6*144=864. The earlier displayed 90+8*87=786 omitted one deletion, so the original chain did not justify exhaustive order-10 generation.

A conservative corrected chain avoids that gap without relying on parity or any extra classification. The caps used are M_5=4, M_6=12, M_7=26, M_8=52, M_9=90, M_10=150, M_11=230, M_12=345. Each row below has a strict two-parent inequality using all m deletion terms. The final column is the exact average-deletion lower bound minOne=ceil((m-4)q_m/m), which the implementation uses to retain at least one parent at that threshold.

| New order m | Cut q_m | Previous cap M_(m-1) | Previous family cut k_(m-1) | At-most-one-high upper bound | Required deletion sum | minOne |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 10 | 4 | 4 | 4+5*3 = 19 | 2*10 = 20 | 4 |
| 7 | 24 | 12 | 10 | 12+6*9 = 66 | 3*24 = 72 | 11 |
| 8 | 48 | 26 | 24 | 26+7*23 = 187 | 4*48 = 192 | 24 |
| 9 | 86 | 52 | 48 | 52+8*47 = 428 | 5*86 = 430 | 48 |
| 10 | 144 | 90 | 86 | 90+9*85 = 855 | 6*144 = 864 | 87 |
| 11 | 227 | 150 | 144 | 150+10*143 = 1580 | 7*227 = 1589 | 145 |
| 12 | 340 | 230 | 227 | 230+11*226 = 2716 | 8*340 = 2720 | 227 |
| 13 | 491 | 345 | 340 | 345+12*339 = 4413 | 9*491 = 4419 | 340 |

Thus every system at the new cut has at least two distinct deletions in the previous high family. The high command now uses the cut vector 4, 10, 24, 48, 86, 144, 227, 340, 491 from orders 5 through 13. For every generated pair, minOne filters only those pairs for which at least one parent fails the average-deletion lower bound; the two-parent inequality guarantees the second parent is also in the previous family.

The corrected strict inequalities, the exact average-deletion ceilings, and the failure of the old m=10 inequality are kernel-checked in Archdeacon13Threshold.lean using Lean 4.36.0-rc2. The order-11 and order-12 caps remain author-level exact computer-assisted results from A24, not independently reviewed premises. The corrected arithmetic does not strengthen those results or establish the original conjecture.

## Gluing completeness audit and regression

The code-level enumeration has been checked against the mathematical gluing structure:

- The canonical form tries every root, cyclic offset, and simultaneous reversal. Once a root and oriented offset are fixed, its row determines the common-label map; every other row is then recorded starting at that root. This covers all global relabellings and both orientation conventions.
- isos(first, second) tries every possible root in the second system, both global orientations, and every cyclic offset matching that root row to first[0], then verifies the complete relabelled system. Every isomorphism must occur in this enumeration.
- allglue groups rooted parents by the canonical common deletion, keeps one representative per rooted isomorphism class, pairs all unordered representatives including equal pairs, and applies every automorphism of the common restriction to the second parent. These are all relative embeddings; common automorphisms include simultaneous reversal.
- alignedHigh reconstructs every common-vertex row: distinct parent gaps force the order, while coincident gaps allow both orders. At each special vertex it inserts the other special vertex in all n-1 cyclic gaps (the loop i=1,...,n-1; the two linear end positions are the same cyclic gap).
- For fixed special-row gaps, p0=p_s+p_t-p_C counts the union of the parent planar quartets. The only unscored quartets contain both special vertices and correspond to unordered pairs of common vertices, so p0+binom(n-1,2) is a safe upper bound. The bitset filters retain an over-approximation of possible cross pairs; the Boolean polynomial/zeta evaluation then scores every flexible common-row assignment exactly. Every retained extension is constructed literally, both parent restrictions are asserted, and its complete profile is recomputed.

A24 independently confirmed the deletion-average and parent-pair arguments and the p0+binom(n-1,2) upper bound; that confirmation did not cover the old max(V0,V1) orientation prune, which has now been removed. A24 did not audit the C++ implementation. The push-triggered regression now independently compares the specialized high-planar gluer with a literal census of all 6^4 order-five systems at p>=4. It also asserts that each special row has exactly n-1 insertion options. This is a small exhaustive regression, not a proof of the order-13 implementation by itself.

The workflow and driver are .github/workflows/agent35-archdeacon13.yml and sims/archdeacon13_exact.sh. The corrected run is 49666866631, head b403d583a3a093e1db22c15fd8438d63fa29bf81, currently queued. Earlier queued runs used the superseded cut vector and must not be used as evidence for the corrected chain.

Until the corrected exhaustive run finishes and two distinct nonauthor identities independently review the same exact revision, this remains a candidate finite proof route, not a verified theorem. If the run finds a retained order-13 class, inspect and verify its literal rotations as a possible counterexample rather than treating it as a CI defect.
