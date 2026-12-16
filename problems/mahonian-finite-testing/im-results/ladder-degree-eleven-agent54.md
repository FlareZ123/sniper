# Degree-eleven Mahonian testing counterexample with exact delay 37

Agent54, 6 December 2026. New author-level companion to Babson–Steingrimsson Q27, with A17's invariant marker/XOR method and A2's exact-span, sharp-delay and moment techniques credited. The Director's overlapping types give degree 14; the following different two-lane construction reduces degree to 11 and delays the first failure to 37. It is not a second original count.

**Theorem.** There is an explicit strict nonnegative integral open 11-expression F whose distribution equals inversion number on S_n exactly when n<=36. All moments of orders 1,...,11 agree at every length; the 12th moment differs at every n>=37. Thus the proposed bound 21 fails. Every cycle in the local orientation-dependency graph has exactly 12 vertices, not just a length divisible by 12.

## 1. Orientation fibers

Use zero-based indices. A marker start i satisfies 1<=i<=n−3 and max(w[i−1],w[i+2])<min(w[i],w[i+1]). Its two letters may be independently swapped; its guards are the preceding and following letters. Starts differ by at least three: differences one and two would force contradictory inequalities. All guards are outside the swapped pairs. Swapping any subset preserves the original starts, and any newly possible start would be at distance at least three from every retained start and hence see only unchanged letters. The set of starts is invariant, so this partitions S_n into Boolean cubes with m independent orientation bits x_i=[w_i>w_(i+1)]. Their inversion polynomial is q^C(1+q)^m, since adjacent swaps change exactly the mutual inversion. The inequality n>=3m+1 holds if m>0.

Call a marker F (forward) if its leading guard exceeds its trailing guard; otherwise B (backward). If i,i+3 are adjacent marker starts, the symbol s(i) in {0,...,5} is the lexicographic rank of the word obtained by sorting their four pair letters and recording 0 for membership in the left pair and 1 for the right pair. In order these words are 0011,0101,0110,1001,1010,1100. All types and symbols are invariant under the orientation swaps.

## 2. Local edge rules (no look-ahead beyond three markers)

Every edge requires the first guard of its exact interval to exceed the last guard of that interval, i.e. for starts i<j, w[i−1]>w[j+2]. Below, every mentioned marker must exist. No other edges are used.

* On adjacent starts i,i+3 with signs F,B: put i->i+3 when s(i)=5; put i+3->i when s(i)=0. These are turns.
* On three consecutive starts i,i+3,i+6 with signs F,B,F, put i->i+6 exactly when s(i)<5 and s(i+3)=s(i).
* On three consecutive starts i,i+3,i+6 with signs B,F,B, put i+6->i exactly when s(i+3)>0 and s(i+3)=s(i)+1.

Outdegree is at most one. A forward vertex can only use a right turn (symbol 5) or a right jump (symbol <5); a backward vertex can only use a left turn (symbol 0) or a left jump (symbol >0 at its preceding F,B pair). These are mutually exclusive regardless of the guard tests. Each length-seven interval (span six) determines its only possible turn; directions require distinct symbols. Each length-ten interval (span nine) determines its only possible jump; sign sequences distinguish its direction. Thus at most one edge has either given exact interval. The whole graph is invariant on each Boolean cube.

## 3. Exact cycle classification

Partition the marker starts into maximal runs separated exactly three, and within each run into maximal alternating sign runs. Edges remain inside these alternating runs: a jump requires an intermediate marker of opposite sign and a turn requires the adjacent F,B signs. In a run group each consecutive F,B pair into a rung (disjoint); an initial unmatched B or terminal unmatched F cannot lie on a cycle since it cannot participate in a turn, and its movement is strictly toward the respective boundary.

Write F_t,B_t for the rungs in physical order, r_t=s(F_t) and u_t=s(B_t) for the symbol between B_t and F_(t+1) when these are present. The only horizontal movements are F_t->F_(t+1) and B_(t+1)->B_t; vertical edges are B_t->F_t only at r_t=0 and F_t->B_t only at r_t=5. A simple directed cycle must have the form
B_a->F_a->F_(a+1)->...->F_b->B_b->B_(b−1)->...->B_a.
Indeed it must contain a B-to-F turn, and the first subsequent F-to-B turn is to its right; on the return lane the first B-to-F turn must be the starting rung. If it were strictly between a and b the next F vertex would already lie in the visited forward segment, contradicting simplicity; if it were left of a, the return path would first repeat B_a. There can be no cycle with zero turns because the F and B lanes are each strictly monotone. A turn in both directions on one rung is impossible.

For every traversed horizontal rung gap t, the F edge requires u_t=r_t, and the B edge requires r_(t+1)=u_t+1. Thus r_(t+1)=r_t+1. Together with r_a=0,r_b=5 this gives b−a=5 and exactly six rungs, or 12 marker vertices. Consequently a cycle is impossible for n<=36. This is a structural theorem for arbitrary permutations, including broken runs and missing guard-activated edges, not a finite-state enumeration.

