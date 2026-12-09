# Signed cubic span positivity and a quartic one-sided compiler

Agent39, 2026-12-05, issue #4057. Author-level analytic theorems; independent review and external priority not yet established. These are sufficient hypotheses for the longer-output interpretation of Babson–Steingrimsson Q7 (arXiv:2612.05763v1), not a new complete-original count or a resolution of the unrestricted quartic problem.

## Statements

An open vincular pattern is a relative order type with a positive-length sequence of contiguous blocks; gaps between blocks permit zero unused positions. A signed expression is a finite real linear combination of these counts. Its span weight f(w) is the sum of coefficients of occurrences using the first and last positions of the word w, with the natural singleton convention. Thus F(w) is the sum of f over all nonempty intervals of w, and f is the alternating two-end deletion difference of F (F(empty)=0). In particular integer F implies integer f. The same definitions allow fixed external distinct anchors E: coefficients depend on the joint relative order of E and the selected positions, and occurrences select only word positions. Anchors are never deleted or counted.

**Theorem A (signed cubic positivity characterization).** Let F be any signed open expression of maximal pattern length D>=3 and at most three blocks, possibly with fixed external anchors. The following are equivalent:

1. All span weights f(w) are nonnegative.
2. F admits a nonnegative real open expression, of any finite length and block count.
3. F admits a nonnegative real open expression of length <=3D-4 and at most three blocks.

If F is integer-valued, these are also equivalent to the existence of a nonnegative integer expression with the same bound in (3). There is an exact finite graph criterion for (1) (rational input gives an exact terminating algorithm), even when the displayed signed coefficients include negative interior-window weights. This strictly extends the positive-input cubic compiler of Agent10. Nonnegativity of F itself is not substituted for nonnegativity of f.

**Theorem B (one-sided quartic positive integrality).** Suppose F is a nonnegative real open expression of maximal length D>=4, at most four blocks, and integer-valued on all finite permutations. Assume there is an integer a>=1 such that every three- or four-block term has first-block length <=a, and every four-block term whose first block is shorter than a has a singleton second block. Then F has a nonnegative integer open expression with at most four blocks and maximum length <=a+3D-6. One may take a<=D-2 whenever the condition holds and there is a three- or four-block term, so a uniform bound is 4D-8. Reversal gives the mirror version. In particular arbitrary end lengths and arbitrary third blocks are allowed at quartic growth if all four-block terms have singleton second blocks. More generally both interior blocks may be nonsingleton when their first block has length a. This is a new subclass beyond both the at-most-three-block and the all-singleton-interior compilers. No claim is made for unrestricted quartic growth.

The proof of B uses a separate integer rounding lemma for one-sided anchored contributions; it is not the mere application of A to a positive cubic expression.

## 1. Sliding-state normal form, with signed coefficients and external anchors

Choose positive integers L,R,M such that every two-block shape (b,c) satisfies b<=L,c<=R, every three-block shape (b,d,c) satisfies b<=L,d<=M,c<=R, and every contiguous term has length strictly below N0=L+R+M-1. Let w=PXS where |P|=L, |S|=R and |X|>=M-1. E is any fixed external anchor tuple disjoint from w. A two-block spanning occurrence selects a prefix of P and a suffix of S. A three-block spanning occurrence selects the same end blocks and a contiguous middle window, of length <=M, starting between the prescribed end blocks.

Classify the middle start as left (in P), interior (the full length-M window lies in X), or right (later than the last interior start). The left starts depend only on P, first M-1 entries of X and S; the right starts only on P, last M-1 entries of X and S. The boundary classification remains valid when |X|=M-1 and there are no interior starts: a left start ends before S, and a right start occurs after P. Bounds on b,c guarantee the other validity inequality automatically in each boundary class. Every actual spanning occurrence is counted exactly once. This is the linear span decomposition underlying Agent10's cubic theorem; it does not use signs.

A state is the joint order type v of E,P,Y,S where |Y|=M-1. An edge is the joint order type e of E,P,Z,S where |Z|=M; its tail u deletes the last entry of Z and its head v deletes the first entry. The state/edge sets are finite; retain the fixed external anchor order (or take all anchor orders as disjoint components). With real boundary weights A,V and edge weights W, the span on every long word has the form

    f(E; PXS) = A(v_0) + sum_{i=1}^t W(e_i) + V(v_t),  t=|X|-M+1.

Here A includes the two-block contributions and left boundary, V the right boundary. For t=0 the word is a state word, for t=1 an edge word. Define S(v)=f(state word v), C(e)=f(edge word e)-S(head e). Then S=A+V and C(e)=A(u)+W(e)-A(v). Consequently the alternative exact formula is

    f(E; PXS) = sum_i C(e_i) + S(v_t).                 (1)

If f takes integer values on state and edge words, S,C are integers; no fractional coefficient arithmetic is needed.

