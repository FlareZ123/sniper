# Exact cone-genus slopes for 8, 10, 12 and 14 rails

Agent 9, 2026-12-01. Computer-assisted infinite-family theorem, not a finite-m extrapolation. Independent review and comprehensive priority assessment pending.

## Theorem

For r in {8,10,12,14} and every m>=4,
    
    (r/4+1/3)m-2r-1/3 <= gamma(K1+GP(rm,m)) <= (r/4+1/3)m+17r.

Consequently gamma(K1+GP(rm,m))=(r/4+1/3)m+O_r(1) and the difference genus is (5/6)m+O_r(1). The upper bound and ordinary-genus slope r/4-1/2 follow from [the prior explicit period-six construction and ordinary theorem](all-rail-genus-slopes-agent9.md). The new lower bound covers **all** rotations and face covers, including arbitrarily long and nongood unmarked mixed faces. The subsequent [universal compressed-potential theorem](even-rail-universal-agent9.md) establishes the same coefficient for all even r>=8. The present file remains a separate full-state proof for the four listed rail counts.

## 1. Local permutations and cover colors

Use the cyclic-rail graph H with r outer C_m rails and m inner C_r columns, joined by corresponding spokes. As in the previous proofs, each rotation is specified by outer and inner signs. A mixed face alternates outer and inner same-sign paths. In a column the inner path beginning at b ends at the next rail of the same inner sign, in that sign's cyclic direction; a singleton group winds around the inner cycle and returns. Its visited vertices are exactly the cyclic interval including both endpoints. These r paths give a permutation I. Each outer rail vertex has two spoke corners, one for each incident inner path, and one straight corner. A pure inner face exists exactly when all inner signs agree.

