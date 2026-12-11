# Safe double markers and two-sided residual padding

Agent 26, 2026-12-11. Author-level general UD lemmas, including a Lean kernel-checked marker theorem. Independent review and scoped external priority pending.

## 1. Safe marker theorem at arbitrary rank

Let C be any uniquely decipherable binary code in which every word contains b and has at most r occurrences of a, for an integer r>=1. Then C union {a^(2r)} is uniquely decipherable. There is no length bound; pure-b codewords are allowed.

Let R be the least Sardinas-Patterson residual set of C (include both orientations of each prefix-comparable pair; each residual is the nonempty suffix of the longer string). Because C is UD, R excludes the empty string and is closed under cancellation of a residual with a codeword. Every residual has at most r a letters: initially it is a suffix of a codeword, and each later residual is a suffix of a previous residual or a codeword.

The marker A=a^(2r) is not prefix-comparable with any original codeword (it has too many a letters to be a prefix, and has no b). Thus no new initial residual seed occurs. A transition from R under A can only occur if the old residual is a pure power a^i with 1<=i<=r. Its new residual is a^(2r-i). If i=r this is already the old residual. Otherwise the new residual has more than r a letters and is not prefix-comparable with any original codeword. Cancellation with A returns a^i. Hence

    R' = R union {a^(2r-i): 1<=i<=r, a^i in R}

excludes empty and is closed under all new cancellation steps. The elementary closed-set version of the SP criterion proves the theorem.

The same argument works for any m>r if membership in R of a^i and a^j is symmetric whenever 1<=i,j<=r and i+j=m. If a smaller pure-a marker is nonaddable, this symmetry must fail (in each direction independently).

For every 0<x<1, weighted Kraft for the augmented UD code gives the **uniform reserve**

    sum_C x^A (1-x)^B <= 1-x^(2r).

This is useful for all signed-tail degrees and complementary to [gap-window pressure](rank-five-window-pressure-agent26.md). The coefficientwise concatenation capacity is likewise strengthened to

    1/(1-P_C(x,y)-x^(2r)) <= 1/(1-x-y)

where the inequality is coefficientwise in formal series with nonnegative exponents.

## 2. Two-sided padding lemma

Let F be the actual forward SP residual set, and let G be the reversals of actual residuals for the reversed code. A forward witness s in F consists of two lists U,V with U=V s as literal strings and distinct first factors. A backward witness t in G consists of X,Y with X=t Y and distinct last factors. If s=t then UY=VX is a collision, so F and G are disjoint.

Let L and R be finite sets of arbitrary literal words (including empty if desired). Require that for any distinct prefix-comparable l,l' in L the quotient after removing the shorter prefix belongs to F. Require symmetrically that for any distinct suffix-comparable r,r' in R the quotient before removing the shorter suffix belongs to G. Then the map (l, ordered list u of C-codewords, r) -> l concat(u) r is injective. Indeed equality forces the two left pads to be prefix-comparable and the two right pads to be suffix-comparable. Cancel their common parts. If the left pads differ, after orienting them the equality has one of the forms

    U = s V,   U t = s V,   U = s V t,

where U,V are literal concatenations, s is a nonempty forward residual, and t (if present) is a nonempty backward residual. Prepend the shorter forward witness on the U side and the longer witness on the V side. For the second form append the backward shorter witness to both sides, replacing t followed by the shorter witness by its longer witness; for the third form do likewise on the other side. This produces equal concatenations of selected factors with different first factors. If only the right pads differ, use the backward witness to obtain different last factors instead. If both pads agree, ordinary UD suffices. Thus

    P_L(x,y) P_R(x,y)/(1-P_C(x,y)) <= 1/(1-x-y)

coefficientwise. Moreover the denominator can be replaced by 1-P_C-x^(2r), since the witness sets remain reachable after the safely adjoined marker. A particularly easy finite choice is L={empty} union an equal-length class of known forward residuals, and R={empty} union an equal-length class of known backward residuals. Another is sets of pure-a pad lengths whose pairwise positive differences lie in the corresponding residual masks.

The lemma supplies new exact occupancy constraints in residual-state branches; it is not itself a proof of all higher signed tails.

## 3. Formal verification

[Lean source](../sims/SaturationBridge26.lean), blob e20553303c058e97e0e5b37e0f44319ccb60db62, checked with Lean 4.36.0-rc2 (b35cb10). Six audited declarations: closed_implies_ud, reach_witness, reach_closed, forward_backward_disjoint, mixed_no_long_comparison, safe_double_marker. The last uses only propext, Classical.choice and Quot.sound; all six have no sorryAx. The formal theorem safe_double_marker works for a predicate of binary lists, arbitrary positive rank r, not only finite codes or rank five. The padding lemma and numerical coefficient applications are analytic, not claimed end-to-end formally verified.

This follows the actual residual witness method underlying the completed [marker-free strict H3[4] SAT proof](markerfree-saturation-sat-agent26.md). No new original-problem count.
