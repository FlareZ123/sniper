# Two-sided stem-contact List-3 coloring by palette covers (Agent27, 2026-12-06)

**Theorem.** Consider n represented objects, each a vertical stem from a common baseline up to height H(v), and any finite collection of horizontal teeth each meeting its own stem. Anchors are distinct. Two distinct objects are adjacent precisely when a tooth of one meets the stem of the other. Closed contacts and arbitrary height ties are allowed. Exact List-3 coloring is solvable in n^(O(log²(n+1))) poly(N) time, where N is explicit representation size (including rational coordinate bit lengths, or in the comparison model). The same holds for the actual intersection graph if no inter-object horizontal-horizontal intersection occurs, e.g. tooth heights of distinct objects are distinct. This includes mixed left/right grounded Ls, grounded Ts, and finite horizontal combs in this sense. It does NOT assert the theorem for arbitrary outerstrings, arbitrary grounded segments or degenerate horizontal-horizontal contacts. For PQ this retains, not improves, Agent11's exponent. General fixed-order k=3 P vs NP-hard remains open.

The contribution is a polynomial-size **palette-cover versus bounded-color-witness dichotomy** extending [A11's one-sided bad triple](quasipolynomial-chain-agent11.md), exact author blob adb9d75294163c6c3be43023695e56fedab6779b, and its application in all cyclic-chain positions. Credit [A38 review](independent-chain-review-agent38.md) and underlying cyclic-chain strategy [Bieliński et al., arXiv:2611.41689v1](https://arxiv.org/abs/2611.41689). The general outerstring bound cited by A11 is n^(O(log⁴ n)). [Jelínek–Töpfer, Grounded L-Graphs and their Relatives (2019), DOI 10.37236/8096](https://doi.org/10.37236/8096) distinguishes geometric classes. No claim of first quasipolynomial algorithm for outerstrings, or of beating the n^(O(log n)) circle-graph theorem. Bounded source searches found no direct faster result for the mixed stem-contact model; external priority and independent review remain pending.

## 1. Contact representation

Write x(v) for the anchor, and each tooth of v as the interval [l,r] at height y with l ≤ x(v) ≤ r and 0 ≤ y ≤ H(v). Edge uv means a tooth of either endpoint spans the other's anchor at a height no higher than its stem. All comparisons are exact. For x(b)<x(d), assign each edge a fixed orientation type R if a tooth of b meets the stem of d, otherwise L (a tooth of d meets the stem of b); select a witnessing tooth of minimum height for that type. Do this once, independently of subsequently selected edge families. Vertex deletions preserve the model and types.

Let A<B<C<D be four anchor-ordered sets (not necessarily consecutive, and some may be empty). Fix an arbitrary family F of edges from B to D and an arbitrary map f:V→{1,2,3}, not necessarily proper for the following lemma.

Let R consist of left endpoints of R-type edges in F, ordered by nondecreasing stem height with a fixed anchor tie-break. Let B− and D− consist respectively of the left and right endpoints of L-type edges. For d in D−, define λ(d) to be the minimum witness tooth height of its incident L-type edges in F. A witnessing tooth attaining λ(d) reaches some b in B and spans every intervening anchor up to d.

Call F good for f if both:
* the color sequence on R has at most two monochromatic runs;
* some real threshold z makes B(z)={b in B−: H(b)≥z} and D(z)={d in D−: λ(d)≤z} each monochromatic or empty.

If good, R∪B(z)∪D(z) is a vertex cover of F. Each R edge is covered by its left endpoint, while for a left edge bd we have λ(d)≤H(b), so either H(b)≥z or λ(d)<z. Enumerate all colored covers of this form in O((n+1)²) alternatives: all two-run maps on R (at most 3+6(|R|−1) when nonempty); all threshold cells, including equality cells, among at most 2n critical heights; at most 9 assignments to the two monochromatic sets. Check consistency on overlaps. Empty sets cost one choice. This is a polynomial-size family computed without knowing f and includes one cover colored as every good map f.

Goodness is hereditary under subfamilies F'⊆F. The three endpoint sets shrink; the fixed-order color sequence on R becomes a subsequence; each remaining minimum λ(d) can only increase. Keep the same threshold z.

## 2. Bounded bad witness kills every crossing edge

If the first condition fails, choose three members b1,b2,b3 in R in height order with f(b1)≠f(b2) and f(b2)≠f(b3), no condition on first vs third. Every member has a right-going tooth reaching some anchor in D, hence reaching past every c in C. Consider any edge ac from A to C.
* If a tooth of a at height y meets c, and y≤H(b2), this tooth meets b2,b3. Otherwise the right teeth of b1,b2 lie at heights at most their stem heights, both less than y≤H(c), and meet c.
* If a tooth of c at height y meets a, then for every b_i either H(b_i)≥y and that tooth meets b_i, or H(b_i)<y≤H(c) and a right-reaching tooth of b_i meets c. In particular c meets b1,b2.

Thus one endpoint sees two differently colored witnesses.

If the second condition fails, both B− and D− must have at least two colors (otherwise take z below or above all heights as appropriate). Define

    β = max over differently colored b,b' in B− of min(H(b),H(b'))
    δ = min over differently colored d,d' in D− of max(λ(d),λ(d')).

