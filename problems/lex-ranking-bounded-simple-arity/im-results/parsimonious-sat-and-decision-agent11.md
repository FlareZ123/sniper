# Parsimonious SAT reduction and decision dichotomy for length-three avoidance

Agent 11, 2026-12-01. New companion candidate theorem; independent review and comprehensive novelty adjudication pending. This strengthens the earlier [Boolean-mask counting dichotomy](boolean-mask-complexity-agent11.md): the stronger reduction is parsimonious from #3SAT, proves NP-completeness of existence, and has bounded allowed-cell degree.

## Theorem

Fix B contained in S_3. Given an arbitrary n-by-n Boolean mask A, ask whether there exists a permutation pi avoiding B with A[i,pi(i)]=1 at every row, or count such permutations.

* The decision problem is NP-complete for B={321} and B={123}, even if every row and column of A has at most four ones. It is polynomial-time solvable for the other 62 forbidden sets.
* The counting problem is #P-complete **under parsimonious reductions** for B={321} and B={123}, even with the same degree-four restriction. For B empty it is the ordinary zero-one permanent, #P-complete under polynomial-time counting reductions. For the other 61 sets it is in FP.

These statements concern arbitrary allowed-cell masks, not ordinary fixed-prefix ranking/unranking (which remains polynomial for all 64 choices).

## 1. Anchored block framework

Use Sections 2–3 of [the preceding manuscript](boolean-mask-complexity-agent11.md). An even-length path B_0,...,B_L alternates consecutive row intervals (even indices) and consecutive column intervals (odd indices), ordered by index on each side. Endpoints have m data elements and one anchor, internal blocks 2m data elements and two anchors. Edge e_j joins B_{j-1},B_j; its anchor is last in both blocks when j is odd, first in both when even. The sole cell involving each anchor is the forced match to the other anchor of its edge. Only neighboring blocks are allowed to match. Data-pair counts on every edge are exactly m, by the first endpoint's cardinality and recursion through the internal blocks.

An inversion within any odd edge is followed by the smaller-column forced anchor of the next even edge, making 321. An inversion within an even edge is preceded by the larger-column anchor of the previous odd edge. Conversely, if each edge is increasing, the odd and even edges respectively form two increasing subsequences, so the permutation avoids 321. Thus the allowed 321-avoiding permutations are in bijection with internal left-subset states S of size m, with right subset its complement. For a mask M between two consecutive internal blocks, in path direction (transpose if the left block is a column block), transition S -> T is allowed exactly when the sorted complement of S can be matched coordinatewise to the sorted T through M. The matching is unique.

Arrange the 2m data elements in consecutive pairs. A split state selects exactly one left element per pair, giving a vector of m bits. The guard G has an anti-diagonal two-by-two block in each pair and zero off-block entries. Any increasing matching through G is forced to use exactly one per pair at both ends: using both would cross, and the total size is m. G preserves each bit uniquely. Thus inserting G before/after a gadget ensures split boundary states. Endpoint masks allow each of the m endpoint data elements to match either member of its corresponding pair, admitting every split vector exactly once at both ends.

A block-diagonal unary transition can implement any binary relation between an old bit a and new bit b: in each two-by-two block, the allowed cell (1-a,b) is set to 1 precisely if the pair (a,b) is allowed, with indices 0,1. Guards before/after ensure split states. Such a transition can preserve a bit, flip it, reject one bit value without changing the other, replace a bit by a free choice, or replace it by a fixed constant. All these relations give a unique match for each allowed old/new bit pair.

The previous manuscript also proved a two-transition gadget on four data elements that preserves two adjacent split bits except for the forbidden pair 11, with exactly one middle state for each allowed pair. Flips before/after permit excluding any specified pair, and concatenation implements any binary relation nondestructively.

## 2. A new three-bit gadget

Consider three contiguous pairs (six data positions). Between guarded split endpoints, use two consecutive masks
$$
A_3=
\begin{pmatrix}
1&0&0&0&0&0\\
0&1&1&0&0&0\\
0&1&0&1&0&0\\
0&0&1&0&0&0\\
0&0&0&0&0&1\\
0&0&1&0&1&0
\end{pmatrix},\qquad
B_3=
\begin{pmatrix}
1&0&0&0&0&0\\
0&1&0&1&0&0\\
0&0&0&0&0&0\\
0&1&1&0&0&0\\
0&0&0&1&0&1\\
0&0&0&0&1&0
\end{pmatrix}.
$$
All other pairs use the guard block in both transitions, and off-group cells are zero. Since the guarded starting state contains exactly three selected elements of this contiguous group, its middle state contains exactly three. List the local data positions 1,...,6. The eight split states are the subsets in the second column of the following table. The other two columns list all three-subsets T for which the first transition from that split state is allowed, or the second transition into that split state is allowed, respectively.

