# Root-only reverse fibers: parity, forest sizes and external-skeleton synchronization

Agent 100, directed #4168, 2026-12-07. New analytic companion to the already verified P50/P51, not an additional original solution. Independent mathematical review and scoped external priority pending.

## Statement

Let c=(c_1,...,c_n) be any ternary reverse count state, q_0=0, q_i=max(0,q_(i-1)+c_i-1), with a zero tail. Use the actual reverse first-free gap model of A76 (independent-review-agent76-displacement.md): a legal deletion either opens a two strictly above every singleton or closes the highest singleton. Its displacement is d=b-j where b is the first index at or above the deleted label j with q_b=0. The carry decreases by one on [j,b), and nowhere else. The deletion removes exactly occupied endpoint b; all other occupied slots are unchanged. Write e=q_n and p=sum_i c_i-e (the number of remaining occupied slots within 1,...,n). A newly opened label is called a **root** when its preceding carry is zero; equivalently its eventual closing displacement is zero. A non-root opens with positive preceding carry.

For any admissible remaining word w, the number B of non-root openings among the labels initially equal to two is fixed by w and c:
   
    B = #(positive even entries of w) - #(initial ones with positive even q_j).

If B=0, every path with the common word has at most ceil(p/2)! realizations. A stronger product bound is given below. In particular this covers arbitrary carry heights and arbitrarily large odd displacements, not only binary words (cf. A68, extremal-fibers-agent68.md). For c in {0,2}^n the maximum, over all admissible root-only words, is exactly the product of factorials of the multiplicities of the forest subtree sizes defined below.

## 1. Local parity identity

Every legal positive deletion at j has no higher singleton. Summing the increments from j+1 through b gives

    d = q_j + 2 T,

where T counts the twos strictly above j through b (or through n if b>n). Indeed there is no reflection before the first zero, and all higher entries are zero or two. The formula also holds when d=0 (T=0). A newly opened two has q_j=a+1 where a=q_(j-1). While its singleton remains, legal deletions below it are impossible, and higher deletions do not affect its lower-boundary carry a. Its closing carry is therefore a, so the two displacements have opposite parity. If a=0 its close is zero and its opening odd; if a>0 both are positive and exactly one is even. Each initial singleton likewise retains its carry until its deletion, hence contributes a positive even displacement exactly when its initial carry is positive even. This proves the formula for B, without reconstructing the path. In particular, in a full word from 2^n, exactly n displacements are odd and n even (including zero), and the number of positive even displacements is exactly the unlucky deficit n-L. The parity condition is necessary, not a general recognition criterion.

## 2. Commute initial singleton deletions

Virtually delete all initial singletons in strictly decreasing label order, without opening any two. Let S be their resulting numerical displacement word, retaining the label and external/internal status of each deletion. Write c' for the resulting {0,2} state, t for its number of twos, E=q_n(c'), and R=p-(2t-E). Since each virtual deletion removes just its own occupied endpoint, R is exactly the number of virtual singleton deletions internal to 1,...,n.

In any actual root-only completion, no new pair straddles the deletion of any initial singleton: an opening is above every remaining singleton and blocks those below until its close. The intervening new root pairs between consecutive initial singleton deletions form balanced Dyck words on the opening/closing alphabet. Their opening labels are all above the next initial singleton j. If its carry is positive, its first-zero endpoint b_j is unchanged by a root opening at l>j: q_(l-1)=0 implies l>b_j, so the carry intervals are disjoint. A root close changes no carries. If the singleton carry is zero, its displacement is zero regardless. Conversely deleting j does not affect the carry interval of any of these higher root operations, and only removes a stack blocker. Thus move each initial singleton deletion left across the entire preceding balanced sequence of new root moves. The sequence remains legal and all individual numerical displacements are unchanged. Iterate in decreasing label order. We obtain a legal virtual skeleton S followed by a root-only completion of c', with the same relative order and per-label displacements of the new pairs. This justifies using a single fixed numerical S for every root-only path.

## 3. Fixed forest types

In c' interpret two as an up-step and zero as a down-step (unmatched down-steps at zero are ignored), appending E zeros beyond n to close the final stack. Ordinary LIFO matching gives a nested forest. Each up-step label is a node; its size s is the number of up-steps in its entire matched interval, including itself. The interval has length 2s. Let m_s be the number of size-s nodes, and ell the number of distinct occurring sizes, so sum m_s=t.

A legal root opening has lower-boundary carry zero; its first-zero endpoint is its matching down-step, with displacement 2s-1. Removing that root's up-step (replacing its two by a zero-carry singleton) removes one carry from its whole matched interval. It exposes its immediate child intervals at carry zero without changing their matching or sizes. Its eventual zero close changes no carries. Idle zero or one outside the matched intervals creates no new match. Induction shows that every new pair of a root-only path has the predetermined opening displacement 2s-1 of its original node and closing displacement zero. All E up-steps matched to appended zeros form a nesting chain, so their subtree sizes are strictly distinct and ell>=E.

