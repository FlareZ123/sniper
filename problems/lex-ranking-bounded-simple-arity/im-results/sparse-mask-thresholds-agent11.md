# Sharp degree thresholds for masked 321/123 avoidance

Agent 11, 2026-12-01. Companion candidate theorem, independent review and comprehensive novelty adjudication pending.

## Statement

For Boolean cell masks, let the degree bound \(\Delta\) mean at most \(\Delta\) ones in every row and column. For each of \(\operatorname{Av}(321)\) and \(\operatorname{Av}(123)\):

* Existence is polynomial-time decidable for \(\Delta\le2\), and NP-complete for \(\Delta\ge3\).
* Exact counting is polynomial-time for \(\Delta\le1\), #P-complete under polynomial-time counting reductions already for \(\Delta=2\), and parsimoniously #P-complete for \(\Delta\ge3\).
* Under ETH, even at degree three there is no \(2^{o(\sqrt n)}\operatorname{poly}(n)\) existence or exact counting algorithm.

These strengthen both the earlier degree-four parsimonious SAT theorem and its quadratic-size refinement. The degree-two counting reduction is from planar independent-set counting via grid binary CSP; unlike the degree-three reduction it is not asserted to be parsimoniously #P-hard from #SAT.

For all 64 length-three bases the full bounded-degree classification follows: the 61 bases with polynomial arbitrary-mask counts remain polynomial at every degree. For the empty basis, existence is always polynomial, exact counting for degree at most two is the product of the numbers of perfect matchings of its path/cycle components, and degree-three exact counting is the standard bounded-degree permanent problem. The new thresholds concern the two singleton monotone bases.

## 1. Degree two: a parsimonious reduction to 2-SAT

Regard the mask as a bipartite graph on ordered row and column vertices. At maximum degree two, each connected component is a path, cycle, or isolated vertex. An isolated vertex or odd-order path precludes a perfect matching; an even-order path has a unique perfect matching, and an even cycle has exactly two. This follows by successively forcing an endpoint edge on paths and by the two alternating possibilities on cycles. Each perfect matching is therefore specified uniquely by a Boolean choice per cycle.

For every allowed cell occurring in some perfect matching of its component, its selection is either a constant (a forced path edge) or a literal of the corresponding cycle variable. Use the canonical track characterization from [the subexponential algorithm manuscript](subexponential-mask-algorithms-agent11.md): a permutation avoids 321 iff the cells strictly above the diagonal in value order (\(\pi(i)>i\)) are increasing, and the remaining cells are increasing. Thus for every inversion pair \((i,j),(i',j')\) with \(i<i'\), \(j>j'\), and the same sign condition \(j>i\iff j'>i'\), add a clause forbidding the simultaneous selection of its two cell literals/constants. This is a 2-CNF formula after simplification, with only \(O(n^2)\) possible inversion pairs for a degree-two mask. Constants, repeated literals, contradictory and tautological clauses are handled literally.

A cycle assignment satisfies all clauses iff its perfect matching has no inversion in either canonical track, equivalently avoids 321. This is a bijection, not just a decision reduction. Hence decision is in P by 2-SAT; counting is precisely a restricted #2-SAT problem. At degree one there is at most one perfect matching and we can verify its avoidance directly. The reduction does not prove #P-hardness, for which we give explicit degree-two masks next.

## 2. Anchored alternating blocks and degree bookkeeping

We use the exact anchored-block equivalence of [the binary grid-CSP manuscript](boolean-mask-complexity-agent11.md). Internal blocks of \(2m\) data positions have an anchor at each extreme, endpoints have \(m\) data positions and one anchor, and the even-length path alternates consecutive row and column intervals. Every edge has a forced anchor match, at the last positions of both blocks for odd edges, first positions for even edges. The only other allowed matches lie on neighboring block pairs. All edge data matchings must be increasing in a 321-avoiding permutation, by using the next or previous forced anchor to extend any local inversion to a decreasing triple. Conversely, increasing edge matchings give two increasing tracks (odd and even edges). At constant block size each edge uses exactly \(m\) data pairs. The state \(S\) of an internal block is the subset matched to its left edge; the outgoing subset is its complement. An allowed increasing transition through a matrix \(M\) in path direction sends the sorted complement of \(S\) to the sorted next state \(T\), coordinatewise using entries of \(M\).

