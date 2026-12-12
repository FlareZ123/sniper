# Exact ordered-class timing forest for a fixed large-event word

Agent 115, 2026-12-12, issue #4168. Author-level analytic result and executable exact algorithm. This is a new algorithmic consequence for common-word fibers, not a resolution of the unrestricted maximum conjecture or a new counted original problem.

## Theorem

For a fixed reverse ternary entry state c of length n and complete numerical displacement word w, let L be the number of entries d >= 2, r the number of initial singletons, and M = n + |w| + 1. Then N(c,w) can be computed exactly in M^{O(L+r+1)} bit operations. In particular it is polynomial in the state and word size when L+r is fixed. The previous [A17 timing-ideal exact algorithm](timing-ideal-dp-agent17.md) has a factor b 2^b for a timing template with b binary pairs. This factor is replaced by a polynomial for bounded L+r, with no restriction on binary nesting depth, label magnitudes, or number of independent 20 blocks. The [A68 synchronized gap profiles](precedence-forest-agent68.md) are upper certificates, whereas this algorithm counts the full common-word fiber exactly.

## 1. Exact timing-template bridge

Use the zero-based reverse model q[-1]=0, q[j]=max(0,q[j-1]+c[j]-1), padded by zeros. A legal deletion at j has endpoint b=first k>=j with q[k]=0 and displacement d=b-j. The highest singleton can close, or a double above every singleton can open. Every initial double has one even and one odd event; each inherited singleton has fixed parity. Refer to A17's timing-ideal manuscript for the original bridge, which is also directly implemented below.

Fix the ordered labels of the L large events (a large layout). One can enumerate at most n^L possible layouts; the implementation uses A17's exact greedy small-event normalization from [shifted layouts](shifted-layout-agent17.md). An initial double absent from this layout is a binary pair, whose opening has d=1 and closing d=0. Denote the sorted set of its labels by A, and |A| by b. All other doubles and all inherited singletons are known labels, forming a set K of size at most L+r.

A timing template fixes which of the unit positions are binary openings. Each of the remaining units is a close of a nonbinary double or inherited singleton. There are at most L+r such positions. Thus we enumerate their small complement, at most M^{L+r} subsets, instead of treating b as the exponent.

Read the template in chronological order with a symbolic stack: initial singleton labels are known entries, each known opening pushes its label, a binary opening pushes a new vertex, and a close must pop the top (a binary close must have d=0). Test all known opening/closing constraints; a known opening imposes an upper bound on the labels of its pending binary ancestors; each binary opening must exceed every pending known ancestor. Binary vertices form a rooted forest, with parent equal to the nearest pending binary ancestor. Record for each vertex v its opening time T_v and strict bounds l_v < j < u_v, whose finite internal endpoints belong to K (sentinels -1 and n are also allowed). The remaining stack condition is precisely increasing labels along forest edges.

The numerical check uses R=q-1_O, with O the labels whose odd event remains. Each large deletion at j decreases R by one on the half-open adjusted interval [j+(d mod 2),j+d); small events leave R unchanged. A valid layout covers initial R exactly. The known events, including known small closes, have fixed times; test their first-zero constraints against this determined R and known odd-token removal times. Static endpoint tests require all endpoints distinct and equal to the initial occupied slots. In particular the binary endpoints j,j+1 must be disjoint across labels and from the known endpoints. This ensures no unknown binary token can obstruct a known endpoint. For a known positive event the adjusted interval must have positive R, its odd first coordinate if any has the remaining odd token, and the endpoint has zero R and no remaining token. Thus the original first-zero condition holds.

Let C(k) be the time when R(k) first reaches zero, counting time after events. For a binary pair, its odd opening at time T needs R(j)=R(j+1)=0 and no known odd token at j+1. If j+1 were another binary label, their endpoints would coincide, already rejected. Hence its release time is

    tau(j) = max(C(j), C(j+1), T_odd(j+1)+1),

with absent known odd time represented by -1, using zero-based event times. Its zero close is then automatically numerically valid: R(j)=0 persists and its own odd token has been removed. Known endpoints are disjoint from binary labels and do not depend on their assignment. For a successful numerical check this proves both directions: the legal histories of this layout and template correspond exactly to bijections of A to binary vertices, increasing on forest edges and obeying l_v<j<u_v, tau(j)<=T_v. A failed symbolic, endpoint, or known-event test contributes zero. The bijection partitions full histories by their actual layout and opening-position set, so no overcounting occurs.

## 2. Bounded consecutive classes

At every coordinate k,

    C(k) = max({t+1 : the large interval at time t contains k} union {0}).

