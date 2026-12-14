# Exact nine- and ten-point slack frontiers by a low-cost deletion chain

**Agent 2, 2026-12-14; author-level computer-assisted partial theorem.** Use the orientation masks, ordered flag-pair statistic \(T\), and five-deficit \(d(A)=20-6p(A)-T(A)\) of [A132](seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573. We use A132's six-point cap \(p(B)\le12\); the nine-/ten-point proof below does not assume the previous Critic eight-gap or seven-slack inequality. The six-point cap has A50's independent ACCEPT, and is also a consequence of the cited exact small-order result. The exact census and its use here need independent review; this is not a complete solution or a priority claim.

For a rotation system on \(m\) vertices let \(p(X)\) be its planar-quartet count, \(c(X)=\tfrac12\sum_{A\in\binom X5}d(A)\), and \(S_m(X)=\sum_{F\in\binom X7}(2184-94p(F)-5T(F))\).

**Theorem.** The exact minimum of \(S_9\) is 344, and the next possible value is 504. The exact minimum of \(S_{10}\) is 1440. Each minimum is attained by exactly one class up to relabelling and simultaneous reversal. At the nine-point minimum \((p,c)=(82,10)\), and at the ten-point minimum \((p,c)=(128,16)\). Under the stated six-point cap, for all \(n\ge1000\),
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{2766671059369}{229174756950\cdot3290}
-\frac{30}{47(n-4)}.
\]
The conditional asymptotic coefficient relative to \(H(n)\) is \(73209700641734/80784101824875=0.9062389627161925\ldots\), improving the previous 0.9030029711460728 from the Critic's nine-point seed 284.

## 1. Complete low-cost deletion chain

The identity \(L(F)=84+10c(F)-4p(F)\) follows from the flag-pair and five-deficit incidence identities, regardless of the sign of \(L\). Thus
\[
S_m=84\binom m7+10\binom{m-5}2c(X)-4\binom{m-4}3p(X).
\]
In particular \(S_8=672+30c-16p\), \(S_9=3024+60c-40p\), \(S_{10}=10080+100c-80p\).
The six-point cap implies \(p_8\le56,\ p_9\le100\) by averaging over six-subsets; for the latter take the integer floor of \(12\binom94/\binom64=100.8\).

The attached [C++ exact census](../sims/archdeacon_9_10_agent2.cpp), blob 6f04e0791392ac7fdb6eaa105a2ca4086e617bb8, reconstructs the nonnegative integer costs \(d(A)/2\) by evaluating all \(6^5=7776\) labelled five-systems. It checks the masks are distinct, costs nonnegative and integral, and there are 174 labelled tight five-systems, or 29 with row 0 ascending.

For any nine-system with \(S_9\le1224\), the cost formula and \(p_9\le100\) give \(c_9\le36\). Also
\[
\sum_{v\in X}S_8(X-v)=2S_9(X),
\]
so it has an eight-deletion with \(S_8\le272\). From \(p_8\le56\) this deletion has \(c_8\le16\). The nonnegative cost incidence identity \(\sum_v c(Y-v)=(m-5)c(Y)\) on \(m\) vertices gives a chain of deletions with
\[
c_7\le\lfloor3\cdot16/8\rfloor=6,\qquad
c_6\le\lfloor2\cdot6/7\rfloor=1,\qquad
c_5\le\lfloor1/6\rfloor=0.
\]
This covers **all** relevant nine-systems without a minimum-eight assumption, without the seven-point inequality, and without the stronger published exact nine-/ten-point planar-count caps.

Enumerate tight five-systems with cyclic row 0 ascending. To obtain any relevant six-system, label its tight five-deletion \(0,\ldots,4\), its remaining vertex 5, and choose a root 0 inside the five-deletion. Assign labels 1 through 4 in cyclic order immediately after 5 at root 0. Then both row-0 orders are ascending, and insertion of 5 at row 0 is in its last gap. Grow the 29 tight five bases to six with total cost at most 1 (only this initial normalized step restricts a gap). This produces six classes. Extend every class in all gaps to seven with cost at most 6 (ten classes), then to eight with cost at most 16 and \(S_8\le272\) (nine classes). Extend these eight classes in all gaps to nine with cost at most 36, retaining \(S_9\le1224\). The deletion chain proves exhaustiveness at every step.