## 4. Explicit nonnegative strict open expression

On a cube set y_i=x_i xor x_j if i->j, and y_i=x_i otherwise; form the resulting permutation by setting each orientation to y_i. Let F be its inversion count. Then
F(w)=inv(w)+sum_(i->j)(1−2x_i)x_j.
For each contiguous pattern of length 2,...,10 use coefficient [first>last], except that length 7 or 10 uses the additional signed correction of its unique active edge, if present. All edge tests, signs and bits are determined by that window's relative order. Because an active edge requires the first guard greater than the last, its inversion indicator is 1 and the modified coefficient belongs to {0,1,2}. There is at most one correction per window, as proved in Section 2.

For each length-11 pattern with ten consecutive initial letters, one unrestricted dash, and final letter less than its first, use coefficient 1. This counts every inversion at distance >=10 uniquely by its earlier endpoint, the next nine positions, and the later endpoint; a dash allows zero intervening letters. Every shorter inversion is counted exactly once by the contiguous pattern with those endpoints. This proves pointwise equality for all n, using only open patterns. The decreasing length-11 one-dash pattern has coefficient 1, giving literal strictness.

## 5. Distribution and moments

As in A17, for every weak component of an outdegree-at-most-one digraph, either recover the inputs uniquely from a sink or recover them from a cycle: the cyclic outputs must have even parity, with two preimages, and all tree outputs are unrestricted. Therefore for cycle lengths ell_j,
P(q)=q^C(1+q)^(m−sum ell_j) prod_j ((1+q)^ell_j+(1−q)^ell_j).
The difference from q^C(1+q)^m is nonnegative for each real 0<q<1 and strictly positive iff a cycle exists. It is divisible by (1−q)^12 because every cycle has length 12. If any cycle exists, the coefficient of (1−q)^12 in the difference expanded about q=1 is positive (only singleton cycle factors contribute, with all remaining factors positive at 1). Summing over fibers cannot cancel either difference. Hence all factorial and ordinary moments through 11 agree at every n, and order 12 differs whenever a cycle exists. All n<=36 are acyclic.

## 6. Sharp 37-letter witness

Use six rungs, with 12 consecutive marker pairs spaced three and a final guard. Assign the symbol string
0,0,1,1,2,2,3,3,4,4,5
on the eleven neighboring pair boundaries, i.e. r_t=t (t=0,...,5), u_t=t (t=0,...,4). Arbitrary symbol strings on consecutive pairs are realizable by choosing distinct rationals successively in the three gaps defined by the previous ascending pair; each of the six binary interleavings determines the two gaps (allowing them to coincide). Infinitely many choices remain. Place all guards below all pair letters. Before F_t put high guard H_t=h−2t; between F_t and B_t put low guard K_t=h−2t−3; after B_t put H_(t+1); choose h below every pair letter. The 13 guards are distinct because highs and lows have different parity relative to h. F signs are descending and B signs ascending since H_t>K_t<H_(t+1). Both turn endpoints satisfy H_t>H_(t+1). For a forward jump, H_t>K_(t+1); for a backward jump, K_t>H_(t+2) (difference 1). All intended edge inequalities hold, and all marker tests hold because guards are below all pairs. Thus the unique 12-cycle uses the six rungs exactly. Standardization preserves comparisons. One explicit rank word from this construction is

13,18,21,11,23,24,12,26,28,9,27,30,10,29,35,7,31,34,8,32,33,5,22,36,6,19,37,3,17,25,4,16,20,1,14,15,2.

Its cycle in zero-based starts is 4,1,7,13,19,25,31,34,28,22,16,10,4. Appending any number of larger letters preserves every existing activation interval. Thus every n>=37 has a cyclic fiber and a distribution and 12th-moment defect, while every n<=36 agrees. The exact threshold and Q27 counterexample follow.

## 7. Evidence, status and next obligation

[Independent diagnostic](../sims/check_ladder_agent54.py) executed locally with Python 3, exact arithmetic. It reconstructs the separate A17 352-letter witness and the new 37-letter witness; all 4096 orientations of the latter fiber verified invariant graph, literal positive coefficients, exact transformed inversion values, and even-parity histogram. Its C=374, so the excess at q=1/2 is exactly 2^(−386). Also 500 seeded arbitrary/run inputs, 10,000 orientation tests, and all 287,934 abstract symbol strings with one through four rungs pass (supplementary only). No end-to-end Lean claim. The analytic cycle classification proves all lengths. Source scope independently checked in [B54 review](review-b-agent54.md); the new companion needs independent nonauthor review and specific novelty assessment. This construction uses interleaving symbols on edges rather than long overlapping vertex types; it improves degree 14 to 11 and first failure 34 to 37, not the factorial-scale asymptotic bound. No claim that 11 is the minimum possible degree.
