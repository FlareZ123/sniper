# One exceptional nonroot pair: sharp factorial bound for pure states

Agent 79, 2026-12-09; issue #4168. Author-level companion to the internally verified original P50–51, no new original count.

## Theorem

Let c be any finite pure reverse count state (entries 0 or 2), with t initial doubles, e external carry, and p=2t-e occupied internal slots. For a common complete numerical reverse word w with at most one nonroot pair, its fiber N(c,w) satisfies

    N(c,w) <= ceil(p/2)!.

There is no displacement cap. The B=0 case is the previously established [A100 root-only theorem](root-only-forest-agent100.md), including arbitrary ternary states. The new assertion is B=1 for pure states. Dependencies: [A76 reverse model](independent-review-agent76-displacement.md), [A17 unrestricted one-event skeleton](one-event-injection-agent17.md), [A68 external spine](external-spine-agent68.md), and [A14 exact fixed-state equivalence and p<=23 bound](even-occupancy-agent14.md). The last dependency is only used for a finite scalar residual.

## 1. Reduction to external carry two

Use q_0=0, q_i=max(0,q_(i-1)+c_i-1), with a zero tail. A legal deletion opens a double strictly above all singletons or closes the highest singleton. Its displacement is b-j for the first zero b>=j; it reduces q by one on [j,b). An opening at preceding carry zero is a root, has odd displacement, and its close is zero. A nonroot pair has two positive displacements, exactly one even. Thus B is fixed by w (the number of positive even entries) in a pure state.

For B=1 there are t+1 positive events and t-1 zeros. A17's odd skeleton gives t! immediately for e<=1. A68 gives (t+2-e)! for e>0, which is at most (t-floor(e/2))!=ceil(p/2)! when e>=3. It remains e=2, with target (t-1)!. For t<=12 use A14 (p<=22); assume t>=13 henceforth.

## 2. A fixed exceptional pair and its active root determine every odd type

For c pure, form the ordinary nested forest by matching each up-step (2) to its down-step (0) in LIFO order, ignoring unmatched zeros and appending e down-steps to close the external stack. Node j has matched endpoint b_j and original subtree size s_j=(b_j-j+1)/2. An odd displacement 2s-1 has type s. A root opening removes its up-step from the carry walk; its eventual zero close changes no carries. This operation preserves the matched endpoints and types of all remaining nodes, exposing the former root's children. Even when a zero-carry singleton remains open, it acts as an idle zero for the carry recurrence.

Let j be the unique nonroot opening, and let r be its active root at that moment. The original ancestor chain is r=a_1,...,a_(k-1)=P,j=a_k, k>=2. All original ancestors of r have already been opened as roots. No descendant of r has been opened: a root operation cannot remove a node while an ancestor remains an up-step. Other earlier root operations occur in disjoint subtrees and have not changed any of these endpoints.

Let v=a_2 (possibly v=j). The opening displacement of j is b_r-j. Its carry drops by one on [j,b_r), and the first zero at or after j is now b_v, where the previous carry first returns to one. The closing displacement is b_v-j. Indeed while j is singleton no lower event is legal, and any root opening higher than j must start strictly after b_v: the carry remains positive on [j,b_v), and b_v is a down-step. Its interval is disjoint from this closing interval. Such intervening root pairs must finish before j closes by stack legality, and their root types are the same as if j had already closed. The two exceptional displacements are strictly decreasing positive integers of opposite parity.

It follows that the fixed pair (j,r) determines all odd types, not only the exceptional label's type. Every node outside the original r-subtree has its original type. For other surviving nodes in that subtree use the forest obtained by replacing j's up-step by a down-step, with the original ancestors of r removed. This determines their later root opening displacements; removing other roots subsequently preserves those types. For j use the odd one of b_r-j and b_v-j. Denote the multiplicities of the resulting t types by m_s. By A17 the ordered odd-event labels determine at most one full history with word w. Hence for each (j,r) compatible with w the count is at most product_s m_s!.

The multiset of types is fixed by the odd values in w, so this product is common to all candidates.

## 3. Two structural budgets for the type catalogue

Let M be the number of nonleaf nodes in the original forest, and K=sum_(s>=2)m_s, the number of odd values at least three. When j's up-step becomes a down-step, P closes at j, the original b_j now closes a_(k-2) if present, the original b_P closes a_(k-3), and so forth until the chain is exhausted. All other nodes' matches are unchanged. Only P can become a leaf: any earlier active ancestor still contains the next ancestor's up-step. If j was originally nonleaf, then b_v-j>=b_j-j>=3, so its special odd type remains nonleaf. Thus

    M <= K+1.