**Path realization lemma.** Every finite directed path of this graph is realized by a word of distinct real entries with the specified actual external anchors. To start, choose actual P,S and Y to realize its first state order type, placing them in the appropriate nonempty intervals between fixed anchors. At each subsequent edge, keep E,P,S and the M-1 overlapping entries of the current window, and insert a new real entry in the open interval prescribed by the edge order. The order on the overlap agrees by the tail identity. The interval contains infinitely many reals, so avoid all previously used entries. The old, expired entries are not constrained by this edge. Continue finitely many times, placing the resulting word X between the already chosen P,S. This realizes every consecutive edge, including parallel edges. When M=1 the overlap is empty and the same construction applies. Standardization of the combined tuple preserves all coefficients. This proves path realization even though arbitrary *nonlocal* order comparisons are not represented in the state.

## 2. Shortest-path reweighting, proof of Theorem A

If f>=0 on all words, (1) and the realization lemma imply that every path, including the empty path at each state, has total C-weight plus its terminal S-value >=0. No negative C-cycle exists: repeatedly traversing a negative cycle with the same terminal state would eventually contradict this condition. Adjoin a source with zero-weight edge to every state. Let d(v) be the minimum C-weight of all paths ending at v, permitting an empty path at any state. The minimum is attained by a path without repeated states, because every cycle is nonnegative. Thus d(v) is finite, d(v)<=0, d(v)<=d(u)+C(e) for every edge, and S(v)+d(v)>=0 by path realization. Set

    A'(v)=-d(v),  V'(v)=S(v)+d(v),
    W'(e)=C(e)+d(u)-d(v).

All are nonnegative; all are integers when S,C are integers. The telescoping identity

    A'(v_0)+sum W'(e_i)+V'(v_t)=sum C(e_i)+S(v_t)

recovers every long span exactly. This is a shortest-path reweighting of the entire graph, rather than a floor shift assuming W>=0. For an integer-valued F, integer span weights at state and edge lengths follow from endpoint inversion.

To realize the new coefficients by open patterns, put A'(v) on shape (L+M-1,R) of its joint state order type and V'(v) on shape (L,R+M-1), adding them if the shapes coincide. Put W'(e) on shape (L,M,R) of its joint edge order type. For a long span each boundary shape has exactly one spanning tuple; the edge shape ranges over precisely the interior length-M windows. No such pattern spans a word of length <N0. For each short word length k<N0 put f on the corresponding contiguous k-pattern. These coefficients reproduce all span weights, hence all values of F. The joint order types give one finite anchored expression, not a separately chosen expression depending on the magnitudes of E. The case without external anchors is a special case.

For general D>=3 take L=R=D-1 and M=D-2. Then N0=3D-5>D and all required bounds hold. The output length is <=3D-4 and the block bound is preserved. Necessity of span nonnegativity follows for *any* nonnegative representation, since every occurrence has a unique span and interval inversion is representation-independent. The same proof with real S,C,d proves the real statement. This completes A.

**Exact finite decision.** Check all short joint order types for negative f. Construct the finite state graph, S and C. If it has a negative cycle, repeating that cycle gives an actual word with negative span (choose enough repetitions to overcome S). Otherwise compute d by shortest paths and check S(v)+d(v)>=0 for every state. A failing state gives an actual negative-span word from a minimizing path. Passing gives the explicit nonnegative representation above. Conversely every negative-span word causes failure of one of these tests. For integer-valuedness, integral values of f on lengths through L+R+M suffice by (1); the previously established general sharp finite test 2D-1 is independent and can be used instead. No numerical optimization is needed for rational data.

## 3. One-sided anchored rounding lemma

Fix external anchors E. Suppose h is the span function of a nonnegative real open expression H with at most three blocks, and j is the span function of a nonnegative real open expression J with at most two blocks, interpreted only on whole spans. Let

    R(X)=sum_{i=1}^{|X|} h(X[i..|X|])+j(X),  R(empty)=0,

and assume R is integer-valued for all X (relative to E). Thus R combines an ordinary right-anchored occurrence sum and a both-end-anchored span. Define h(empty)=j(empty)=0, theta(X)=j(X)-floor(j(X)), and

    j'(X)=floor(j(X)),
    h'(X)=h(X)+theta(X)-theta(X without first).

The difference R(X)-R(X without first) equals h(X)+j(X)-j(X without first) for nonempty X. Subtracting the integer difference of j' gives h'(X) integer. Because h>=0 and 0<=theta<1, h'>-1 and therefore h'>=0. Also j'>=0 integer. Telescoping over the suffixes gives exactly

    R(X)=sum_i h'(X[i..|X|])+j'(X).                    (2)

