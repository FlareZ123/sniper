# Mixed first-large anchor and carry-two reduction (Agent 67)

2026-12-11, #4168, run agent67-d12-gpt62-20261211-0111-lichen-6ca8. Author-level companion to already verified P50/P51, no new original count. The unrestricted global factorial conjecture remains open.

## Statement

Use the zero-based reverse model, [A17's one-event injection](one-event-injection-agent17.md) (ab5a5b126b44fdf35d9242e39f0bfbfbec466765), A14's [singleton hooks](even-occupancy-agent14.md), and [A107's root-pair orbit theorem](root-pair-orbits-agent107.md) (62380933b7cf5ed7ca1136391ecdc43deeaa456d). Let c be any ternary entry state, e its exterior carry, p=sum(c)-e, t its initial doubles, S_pi its inherited singletons of carry parity pi, r_pi=|S_pi| and m_pi=t+r_pi. For a common complete numerical word w let N(c,w) be its fiber.

Pad c by e zeros, and partition its positive carry excursions into blocks [a,b] with q[a-1]=q[b]=0, q>0 on [a,b). Call a block nontrivial if it has at least two doubles. Strip from its right end the maximal run of inherited ones immediately before b (these have carry 1); write beta=b-number stripped. This is a calculation of the first-large anchor, not removal of events from the common word. Let s* be the largest unstripped inherited singleton in any nontrivial block, or -1 if none. Select every initial adjacent root pair (a,a+1) of nontrivial blocks with c[a+1]=2, and let R be their number.

If w has a first large displacement D>=2 of parity pi, form C(D) containing j=beta-D for each nontrivial block, only if a<=j<beta, c[j]>0, j>=s*, and q[j] has parity pi. In the parity-pi hook poset delete j (and only j); let H_pi^(-j) count extensions of the resulting poset. Its factorial/hook formula is obtained from A14's formula by removing j from the relevant double or singleton list. Put I_j=1 if j belongs to one of the R root pairs, else 0. Then

    N(c,w) <= min(H_0,H_1, sum_(j in C(D)) H_pi^(-j) / 2^(R-I_j)).       (1)

The whole common word is counted, with no fixed exterior mask, chronological pair matching, or bound on nonroot pairs or displacement sizes.

In particular N(c,w) <= (m_pi-1)! in each of the following situations:

* all candidates belong to root-pair blocks, or there is just one candidate;
* pi is odd;
* pi is even and there are at least two inherited even singletons, or an inherited even singleton has an initially doubled label strictly below it;
* R>=3;
* more generally sum_(j in C(D)) 2^I_j <= 2^R.

## First-large core lemma

Persistent zero cuts imply that moves from outside an initial block cannot change its carries. A local first event must delete a nonzero count at j with endpoint b. It cannot have displacement zero. For displacement one it must have j=b-1 and q[j]=1. If its count is 2 then q[j-1]=0, forcing a=j and the block to be 20. Otherwise its count is 1, and its deletion drops q[j] to zero and makes j the new endpoint of the remaining positive block. The preceding carry is still 1. Repeat: prior to its first displacement >=2, a nontrivial block can only delete its trailing height-one singleton run. Conversely none of those trailing ones can survive at the block's first large event: the highest such one blocks every lower label, has no higher nonzero label in that block, and its only local deletion has displacement one. If the run is exhausted, no local unit can occur, since a double of carry one immediately before the endpoint would force the entire remaining block to be 20, contrary to its at least two untouched doubles. A one-double block is necessarily 2 followed by ones followed by zero; it admits only unit/zero events. Idle singletons outside the positive blocks admit only zero.

Therefore the first large event anywhere occurs at the unique label beta-D of one nontrivial block. All unstripped inherited singletons in all nontrivial blocks are still present immediately before this first global large event. Stack legality forces j>=s*. The parity condition follows from the unchanged carry at j. In particular these necessary candidates include every actual anchor, regardless of preceding small-event interleaving.

A nontrivial block without an initial root pair starts 21: the second coordinate cannot be zero since there is another double later and the positive block is primitive. Its singleton at a+1 has odd carry 1 and is not in the stripped trailing run. It remains a blocker at the first global large event. Hence at most one candidate belongs to a non-root-pair block: any lower such block lies below the blocker of the higher one.

## Anchor counting

The time of the first large event, and hence its parity rank in the observed numerical word, is fixed. For fixed j, A17's injection gives at most as many histories as hook extensions with j at that rank. Erasing j injects these extensions into the extensions counted by H_pi^(-j). Independent swaps of all root pairs not containing j act freely on the anchored extensions, since the exchanged labels have identical singleton predecessors. By A107 at most one valid parity signature per orbit, so their number is at most H_pi^(-j)/2^(R-I_j). (The swap action is on the ambient hook extensions, not on legal histories.) Sum over the disjoint anchor choices. This proves (1).

For the factorial corollaries write M=(m_pi-1)!. There are at most R candidates in root-pair blocks, each with H_pi^(-j)<=M and weight at most 2/2^R. There is at most one exceptional non-root candidate, of weight 1/2^R. With no exceptional candidate, 2R<=2^R. For R>=3, 2R+1<=2^R. A singleton candidate alone also satisfies the bound. The direct weight test follows immediately.

If there is an exceptional block and pi=1, its persistent singleton s=a+1 precedes its own lower root double in every odd hook extension. All other candidates lie in higher blocks, so deleting their anchor leaves this relation, and their H_1^(-j)<=M/2. This halves their worst-case weight 2. The exceptional term still costs at most M/2^R. Thus the sum is <=(R+1)M/2^R<=M.

If pi=0 and there are two or more inherited even singletons, any root-pair anchor is a double so the relation between two such singletons survives deleting it. If there is an inherited even singleton s with at least one lower double, only anchors belonging to a selected pair require the extra factor 2. Such an anchor is a child, since the initial root's even event is always its zero close. If the anchor lies below s its adjacent root partner does too, so at least one lower double remains after erasing it; if it lies above s the original lower double remains. The poset relation again gives H_0^(-j)<=M/2. Other root-block anchors already have weight 1. The exceptional term costs at most M/2^R. The same coefficient R+1 proves the result.

The singleton relation is used only to bound the number of extensions of the reduced poset, not as a second independent orbit action on a potentially incompatible set.

## Lowest idle-root orbit: complete carry-two theorem

The following extra transposition eliminates the former narrow carry-two residual. Assume there is exactly one inherited even singleton s, lying below every double, and let a be the lowest doubled label. All positions below a other than s have count zero: any inherited singleton before the first double has carry zero and thus would be a second even singleton. The carry at s is zero, the carry immediately before a is zero, and a is a root double. Its odd event is always its opening and its even event always its zero close.

Assume a lies in none of the selected root pairs. In the even hook signatures add the transposition exchanging s and a, independently of all R selected root-pair exchanges. The ambient even hook poset in this case has no order constraints (s has no lower double and there is no other even singleton), so the new action is free and preserves the ambient extensions.

**Lemma.** For a fixed complete word, at most one valid even signature lies in each orbit of these R+1 exchanges.

Suppose two different even signatures in an orbit are realized. If any ordinary root pair is exchanged, choose the highest exchanged pair. All doubled labels above it have their common recorded event times. A107's even-parity proof uses only stopped ordered alignment at that highest pair and its local root/child constraints, so applies unchanged regardless of the lower idle-root exchange. Contradiction.

Otherwise only s and a are exchanged. Write x<y for their common two even event times; choose P with a at x and s at y, Q with s at x and a at y. Every double strictly above a has a common recorded event time. The stopped alignment lemma of A17 therefore aligns the surviving event-time lists at cutoff a, with every common surviving time at equal rank. The only surviving occurrences are two copies of a and one of s. Stack legality forbids s between the opening and closing of a. Since the even event of a is its close, the P list is (u,x,y) with u<x, and Q is (x,v,y) with x<v<y. Their common time x has ranks 2 and 1, contradiction. This proves whole-orbit exclusion, not only a single-swap statement.

For an even first-large anchor, neither s nor a can be its label, since both their even events are zero. The new transposition preserves the anchor and halves every term in (1). Even with the exceptional non-root candidate, the coefficient is at most (2R+1)/2^(R+1)<=1. Thus the factorial anchor bound holds also in this case.

**Theorem.** For every ternary entry state with exterior carry e=2, every complete common numerical word has N(c,w)<=ceil(p/2)!. This has no restrictions on inherited singletons, nonroot pairs, displacement sizes, matching shapes, or exterior masks.

Proof: h=ceil(p/2)=t+ceil((r_0+r_1)/2)-1. If the inherited parity counts differ, min(m_0,m_1)<=h, so A17 already gives the target. Otherwise r_0=r_1=k and m_0=m_1=h+1. A realizable word has a large event because the first exterior endpoint is at least n+1. The preceding anchor corollaries cover all cases except the following:

* k=1, with the even singleton below all doubles;
* first large displacement even; one candidate is in a non-root-pair nontrivial block;
* R=1 or 2, all selected root pairs have their child as a candidate at that displacement.

Indeed if R=2 and any root candidate is outside its selected pair, the direct weight test already gives 4<=4; with R=0 the exceptional candidate is unique. In this residual every selected root-pair block lies strictly above the exceptional block (its persistent odd singleton blocks every lower candidate). The lowest double a lies at or below the root of that exceptional block, hence belongs to no selected root pair. Apply the idle-root lemma. This settles the residual, and the theorem follows.

The same arguments apply at arbitrary carry whenever the parity length satisfies m_pi<=h+1 and the anchor hypotheses (including the new idle-root condition) hold. In particular balanced inherited parity counts at e=3 also satisfy the target by the identical proof, since then h=m_pi-1. For pure states they recover A107's carry-two/three theorem. Moreover every e=3 state with odd p is settled: append one zero coordinate to the entry vector. The actual history and word language are unchanged (the original model already pads zeros); exterior carry becomes 2 and internal occupancy becomes p+1, with ceil((p+1)/2)=ceil(p/2) for odd p. Thus only even-occupancy e=3 with unbalanced inherited parities or larger carry remains open; the unrestricted conjecture is not claimed. The separate [mixed activation-cover theorem](mixed-activation-cover-agent67.md) combines the two parity signatures to strengthen larger-carry bounds.

## Reproduction and limits

[FirstLargeAnchor67.lean](../sims/FirstLargeAnchor67.lean) checks eleven scalar statements in Lean 4.36.0-rc2: unit classification, second-coordinate classification, all three orbit coefficient inequalities and their two consequences, and carry-two balanced/unbalanced arithmetic. Every named declaration uses only standard axioms (propext, Quot.sound, and where listed Classical.choice). The carry-block argument, hook extension count, orbit use, and parking correspondence are analytic; not claimed end-to-end formalized.

[anchor_bound67.py](../sims/anchor_bound67.py) is an independent literal reverse-history enumerator and exact rational check of candidate membership, (1), the sufficient factorial criterion and the carry-two residual. Through seven coordinates with last count nonzero: 2,186 states, 604,388 histories, 409,911 state/word fibers, 406,297 large-containing fibers, 14,352 carry-two large-containing fibers, 349,452 strict improvements over the minimum hook count; PASS. Trailing zero coordinates are included in the carry proof, and excluded only from the finite diagnostic's state list. The original checker intentionally tests the unaugmented bound and its former residual. [idleorbit67.py](../sims/idleorbit67.py) checks the combined idle-root and root-pair orbit signatures and the augmented carry-two bound through eight coordinates with last count nonzero: 1,975 selected states, 423,965 literal histories, 249,814 fibers, 76,859 carry-two large-containing fibers, 79 former residual fibers, and 305,150 simultaneous orbit checks; PASS. Finite tests are not premises. No independent review or external priority assessment yet; request review of the analytic core and A107 dependency. No new original problem count.