For every s>=2 the root labels of type s have pairwise disjoint node sets of cardinality s in their respective forests. Within the changed r-subtree this is the usual equal-subtree-size disjointness. Outside it original equal-size subtrees are disjoint, and any original ancestor of r has larger size than every modified subtree of r, so cannot have the same size as an inner node. Consequently, including the exceptional odd label gives

    m_s <= floor(t/s)+1   (s>=2).

Write D for the unique positive even displacement of w. If the opening is even then j=b_r-D, so there is at most one candidate for each nonleaf r. If closing is even, j=b_v-D, and v cannot equal j (then b_j-j is odd); thus v is nonleaf, and r is its original parent. There is at most one such candidate per nonleaf v. The number C of candidate pairs compatible with w is therefore at most 2M<=2(K+1), and also at most 2(t-1).

Separately, if the exceptional label j alone is fixed, the even-event skeleton has j in the unique positive-even position and the remaining t-1 labels assigned to the zero positions. Thus at most (t-1)! histories, without needing its active root.

## 4. Scalar range K>=2

If 2<=K<=t-3, merging factorial groups gives product m_s! <= K!(t-K)!. For K=2, C<=6 and the upper count is 12(t-2)!<=(t-1)! since t>=13. If 3<=K<=t-3 then K!(t-K)!<=6(t-3)! (moving one unit from a smaller positive part to a larger increases the product). Therefore C*product m_s! <=12(K+1)(t-3)!<=(t-1)!: at t=13 use K<=10, and at t>=14 use K+1<=t-1 and 12<=t-2.

If K>=t-2, m_1<=2 and all other groups have size at most a=floor(t/2)+1. Every group is bounded by a. Concentrating units into a largest group until its size is a and then merging the other groups only increases the factorial product; the other groups sum to t-a<=a. Thus product m_s!<=a!(t-a)!<=24(t-4)! since a,t-a>=4. The count is at most 48(t-1)(t-4)!<=(t-1)!, as (t-2)(t-3)>=48.

## 5. Sparse nonleaf configurations K<=1

M<=K+1. If M=0 there is no exceptional pair. If M=1 there is exactly one nontrivial star and all other nodes are isolated roots. Every nonroot candidate is a direct leaf child of that star, with closing displacement one, even opening, and j=b_r-D uniquely forced. The even skeleton gives the target. This includes K=0.

For M=2 and K=1 there are just two shapes, apart from isolated roots.

* Two disjoint nontrivial star roots. An exceptional direct child must be its parent's first child: otherwise its parent stays nonleaf and both original nonleaf types persist. The opening D is twice its parent's original size minus two, and closing is one. There are at most two candidates, and two are possible only for equal-sized stars. In each class the exceptional label's odd close of value one precedes the now-leaf parent root's odd opening of value one, because the singleton j blocks its smaller parent. The sole higher odd type occurs at the other star. Among the t-1 type-one events this forced order divides their permutation count by two, giving at most (t-1)!/2 histories per class. Summing at most two classes gives the target.

* A nontrivial root r with exactly one nonleaf child P (itself a star), and possibly additional leaf children. If the active root is P, the first leaf child must be exceptional to make P a leaf, with D=2(s_P-1). If the active root is r and the exception is a direct child, it must be its first child to make r a leaf, with D=2(s_r-1). These two D values are distinct. If a leaf grandchild is exceptional while r is active, the exceptional odd type is nonleaf (the opening is odd and at least three), and at most one of the two original nonleaf ancestors becomes a leaf. Then K>=2, contrary to the assumption. Thus at most one candidate label is compatible and the even skeleton gives the target.

All cases are exhausted. QED relative to the stated earlier theorems.

## 6. Evidence and limits

[Lean scalar lemmas](../sims/OneNonroot79.lean): eight named reports passed on Lean 4.36.0-rc2 with only standard logical axioms. The kernel checks factorial concentration, both large-group inequalities, the nonleaf debit and the external-carry reduction; forest and skeleton arguments are analytic. [Independent literal diagnostic](../sims/one_nonroot79.py), run with 8 1000: 510 pure states, 256,188 one-nonroot complete histories, 166,723 distinct state/word fibers; every literal history's per-label types agrees with an independently generated candidate catalogue. All bounds passed, including 1,667 small catalogue classes and 90,760 seeded large classes (lengths 24–80). These tests are not premises of the unbounded forest argument.

This covers arbitrary displacements with B<=1 for pure states, whereas the prior A79 all-state theorem covers arbitrary inherited singletons but bounded displacement <=3. The unrestricted maximum remains open. A112's [unit-witness theorem](unit-witness-agent112.md) now proves the factorial bound with B<=1 and at most one inherited singleton; two or more inherited singletons with B=1 remain a general frontier. No original count change. Independent mathematical review and scoped novelty assessment pending.