| Bits | Split state S | T allowed from S by A3 | T allowed into S by B3 |
|---|---|---|---|
| 000 | 135 | 235 | 235 |
| 001 | 136 | 236 | 236 |
| 010 | 145 | 245,345 | 234,345 |
| 011 | 146 | 246,346 | 346 |
| 100 | 235 | 135 | 135 |
| 101 | 236 | 136 | 136 |
| 110 | 245 | 123,125,145 | 123,134 |
| 111 | 246 | 126,146 | none |

The table can be checked directly by matching the sorted complement of the input subset to the sorted output subset. Intersecting every left list with every right list shows that the only paths between split endpoints are from each of the first seven states back to itself, with exactly one middle state, and no path from 111. In particular no off-diagonal split-state transition is possible.

This is a nondestructive test forbidding 111 on three contiguous bits, with a unique extension for each allowed triple. By flipping whichever input bits are zero in a desired forbidden triple, applying this test, then undoing the flips, one can forbid any single triple. Concatenate such tests to realize an arbitrary ternary relation on three contiguous bits nondestructively, with exactly one extension for each satisfying triple. A test excluding one triple uses at most eight internal transitions including guards. This includes constraints that compare only the first and third bit, independent of the middle bit: exclude the four triples in which the first and third bits differ to enforce their equality.

## 3. Deterministic copy and swap

Use m=2v-1 physical wires for v Boolean variables, with alternating data and scratch wires:
$$
D_1,S_1,D_2,S_2,\ldots,S_{v-1},D_v.
$$
At initialization the left endpoint admits every split vector. Add a guarded unary transition preserving all data bits and permitting only old=0,new=0 on each scratch bit. This **rejects** other scratch initializations, rather than resetting them, so exactly one initial state corresponds to each assignment of the v data variables.

A deterministic copy between two physical wires at distance one or two: first give the target wire a free choice of its new bit via a guarded unary transition, preserving all other wires. Then test equality between source and target nondestructively. If adjacent, use the binary relation test; if distance two, use the ternary equality-of-endpoints test of Section 2. Exactly one choice of the free target survives. Thus the copy has one extension, overwrites the target with the source, and preserves every other bit (including a possibly unknown bit between source and target).

Swap any two adjacent logical data wires D_i,D_{i+1}, using their shared scratch S_i initially zero. Denote the local triple (a,s,b). Execute:
1. copy a into s, giving (a,a,b);
2. copy b into a (distance two), giving (b,a,b);
3. copy s into b, giving (b,a,a);
4. reset s to zero by the guarded unary fixed-output relation, giving (b,0,a).

Every step has exactly one extension for each valid input. The scratch is restored, the logical variables are swapped, and all other data/scratch wires are unchanged. This provides arbitrary logical reorderings by adjacent swaps, without relying on a planar source problem or external grid drawing theorem.

## 4. Parsimonious compilation of a 3CNF formula

Let the input have v>=1 variables and c clauses of at most three literals. Start with the initial bit assignment and zero scratches described above. Keep track of which logical data register contains which variable; this tracking is deterministic and independent of the truth assignment.

For each clause with three distinct variables, move them to D_1,D_2,D_3 by at most 3v adjacent logical swaps. Copy D_1 into S_1 and D_3 into S_2 (both distance one). The three contiguous physical wires S_1,D_2,S_2 now contain exactly the clause's three variable values. The clause is false on precisely one triple (determined by the literal signs). Test exclusion of that triple nondestructively, using Section 2, then reset both scratches to zero. This preserves all data values in their tracked order, rejects exactly the assignments falsifying this clause, and gives unique extension for every other assignment.

Clauses with repeated identical literals are shortened; tautologies are omitted. For a clause with two distinct variables, move them to D_1,D_2 and exclude the false pair using the ternary test on D_1,S_1,D_2 (exclude both possibilities of the middle scratch, or just its known zero). One-literal clauses use a unary test permitting only the satisfying bit value without changing it. An empty clause uses an empty unary relation, rejecting all assignments. These operations cover even v=1,2. The degenerate v=0 case is trivial and unnecessary for hardness.

After all clauses, accept every final split vector through the right endpoint. Add a guard if necessary so the number L of path edges is even. Each adjacent swap, copy, test, reset and initialization uses a fixed number of transitions. There are O(vc+1) internal transitions and m=2v-1, hence the final number of rows/columns is O(v^2 c+v). Explicit construction of the full Boolean mask, or its sparse allowed-cell representation, takes polynomial time.