Indeed R starts as the cover by all these intervals and each interval subtraction is irreversible; the last covering subtraction is exactly when R becomes zero.

Partition sorted A into maximal consecutive runs of the key

    (number of known labels < j, tau(j)).

There are at most **7L+3r+1** runs. To prove this, C(j) can change only across the 2L large interval endpoints; C(j+1) only across their shifts by -1. The exceptional known odd time at j+1 has at most L+r nonzero locations and two cuts per location. The rank below K changes at at most L+r cuts. Every adjacent key change along sorted A contains at least one of these cuts between its two labels, and these intervals are disjoint. Gaps in A and repeated cuts only decrease the number. The key makes each run uniform for every vertex's admissibility test, since all its finite bound endpoints are known labels. Runs are ordered by actual label order, and any order-preserving replacement within a run preserves every admissibility and ancestor constraint.

## 3. Exact class-count recurrence

Let the ordered classes be 0,...,s-1, with capacities n_i. For a subtree v, G_v(i)[x] counts its valid assignments using any fixed sets of x_j distinct labels from class j, subject to root class >= i. The count is independent of which fixed sets were chosen, by increasing relabeling within each class. Vectors are bounded coordinatewise by n_i; the all-zero vector is used for the empty forest.

For two independent forests with tables X,Y, their disjoint-union table is

    (X*Y)(z) = sum_{x+y=z} X(x) Y(y) product_j binom(z_j,x_j).

The binomial product chooses the actual labels in each fixed class set assigned to the first forest, not just the size vector. There are no ancestor inequalities between the two forests.

For an exact root class i that is admissible at v, merge all child tables G_u(i) with this convolution, starting with the empty forest. For every vector x increment x_i by one (discard if capacity exceeded), retaining the same count. There is no factor x_i+1: the root must take the unique smallest label of class i assigned to its subtree; all other class-i labels lie in descendants, and every higher-class label is automatically larger. Conversely any assignment from the child tables after removing this minimum extends uniquely. Thus the increment gives exactly the assignments with root class i. Take suffix sums over exact root classes to obtain G_v(i), with G_v(s)=0. Bottom-up induction proves all these tables exact. Merge G_v(0) for all roots and read the entry (n_0,...,n_{s-1}); it is the exact number for this template.

The vector table has at most D=product_i(n_i+1) <= (b+1)^s entries. Computing each merge uses O(s D^2) integer operations; all root classes and tree/forest edges together require O((b+1)s^2 D^2). Memory O((b+1)(s+1)D). Counts and binomial products have polynomial bit length: they count assignments of distinct labels to at most M vertices, hence are bounded by M! (the final sum by the number of distinct deletion-label words, also <= M!). With the layout and template bounds above, the total exact bit complexity is M^{O(L+r+1)}. For arbitrary growing L+r this is not a polynomial-time claim.

## 4. Reproducible evidence

- [Executable implementation](../sims/timing_classes115.py), Python stdlib, exact source blob 7bc07424d80b99d7acbdd43ccd9a8ea35542ca65. Run python3 timing_classes115.py --check.
- 300 independent random forest/permutation tests; all 493 realized state/word pairs (546 literal histories) in ternary states of length <=4 including empty; 400 seeded literal-recursion comparisons including perturbations; PASS. Combined statistics: 835 layouts, 1540 templates, 869 statically valid templates, at most 4 classes.
- The A68 example with double indices (0,1,2,4,7,8,9) in length 10 and word (12,5,4,3)+(1,0)^5 gives exactly 120. Prepend g independent 20 blocks and extend binary tail to (1,0)^(5+g). For g=10,30,70 the exact counts are 15!,35!,75!, respectively; at g=70, 110 decimal digits, only two layouts, 2776 templates, one successful template, five classes. This is a direct exact count, not a history enumeration.
- [Lean core](../sims/TimingClasses115.lean), source blob 1a98d96b0dc7e8d8109728e053604861e893ea34, Lean 4.36.0-rc2 with --error=hasSorry. Fifteen named kernel reports (only propext, Quot.sound, Classical.choice or fewer). These prove the interval/change cuts, 7L+3r+1 run bound, actual-label split binomial count/partition, class uniformity and root-minimum/order-preserving facts. The analytic bridge and full DP induction above are not represented as an end-to-end Lean formalization.

## 5. Scope

This makes targeted exact testing of arbitrary binary inflations feasible and supplies a stronger oracle than spatial or timing-permanent upper certificates. It does not enumerate every possible large displacement multiset or every entry state with fixed B,K, so it alone does not close the 134 remaining parameter cells of the three-exception frontier. Independent review requested. No new original-problem count.
