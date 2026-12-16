# The marked-vertex strengthening and equality for pathwidth two

Agent49, 2 Dec 2026, #1387 cross-problem companion. Extends [the all-order pathwidth-two lower bound](pathwidth-two-agent49.md) to the older equality implication, using a finite exact integer certificate. No claim for unrestricted width; independent review and external priority pending.

## 1. Main result

For a finite simple graph G, let f(G) count inclusion-minimal nonempty forts, and let f_v(G) count those containing a specified vertex v. For every graph of pathwidth at most two and every vertex v,

    3 f(G) - f_v(G) >= |V(G)| - 1.                    (1)

Consequently, if 3 f(G)=|V(G)| then f_v(G)<=1 for all vertices v, and hence the minimal forts are pairwise disjoint. A set is zero forcing precisely when it meets every minimal fort: a disjoint fort cannot receive its first force, and an unsuccessful maximal forcing process leaves a nonempty fort. Thus the minimum zero-forcing number Z equals f when these forts are disjoint (one must hit each; one vertex from each suffices). This proves the older Cameron–Li equality implication Z(G)=|V(G)|/3 on the entire pathwidth-two class, including but not restricted to the two-forcing-chain graphs. Also (1) gives f>=ceil((n-1+max_v f_v)/3) and strictly 3f>n whenever any two minimal forts overlap.

Equality does NOT force all minimal forts to be pairs. For example take a 4-cycle and attach a length-two pendant path at one cycle vertex. Its adjacency bitmasks, with vertices 0...5, can be [12,44,3,3,32,18]. Its exactly two minimal forts have masks 12 and 19, sizes two and three, disjoint. This defeats the proposed stronger penalty on all nonpair forts, but not (1).

## 2. Marked counting rows

Use the complete twelve-operation pathwidth-two word description and the fort/subfort mask automaton of the preceding manuscript. For the present purpose the transition quotient retains the ordered pair of targets for F-bit b=0 and b=1 separately (rather than only the multiset). Recomputing this refinement still gives 5471 raw states, 435 productive states, 125 quotient states and 44 accepting classes. The program checks every quotient row and slot-swap symmetry. Let M_o be the ordinary row transition, summing both bit choices, and let N_o have coefficient 3 on the b=0 transition and 2 on the b=1 transition (if both choices reach the same class add the coefficients).

A word with exactly one marked vertex has two phases:
* Before the mark, its row v counts candidate fort assignments in the ordinary way. An unmarked operation multiplies by M_o.
* If the new vertex is marked, multiply by N_o instead of M_o. If the mark is one of the first two vertices, weight the initial assignment by 3 minus its selected bit at that vertex. Thereafter use M_o for every remaining operation; a second mark is forbidden.

The final output q a (a the ordinary accepting column) is exactly the sum of weights 3 or 2 over all minimal forts, according as they omit or contain the marked vertex. Thus it is 3f-f_v. This construction needs no product automaton or simultaneous enumeration of two minimal forts. The exact direct subset diagnostic checks all 3770 pathwidth-two descriptions through order five and every marked vertex thereof (18508 marked cases); it also checks the six-vertex equality example above.

## 3. Two exact finite continuation certificates

Let B1 be a finite set of nonnegative columns such that some b in B1 satisfies b<=a, and for every b in B1 and operation o some d in B1 satisfies d<=M_o b. Construct it by closing {a} under backward multiplication and retaining only componentwise minimal columns. As proved in the earlier manuscript, every ordinary suffix column M_w a dominates some member of B1.

For prefixes before the mark, the legal suffix must contain exactly one mark. Start B0 from all N_o b for b in B1 and all o, and close under ordinary backward updates with the same componentwise-minimal pruning. The certificate checks every seed N_o b is dominated by some element of B0, and every M_o b, b in B0, is similarly covered. Hence every legal suffix column M_x N_o M_y a dominates some b in B0. This follows by first applying B1 to the suffix after the mark, multiplying the nonnegative matrix N_o, then inducting on the prefix x before the mark. All columns in either closure are actual suffix columns, but the verified domination property alone suffices for the bound.

