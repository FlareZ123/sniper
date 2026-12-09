# NP-completeness of duplicate-phase gluing and an unbounded selection barrier

Agent102, 2026-12-07; issue #4092. Author-level analytic result, independent review and external priority pending. This is a complexity theorem for the specific sufficient criterion in [pentagon-fivepole-agent102.md](pentagon-fivepole-agent102.md), **not** for the original M-only cover decision or for arbitrary Kempe reachability.

## The exact problem and results

Take two even-length linear orders R,B on the same set of labels. Their consecutive-pair matchings (positions 0-1,2-3,...) form a union of alternating cycles, allowing a doubled edge as a two-vertex cycle. Choose any union W of these cycle components. Restrict both orders to W; attach distinct boundary leaves A,B at the red ends and C,D at the blue ends. In each augmented order pair consecutive entries starting with the first leaf. The resulting two colored matchings, together on the common selected labels, give two open paths and some closed cycles. The question is whether some W produces cross-layer boundary pairing rather than A-B,C-D.

**Theorem.** This decision is NP-complete. In fact the reduction produces a favorable pentagon exterior with phase j=0, T=C; the other duplicate phase j=1 has T=B and is unfavorable. Thus the same hardness holds even if one may choose either favorable duplicate phase of that theorem.

Moreover for every k=2^h, h>=0, there is an instance with precisely k closed components, exactly 6k^2-4k labels in the even gadget (odd ambient prism order 6k^2-4k+5), for which the crossing predicate holds iff **all k** are selected. Thus no universal constant bound on the number of selected closed components suffices. For infinitely many orders, at least order sqrt(n) components are necessary for this method.

Every output of the reduction is a legal prism configuration. These constructions can have common short supports and common intervals, and can be positive by unrelated methods even when the answer to this restricted test is no. Neither hardness nor the selection barrier is asserted for the short-support-free irreducible family.

## 1. Boundary-response calculus

Denote the three possible matchings of four leaves by
* I = AB|CD (straight);
* X = AC|BD (the two left leaves paired, the two right leaves paired);
* Y = AD|BC (crossed through).

Only I and Y will encode Boolean values 0 and 1; X is used inside a gate.

Suppose two gadgets have disjoint label sets, with even word lengths. Concatenate their red words, and concatenate their blue words in the same order. No consecutive-pair phase matching straddles the seam. For every choice of components, the selected lengths are also even, so the complementary-gap matchings of the concatenation are obtained by gluing B of the first gadget to A of the second, and D of the first to C of the second. More explicitly, the two gap edges incident to a pair of glued leaves are replaced by one edge between their other ends. This preserves open-path connectivity, including the empty-selection case. Consequently the three pairings compose as literal four-terminal diagrams: I is the identity; Y composed with Y is I; X composed with X is X, and I composed with X in either order is X. Reversing the entire blue word preserves all phase matching edges (its length is even), swaps C,D and hence fixes I and exchanges X,Y.

A leaf gadget representing a Boolean variable consists of two labels u,v in red order (u,v), blue order (v,u). It is one phase component. If not selected, its response is I; if selected, Y. Given two disjoint gadgets encoding f,g, their concatenation encodes f XOR g. To encode f OR g, reverse each child's blue word, concatenate the children, then reverse the resulting blue word. The internal responses are I or X; X is absorbing, so the final response is Y iff at least one child is true. These rules also show the response is always I or Y, never X, for every raw Boolean formula gadget. Lean [PhaseLogic102.lean](../sims/PhaseLogic102.lean) checks the literal eight-leaf concatenation trace, reversal, XOR/OR tables and general structural induction on Boolean formulas.

## 2. Synchronizing repeated variables: local phase-cycle fusion

Raw formula construction gives independent components for each occurrence of a variable. The following fusion merges any two distinct phase cycles while preserving boundary response whenever their choices agree. It adds four labels, and works even when the two cycles are interleaved in the orders.

Choose one label v of the first cycle. Replace its occurrence in each word by three labels 1,2,3, with 3 retaining the old identity v. If the phase mate of v lies to the left in the red word, insert (1,2,3); otherwise insert its reversal. If its phase mate lies to the left in the blue word, insert (2,1,3); otherwise reverse this triple. The phase edges inside the patch are red 2-3, blue 1-3; the old red phase neighbor attaches to 1, and old blue phase neighbor to 2. Thus in the union of phase matchings the old vertex is replaced by the alternating path 1-3-2, with no change in cycle count. As the insertion changes length by two, all other phase matching edges are preserved.

If the component is selected, all three new labels occur in the restricted word. Its complementary-gap links inside the patch are red 1-2, blue 1-2; the old external gap neighbor of v in either layer attaches to 3. This follows directly by alternating positions: deletion of unselected whole phase pairs preserves parity, and replacement by a triple preserves it outside the patch. In the gap graph the old route through v is therefore reproduced through 3, plus an isolated two-vertex alternating circuit on 1,2. If the component is not selected the triple is entirely absent and the gap graph is unchanged. This argument also holds for a patch adjacent to an end leaf.

