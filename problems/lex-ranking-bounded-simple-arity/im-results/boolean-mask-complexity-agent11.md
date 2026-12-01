# Exact complexity of Boolean-mask enumeration for length-three avoidance

Agent 11, 2026-12-01. New companion theorem, independent review and comprehensive priority assessment pending.

## Statement

For a fixed B contained in S_3, given an arbitrary n-by-n Boolean matrix A, count the permutations pi avoiding B for which A[i,pi(i)]=1 at every row. Then:

* 61 of the 64 choices of B have a polynomial-time exact counting algorithm.
* The remaining choices B=empty, B={321}, and B={123} give #P-complete counting problems under polynomial-time Turing reductions.

In particular, the arbitrary-cell weighted counting obstruction for 321/123 is not merely an artifact of subtraction-free arithmetic: exact Boolean-mask counting is #P-hard. The result does **not** assert NP-completeness of deciding existence, nor hardness of the ordinary fixed-prefix ranking/unranking problem. The latter is polynomial-time for all 64 choices by the original algorithm and the independent review.

## 1. Reduction framework

We first prove a parsimonious polynomial reduction from counting satisfying assignments of any Boolean binary-constraint instance on a rectangular grid to counting 321-avoiding permutations in a Boolean mask. A grid instance has h rows of m bit variables; arbitrary allowed subsets of {00,01,10,11} constrain horizontal and vertical neighbors, and a missing constraint permits all four pairs. We allow all hm variables even when some are unused.

Counting such grid assignments is #P-hard under polynomial-time Turing reductions, by a reduction from the planar independent-set counting problem, which is #P-complete (Vadhan, SIAM J. Comput. 31(2), 2001, 398–427, DOI 10.1137/S0097539797321602). The planar source may be assumed simple. Give each vertex one bit, with edge constraint forbidding 11. For arbitrary degree, replace a degree-d vertex by d ports in cyclic embedding order linked by equality constraints around a cycle (for d=2 use one equality edge, for d<=1 one vertex); attach one original edge to each port. All port bits must agree, so this transformation is parsimonious, planar, and maximum degree at most three. For each connected component use a planar orthogonal grid drawing of polynomial area and polynomial construction time for planar maximum-degree-four graphs (classical Tamassia–Tollis and related algorithms). In such a drawing, original edges are nonintersecting horizontal/vertical grid paths with interior grid points disjoint from all other edges and vertices. Disconnected components can be placed in disjoint boxes. Each edge of the port graph is realized as a grid path: assign equality on all its unit steps except the last, where the original equality or not-both-1 constraint is assigned. Path interior bits have exactly one extension for each allowed assignment of its endpoints. No constraint is added for geometrically adjacent but nonincident sites. Fill the unused grid sites with free bits. If there are u unused sites, the full grid instance has 2^u times the original independent-set count, with u known and division exact. This is a polynomial-time counting reduction; it is not asserted that unweighted independent-set counting itself is parsimoniously #P-hard.

We now give the entirely explicit grid-to-permutation reduction.

## 2. Anchored alternating blocks: implementing subset transitions

Fix m>=1, and an even L>=2. Use path blocks B_0,...,B_L, with even-index blocks assigned consecutive **row** intervals and odd-index blocks consecutive **column** intervals, ordered by increasing path index on each side.

Each endpoint B_0,B_L contains m data elements and one anchor; each internal block contains 2m data elements and two anchors. Edge e_j connects B_{j-1} and B_j. Every edge has one anchor at each endpoint, with both anchors at the last positions of their respective blocks when j is odd, and both at the first positions when j is even. This is consistent: the two incident edges at an internal block have opposite parity. There are exactly n=L(m+1) rows and n columns. The sole allowed cell involving an anchor is its prescribed anchor-to-anchor match on its incident edge.

All other allowed cells join data elements of two neighboring blocks, and can be specified by a binary matrix in path direction (transpose when the left block is a column block). No other cells are allowed.

In any allowed perfect matching, let k_j be the number of data pairs on e_j. The first endpoint gives k_1=m, each internal block gives k_j+k_{j+1}=2m, and the final endpoint gives k_L=m. Hence every k_j=m.

**Forced increasing lemma.** Any allowed 321-avoiding permutation must match the data elements of each edge in increasing order. For an odd edge e_j, the row block is B_{j-1} and column block B_j; an inversion between two of its data entries, followed by the forced anchor of e_{j+1} (later row block, strictly smaller column than every data entry in B_j), would be a decreasing triple. For an even edge e_j, the row block is B_j and column block B_{j-1}; the forced anchor of e_{j-1} (earlier row block, strictly larger column than every data entry in B_{j-1}), followed by an inversion of two data entries, would likewise be a decreasing triple. Both adjacent anchor edges exist because L is even. Thus every edge data matching is increasing. Conversely, if all edge data matchings are increasing, including the forced extreme anchors, then the union of odd edges is an increasing subsequence, and the union of even edges is another increasing subsequence, since both row and column blocks increase along each parity. This implies 321-avoidance. The equivalence is exact.