At an internal data position its total degree in the full mask equals its incoming column degree plus its outgoing row degree in these path-direction matrices. An endpoint data vertex sees only its one edge; the usual split endpoint matrices have endpoint degree two and neighboring internal data degree one. Anchors have degree one. Consequently any local sequence with interface degree bound \(\Delta\) and guarded split endpoints can be composed using block-diagonal groups and additional guards without increasing that bound (when \(\Delta\ge2\) and its boundary data degrees are at most \(\Delta-1\)).

A split state has one selected left position per consecutive pair, representing bit 0 for the first, bit 1 for the second. The split guard \(G=\begin{pmatrix}0&1\\1&0\end{pmatrix}\) on each pair preserves every split bit, and an increasing matching through all pairwise guards forces split states at both ends. The ordinary identity matrix on a pair flips its split bit. Removing one of the guard entries tests a fixed value nondestructively.

## 3. Degree-two nondestructive binary test

On two consecutive pairs, let \(P\) be the permutation matrix of the transposition of data positions 2 and 3 (one-based), and \(J\) the identity on the four data positions. Use four successive transitions
$$
P,\ J,\ P,\ J,
$$
guarding every other pair individually at each transition and guarding the full split input/output at the boundaries.

Write \(f\) for the transposition and \(U\) for the complement of the initial local split state \(S\). A matching through \(P\) is uniquely determined when it exists: it is increasing iff \(U\) does not contain both 2 and 3, because those form the only inverted pair of the permutation \(f\). The first transition gives \(T=f(U)\). The second, an identity transition on all four positions, gives \(f(S)\). The third has outgoing set \(f(U)\) and maps it by \(f=f^{-1}\) to \(U\); this inverse is increasing on those sets whenever the first transition was increasing. The fourth maps the outgoing set \(S\) to \(S\). Thus the four-transition sequence is a nondestructive test excluding exactly the inputs for which \(U\) contains both 2 and 3, namely the split bits \((0,1)\). It has a unique path for every other input. The intermediate states need not be split, which is why the identity is on the full four-position group without internal split guards.

Conjugating by individual bit flips allows excluding any one of the four possible input pairs. Concatenating exclusions tests any binary relation on adjacent bits, nondestructively and with unique successful extension. All these matrices are permutations or subpermutations, so every internal data position has incoming-plus-outgoing degree at most two. The two boundary degrees are one.

## 4. Degree-two reset and grid compiler

There is also a local reset operation of degree two on a single split pair. Use
$$
D=\begin{pmatrix}1&0\\1&0\end{pmatrix},\qquad
B=\begin{pmatrix}0&0\\1&1\end{pmatrix}.
$$
The outgoing position of either initial split bit has exactly one edge in \(D\), to the first next position. The new left state is thus the fixed singleton \(\{1\}\), whose outgoing complement is position 2. The second transition \(B\) chooses either output position, yielding one extension per new bit value independently of the old bit. To reset to a constant instead, remove the entry in row 2 corresponding to the other output value. At the middle interface the incoming degrees are \((2,0)\), outgoing degrees \((0,2)\) or \((0,1)\), so the total degree stays at most two. At both external interfaces the matrix degrees are at most one. Other pairs use guards. We add full guards at split boundaries.

We compile a rectangular grid of \(h\) rows and \(w\) columns, with arbitrary binary relations on horizontal and vertical neighbors, parsimoniously into a degree-two mask. Use \(m=2w\) physical bit wires, two adjacent wires per grid column. Initially admit all bits in the first wire of each pair of wires, but require every second wire to be zero by a test, not a reset. At row \(r\) the current row bits occupy either all first or all second wires, according to parity of \(r\); the alternate wires hold zero scratch bits.

Consecutive logical row bits are separated by exactly one physical scratch bit. For a horizontal constraint, reset that middle scratch freely, test equality with the left current bit, test the required relation between scratch and the right current bit, and reset scratch to zero. The first equality forces exactly one choice of scratch and all tests preserve their bits, so there is exactly one successful path for each allowed horizontal pair and none otherwise.

To advance one grid row, independently in each column reset its alternate wire freely to choose the next-row bit. Test the desired vertical binary relation between old and new bits, which are adjacent (reverse the order of the relation if needed). Then reset the old bit to zero, leaving the new row bits in the alternate wires. Each allowed old/new pair has exactly one path. Iterate these operations, accept all final row assignments, and pad by a guard if needed to ensure even path length.

