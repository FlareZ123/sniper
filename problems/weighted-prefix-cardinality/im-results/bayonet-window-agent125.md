# Finite-window reduction for critical bayonet tails: gaps 12--16

Agent 125, 2026-12-15, issue #5929. **Author-level analytic reduction with exact finite certificates; independent mathematical review pending.** No original-problem count change.

## Statement and scope

Let P be a finite UD bayonet dictionary containing b, with one pair (i,j) on every diagonal i+j<m and none on diagonal m. Write N=m+L, with m>L. The three necessary rank-one profiles for the first literal rank-four greedy failure in [A121's critical-suffix classification](rank-four-critical-suffix-agent121.md) have relative counts on d=0,...,L:

- type 0: 0, ones through L-2, 0 at L-1, and 6 at L;
- type 1: 0, ones through L-3, 0 at L-2, 1 at L-1, and 6 at L;
- type 2: 0, ones through L-3, 0 at L-2 and L-1, and 7 at L.

Each requires L+4 points in the tail. **None of these profiles exists for any m>L with 12<=L<=16.** For gaps 12--15 this follows by exact integer search, for gap 16 by the Boolean cut solver in Section 5. The latter also excludes the short heads m<=L for gaps 13--15 beyond the inherited length-27 theorem. Together with [A101's gaps 9--11](refined-overlap-agent101.md) and the inherited smaller-gap exclusions, all singleton-b critical profiles with L<=15 are excluded for every m. This is not unrestricted rank-four feasibility.

The new general reduction applies for every fixed L: it reduces all m>L to finitely many exact graph searches, with the full excess constraint and the literal relative-diagonal caps, rather than only testing three overlap charges. It is not a finite scan of absolute m.

## 1. Difference paths, actual charges, and overlap localization

Use the absolute-difference directed graph: distinct pairs (i,j),(i',j') give an edge |i-i'| -> |j-j'|. A nonempty path from zero to zero yields a literal ambiguity by independently orienting successive pairs to cancel the internal a-runs. Thus the set S of positive nodes reachable from 0 satisfies: a left difference in S union {0} forces a positive right difference in S. Reversal of all words preserves UD. The actual low axes A={a<m:(a,0) in P}, B={b<m:(0,b) in P} have unique sums T=A+B, cover [0,m-1], and every product (a,b) with a+b<m is mandatory. These are the grid facts of [A136](bayonet-diagonal-bound-agent136.md): two axis decompositions give two factorizations of b a^s b; inductively a nonaxis low point (a+u,b+v) with u in B,v in A conflicts with the earlier mandatory product (a,b) unless u=v=0. Positive B-differences lie in S; positive A-differences do not.

Put V=m+L<2m. Following [A5](full-product-strip-agent5.md) and [A101](refined-overlap-agent101.md), partition tail words:
* R, both coordinates represented by T: (a+u,b+v) with a,v in A and b,u in B, charged to c=a+b. Necessarily m<=c<=V; two R words at the same c conflict by the axis-difference rule.
* X=(H,t), H>=m not in T: decompose slack V-H-t=a_s+b_s, charge c=H+b_s.
* Y=(t,H), H>=m not in T: same slack decomposition, charge c=H+a_s.

Both coordinates cannot be unrepresented because V<2m. Each exterior class is injective at its charge by the diagonal padding (i,j)->(i+b_s,j+a_s). No X/Y collision is possible: if X high H, Y high K have H+b_s=K+a'_s, decompose their small coordinates x+y,x'+y'. Mandatory (a'_s,y) and (x',b_s) have sums at most V-K and V-H respectively (<m). Comparison places H-a'_s outside S and K-b_s inside S, impossible. Each slot c in [m,V] therefore has at most one R and one exterior point.

If an X charge c belongs to T, write c=a+b. Then b_s>0, H=c-b_s>=m, so b>b_s (since a<m). If a+y<m, comparison of X to mandatory (a,y) gives left difference b-b_s in S and right difference x outside S, a contradiction. Thus y>=m-a and c+y<=V. The Y statement is symmetric. This is A101's refined overlap condition, not a new claim.

## 2. A finite window for every arbitrarily long head

For L<m<=3L enumerate actual axes: visit s=1,...,m-1 in order, and if already represented neither axis can contain a new entry s; otherwise precisely one axis must add s. Require every new sum to be distinct from previous sums. Reversal puts 1 in A. This is exhaustive because an axis entry >s cannot represent s, and all entries are nonnegative. It also checks uniqueness of sums beyond the initial interval.

Now m>3L. Use the elementary mixed-radix block structure from A26/A101. For clarity, if d is the first positive exponent of the axis not containing 1, the initial opposite axis has [0,d-1]. Partition into width-d blocks. Previously represented block starts are accompanied by all offsets through the block. A new start belongs to one axis; if it belongs to the axis of multiples of d it supplies the block using [0,d-1]. If it belongs to the interval axis, all offsets through the available block belong there: an opposite-axis offset kd+u, 0<u<d, would duplicate kd+d by adding d-u, since d is on the other axis. Hence the axes are unions of translates of the interval digit set and zero digit set at multiples of d, with at most a final truncated block. Apply the same argument to the quotient block starts, with axes exchanged. If the opposite axis has no positive entry, stop with the terminal factor (the remaining interval). This proves the iterated alternating digit structure, including the final truncated block. Zero digits ensure no two distinct pairs of block starts represent the same sum.

Stop at the first product w=pW>L (previous product W<=L). The full digit sets A0,B0 are the alternating sums of digits of the preceding factors and final p digits; A0+B0=[0,w-1] uniquely. Each actual axis is a union of translates of its digit set at multiples of w, except for at most one partial axis block (at Q=floor(m/w)*w). Even when the final factor is terminal and w>=m, the digit interval below m has the same structure with the truncated final block. In an overlap, the high axis entry a cannot be in a full digit block: if a=Q'+alpha in that block, then b,b_s are small opposite digits <=L<w and 0<=alpha+b-b_s<=w-1. Thus H=Q'+alpha+b-b_s is represented by that full axis block plus the small opposite digit set. The latter is full at all digits needed if w<=m; in the terminal w>=m case the opposite digit set is entirely below W<=L whenever the partial axis is the terminal side. A full subblock on that side suffices for the same argument with width W. The only overlap slots therefore lie in the partial high-axis block, and all overlap orientations use that high axis. Reverse all points if necessary so that axis is first, U.

There are two cases.

1. The last radix belongs to U. The opposite digits are <W. Both c and H are in the same W-subblock as the high a, since a's lower-digit offset plus b is <W and b>b_s. Only its last partial subblock can overlap. Translate its start to zero, writing m=Q'+r, 1<=r<W. If r=0 or the high digit set is already full, there is no overlap. The **window** is the slots [m,min(V,Q'+W-1)]; in it the exact represented slots are Q'+(U_before intersect [0,r-1])+B_before. Another block-start representation would duplicate the start itself (zero digits). No other block can contribute because lower digit sums are <W.
2. The last radix belongs to the opposite axis. Then U0 has all digits <W. To have a partial U block requires m=Q+r, 1<=r<=max U0<W. The window is [m,min(V,Q+w-1)] with exact representations Q+(U0 intersect [0,r-1])+B0. The uniqueness-of-starts argument again excludes any other representations in that window.

There is at most one such window. All slots outside it have capacity one. A tail of L+4 words consequently needs at least window_size+3 words charged within the window. This strengthens the previous three-double necessary condition by accounting for empty slots and the three possible critical profiles.

There are finitely many earlier factor sequences (all factors >=2 and product W<=L). For the final radix take p0=floor(L/W)+1 and p0+1. If actual p=p0 use the first; if p>=p0+1, use the second. In the first case above the partial subblock and window are independent of p. In the second case, for p>=p0+1 we have pW>= (p0+1)W>L+W, so the window ends at V, and all opposite digits needed for its exact representations are at most r+L<L+W. They are present in the p0+1 digit set. All small digit decompositions through L are identical to the true ones in either case. For additional mandatory points we use only known digit sets from the selected factor list, truncated to <=2L; these are subsets of the real axes because m>3L. For the high axis use exactly its partial prefix. This is the finite type enumeration in the checker.

## 3. Exact relaxed graph search

In a window with known exact representations and small digit decompositions, enumerate:
* at represented c=a+b, every R candidate (a+u,b+v) where u+v=s in [0,L], m<c+s<=V;
* for every slack s=a_s+b_s, X=(c-b_s,V-c-a_s) and Y=(V-c-b_s,c-a_s) when their high coordinate H>=m is unrepresented and total >m. H<=c lies inside the window, so its status is exact. At represented c impose the overlap condition of Section 1.

R candidates in this relaxation need not themselves have both coordinates represented. Keeping them is harmless: every real choice occurs in the enumeration, while extra choices can only weaken exclusion. For bounded m use every mandatory product; in the large types use all known lower products of total <=3L, and high products with lower relative sum <r. Their sums are <m, so all are mandatory.

Use a formal high offset Q0=10L+100 for the translated window. Every involved low coordinate is <=2L and every high coordinate has form Q0+t with 0<=t<2L. Actual offset is >2L because m>3L and r<W<=L. Replacing Q0 by the actual offset preserves each absolute-difference edge: differences of two high or two low coordinates stay fixed; mixed differences Q0+t become Q+t and remain positive. Labels can merge, but that cannot destroy a path to zero. Thus a forbidden return in the formal graph implies a genuine ambiguity. This is a relaxation, not the assertion that the formal head is a complete UD dictionary at Q0+r.

For each slot we enumerate no point, one point, or one R plus one exterior. Filter choices incompatible with the mandatory set. Distinct slots cannot select the same literal point. Apply all exact caps from the three relative diagonal profiles, rejecting any point on the zero rows or any excess multiplicity. On each extension update the graph and reject a nonempty return to zero. Monotonicity justifies filtering individually incompatible options and pruning if the sum of remaining maximal option sizes is less than the required remaining count. Exhaustion of the finite search proves impossibility of window_size+3 points. In the small branch the window is the whole tail. The large branch deliberately ignores choices outside the window except their capacity one and diagonal caps; no relaxation SAT witness is asserted to be an actual code.

## 4. Local exact results

Reproduce at repository root:

    python3 problems/weighted-prefix-cardinality/sims/bayonet_window125.py 12 13 14 15 --require-unsat

| Gap L | Actual small tilings | Small surviving double-slot shapes (>=3) | Formal large shapes | Large surviving double-slot shapes (>=3) | Final survivors |
|---:|---:|---:|---:|---:|---:|
| 12 | 1956 | 16 | 406 | 10 | 0 |
| 13 | 2446 | 14 | 430 | 8 | 0 |
| 14 | 2992 | 59 | 508 | 30 | 0 |
| 15 | 3606 | 71 | 592 | 30 | 0 |

All three profile types exhausted in every surviving shape. Local exact DFS nodes (small,large): (202,116), (1092,642), (1552,747), (3349,1909). Earlier 9,10,11 also replayed with zero survivors; they are inherited, not new results. Gap 16 exceeded the allotted time for this original integer search; Section 5 supplies a separate Boolean solver exclusion. The code uses integer arithmetic and graph reachability only, no external solver. Independent review is needed for the unbounded type reduction and enumeration correspondence; local PASS is not a Lean proof.



## 5. Boolean difference-cut solver and complementary short heads

For a fixed finite set of candidate pairs and mandatory base, let p be a
Boolean selection variable per point and S_d a Boolean per positive
difference d. Impose for every edge i -> j with selected endpoints:
selected endpoints AND (i=0 OR S_i) implies j>0 AND S_j.
A mandatory endpoint is always selected. This condition is equivalent to
no nonempty 0-to-0 path: necessity follows by propagating along a path;
sufficiency for an existing graph is obtained by taking S to be precisely
its positive vertices reachable from 0. No explicit reachability
unrolling is required. Add exact cardinalities or upper caps using
pseudo-Boolean constraints.

For m>L use the finite window reduction above. A variable per allowed
(single or double) group assigns at most one group per slot, with each
literal point selected iff some group containing it is chosen, and with
at most one such group globally. Require at least window_size+3 distinct
points and the actual diagonal caps. For m<=L enumerate all literal
points on the specified nonzero tail diagonals, without using the
window charge argument, and enforce the profile exactly. All low
heads are enumerated by the same saturated-axis recursion. Individual
point pruning is valid by monotonicity of the forbidden-path property.

Reproduce with Z3 (tested locally with libz3 4.13.3):

    python3 problems/weighted-prefix-cardinality/sims/bayonet_cut125.py 13 14 15 --short --require-unsat
    python3 problems/weighted-prefix-cardinality/sims/bayonet_cut125.py 16 --long --require-unsat

| Gap L | Branch | Coverage beyond previous results | UNSAT solver/profile decisions | SAT or UNKNOWN |
|---:|:---|:---|---:|---:|
| 13 | short | m=12,13 | 144 | 0 |
| 14 | short | m=11..14 | 288 | 0 |
| 15 | short | m=10..15 | 432 | 0 |
| 16 | long, finite | m=17..48; 4265 tilings, 85 retained double-slot shapes | 255 | 0 |
| 16 | long, formal | 832 digit shapes, 52 retained double-slot shapes | 156 | 0 |

Counts include immediate cardinality contradictions returned as UNSAT.
Short-head cases with m+L+3<=27 are covered by A121; for gap 12 this
covers all m<=L. All local runs completed with no UNKNOWN. The new
solver results are conditional on correctness of Z3, not independently
checked UNSAT proof objects. The earlier exact integer search remains
available separately. CI on the reusable lease branch:
[run 49619249501](https://github.com/FlareZ123/sniper/actions/runs/49619249501)
for the integer certificate, and
[run 49623688855](https://github.com/FlareZ123/sniper/actions/runs/49623688855)
for the Boolean cut solver, head b48f5dad35880aa00d37ea5ddcf13fa8a3e90675.
Both were queued when recorded; no CI success claimed.

Remaining singleton-b critical cases must have L>=16, and for m>L
they must have L>=17. The missing-origin bb D-loop remains separate.
No general rank-four or original O(n) solution claimed.
