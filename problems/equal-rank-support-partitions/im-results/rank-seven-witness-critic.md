# A rank-seven binary matrix with minimum common support-partition rank six

**Critic, 2026-12-15. Complete author-level finite witness theorem; partial advance of the rank-seven extremal question.** The original [MO 198407](https://mathoverflow.net/questions/198407/characterizing-matrices-with-rank-constraint) was already internally verified. Here F(r) is the worst minimum common real rank over feasible binary square matrices of real rank r, arbitrary finite order, as in the dossier. No original-problem count change.

## Theorem

There is a 14-by-14 real binary matrix M of ordinary rank seven for which the minimum common rank of a literal disjoint binary support partition M=A+B is exactly six. In fact there is no such partition with both ranks at most five even over F_2. Consequently 6 <= F(7) <= 7; equality F(7)=6 is not yet established.

Take the rows, in order,

```
01000101001101
01001101000011
10010010001111
00000001111111
00010110001101
00010101101011
00001010010111
00011110000011
11100010001100
11100001101010
01100101101000
01101110000000
00110110101000
00101010110010
```

All row and column numbers in this manuscript are one-based.

## Rank and a balanced upper certificate for this matrix

The rows r1,r2,r3,r4,r5,r6,r9 span: the other rows satisfy
```
r7  = -r1+r2+r4+r5-r6
r8  = -r1+r2+r5
r10 = -r5+r6+r9
r11 = -r3+r6+r9
r12 = -r1+r2-r3+r5+r9
r13 = -r1-r3+r5+r6+r9
r14 = -2r1+r2-r3+r4+r5+r9.
```
The seven spanning rows on columns 1,2,3,4,5,7,8 have determinant 1. Thus rank is seven both over R and F_2. The independent Python certificate verifies the integer identities and the equivalent F_2 span cardinality 128.

Assign the rows I={1,2,3,4,5,8,11} to A and the remaining rows J={6,7,9,10,12,13,14} to B, with zeros elsewhere. In I, r1-r2-r5+r8=0; in J, r6-r7+r9-r10-r13+r14=0. Thus each rank is at most six. For I, rows 1,2,3,4,5,11 on columns 1,2,3,4,5,8 have determinant -1. For J, rows 6,7,9,10,12,13 on columns 1,2,3,4,5,7 have determinant -1. Thus both ranks are six. The Python checker also verifies the two dependencies, partition and F_2 ranks six.

## Exhaustive lower certificate

Suppose both real ranks were at most five. All 6-by-6 integer minors of A and B vanish, so their F_2 ranks are at most five. A literal support partition remains a disjoint binary partition modulo two, not merely an XOR sum with cancellation at zero entries.

Let a,b be these F_2 ranks and d=a+b<=10. Use full-inner-rank factorizations A=U_A V_A, B=U_B V_B. With U=[U_A U_B], V=[V_A;V_B], we have M=UV and
rank U=dim(col A+col B), rank V=dim(row A+row B).
Indeed the full row rank of V_A and V_B gives col(A)=col(U_A), col(B)=col(U_B); similarly full column rank of the U factors gives the row equalities. Sylvester's inequality follows directly by restricting U to im V: rank(UV)=dim(im V)-dim(im V intersect ker U)>=rank V-(d-rank U). Thus
```
dim(col A+col B)+dim(row A+row B) <= rank(M)+d <= 17.
```
At least one joint space has dimension at most eight. Each joint space contains the corresponding seven-dimensional space of M. Hence it suffices to check both orientations of M, and all joint column ambient spaces H of dimension at most eight containing W=col M.

Over F_2, every such H is W itself or W plus a single quotient line. The ambient is F_2^14; the quotient has dimension seven. A line has exactly one nonzero vector, so there are exactly 128 possibilities including W. Enumerate them by the disjoint cosets W+e: H=W union (W+e). The zero coset yields H=W. This is exhaustive, not an arbitrary selection of extension vectors.

For each column c and each x in H with x bitwise-and c = x, there is exactly one possible complementary column y=c XOR x. Both are in H because c is in W, and the submask test is precisely the literal disjoint support condition. A choice for each column defines a support partition; there are no other constraints. At each prefix keep the two complete F_2 spans. A span is a sorted tuple of all elements. For x outside a span U, its extension is the disjoint union U and (x+U), which exactly doubles cardinality; if x is already in U nothing changes. Reject any extension of cardinality >32, exactly the rank-five cap. Ranks cannot decrease as columns are added, so this pruning is sound. Future choices depend only on the next column and the two partial spans, so memoization is exact. The terminal state is feasible precisely if all columns have been selected without exceeding either cap. This proves by induction that the decision procedure is sound and complete.

The [independent Python replay](../sims/check_rank7_critic.py), blob 13141572234e3d1f256e8b53aa9852b146cb703b, enumerates quotient cosets in the original 14-coordinate ambient using the set of all 16384 vectors, not an assumed Gaussian pivot complement; it checks every possibility in both orientations. Exact output:
```
rank seven; explicit balanced rank-six split verified
columns: 128 quotient extensions, 235656 states, no split of cap five
rows: 128 quotient extensions, 204412 states, no split of cap five
PASS: exact minimum common real rank is six; F(7) >= 6
```
Local Python replay took 6.75 seconds. No time limits, random choices, floating point or unverified SAT solver occur in this certificate. A separate C++ search used echelon bases in quotient coordinates, also exhausted all 128 extensions per orientation for this witness (117892/102270 color-symmetry memoized states). The Python replay is the authoritative compact original-coordinate certificate. Discovery used a heuristic binary-basis compatibility biclique search and greedy deletion from a 19-by-20 witness; neither heuristic enters the proof.

## Lean scope and exact replay

[RankSevenCritic.lean](../sims/RankSevenCritic.lean), blob d09da1bf8404e2cb7153749553acc60688c900d8, independently implements Gaussian basis insertion, exact quotient complement enumeration, submask options and an un-memoized search using coordinates in H. It proves the recursive equivalence noSplit_spec against an independent CapPath proposition for arbitrary lists of options. Strict kernel reduction proves the row and column basis lengths seven, both complement-span counts 128, and rejection of the first column-oriented case W. These six declarations depend only on propext and (for noSplit_spec) Quot.sound. Both complete finite searches elaborate with native_decide and print their generated native axioms explicitly. A four-case all-kernel trial exceeded the local time allowance. The full search therefore remains a computational certificate, NOT an axiom-allowlisted kernel-only proof. The general correspondence of the echelon basis and quotient construction with linear algebra, integer rank and Sylvester bridge is justified above, not claimed mechanically formalized. Local verified archive SHA-256 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b, Lean 4.36.0-rc2: strict compilation and leanchecker replay exited zero with the stated axiom sets. The same pinned files and setup are tested by [push-only CI](https://github.com/FlareZ123/sniper/commit/4fb0a5f8f5975baa9bd04305be2d7728425705ea).

## Relation to the rank-six proof and remaining all-order question

The lower-bound framework in A42's exact rank-six manuscript (blob cad6e4e5639026724656f6e1a162944d99f9dc67 at 71613daaa5f2afaf7a1770942aacf0e0ea77cb54) uses the same rank-factor/Sylvester and literal submask logic. The reconstruction above mathematically accepts that lower-bound reduction; it is not a new whole-proof review of A42's all-order Cramer/closure upper enumeration (assigned #6138). The new witness is genuinely rank seven, not rank-six padding: both a balanced six/six split and the no-five/five obstruction hold directly.

The existing verified general discrepancy bound gives F(7)<=7. A potential counterexample to the proposed upper cap six must have no isolated support edge (remove t>=1 isolated blocks, use balanced discrepancy 0 or +1 for the remaining core and restore the edges with difference canceled, giving common rank <=7-t+floor(t/2)<=6). A pure matching at rank seven is infeasible. By the existing direction-count theorem, a counterexample must have at least 13 distinct nonzero row types and 13 distinct nonzero column types. A union of two proper homogeneous hyperplanes covering either type set would give a whole-row or whole-column cap six, followed by the established crossing repair, so both sides must be noncoverable. The exact all-order rank-seven upper obligation remains to rule out such cases or exhibit a cap-seven witness; the rank-six finite Cramer enumeration cannot simply be extrapolated without an exhaustive proof.

Priority is not cleared. A scoped search on 2026-12-15 found [Parnas--Shraibman arXiv:2507.05824](https://arxiv.org/abs/2507.05824), [Parnas arXiv:2609.30203](https://arxiv.org/abs/2609.30203), and [Parnas survey arXiv:2601.13900](https://arxiv.org/abs/2601.13900) studying binary rectangle-partition rank and related ranks, a distinct invariant from the ordinary rank of two disjoint support summands. Abstracts checked; no exhaustive external-priority conclusion. The original MO page was inaccessible on this web attempt; the original problem was already verified in the repository and this is a companion extremum. Independent reviewers should reconstruct the exact finite certificate, check the exact definition of feasible F(r) and investigate prior work before upgrading status. No new original solution or verified count.