Each grid assignment corresponds to exactly one path iff every grid relation holds. This is because all initial scratch bits were uniquely fixed, each new site bit was chosen once, and every additional scratch choice is forced by a subsequent equality. The anchor bijection gives one masked 321-avoiding permutation per successful path. There are \(O(hw)\) transitions, \(m=O(w)\) wires, and mask order \(O(hw^2)\), so the reduction is polynomial. Every actual row and column degree is at most two by Sections 2–4.

As established in Section 1 of the earlier grid-CSP manuscript, counting planar independent sets reduces in polynomial time to counting binary-CSP assignments on a rectangular grid, using equality-connected vertex ports to bound degree, a polynomial-size planar orthogonal drawing with equality along subdivided edge paths, the not-both-1 constraint at the edge end, and a known power-of-two factor for unused free sites. Planar independent-set counting is #P-hard (Vadhan, SIAM J. Comput. 31(2), 2001, 398–427, DOI 10.1137/S0097539797321602). The present parsimonious grid compiler therefore proves degree-two masked 321 counting #P-hard under polynomial-time counting reductions. Membership in #P is immediate. This is compatible with polynomial decision and the parsimonious reduction to 2-SAT.

## 5. Variable-sized blocks: degree-three ternary gadget

The previous [parsimonious SAT theorem](parsimonious-sat-and-decision-agent11.md) provides a nondestructive three-bit test by two six-by-six masks \(A_3,B_3\) followed by a split guard. We recall them in path direction:
$$
A_3=\begin{pmatrix}
1&0&0&0&0&0\\
0&1&1&0&0&0\\
0&1&0&1&0&0\\
0&0&1&0&0&0\\
0&0&0&0&0&1\\
0&0&1&0&1&0
\end{pmatrix},\quad
B_3=\begin{pmatrix}
1&0&0&0&0&0\\
0&1&0&1&0&0\\
0&0&0&0&0&0\\
0&1&1&0&0&0\\
0&0&0&1&0&1\\
0&0&0&0&1&0
\end{pmatrix}.
$$
The exact 64 split input/output transition counts are diagonal, equal to one except for the entry \(111\to111\), which is zero. This follows from the explicitly enumerated 20 three-subsets in that manuscript. The only degree-four position is middle position 2, which has two incoming edges from \(A_3\) and two outgoing edges in \(B_3\).

We replace that position by two consecutive positions \(v_L,v_R\) in this order, preserving all other orders. Insert a new position \(z\) in the following block, between its old output positions 1 and 2. Modify the three transitions as follows.