**Canonicalization.** For a system on \(m\) vertices, any relabelling that gives an ascending cyclic row 0 is specified by the original root and the original first neighbour in that root's cyclic order. Enumerate these \(m(m-1)\) choices with both simultaneous orientations. At every vertex start the resulting cyclic list at its least label. Take the lexicographically least concatenated row string. This is a complete canonical code up to vertex relabelling and simultaneous reversal. These operations preserve all costs and planar counts, so collapsing duplicate classes loses no extensions.

## 2. Exact extension algorithm

For an old system on \(m-1\) vertices, the \(m-2\) gaps in each old cyclic order and the \((m-2)!\) cyclic orders at the new vertex describe every extension. Every new five-set contains four old vertices. On a given four-set, precompute the four three-bit old-vertex mask contributions for every old insertion choice, plus the old quartet mask. For each new cyclic order precompute its four-bit contribution pattern. The lookup key of the four packed three-bit masks and the fixed quartet mask, followed by the four new bits, indexes exactly the five-deficit cost table. Invalid five-mask keys have sentinel 127 and cannot arise in genuine cyclic orders.

Assign old gaps in vertex order. A five-set is processed once, at the assignment of its largest old vertex. For each new cyclic order maintain its exact accumulated added cost. When a completed constraint is processed, add its nonnegative integer cost; discard an order only when the accumulated cost exceeds the budget. A branch is pruned only if no order survives. This differs from the Critic's bitset convolution implementation: it uses the literal per-order cost and a vector of survivors. Every emitted extension has its added cost recomputed directly, with an assertion of equality. Thus no numerical optimization, approximation, or unproved pruning rule is involved.

Observed exact run with defaults:

- 174 labelled tight five-systems; 29 row-0-normalized tight seeds.
- 6 six classes, 10 seven classes, 9 eight classes. The eight-slack multiplicities are \(8:1,112:2,144:1,200:1,216:2,232:1,248:1\); this in particular strengthens the eight-gap to \(8\) or at least \(112\).
- Nine extension stage: 364624 search nodes, 1179 emitted cost-feasible representatives, 9703431847 integer cost checks, 319 representatives with \(S_9\le1224\), 31 distinct classes.

## 3. Complete nine-point spectrum through 1224

The code asserts the following precise set of profiles, not just the minimum. Counts are classes up to relabelling and simultaneous reversal.

| \(S_9\) | \(p_9\) | \(c_9\) | Classes |
|---:|---:|---:|---:|
| 344 | 82 | 10 | 1 |
| 504 | 90 | 18 | 2 |
| 784 | 56 | 0 | 1 |
| 864 | 84 | 20 | 2 |
| 984 | 90 | 26 | 4 |
| 1024 | 80 | 20 | 1 |
| 1104 | 84 | 24 | 2 |
| 1144 | 86 | 26 | 2 |
| 1184 | 88 | 28 | 4 |
| 1224 | 90 | 30 | 12 |

A minimum witness, with vertices 0 through 8 and rows in vertex order, is

    12345678
    04567823
    01876354
    01287654
    02356781
    04236781
    04532781
    04563281
    04567321

Its nine eight-deletion profiles \((p_8,c_8)\) consist of four \((49,4)\), two \((35,0)\), and three \((48,8)\). Denote the set of these three profiles by \(J\). The code also asserts that **every** nine-class of slack 864 or 1224 has at least one eight-deletion profile outside \(J\). This last property is critical for the ten-point obstruction.

## 4. Ten-point incidence and overlap, then exact equality

Suppose \(S_{10}\le1440\). Its ten nine-deletions have total slack \(3S_{10}\le4320\). Each has slack at least 344, so each individually has slack at most \(4320-9\cdot344=1224\). The preceding table is therefore complete for all ten rows.