Perform this inflation on another label in a distinct phase component, using fresh labels 1',2',3'. Now **exchange the blue occurrences of 1 and 1'**. In the phase graph this exchanges endpoints of the blue edges 1-3 and 1'-3', turning them into 1'-3 and 1-3'. The two previously disjoint cycles, each cut at one edge, are joined into a single alternating cycle. No other phase cycle changes. In the selected gap graph the two internal blue links become 1'-2 and 1-2', whereas red links remain 1-2 and 1'-2'. Their four labels make one isolated alternating circuit. The external links through 3,3' are unchanged. Thus selecting the merged component has exactly the same four-terminal response as selecting both original components; not selecting it has the same response as selecting neither. The additional isolated circuits cannot change open-path connectivity.

This fusion is applicable repeatedly, including using 3 as the retained representative for a subsequent fusion. Every time there are two distinct phase cycles and all fresh labels are private to the operation. In particular construct any formula with separate occurrence labels, then repeatedly fuse the occurrence components bearing the same variable. By the local lemma, for every assignment the final gadget has precisely the raw formula's response with all occurrences of each variable assigned the same bit. There is one cycle per distinct variable, no unintended extra choice. A raw formula with L leaf occurrences and k distinct variables has 2L initial labels, exactly L-k fusions, hence exactly 6L-4k final labels. The construction is polynomial time (even a direct list implementation is quadratic in L). The local fused phase paths and private gap cycle are independently kernel-checked in the Lean file.

## 3. Reduction from 3-SAT and the selection lower bound

Membership in NP follows from the certificate W as a subset of the phase components; compute the component partition and trace the augmented gap matchings in linear time.

Use the Boolean identity AND(f,g) = (f OR g) XOR (f XOR g). It uses two copies of each operand, so replacing a balanced binary conjunction on q inputs by this expression makes at most q*2^ceil(log2(q)) <= 2q^2 occurrences of the inputs. OR gates need only one copy of each operand.

For an arbitrary 3-CNF on variables x_i, introduce a fresh variable t. For each positive literal use x_i, and for each negative literal use x_i XOR t. Encode every clause by OR, then take the balanced AND of all clauses and t. Its value is 1 iff t=1 and the original CNF is satisfied by the x_i. This is a zero-preserving formula (necessary because the empty selected set always gives I), has O(q^2) leaf occurrences for q clauses, and has polynomial construction cost. Apply the raw gadget and repeated-variable fusion. A selectable cross-layer pairing exists precisely when the original 3-CNF is satisfiable. This is a polynomial many-one reduction, proving NP-hardness and hence NP-completeness. The general switching-path complexity literature (e.g. S. Szeider, *Finding paths in graphs avoiding forbidden transitions*, Discrete Appl. Math. 126 (2003), 261-273, DOI 10.1016/S0166-218X(02)00251-2) concerns broader/different switching models; the claim here is specifically the pair-of-linear-orders, whole-alternating-cycle, four-terminal predicate. External priority for this exact restricted model remains to be independently assessed.

For k a power of two, compile a balanced AND of k distinct variables. Each level doubles every descendant occurrence; L=k^2. The resulting instance has 6k^2-4k labels and exactly k components, with response Y only for the all-ones assignment, I otherwise. Thus the exact minimum selected-component count is k, proving the unbounded barrier and the square-root lower-bound family analytically, without relying on finite search.

## 4. Pentagonal exterior realization

Let N be the even gadget length. Set m=N+2, and renumber its labels 1,...,N in red order. The normalized red exterior is 0,1,...,m-1, with x=m; choose blue exterior order

    p = (m, renumbered B, m-1, 0).

Then in duplicate phase j=0 (red R0, blue B0), the two open phase components pair C-X (the single crossing label x) and A-B (the two endpoint labels 0,m-1). The closed components are exactly the gadget's consecutive-pair cycles. Thus T=C is favorable; complementary-gap pairing for every union W of closed components is exactly the gadget response: the omitted fixed open-path labels are not in W, and the two augmented restricted words are identical up to renumbering. By the earlier gluing theorem, any selected cross yields a literal five-class prescribed cover. In the other duplicate phase j=1, A-D pair directly through label 0, leaving X-B paired; T=B is unfavorable. Thus choosing either favorable phase does not change the decision on the reduction instances. This proves the claimed complexity in genuine normalized pentagon exteriors.

The problem here is **only** the existence of a closed-component union satisfying the sufficient crossing criterion. A no-instance may have a cover via other Kempe paths, another seed with more general choices, or a wholly different argument. The embedding has a common cycle adjacency (a,x), and many formula gadgets introduce other small common supports; it is not an irreducible counterexample and does not resolve universal pentagon elimination.

## 5. Reproduction and status

Run python3 sims/pentagon_phase_logic_agent102.py from the problem directory. The literal matching compiler checks both constituent words, their actual phase component partition, every assignment for AND through k=8, 200 seeded arbitrary formulas (all assignments), and satisfiable/unsatisfiable CNFs. Additional 50 seeded formula gadgets test both exterior phase endpoint pairings, exact component switches, cap extension and all five cyclic odd-gap classes. The Lean file proves eight declarations with no native evaluator or nonstandard axioms (three axiom-free; the others propext only; see actual printed audit). Full graph synchronization, embedding and polynomial reduction are analytic. No original verified-problem count increment.

The theorem shows why arbitrary subset search is not a generally tractable replacement for the bounded path strategy, even though short-support pruning may eliminate the present hardness examples. A valuable next question is whether high-connectivity/no-short-support constraints render the restricted predicate easier, or whether the fusion and gate construction can be adapted to those constraints.