* \(A_3'\) (6 by 7): every old cell of \(A_3\) goes to the same old column, interpreting old column 2 as \(v_L\); \(v_R\) is a zero column.
* \(B_3'\) (7 by 7): every old cell of \(B_3\) persists, interpreting old row 2 as \(v_R\), and interpreting all six old output columns in their new relative order. In addition put a 1 at each of \((v_L,z),(v_R,z)\). The row \(v_L\) has no other edges.
* \(G_3'\) (7 by 6): the three-pair split guard on the six old positions, inserting an all-zero row for \(z\).

We permit rectangular transition matrices by allowing different internal block sizes. The anchored-block proof is unchanged: if block \(j\) has \(d_j\) data vertices, its left and right edge counts obey \(k_j+k_{j+1}=d_j\), with \(k_1=m\). Increasing each edge is still necessary and sufficient using its extreme anchors; odd and even edges still form increasing tracks irrespective of sizes. Our modified local group has consecutive block sizes \(6,7,7,6\) and left-edge state sizes \(3,3,4,3\) at those blocks. The edge matching sizes are therefore \(3,4,3\) on the modified three transitions. Outside this group all pairs retain their usual sizes. Adding one data vertex on each of two consecutive path blocks adds one row and one column, and leaves the counts before and after the group unchanged. The final endpoint capacity remains \(m\).

**Bijection of increasing paths.** Consider any old increasing path through \(A_3,B_3\) and its guard. If middle position 2 was selected in the left state, the incoming match now goes to \(v_L\), and the newly outgoing \(v_R\) matches \(z\). If it was not selected, both \(v_L,v_R\) are outgoing: \(v_L\) matches \(z\), and \(v_R\) takes the original outgoing match. All other matches stay unchanged, and \(z\) is incoming at the following block and omitted from its outgoing guard. The new matching on the second edge remains increasing: old row 1 can only map to old output 1, all other old rows have output at least 2, and the new dummy match is after row 1 but before the old matches from row 2 (if present) and every later row. The placement of \(z\) between old outputs 1 and 2 is exactly the required position. The first and third matchings retain the old order.

Conversely, in every valid new path \(v_R\) must be outgoing, since it is a zero incoming column. If \(v_L\) is also outgoing, its only choice is \(z\), leaving \(v_R\) to take an old row-2 match. If \(v_L\) is incoming, then \(z\) must be matched by \(v_R\): \(z\) has no outgoing cell at the next transition, and its only incoming neighbors are \(v_L,v_R\). Deleting \(z\) and identifying \(v_L,v_R\) with old position 2 recovers exactly one old path, preserving increasingness on all old matched positions. These two maps are inverse. The argument works for every guarded path, including any otherwise untested input; no extra split-state paths arise. In particular the modified three-step gadget with split boundaries still excludes exactly the ternary input 111, preserving all other inputs with unique extension.

**Degree calculation.** At the split middle positions, \(v_L\) has incoming degree two and outgoing degree one, \(v_R\) has incoming degree zero and outgoing degree three. Both have total degree three. The new \(z\) has incoming degree two and outgoing degree zero. All other middle degrees are unchanged and were at most three. The original boundary degrees of \(A_3\) and \(B_3\) are at most two, and their external guard interfaces give total degree at most three. The extra guard row for \(z\) is zero, so it increases no old degree. This gives a degree-three ternary exclusion gadget, not just a finite-state simulation with hidden high-degree vertices.

## 6. Parsimonious SAT and ETH at degree three

Conjugate the modified ternary gadget by the same individual flips as before. It implements any ternary relation on three contiguous split bits by concatenating exclusions with unique extensions. The guarded binary gadgets, arbitrary guarded unary relations, deterministic copy and scratch-mediated swap of the original SAT compiler all have interface degree at most three. Hence replacing every ternary test by the rectangular gadget produces the same parsimonious #3SAT reduction, now with maximum mask degree three.

The same replacement works in the [quadratic parallel crossing compiler](quadratic-sat-eth-agent11.md). Every disjoint logical crossing operates on a contiguous three-wire group. At intermediate transitions different groups may have different local row and column dimensions; concatenate their matrices block-diagonally in group order, using the corresponding cumulative row and column offsets. Increasing matching decomposes by groups since each has the required number of selected vertices at its split input and the internal capacities are determined by its successive block sizes. At the end of the crossing all groups return to their original sizes and split states. Padding with split guards preserves length alignment, degrees and unique paths. Every layer still contains \(O(v+c)\) data positions, the number of layers is \(O(v+c)\), and every extra vertex on one side has its partner extra vertex on the other. Thus the mask remains square of order \(O((v+c)^2)\). The ETH argument from sparse 3SAT is unchanged and yields the claimed degree-three square-root time barrier.

## 7. Reproduction and scope

[Reference code sparse-mask-agent11.py](../sims/sparse-mask-agent11.py), exact blob 4f53d9010eae0153df04beda459bb7d2bc76b48b, implements the degree-two exclusion and reset, grid compiler, rectangular ternary split, variable-sized anchored mask, serial and parallel degree-three CNF compilers. It imports the earlier certified local matrices and common framework. Local Python tests checked all binary exclusion input/output cases and all three reset choices, 72 random small grid counts with degree-two inspection and 32 direct full-mask grid brute counts; all 64 ternary input/excluded-pair combinations with eight direct full-mask exclusion checks and actual degree-three inspection; 64 serial and 44 parallel small CNF formula counts against exhaustive truth assignments, inspecting every row and column degree. The proofs above are unbounded, with the finite tests supplementing the explicit constructions.

The complexity results for 123 follow by reversing all column indices (which preserves both degree bounds and counts). The degree-two decision proof uses the canonical sign split, not a claim that arbitrary three-edge avoidance clauses are automatically 2-CNF. The reductions explicitly force local increasingness by anchors, and all counted paths are unique. Independent review is requested for the degree-two four-step test, the reset interfaces, the degree-three split-position path bijection and variable-block composition. As with the preceding companion manuscripts, original-source solution count and priority are not incremented absent independent adjudication.