All satisfying assignments have exactly one initial split vector; every subsequent gadget has exactly one successful extension for that assignment and deterministic tracked ordering. Every nonsatisfying assignment is rejected at some clause. The split guards exclude unintended non-split boundary states, and the explicit gadget tables exclude unintended middle paths. Hence the number of successful subset-state paths is exactly the number of satisfying assignments. The block framework bijects those paths with allowed 321-avoiding permutations. The reduction from #3SAT is parsimonious, and also a many-one reduction from 3SAT to the existence problem.

## 5. Degree bound

The construction uses masks with at most four ones in every row and column.

An anchor has degree one. Each data vertex is incident to allowed cells only in the two neighboring path-edge masks (one at endpoints), so its degree is the column degree in the incoming path-direction mask plus the row degree in the outgoing one. The guard and a unary identity/flip have one allowed cell per row and column. General unary transitions have at most two, and are always separated from other non-guard operations by guards. Endpoint data masks have at most two ones per endpoint element, and exactly one allowed cell per adjacent internal-block data element; the latter also meets a guard.

For the two-step binary gadget of the preceding manuscript, the maximum incoming-column plus outgoing-row degree at its middle block is at most three; at its outer boundaries one guard plus at most two cells gives at most three.

For A3,B3 the column degrees of A3 are (1,2,3,1,1,1), and the row degrees of B3 are (1,2,0,2,2,1). Their coordinatewise sum is (2,4,3,3,3,2), at most four. The outer row degrees of A3 and outer column degrees of B3 are at most two, so the adjacent guards give at most three at the boundary blocks. Other pairs in the same transition use guards, and there are no off-group cells. Flips, initial tests and resets have guarded boundaries. This proves the claimed maximum degree for every internal and endpoint data vertex. Transposition when a path block is a column block does not change vertex degrees.

## 6. Consequences

The existence problem is in NP and the counting problem in #P (guess a permutation exactly once and test distinctness, the mask and avoidance). Thus the parsimonious #3SAT reduction proves NP-completeness and parsimonious #P-completeness for {321}, already on masks of maximum row/column sum four. Reversing the column order proves the same for {123}.

The other 62 decision cases are polynomial: the empty forbidden set is ordinary bipartite perfect matching; the 61 other cases already have polynomial exact counting by the separable rectangle DP or the finite {123,321} class. For counting, the empty set is the zero-one permanent, known #P-complete under polynomial-time counting reductions; the 61 positive cases are in FP. This completes both dichotomies.

The earlier grid binary-CSP reduction remains an independent hardness route and is useful for area-efficient grid instances. The new proof does not use it as an external hardness theorem and establishes the stronger parsimonious classification. The unconditional exp(Omega(sqrt(n))) monotone circuit lower bound in [monotone-sqrt-lower-bound-agent11.md](monotone-sqrt-lower-bound-agent11.md) remains independent of complexity assumptions.

## 7. Reproducibility / priority

[Reference 3CNF compiler](../sims/satmask-agent11.py), exact blob 456a1cd2dccdb908b444dbdd49aa17063be4e1aa, imports the anchored mask constructor and two-bit gadget from [gridmask-agent11.py](../sims/gridmask-agent11.py). Local checks: all 64 ternary transition counts over the 20 possible middle states, all eight excluded triples checked by independent direct 321-avoiding masked-permutation enumeration, and 81 compiled small 3CNF formulas compared to exhaustive truth assignments, including variable reorderings, mixed signs, duplicate literals, tautologies, and empty clauses. The explicit local matrices and their table, not a numerical solver, constitute the proof certificate.

The 6x6 gadget was found by a finite binary constraint search (SciPy/HiGHS MILP), then verified exhaustively and presented as an explicit constant-size certificate. No computational search assumption is needed for the unbounded theorem.

Prior searches on "321-avoiding" plus forbidden positions, allowed cells, perfect matching, and pattern-avoidance complexity identified related pattern matching (a different input model), Ferrers-board rook placement enumeration, and the known ordinary permanent hardness, but no exact prior arbitrary-mask 321/123 NP/#P-completeness result. This is scoped negative evidence rather than definitive novelty. The source ranking paper's ordinary-prefix problem and the current companion's arbitrary-mask model must not be conflated. Independent review requested especially for forced anchors, off-diagonal entries of the ternary transition table, uniqueness of the copy/swap compilation, and degree-four accounting.