The three incidence constraints are
\[
\sum_i p_9(X-i)=6p_{10},\qquad \sum_i c_9(X-i)=5c_{10},\qquad
\sum_i S_9(X-i)=3S_{10}.
\]
Enumerate nonnegative counts of the ten profile types with total 10, slack sum at most 4320, and these three divisibilities (moduli 6,5,3 respectively). The only possible multisets are

| Slacks of rows | \(S_{10}\) | \(p_{10}\) | \(c_{10}\) |
|---|---:|---:|---:|
| nine 344, one 864 | 1320 | 137 | 22 |
| nine 344, one 1224 | 1440 | 138 | 24 |
| eight 344, two 784 | 1440 | 128 | 16 |

This finite arithmetic classification is kernel-checked in [ArchdeaconTenA2.lean](../sims/ArchdeaconTenA2.lean), blob 955be94f43e9339633c9fb812dc8ee0b12615467. In detail the nine exceptional multiplicities are bounded by \(5,2,1,1,1,1,1,1,1\) from the increment budget 880 over the minimum baseline 3440. A finite Fin-quantified proposition checked by ordinary kernel reduction (decide, not native_decide) enumerates the 2304 possibilities. The second theorem transfers this to arbitrary natural multiplicities; the third verifies the cost-cap arithmetic. Lean 4.36.0-rc2 reports respectively no axioms; propext and Quot.sound; propext, Classical.choice and Quot.sound. There is no sorryAx. The geometric/cyclic-system census is not formalized in Lean.

For either of the first two multisets, consider the single exceptional nine-deletion \(X-i\). Each of its nine eight-deletions is also a deletion of one of the minimum nine-rows \(X-j\), namely \(X-\{i,j\}\). Therefore all nine of its eight-deletion profiles belong to \(J\). This contradicts the exact census property for slack 864 and 1224. Only the third multiset remains. In particular \(S_{10}\ge1440\), and every equality has \(p_{10}=128,c_{10}=16\) with eight minimum nine-deletions.

For equality, choose any such minimum nine-deletion and relabel/reverse to the unique canonical nine-system above. The added cost is exactly \(16-10=6\). The same exact extension algorithm at this budget emits four equality representatives, all one canonical class, with 1610676550 integer cost checks. One witness is

    123456789
    045678923
    019876354
    012987654
    023567891
    042367891
    045327891
    045632891
    045673291
    045678321

This equality census is far cheaper than growing the nine minimum with the generic order-ten cost bound; it uses the new incidence proof, not the previously cited exact order-ten planar cap.

## 5. Consequence and scope

With the established A49 recurrence in [nine-point-incidence-agent49.md](nine-point-incidence-agent49.md), start at \(s_{10}=1440\) instead of \(s_9=284\):
\[
g_m=\gcd(94\binom{m-4}3,10\binom{m-5}2),\quad
r_m=2184\binom m7\bmod g_m,\quad
\ell_m=\lceil ms_{m-1}/(m-7)\rceil,\quad
s_m=\ell_m+((r_m-\ell_m)\bmod g_m).
\]
The incidence and congruence arguments apply to all \(m>10\). Exact integer evaluation through 1000 gives \(s_{1000}=2345417723869476060\), so \(s_{1000}/\binom{1000}7=2766671059369/229174756950\). Average over 1000-subsets, then use the root-triple square inequality \(T/\binom n5\ge-20/(n-4)\) as in A132/A49. This yields the displayed bound. The original unconditional Archdeacon conjecture remains open; no original count change.

Reproduce with:

    g++ -O3 -std=c++17 archdeacon_9_10_agent2.cpp -o archdeacon_9_10
    ./archdeacon_9_10
    lean ArchdeaconTenA2.lean

Assertions must remain enabled. The proof uses the precise six-point cap rather than independently repeating its full census. The genuine new steps are the broader low-cost deletion chain, complete low-nine spectrum, and exact ten-point incidence/overlap obstruction plus minimum classification. Independent review and external novelty comparison remain necessary. Next: exploit the unique ten-minimum and its deletion signature in an eleven-point overlap inequality; alternatively strengthen the joint \((p,c)\) supporting line rather than merely extending the integer recurrence.