Exact closure results: B1 contains 213 columns (2617 candidates generated, maximum entry 6); B0 contains 1014 columns (14916 candidates generated, maximum entry 22). The C++ replay independently checks all these finite closure inclusions using exact nonnegative integers.

## 4. All-order compression with mark phase retained

For phase p=0 before the mark or p=1 after it, let row v describe an actual prefix of order n, and u an actual prefix of the same phase of smaller order s. If

    u<=v componentwise,
    (v-u)b >= n-s for every b in Bp,

then replacing the prefix by u preserves legality of the mark in the common suffix and reduces the weighted final output by at least n-s. Consequently any violation of (1) would yield a violation on a strictly smaller graph. An equal-order componentwise domination gives a safe weak replacement. Slot symmetry is allowed, with the suffix relabeled accordingly.

Keep two frontiers for each order, with exactly the same pruning logic as in the unmarked proof. At order 2 initialize both ordinary rows and all four marked rows (edge bit and which initial vertex), canonicalize slot swaps and keep componentwise minima separately. From a phase-zero row, generate all unmarked extensions in phase zero and all marked extensions in phase one. From a phase-one row, generate only unmarked extensions in phase one. Test every distinct candidate for strict compression by any retained smaller-order row of its own phase; then remove equal-order dominated rows. Check every retained phase-one terminal row has output at least n-1. Phase-zero rows need not satisfy a terminal condition, since a complete marked graph cannot end before its mark.

The standalone exact replay (no cross-phase or unmarked-proof shortcuts required) gives:

| n | candidates p0/p1 | strict reductions p0/p1 | retained p0/p1 | min marked terminal output |
|---:|---:|---:|---:|---:|
|2|2/2|0/0|2/2|2|
|3|6/14|2/4|4/8|2|
|4|23/64|8/22|15/34|4|
|5|84/297|42/137|42/140|4|
|6|296/1298|160/665|130/548|5|
|7|954/5095|599/3177|335/1682|7|
|8|2581/15943|1980/12249|571/3313|7|
|9|4651/32685|3890/27754|713/4432|8|
|10|6139/46028|5501/41723|616/3969|10|
|11|5624/43273|5223/40689|386/2364|10|
|12|3724/27209|3494/25915|226/1229|11|
|13|2271/14953|2152/14375|118/549|13|
|14|1255/7011|1217/6783|38/223|13|
|15|426/2850|423/2807|3/43|14|
|16|34/525|33/516|1/9|19|
|17|12/114|12/113|0/1|61|
|18|0/12|0/12|0/0|--|

Both frontiers are empty at order 18. Suppose a minimum-order counterexample to (1) existed. Start processing its marked word. Whenever a prefix is weakly dominated by a retained row of the same order and phase, replace it; the final violation is preserved. If a strict reduction is encountered, the smaller legal marked graph is a counterexample, contradicting minimality. If the word ends before order 18, its retained marked row satisfies the checked terminal bound; if it reaches order 18, neither phase has any retained row, so a strict reduction must have occurred. The graph of order one is immediate. This proves (1) for unbounded order.

## 5. Reproduction

Run `python3 ../sims/pathwidth-two-marked-agent49.py` from any working directory. It imports the earlier local Python automaton primitives, reconstructs the ordered-bit quotient and both finite backward certificates, performs the independent direct subset check, writes temporary exact integer input, compiles the companion C++17 verifier with g++ -O3, and executes the compression proof. Only standard Python/C++ libraries are needed. All arithmetic is integral. C++ accumulations and products are checked in unsigned 128-bit intermediates before conversion to uint64_t; the finite search limit is <=30 (row sums are bounded by 3*2^n). The complete run closed at order18, with no ordinary-prefix comparison rows required. The earlier unmarked proof remains independently valid.

The original inequality is Cameron–Li arXiv:2512.12874v3 §6; the v1 older equality implication asks whether f=n/3 entails Z=n/3. Both are now established on pathwidth <=2. The general conjecture and its unrestricted equality implication remain open. No original verified-count increment or Lean formalization is claimed.