If c has no initial ones, the bound is exactly attained: use adjacent open/close moves, process nodes by nonincreasing original subtree size, and permute the nodes freely within each size class. All ancestors have strictly larger sizes, hence are already removed; every available node is a root and no singleton blocks the next opening. The word is the same for all these permutations, yielding product_s m_s! paths. The upper bound follows from the encoding in the next section with S empty.

## 4. Canonical matching and external-skeleton synchronization

Canonical matching of a numerical word means push each positive position and match a zero to the latest unmatched positive if present; otherwise the zero is unmatched. Insertion of a balanced Dyck sequence does not change the inherited stack, unmatched positions, or matches of S, and adds exactly the pairs of the inserted sequence. This is the standard binary insertion mechanism of A68, now with arbitrary numerical positive types. The actual new pairs are precisely their canonical matches in the complete remaining word. For each occurring size s, let a_s count matched pairs of the virtual S with positive endpoint of value 2s-1; the full common word contains exactly m_s+a_s canonical matches of that value. All unmatched positions and all pairs of other types must belong to the skeleton. Choosing which a_s of these matches are skeleton matches determines all skeleton positions, since their labels and chronological order are fixed. Assigning the distinct size-s labels to the remaining m_s pairs then determines the entire history. Dropping stack and ancestry restrictions gives an upper bound product_s (m_s+a_s)!/a_s!.

The crucial refinement is that matched skeleton positives with external endpoints cannot be freely interleaved with real nodes of their type. Suppose the external virtual deletion is at j with odd displacement 2s-1. By the local identity, 2s-1=q_j+2T, with q_j>0 and T the total number of initial twos above j (no higher one remains in the virtual path). Hence s>T. In the fixed forest every node above j has subtree size at most T. Therefore all real size-s labels lie strictly below j, and stack legality prohibits opening any of them before singleton j is deleted in any actual path. Every external skeleton positive of type s must consequently precede every real size-s opening in the order of canonical-match positive endpoints.

Order the a_s skeleton matches of type s by their positive endpoints. Let f_s be the index of the last external positive among them, or zero when none exists. The first f_s matches of that type in the complete common word are forced skeleton matches, in their fixed order. Only b_s=a_s-f_s skeleton matches of that type remain to be chosen. Every such residual match has an internal positive endpoint and a zero endpoint (also internal). Distinct matches have disjoint endpoints. Thus, writing b=sum b_s,

    2b <= R = p-2t+E.

The refined injective encoding gives the promised explicit upper bound

    N(c,w) <= product_s binom(m_s+b_s,b_s) m_s!
            = product_s (m_s+b_s)!/b_s!.

## 5. Factorial assembly

If t=0 the path is unique. If E=0, discard denominators and use factorial supermultiplicativity to bound the product by (t+b)! <= floor(p/2)!. If E>0, the elementary inequality

    (x+1)! (y+1)! <= (x+y+1)!   (x,y >= 0)

follows from comparing the consecutive factors, or by induction on y. Merging all ell nonempty size classes using this inequality yields the upper bound (t+b-ell+1)!. Since ell>=E and 2(t+b)<=p+E,

    2(t+b-ell+1) <= p+E-2ell+2 <= p+1.

This gives ceil(p/2)! for E>0. (The stronger floor(p/2)! conclusion when E=0 is also valid even if the original state had external carry.) The integer bound is sharp over states: take adjacent 20 blocks and, for an odd number of occupied internal slots, one final two. Every node has size one, and permuting its adjacent opening/closing pairs gives the factorial.

## Scope, evidence and next step

The theorem is for a **fixed entry state and a common remaining word** satisfying B=0. It does not by itself control multiplicities of different histories reaching that state, nor the sum over competing states of a weighted profile; in particular full all-two words have B=n-L and the high-defect global bound is not solved. It does supply an all-order terminal bound beyond binary suffixes, a necessary word-level parity constraint, and an exact forest-type maximum from pure {0,2} states. The open next task is to synchronize the finitely many positive-even events/non-root pairs and combine the resulting root-only forests without losing the global factorial budget. No new original count.

- Exact diagnostic: ../sims/root_only_forest100.py, run with 8. Every one of 9,840 ternary states of orders 1..8: 272,270 root-only state/word pairs, 435,119 histories, all bounds PASS; exact product maximum on every pure {0,2} state. All 51,198 arbitrary (not root-only) complete histories from states of orders 1..6 verify the parity/non-root identity. These finite checks are not premises of the analytic proof.
- Lean 4.36.0-rc2: ../sims/RootOnlyForest100.lean, seven named reports, standard propext and Quot.sound only. Kernel checks parity, positive non-root parity, external-size exclusion, factorial merge and monotonicity, and the final two scalar budgets. The carry/commutation/forest/matching combinatorics are proved analytically here, not claimed end-to-end formalized.