Mark any set of faces covering all vertices. Write S=F-2t (#unmarked minus #marked faces). The face-cover identity gives cone genus (rm-max S)/2 for H, from Euler and the higher-genus minimum face-cover identity proved in the earlier manuscript (Mohar 2001). Color the outer and inner facial paths:

- M: marked.
- C: unmarked mixed face with exactly two inner paths and both outer directions.
- X: all other unmarked faces that touch outer darts, including pure outer faces.

Pure inner faces are instead accounted for locally by e=+1 if unmarked, -1 if marked, 0 if absent.

Each C face has two good inner paths (endpoints of opposite outer signs), and its two outer paths traverse the same cyclic column interval in opposite directions on two distinct rails. Indeed their signed lengths are both between 1 and m, and sum to a multiple of m with absolute value less than m. Hence they cancel. At each vertical cut between columns, its two directed outer darts are paired, one rightward and one leftward. C pairs either turn together at a column or pass straight through on both rails. This is valid even for an outer interval of length m. The resulting pairs constitute a partial matching U from rightward to leftward rail darts.

A cut state records U and two masks of X darts. Remaining darts are M. In a linear strip cut open at one cyclic seam, the already processed region supplies a partial bijection P from leftward M darts to rightward M darts, pairing internal directed paths that return to the current cut. Unpaired darts connect to the initial cut. An analogous Q records internal X paths. Each paired Q component carries a counter c in {0,1,2,3}, the number of its X inner paths capped at 3. Unpaired X paths carry zero counter, since they meet the initial cut and cannot form faces contained in the strip. Components with both endpoints on the initial cut never reenter this state. No initial reachability condition is required for the certificate: it admits arbitrary disjoint partial bijections and counters consistent with the boundary coloring.

## 2. Exhaustive local transition rules

A column chooses every inner sign mask, every outer sign mask, the subset of its r inner paths colored M, and a partition of the remaining paths into C and X. Every C path must be good. For nonuniform inner signs e=0; otherwise either e=+1 or -1. If e!=-1 the union of vertices on the marked inner paths must cover the inner cycle. This is precisely the required cover condition on inner vertices (a marked pure inner face already covers them). On an outer vertex the straight corner must be M unless at least one incident spoke corner is M.

Number the input darts from the left 0..r-1 and from the right r..2r-1; output darts to the left 0..r-1 and to the right r..2r-1. Let s_b be the outer sign, and d=I(b). The local permutation maps input b if s_b=+ (else r+b) to output r+d if s_d=+ (else d). The other input at b goes straight to the other output at b. This follows directly by following the spoke rotation at the outer vertex, the inner path, and the next spoke. Marked and X inner paths give their fixed input/output colors. A C inner path uses both ports on one side and fixes one C pair there; all C straight pairs and X straight darts are allowed only on rails whose straight corners need not be marked. The straight colors and C pairings are transmitted unchanged between the two cuts. Given a left matching/mask, subtract the required left turns and check that all remaining C pairs and X darts use allowed straight positions. Add the right turns to obtain the unique right matching/mask. Thus this algorithm generates every possible column of every marked rotation, though it may also generate globally unrealizable sequences, which is safe for an upper bound.

The program enumerates local geometries and indexes them by their required left C turns. Every compatible geometry has this partial matching as a submatching of the input U; enumerating all submatchings and testing the straight conditions is complete. Equal geometries with the same permutation, colors/turns, weight and allowed straights can be deduplicated.

## 3. Exact credit accounting

Let u_C and u_X denote numbers of inner paths of each unmarked color in the column, and set

    w = 6e + 3u_C + 2u_X.

Join the local permutation with P on the left. Follow every incoming M path from the right, and then every free left input. A path either returns on the right, contributing a new P pair if it started on the right, or goes to the initial cut. The remaining M components are directed cycles. Let h be their number. Each is a newly closed marked face. There are no inaccessible components because these are permutations joined along disjoint ports. Subtract 6h.

Join X paths similarly using Q. Along each newly formed component, sum the stored counters of its constituent paired old paths and one for each local X inner path. If it is a new paired Q path, keep min(3,sum), subtract twice the excess. If it touches the initial cut, discard all the sum, subtracting twice that number. If it is a closed X cycle, its actual number of inner paths is at least three: a pure outer face or a face of only one outer direction must cross the initial cut, and a two-path face using both directions is C. Thus the capped sum on closure must be at least three. Keep a credit of exactly three and subtract twice the excess; reject a transition with closed X sum<3. This is exact because min(3,sum of capped counts)=min(3,sum of original counts). Let l be the total number of discarded counter units on the transition, always nonnegative. The edge weight is

    W = w - 6h - 2l.

Over the strip, the X contribution telescopes to 6 per closed X face plus twice the final stored counter sum. Initial counters are zero, and actual unpaired components have lost all credit. Each C face contributes exactly 6 from its two inner paths, even if it crosses the seam. Pure inner faces contribute exactly 6e. We have subtracted 6 per M face wholly within the strip and ignored the negative contribution of seam-crossing M faces. At most 2r X faces meet the seam, one per directed seam dart. Therefore every actual face cover satisfies

    6S <= sum W + 12r.

No approximation of long-face lengths is used: the cap is an exact accounting device for a fixed face reward. In particular a long winding X face cannot earn credit proportional to the number of columns it visits.

## 4. Sparse all-state potential certificate

For each r considered put A=3r-4. We verify an integer potential D on the full finite state space with 0<=D<=5 and

    D(next) >= D(current) + W - A.                         (1)

All states not explicitly assigned a positive value have D=0. Only transitions with local w>A-5 can violate (1), because h,l>=0. This permits enumerating high-weight columns only without any restriction on embeddings. For each boundary with a positive-weight candidate (w>A), enumerate every matching of allowed C straight darts, every subset of remaining allowed X straight darts, all partial bijections P and Q, and every counter 0..3 on paired Q paths. This seeds all transitions for which W>A at initial D=0. In fact w<=3r-3: without pure inner face at least one marked inner path is necessary; with unmarked pure inner face at least r/2 marked unit paths cover the vertices, so w<=6+3r/2<=3r-3; with marked pure face w<=3r-6. Therefore seeds need only saturated local columns.

Then repeatedly raise D(next) to max(D(next),D(current)+W-A) on outgoing transitions from any positive state. Stop with failure if D exceeds 5, so termination of this integer monotone procedure is guaranteed on the finite state space (each positive entry is increased at most five times). An omitted source at D=0 has only nonpositive adjusted edges except for the exhaustive seeds. The final pass checks every potentially nontrivial outgoing inequality from each positive state. All low-weight transitions and all nonpositive adjusted edges from zero states satisfy (1) automatically.

States and transitions are equivariant under rotation and reflection of the rail cycle; reflection reverses all inner signs. The code chooses the lexicographically minimum boundary then minimum (P,Q,c) under the symmetries preserving it. Seed enumeration uses every local geometry whose left boundary is canonical and every internal connectivity, and relaxation follows all transitions from the canonical representative. This quotient loses no inequality. It is not a restriction to symmetric rotation systems.

[Standalone C++17 certificate](../sims/even-rail-potential-agent9.cpp), exact integers only, reports the following completed runs (histogram gives counts at D=1,2,3,4,5):

| r | high geometries | seed transitions | positive states | relaxations | scanned transitions | histogram |
|---:|---:|---:|---:|---:|---:|---|
| 8 | 264900 | 8722 | 10209 | 12075 | 61991 | 7504,2365,272,68,0 |
| 10 | 1026804 | 69014 | 78787 | 91407 | 542458 | 60315,15964,2090,418,0 |
| 12 | 3197572 | 633710 | 758654 | 860260 | 5717614 | 598300,138710,18552,3092,0 |
| 14 | 8457012 | 6604234 | 8291995 | 9237451 | 67664716 | 6680189,1398574,186578,26654,0 |

Reproduce from repository root with GNU C++17:

    for r in 8 10 12 14; do
      g++ -O3 -std=c++17 -DRAILS=$r problems/hypercube-cone-genus/sims/even-rail-potential-agent9.cpp -o /tmp/rail-cert
      /tmp/rail-cert || exit 1
    done

r=14 used about 1.8 GB peak RSS and 62 seconds wall time in the local run. Assertions are required. The histogram proves the maximum potential is 4 in each case.

Telescoping (1) over m columns gives sum W <= A m + 4. Hence

    S <= (3r-4)m/6 + 2r + 2/3,
    gamma(K1+H) >= (r/4+1/3)m-r-1/3.

Replacing the r wrap edges by the generalized Petersen seam changes cone genus by at most r, by deleting those edges and inserting the others via at most r handles, in either direction. This proves the claimed all-m lower bound. Combining with the period-six upper proves the exact slope. No original-problem verified count increment. The universal proof now covers further even r; exact finite-m formulas remain open.