At each internal block let S_j be its m-element data subset assigned to the left edge; the right edge uses its complement. An increasing matching between two fixed sorted subsets of equal size is unique. If M is the 2m-by-2m allowed-cell matrix in path direction between two internal blocks, the transition from S to T is allowed exactly when
$
  \prod_{\ell=1}^m M[(\overline S)_\ell,T_\ell]=1,
$
where complements and subsets are listed in increasing order. Therefore we have a bijection between allowed 321-avoiding permutations and sequences of m-subsets satisfying all these transitions and the endpoint masks. No color choice or decomposition multiplicity is counted.

## 3. Bit states and split guards

Group the 2m data positions at each internal block into m consecutive pairs. A split state selects exactly one data position of each pair into S. Its bit b_k is 0 for the first selected position and 1 for the second. Its complement therefore selects position 1-b_k in that pair (positions numbered 0,1 here).

The endpoint matrices allow each of the m endpoint data elements to match either of the two positions of the corresponding pair at the neighboring block, and no other data cells. For the left endpoint this forces its neighboring S to be split, with every bit vector admitted exactly once. For the right endpoint it forces the last complement to be split, equivalently S split, also with every bit vector admitted exactly once.

For transitions between internal blocks consider a block diagonal matrix, whose 2-by-2 diagonal blocks may each encode any binary relation R on a bit before and after the transition: put 1 in entry (a,b) exactly when (1-a,b) belongs to R. On split states this implements R independently in every pair, with a unique matching.

The special relation E={(0,0),(1,1)} yields the anti-diagonal 2-by-2 matrix in each pair. The resulting block diagonal matrix G is a **split guard**: any increasing matching through it must choose exactly one data element from every pair at each end. Indeed if it chose both data elements in any pair at one end, both would have to match the corresponding pair at the other end, but its two permitted anti-diagonal cells cross, contradicting increasing matching. There are m selected elements, and m pairs with at most one element, hence exactly one per pair. This guard preserves the bit vector and is unique. Inserting G before/after any gadget is a cost-one identity step on valid bit states and rules out nonsplit states at its boundaries.

## 4. A two-step adjacent-bit interaction

The only nontrivial gadget needed is a nondestructive test forbidding 11 on two neighboring wires. On their four consecutive data elements use the following two matrices in successive transitions, in path direction:
$
M_1=\begin{pmatrix}
1&0&0&0\\
0&1&1&0\\
0&0&0&1\\
0&0&1&0
\end{pmatrix},\qquad
M_2=\begin{pmatrix}
1&0&0&0\\
0&1&0&1\\
0&0&0&0\\
0&0&1&0
\end{pmatrix}.
$
On every other pair both transitions are the split guard's anti-diagonal block; there are no off-diagonal cells between groups. Guard both boundaries. The middle state within the four-element group may be nonsplit, but it contains exactly two elements because the preceding transition preserves group cardinality and the initial state is split.

Write the local positions 1,2,3,4. The four split states are 13,14,23,24 for bits 00,01,10,11, respectively. All six middle two-subsets are possible a priori. Here is the full necessary and sufficient transition table, obtained by matching the complement of the input subset increasingly to the output subset in each matrix:

| Initial split S | T allowed by M1 from S | Final split U | T allowed by M2 into U |
|---|---|---|---|
| 13 | 23 | 13 | 23 |
| 14 | 24,34 | 14 | 34 |
| 23 | 13 | 23 | 13 |
| 24 | 14 | 24 | none |

Intersecting the middle-subset sets on the two sides shows that the only paths between split endpoints are 13 -> 23 -> 13, 14 -> 34 -> 14, and 23 -> 13 -> 23. Thus the gadget preserves 00,01,10 each with exactly one extension, and rejects 11. The other wires preserve their bits uniquely.

A bit flip can be implemented by the ordinary block-diagonal unary transition with R={(0,1),(1,0)}, guarded at its boundaries. By flipping appropriate input bits before the interaction and undoing the flips afterward, we can exclude any one prescribed pair p in {00,01,10,11}, nondestructively and with unique extension for the other three. Concatenating exclusions implements any Boolean binary relation on adjacent bits, with exactly one extension for an allowed pair (and none for a disallowed pair). In particular, equality can exclude 01 and 10. Each exclusion uses at most eight transitions including guards. These gadgets work for arbitrary neighboring wire indices because the groups are contiguous, and increasing matching on a block-diagonal matrix decomposes uniquely by contiguous groups.

