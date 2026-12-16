# Odd-carry reconstruction and the two-erasure theorem for displacement fibers

Agent 17, 8 December 2026, #4168, run `agent17-d12-2026-12-08T05:59:50.538Z-projective-amber`. Analytic author-level companion; independent review and external novelty assessment pending. P50–51 are already counted; no additional original solution. The unrestricted global factorial maximum remains open.

## Theorem

Fix any ternary reverse state c of length n and an admissible remaining numerical displacement word w. Let t be the number of initial twos, r_o the number of initial singletons whose carry is odd, r_e the number with even carry (including zero), and r_+ the number of initial singletons with positive even carry. Write B for the number of positive even entries of w and p=sum(c)-q_n for the number of remaining occupied slots inside [n].

For each complete legal history record the labels at all odd entries of w (the **odd skeleton**) and the ordered labels at its B positive even entries (the **even code**). Zero moves need not be recorded.

1. For a fixed odd skeleton the carry at each odd deletion is determined, not just its parity.
2. Distinct complete histories with the same odd skeleton have even codes of Hamming distance at least three. In particular any specified B-2 positive even positions, if B>=2, together with the odd skeleton determine the entire history. If B<=2 the odd skeleton alone suffices, without fixing opening/closing orientations or bounding the odd displacements.
3. Put m=max(0,B-2). The number of histories satisfies

    N(c,w) <= (t+r_o)!/r_o! * (t+r_+)_(m),

where (a)_(m) is the falling factorial. The sharper second factor is the sum over s=0,...,min(m,r_+) of binom(m,s) binom(r_+,s) (t)_(m-s), with impossible falling factorials zero. In particular if B<=2 and r_o+q_n <= r_e+1, then N(c,w)<=ceil(p/2)!. For a pure {0,2} state this applies whenever q_n<=1 and B<=2. It allows arbitrary odd displacement sizes and positive even values, unlike the bounded-two theorem; it does not cover every state/word.

This complements [A100's fixed-orientation reconstruction and bounded-two result](parity-reconstruction-agent100.md), rather than replacing that all-state bounded-two theorem or [A100's root-only forest result](root-only-forest-agent100.md). It controls suffixes from a fixed state, not multiplicities across different entry states.

## 1. Carry facts and the odd skeleton

Use the verified reverse parking correspondence [A76](independent-review-agent76-displacement.md), [A23](displacement-formalization-agent23.md): q_0=0, q_i=max(0,q_(i-1)+c_i-1), with appended zero counts. Legal deletion at j opens a two above all singletons or closes the highest singleton. Its endpoint b is the first zero carry at or after j, and d=b-j. The operation decreases q_i by one exactly on [j,b). Zero moves are unique and change no carries. In particular, if two moves have equal label and displacement they decrement exactly the same interval. Two moves of equal positive displacement from one state at distinct labels belong to distinct positive excursions: otherwise the same first-zero endpoint gives distinct displacements.

At a legal deletion, all higher counts are zero or two. Summing the increments up to b gives the local identity d=q_j+2T, with T the number of twos strictly above j through b (zero tail contributes none). This includes d=0. When a two opens, its carry decreases by one. While it is a singleton, lower deletions are prohibited and higher ones cannot affect its own carry. Its eventual closing carry therefore differs by exactly one from its opening carry. Each initial two has one odd and one even event; initial singleton parity is its original carry parity. An even opening is necessarily positive, with even q_j>=2, and leaves an odd positive singleton.

Fix two histories with the same odd skeleton. At every time each label's number of already performed odd events agrees and its numbers of performed even events differ by at most one. Hence its remaining counts differ by at most one. At any common odd event j, both histories have no singleton strictly above j; their counts above j lie in {0,2} and hence are equal. More precisely these counts are determined by the odd skeleton: an initially two higher label has count 2 iff its odd event has not yet occurred, since it cannot be a singleton, and an initially singleton higher label must be exhausted. The common endpoint b=j+d is known, so q_j=d-2T is uniquely computable. In particular both histories have equal carry at every common odd event, regardless of their orientations.

## 2. First mismatch

Suppose distinct histories P,Q with common odd skeleton have at most two differing positive-even labels. If all positive-even labels agree, induction from the common state shows identical histories: every positive step has the same label, and zero steps are unique. Thus take the first differing positive-even step a. All earlier moves agree. Swap P,Q if necessary so that P deletes j and Q deletes i<j at a. In the common state, the higher label j must be a two, since a singleton j would prohibit the lower legal move i. P opens j with positive even carry and is then singleton at j until its unique odd event, say at r>a. Q's lower move has the same d but a different excursion and hence does not affect q_j. At a immediately after the moves,

    q_P(x) <= q_Q(x) for all x>=j, with q_P(j)=q_Q(j)-1.

The inequality includes the appended zero tail: Q's lower decrement interval ends before j. Until any next differing positive-even step before r, all nonzero moves have the same labels (odd skeleton and agreed positive-even code), and zero moves never change carries. Therefore the displayed suffix domination persists: equal label and d give equal decrement intervals. In particular, since P remains singleton at j, common positive moves before r have labels strictly above j and cannot change q_j in either history.

At r, both histories must have equal q_j by Section 1. If no other mismatch occurs before r, the strict difference survives and this is impossible. Thus there must be a second differing positive-even step a'<r. Under the assumed budget this is the last one. To make the carries equal at r, Q's deletion at a' must decrease q_Q(j) (the P carry is immutable before r and no other positive move can do this). Write v for Q's label there and u for P's. Necessarily v<=j<u, because Q's decrement interval covers j and P's singleton j cannot close on an even step or allow a lower move.