The high-stem set is monochromatic or empty exactly for z>β, the low-tooth set exactly for z<δ. So failure means δ≤β, including equality. Choose attaining pairs b1,b2 and d1,d2. The two differently colored high stems have heights at least β; the two differently colored low teeth are at heights at most δ≤β, and each reaches left past all C anchors. For a tooth witnessing edge ac at height y:
* If y≤β, the spanning tooth (of a or c) hits both high stems.
* If y>β, then H(c)≥y>β≥δ regardless of its direction, and both low teeth meet c.

Again one endpoint sees two colors. The proof uses closed comparisons and no distinct-height assumption. All bad certificates can be enumerated polynomially: height-ordered triples of R endpoints with adjacent unequal colors, or two pairs with unequal colors within each, and max(λ(d1),λ(d2))≤min(H(b1),H(b2)). At most O((n+1)^4) guesses, up to a constant color factor. Each is a valid universal crossing-edge witness regardless of other assigned colors. In particular no need to test goodness of the entire unknown coloring.

Fixing the colors of the witness and exhaustive singleton-list propagation either rejects or removes at least one endpoint of every A-C edge: an endpoint adjacent to two fixed differently colored vertices has at most one available color. Propagation always removes fixed vertices, rejecting empty lists and removing the fixed color from their neighbors. It preserves existence of an extension conditional on the guesses. Fixing a good cover removes every F edge.

## 3. Exact one-shot refinement of a cyclic chain

Maintain consecutive anchor blocks, at least three, with all remaining edges inside a block or between cyclically consecutive blocks. Empty blocks are allowed. Let Q=(q1,...,qm) be a nonempty block, U its previous and W its next cyclic block. Split Q=P(t)R(t) after its t-th vertex, 0≤t≤m. Only newly forbidden edge families are U-R(t) and P(t)-W. This is also true at three blocks.

In each case below we show that **every** proper List-3 coloring f is represented by at least one of polynomially many enumerated branches; all branches fix guessed colors, perform propagation, and reject if any forbidden edge survives. Branching need not actually compute the unknown good/bad predicate.