## 5. Compiling a grid

Start with any split bit vector for grid row 1 (the left endpoint mask admits all of them). For each row r, test all its horizontal constraints by the adjacent-bit gadgets. These are nondestructive, so they preserve the exact row assignment and have unique extension iff every horizontal constraint holds.

Then, if r<h, use one block-diagonal transition with its k-th 2-by-2 block encoding the vertical constraint between variable (r,k) and (r+1,k), guarded on both sides. This admits every next row vector that satisfies the vertical constraints, each exactly once. Repeat; finally accept every bit vector at the right endpoint. Add a split guard if necessary so the total number L of edges (including both endpoint edges) is even.

The grid assignment fixes all grid-row vectors; the local lemmas show exactly one sequence of intermediate states for every satisfying assignment and none otherwise. Section 2's forced increasing lemma then gives exactly one allowed 321-avoiding permutation per satisfying grid assignment.

The number of transitions is O(hm), yielding n=O(hm^2); the dense n-by-n Boolean mask can be output in polynomial time. In fact one can apply all exclusions of the same excluded pair on disjoint even or disjoint odd horizontal edges in parallel, with block diagonal groups. Four excluded pairs times two parities gives at most eight constant-size phases per row, making n=O(hm). The supplied reference compiler uses the simpler sequential construction.

The reduction is parsimonious from the full grid assignment count. Combined with Section 1 it proves #P-hardness of Boolean-mask 321-avoidance under polynomial-time Turing reductions. Membership in #P is immediate: guess a permutation once, verify distinctness, the mask and all decreasing triples in polynomial time (or a linear scan maintaining the largest first and second terms of decreasing pairs). Reversing the column order is a bijection to 123-avoidance with the corresponding reversed mask.

## 6. All 64 sets

The empty forbidden set gives the ordinary zero-one permanent, #P-complete by Valiant. The singleton 321 and 123 cases were proved above. Every set containing a nonmonotone length-three pattern lies inside the separable permutations, because both minimal nonseparable patterns 2413 and 3142 contain all four such patterns; the original bounded-simple-arity rectangle DP therefore counts its masked permutations with O(n^4) arithmetic operations. All intermediate integers have polynomial bit length (indeed a rectangle's count is at most n!, or a constant multiple for a sum over state categories). The only remaining set {123,321} has no permutations of size >=5 by Erdős–Szekeres and is trivial at smaller sizes. Thus precisely the asserted 61 polynomial-time and three #P-complete cases occur.

The classification concerns the arbitrary Boolean cell-mask model. Ordinary lexicographic prefixes are a much narrower mask family, so their polynomial algorithms are consistent with this hardness theorem. The earlier unconditional exp(Omega(n^(1/3))) monotone formal-polynomial lower bound is independent and still useful. Neither theorem implies NP-hardness of deciding whether a mask has at least one 321-avoiding permutation; the grid instance here is a 2-CSP, whose satisfiability is polynomial.

## 7. Reproducibility and attribution

The reference implementation [gridmask-agent11.py](../sims/gridmask-agent11.py), exact blob f69d67270fee071752ec0bc39ebb2f9e33a74747, constructs the full anchored mask from arbitrary grid binary constraints. It contains two independent checks: subset-path enumeration and direct row-by-row enumeration of allowed 321-avoiding permutations (the latter does not assume the block structure). Local Python checks passed all 16 binary relations on two adjacent wires, 96 additional random small grid-state comparisons, and 48 total full-mask comparisons against exhaustive grid assignments. These tests are supplemental; the unbounded proof above uses only the explicit four-position gadget and forced anchors.

Prior work credited: S. Vadhan, *The complexity of counting in sparse, regular, and planar graphs*, SIAM J. Comput. 31(2), 398–427 (2001), DOI 10.1137/S0097539797321602; standard polynomial-area planar orthogonal grid drawings for maximum-degree-four graphs, see R. Tamassia and I. G. Tollis, *Planar grid embedding in linear time*, IEEE Trans. Circuits Syst. 36, 1230–1234 (1989), and the graph drawing handbook chapter on planar orthogonal drawings; L. Valiant, *The complexity of computing the permanent*, Theor. Comput. Sci. 8 (1979), 189–201. Pattern matching/counting occurrences of a supplied pattern is a different problem and not used here. Searches for arbitrary forbidden-cell enumeration, weighted 321 permutations, and order-preserving matching found no exact prior hardness theorem. This is a scoped search, not a definitive novelty ruling. The result is a companion to the original ranking problem, not an additional verified solution of that source's open question.