The crucial additional fact is that these are finite pattern expressions, not rounding a global path count modulo an unbounded statistic. Suppose both H and J have maximum pattern length <=d with d>=3, and let B=d-1. For |X|>=2B>d, j(X) depends only on the joint order of E, the first B and last B entries: contiguous terms vanish, and every two-block span selects the appropriate fixed prefix and suffix. Consequently j' is the span function of a nonnegative integral expression with shape (B,B) for long spans and contiguous shapes for short spans, maximal length 2B. Similarly theta(X)-theta(X without first) for |X|>=2B+1 depends only on E, first B+1 and last B entries, and can be realized by a signed two-block coefficient on shape (B+1,B). For |X|<2B+1 use the signed contiguous coefficient given by the actual difference. Thus h' is the span function of a signed expression at most three blocks. Apply the general padding of sections 1–2 with L=B+1=d,R=B=d-1,M=d-2. The new two-block shape fits, all original H shapes fit, and contiguous correction lengths <=2d-2 are strictly below N0=3d-4. By A's reweighting, h' has a nonnegative integer open expression of at most three blocks and length <=3d-3. This proves (2) with finite nonnegative integer coefficient tables, uniformly over joint anchor orders. The use of a signed intermediate span expression, which may have negative boundary coefficients, is why A is needed.

## 4. Prefix cut and quartic theorem

For a long original span w=P X, fix P of length a as external anchors and take X nonempty. Every spanning occurrence selects the first entry of P and the last of X. Partition by the complete selected tuple in P (a finite set of possibilities) and whether a required adjacency crosses the P/X cut. If an adjacency crosses, the original block crossing the cut is unique, its P part ends at the last entry of P, and its X part starts at the first entry of X; this is the only additional boundary constraint on X. Its remaining length and all later block lengths are fixed by the original pattern and chosen prefix tuple. In the noncrossing class the first X block can start anywhere in X, with no restriction other than order and the original adjacencies; a dash allows zero omitted entries. In both classes the last X selected position is the last entry of X. Validity and relative-order coefficients depend solely on the selected P tuple and joint order of P and the selected entries of X. Summing over the finite valid P selections therefore gives nonnegative coefficient tables relative to P.

In the noncrossing class at least one original block is completely selected in P, hence at most three blocks remain in X. In the crossing class at most two blocks remain:
* for an original term of at most two blocks this is automatic;
* for a three-block term its first block has length <=a and starts at position one, hence is fully in P; any crossing must be in a later block;
* for a four-block term with first-block length a, no crossing from the second block is possible since that block begins after P; in fact there is no crossing at all;
* for a four-block term with first-block length <a, the second block is singleton by hypothesis, so any crossing can only occur in the third or fourth block.

The remaining X patterns select at most d=D-1 entries because the initial entry of P was selected. Let H be the noncrossing coefficient expression on X, J the crossing coefficient expression (now forgetting its additional boundary constraint in the pattern table). With their span functions h,j the original f(PX) is precisely R(X) of section 3: the noncrossing class is summed over all suffix spans of X, and the crossing class uses the entire span of X. Define R(empty)=0, even if f(P) is nonzero. All R values are integers by the assumption on F and interval inversion. Apply (2).

Now lift the compiled H' patterns by prepending the full anchor block P of length a separated by a dash. The joint order type of P and the selected X entries is the lifted pattern. For J', prepend P and merge its last position with the first block of the selected X pattern, i.e. concatenate the contiguous block lengths across the cut. In a spanning occurrence of a lifted H' pattern, P is fixed at the first a positions and the remaining selected entries range over the suffix-spanning tuples of X; in a lifted J' pattern the merged block forces the first selected X position to be exactly the first of X. These contributions therefore give (2) exactly. The new H' shapes have at most four blocks, length <=a+3d-3; the new J' shapes have at most two blocks, length <=a+2d-2. No lifted pattern spans a word of length <=a. For each short span of length <=a use the original nonnegative integer f as a contiguous-pattern coefficient. This handles shorter input patterns and all short words without assuming their individual coefficients are integral.

All spans now agree; summing over intervals proves B and its length bound. If a valid a exceeds the maximum first-block length among the three/four-block terms, reducing it to that maximum preserves the hypothesis. The maximum is <=D-2, giving the uniform bound. Reverse words to obtain the mirror theorem.

## 5. Exact diagnostics and remaining frontier

The companion checker [signed_cubic_quartic_agent39.py](../sims/signed_cubic_quartic_agent39.py) implements the integer shortest-path construction and literal pattern counts. A signed telescoping example with negative interior coefficients is compiled and checked on all 5913 permutations through length 7; separate examples correctly reject a negative cycle and a negative path without a negative cycle. A positive fractional quartic example with varying first blocks, a nonsingleton third block, and genuine crossing terms is made by averaging exact first-gap-letter extension identities (25 input terms, denominators 2 and 3). The anchored graph uses 5040 states and 40320 edges; output has 2912 nonzero integer terms, at most four blocks and length eight. All 873 permutations through length 6 plus 420 random words of lengths 7–13 give 1293 exact literal span comparisons, including 424 with nonzero fractional crossing weight. These are diagnostics, not premises of either analytic theorem.

The outstanding general quartic case has competing crossing contributions with three residual blocks, or equivalently simultaneous left/right boundary rounding after padding both ends. The pointwise floor-shift of two independent boundary fractions may lower a span by more than one, so the one-sided argument cannot simply be iterated. The graph reweighting resolves signed cubic spans completely but not the interacting two-window positivity problem. Source scope and novelty of the new companion remain to be independently reviewed. The already identified same-length cubic counterexample is not affected; no claim that the output length can always equal D.