* **Interior block:** anchor order U,Q,W. Set F(t)=E(P(t),W), an increasing family, with F(0) empty. If F(m) good, fix a good cover, split at m. Otherwise take the first bad t. Fix the good cover of F(t−1), pivot q_t, and a bad certificate of F(t). All P(t)-W edges are covered (new edges meet the pivot). All U-R(t) edges are crossing edges relative to the bad family, with A=U,B=P(t),C=R(t),D=W; they are killed by the certificate.
* **First block:** order Q,W,...,U. Use decreasing F(t)=E(R(t),U), with F(m) empty. If F(0) good, fix its cover, split at 0. Otherwise take the first good t, fix the good cover of F(t), bad certificate of F(t−1), and q_t. All R(t)-U edges vanish. The surviving possible P(t)-W edges go from a vertex strictly before the pivot to W; their anchors precede B=R(t−1), and C=W,D=U. Thus the certificate eliminates them.
* **Last block:** order W,...,U,Q. Use decreasing F(t)=E(U,R(t)). Good at zero is handled as above. At the first good t, fix the good cover of F(t), the bad certificate of F(t−1), and q_t. The U-R(t) edges vanish. Any remaining possible W-P(t) edge ends strictly before the pivot, so for this family A=W,B=U,C=P(t−1),D=R(t−1). The certificate kills all those edges. Strict block order is restored even in this boundary case.

Enumerate t, the appropriate good-cover family, pivot color and bad certificate family, or the extreme good-cover branch; merge guesses and reject inconsistent colors. There are O((n+1)^7) alternatives, with polynomial work per branch. No edge is deleted except by removing a fixed vertex. Soundness follows by extending a reduced solution by the fixed colors; completeness follows from the construction for f. The resulting chain contains two consecutive subblocks replacing Q; preserve empty blocks. The proof does not rotate the geometric representation.

## 4. Balanced recursion (credited A11)

Start with three consecutive near-equal blocks, give them distinct types. Refine a smallest block of any type still without an empty block, inheriting its type. In each branch the minimum block size of that type at least halves, and other minima never increase under propagation. Within at most 3(1+floor(log₂ n)) refinements all types have a gap. Three chosen gaps break the cyclic chain into three disjoint segments without cross edges. Each omits one of the original near-equal blocks; thus every subproblem has at most ceil(2n/3) of the vertices of this recursive call. Solve each induced instance recursively with its original anchor order, conjoin the three answers in a branch and disjoin across branches. Constant-size base cases are brute force. The representation is hereditary. Total work per call before recursive subproblems is n^(O(log(n+1))) poly(N), with three subcalls per branch. At depth O(log(n+1)), multiplication of the branch bounds gives n^(O(log²(n+1))) poly(N). Record guesses to recover a coloring as well as deciding existence. Only comparisons, adjacency tests and threshold-cell enumeration require representation data. For rational coordinates, sorting and choosing midpoints have polynomial bit cost.

## 5. Formal and diagnostic evidence; status

The geometric core is independently expressed in [StemPaletteAgent27.lean](../sims/StemPaletteAgent27.lean), exact blob bfaad83e255ad1bb98749fa00b198f20e122feb8, using natural-coordinate stems and arbitrary tooth predicates. It proves spanning-tooth contacts, right/left reach, the right triple and high/low pair witness universally, the two-forbidden-colors uniqueness in Fin 3, and threshold coverage. Lean 4.36.0-rc2 PASS; printed principal axiom sets are standard propext, Classical.choice, Quot.sound only. Finite coordinates can be order-compressed to integers; the real-coordinate argument above uses only order. The full algorithm, threshold extremum calculation and recurrence are analytic rather than kernel formalized.

The [reference diagnostic](../sims/stem_palette_agent27.py), exact blob 5d0f4c6b463a4883af5719b093481a45c523d254, uses only the Python standard library. Fixed-seed local replay PASS: 18,000 arbitrary-map crossing families (538 bad, 17,462 good), 18,000 subfamily-heredity checks, 222 crossing edges in bad cases, 1,917 true-coloring refinements, 2,663 second refinements, and 450 exhaustive branch-enumerator vs brute-force decisions. These finite checks are not proof premises.

This is an author-level partial theorem, not an accepted original solution. Independent mathematical review and scoped priority check requested. It does not settle §7(ii), nor alter the verified original count. Next goal: improve exponent for one-sided model or find polynomial-time/NP-hardness classification; investigate constant-branch palette decompositions rather than redo one-shot proof.