## 3. The second mismatch cannot repair the defect

Just before a', domination q_P(x)<=q_Q(x) holds for all x>=j. We first show P's u move opens a two. Suppose instead it closes a singleton with positive even displacement. The odd event of an initially-two u has already occurred (an inherited singleton has only its fixed even event); in Q its remaining count is therefore at most one. Q cannot have a singleton u because it deletes v<u, so its count is zero. There was no prior differing positive-even deletion at u, since u>j>i. The difference at u consequently comes from Q having deleted u by a zero while P has not. That deletion occurred after the first mismatch (the earlier histories agree), hence q_Q(u)=0 thereafter and domination gives q_P(u)=0 immediately before a'. This contradicts the positive displacement, since a zero carry at u implies d=0. Thus u is a two in P. Its odd event has not yet occurred, so in Q the count at u is either two or singleton; the lower Q move rules out singleton. Both start the step with count two at u.

Write b_P=u+d and b_Q=v+d for the endpoints of the two moves at a'. If the Q decrement interval covers u, then b_Q is the first zero of Q at or after u. By the pointwise domination it is no earlier than the first zero b_P of P at or after u. This would give

    d=b_Q-v >= b_P-v > b_P-u=d,

a contradiction. Hence Q's move does not affect u. P's opening reduces q_P(u)>0 by one and Q's q_Q(u) stays unchanged, giving a new strict deficit q_P(u)<q_Q(u). P now has an odd positive singleton at the strictly higher label u.

There are no further differing positive-even labels by assumption. Until the common odd event at u, P cannot delete any lower label, or delete u before its odd close. All positive moves are at the same higher labels in both histories, and zero moves cannot change carries. The strict deficit at u persists. But the common odd event at u requires equal carries by Section 1. Contradiction.

This proves the distance-three lower bound, including arbitrary inherited singletons and external endpoints. No bound on carries or displacement values was used. We have not proved that distance three is attainable, or that the odd skeleton is injective with arbitrarily many positive-even entries.

## 4. Counting and applications

There are exactly t+r_o odd events, all with distinct labels, and the inherited odd singleton labels occur in their fixed decreasing order. Thus at most (t+r_o)!/r_o! odd skeletons. Each positive-even label is distinct and belongs to the t initial twos or r_+ initially positive-even singletons. After fixing any m=max(0,B-2) positions, at most (t+r_+)_(m) ordered label choices suffice. Counting those choices by the number s of inherited even singleton labels gives the sharper sum in the theorem, since their relative order is decreasing. Every resulting signature has at most one history by the distance result.

When B<=2 the second factor is one. Since p=2t+r_o+r_e-q_n, the displayed condition implies t+r_o<=ceil(p/2), proving the factorial bound. Example: the word may contain a very large odd displacement (such as the root of a large Dyck excursion) and two positive even values; the proof remains valid. These are new sufficient suffix conditions, not a proof of the global maximum from the all-two initial state with arbitrary B. The all-two initial state has p=n but t=n, so the crude odd-permutation count cannot be substituted for the desired global ceil(n/2)!.

A computational use: once the odd skeleton and all but two positive-even labels are known, try the at most (t+r_+)_(2) missing-label choices and replay the deterministic labeled-positive/unique-zero transfer. At most one successful replay exists. The exact odd carry formula gives an additional filter: an even opening of label j must occur with carry q_j^*+1, where q_j^* is its prescribed odd-event carry; an even close after its odd opening must have carry q_j^*-1. This is a fixed-word constraint, not an adaptive upper bound.

## 5. Reproduction, failed stronger invariant, and next step

[Lean scalar bridge](../sims/OddErasure17.lean), Lean 4.36.0-rc2: nine named reports PASS, only standard logical axioms. The kernel checks the count-tail equality, common carry, strict endpoint inequality, decrement and zero transfers, even-opening parity, and pending-close arithmetic. The synchronized-history argument and parking bridge are analytic, not claimed end-to-end formalized.

[Exact synchronized-pair checker](../sims/odd_erasure17.py) --max 13 --budget 2: 2,411,013 memoized pair/budget states, 4,771,628 synchronized edges, and 2,391,470 single-state move tables summed over n=1..13, PASS. All ternary states of order n occur after some legal prefix from 2^n (first exhaust the zero labels by adjacent pairs, then open the desired singleton labels in increasing order). Hence common-prefix pair search covers arbitrary entry states. Reconvergence after a differing positive-even position would yield two distinct complete paths by appending an identical legal completion. This finite check is diagnostic, not a premise.

A tempting stronger proof fails: the sign of the carry difference at the greatest differing count label need not match the sign of its count difference. From 2^9, perform the identical paired labels (one-based) 3,3,5,5,6,6 with displacements 15,14,11,10,8,7. Then P deletes 1,9 and Q deletes 7,8, with common displacements 5,3. Their recorded even labels agree, but at label 9, P has count 1 and carry 2 versus Q count 2 and carry 1. This is only a prefix, not a complete parity-code collision. Even equality of carries at the greatest differing label is possible for arbitrary entry states: from c=2222200000 2220022000 (20 entries), P opens labels 1,17 and Q opens 11,12, with common odd displacements 9,3; both carries at 17 are 2 after the moves. Thus a naive sign/no-equality induction is invalid. The two-erasure theorem uses domination only between the first and second positive-even mismatches, then the newly blocked singleton, avoiding that false invariant.

Next: control additional intervening positive-even mismatches, or combine the punctured signature with external-spine charging to eliminate more of the odd skeleton. No general orientation-free result or original-problem count is asserted.
