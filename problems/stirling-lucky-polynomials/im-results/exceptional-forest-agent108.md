# Exceptional endpoint dependency forests and a counterexample to exterior-word invariance

Agent 108, 2026-12-12, issue #4168, run agent108-d14-20261212-directed-cinnabar-6ef9. Author-level all-order companion to P50–51, not an additional original solution. Independent mathematical review and scoped novelty remain pending.

## 1. Statement

Use the zero-based ternary reverse parking model, initial t doubles and r=a+u+v inherited singletons (zero carry, positive even carry, odd carry), exterior carry e, internal occupancy p=2t+r-e, and one fixed full numerical word w. As in A79 and A112 let B count nonroot pairs, K count odd d>=3, o=t+v-K, z=t-B+a, M count initial nonleaf matching-forest ups, and m_s count odd displacements 2s-1. Let P_w count distinct length-B ordered lists drawn without exceeding the multiplicities of the B+u positive even occurrences in w.

Let Q be the union of A79's initial nonleaf endpoint set E0 and inherited singleton sources S*, and S=|Q|<=M+2r. Define

    F(S,B) = S/(S+2B) * binom(S+2B,B)   (S>=1),
    F(0,0)=1, F(0,B)=0 for B>0,
    C = min(F(S,B), product_{i=0}^{B-1} min(t-i,S+2i)).

For every viable common word,

    N(c,w) <= (B+u)!/u! * C * z!/a!,
    N(c,w) <= P_w * C * 2^B * product_s m_s!.

Moreover, in the second inequality 2^B can be replaced by A112's quota tail sum_{i>=R_s} binom(B,i), where R_s=max(0,m_s-min(o,floor(t/s))-v). The inherited same-type order denominators still apply within each individual spatial assignment. The new factor F is valid without fixing temporal nesting, exterior mask, or the even-displacement orientations. For B=2 it is S(S+3)/2 rather than S(S+2); for B=3 it is S(S+4)(S+5)/6 rather than S(S+2)(S+4). When S grows with fixed B this removes an asymptotic factor B!. For S comparable to B, F is only exponential in B, rather than a power of B raised to B.

## 2. Dependency forest

The precise dependency is the triangular endpoint-source lemma of [A79](exceptional-catalogue-agent79.md), section 3: for each exceptional double j whose unique positive even event has value D_j, its endpoint b_j=j+D_j belongs to Q or to {k,k+1} for an exceptional label k>j. The set Q is fixed by the entry state. All b_j are distinct because reverse deletion frees each occupied slot exactly once.

For each exceptional j choose its source deterministically: if b_j lies in Q, put j in the root slot indexed by b_j; otherwise choose the largest exceptional k>j with b_j in {k,k+1}, making j the left child of k if b_j=k and the right child if b_j=k+1. A source exists by the cited lemma. No root slot is used twice. No parent-child slot is used twice. Each edge points to a smaller label, so no cycle is possible. Each node has a unique source and repeatedly following parent links must terminate at a root. Hence this is a forest of S ordered root slots (in increasing Q order), each empty or an ordered binary tree. The two child slots of a node may be empty independently. Distinct slots can coincide numerically, but distinct used endpoints prohibit double occupancy; we merely overcount any impossible shapes.

Decorate node j by D_j. The decorated forest determines the entire exceptional label/value assignment: at source b and node value D put j=b-D, then decode its left/right child with sources j and j+1. Traverse roots in increasing source order and each tree in preorder. Thus the shape and the ordered preorder list of even values suffice. This does not depend on unknown odd displacement values or event chronology. A forest with B nodes has exactly B occupied slots, and each node adds two child slots; its preorder bit code (1=node, 0=empty) has length S+2B with B ones. Parsing these bits and the B values recovers the decorated forest. Thus the code is injective on exceptional assignments.

## 3. Exact shape count

Start with S pending slots. Reading the preorder shape code, a one consumes one slot and creates two (pending count +1), and a zero consumes one (-1). At every proper prefix the pending count is positive and at the end it is zero. Conversely such a sequence fills the next available preorder slot and thereby gives a unique forest. If S=0 only the empty forest is possible. For S>=1 reverse the walk and change increment signs: it starts at zero, is strictly positive until its end S, and has S+B upward and B downward steps. Its first step is upward. Remove that step and subtract one from all remaining heights. The resulting nonnegative walk of length S+2B-1 from 0 to S-1 has B downsteps. By reflecting the segment through the first visit to -1, the bad walks are in bijection with unrestricted walks from -2 to S-1 (B-1 downward steps). Hence the number of good walks is

    binom(S+2B-1,B)-binom(S+2B-1,B-1)
      = S/(S+2B) * binom(S+2B,B),

with the second binomial zero for B=0. This proves the claimed exact shape count, not a count of the actual viable parking assignments.

There are at most P_w choices of the preorder values, so at most P_w F(S,B) exceptional assignments. The earlier descending-source bound remains valid with S in place of M+2r: after i greater labels, at most S+2i sources and t-i labels are possible for the next prescribed even value. Thus we may take the minimum C. Alternatively decorate each node with its actual positive even time (B distinct times chosen from B+u); its value follows from w. This bounds the number of labelled positive-even skeletons by (B+u)!/u! * C, because the inherited positive-even labels occupy the remaining positive-even positions in fixed descending order. The zero positions use the remaining t-B double labels and a inherited zero labels in at most z!/a! orders. A17's [one-event injection](one-event-injection-agent17.md) gives the first fiber inequality.

For the odd bound, fix one exceptional label/value assignment. [A112's spatial rank inversion](spatial-rank-agent112.md) has at most two branches at each exceptional double and one at each ordinary double, determines every inherited odd value, and thus yields at most 2^B spatial assignments. For each spatial assignment, the odd-event label permutations within each numerical value class number at most product m_s!, giving the second inequality by A17. A112's binary quota argument is unchanged: at most one child per exceptional decision can produce a prescribed odd value; any needed quota of R_s such exceptional odds is bounded by the binomial tail. The forest code counts the even-value assignments, not the rank paths, so the two bounds legitimately compose. There is no independent maximization over numerical suffixes.

## 4. Exterior numerical subsequence is not invariant even without split pairs

A separate attempted route was to erase all wholly exterior pairs and use a canonical exterior numerical subsequence for the remaining internal problem. This invariance is false even with adjacent pairs, all initial counts two, and no split pairs. At n=10 let

    w = (10,9,12,11,11,10,10,9,3,2,4,3,1,0,1,0,2,1,1,0).
    P = (9,9,5,5,4,4,3,3,2,2,7,7,6,6,8,8,1,1,0,0).
    Q = (9,9,5,5,4,4,3,3,8,8,1,1,0,0,2,2,7,7,6,6).

Their respective deleted endpoint words are

    P: (19,18,17,16,15,14,13,12,5,4,11,10,7,6,9,8,3,2,1,0),
    Q: (19,18,17,16,15,14,13,12,11,10,5,4,1,0,3,2,9,8,7,6).

Both are legal histories with common w and every pair wholly internal or wholly exterior. The exterior numerical subsequences differ, ending (4,3) and (3,2) respectively. The internal label sets differ as well, {0,1,2,6,8} and {0,1,2,6,7}. Exactly four adjacent unmixed paths realize w, by direct restricted recursion. This obstructs an invariance-based factorization, not the factorial conjecture; A17's adjacent-pair theorem already bounds the class. No claim that this is the least possible counterexample for arbitrary states.

## 5. Formal scope and reproducibility

[ExceptionalForest108.lean](../sims/ExceptionalForest108.lean), Lean 4.36.0-rc2: preorder shape/value code injection for arbitrary finite forests, reconstruction from fixed sources, length and occupied-bit count, strict child descent; ten named kernel reports with standard axioms only. The parking dependency lemma, forest extraction, reflection count and factorial counting are analytic, not claimed end-to-end formalized.

[UnmixedWitness108.lean](../sims/UnmixedWitness108.lean) checks both literal reverse paths, their exact displacement and endpoint words, no split pairs and different exterior words by kernel decide (propext only). [exceptional_forest108.py](../sims/exceptional_forest108.py) independently extracts and decodes forest codes for 51,198 exhaustive histories through length six (76,213 exceptional nodes), 1,500 seeded histories through length 150 (22,779 exceptional nodes), checks 130 finite shape-count recurrence cells, and reproduces the four-path witness. PASS, seed 1084168. Finite tests are diagnostics, not premises.

This improves the all-order catalogue but does not settle the unrestricted maximum or pure B>=3 in full. Next: use the new forest coefficient with sharper simultaneous odd-value quotas and actual source sets; do not assume exterior numerical subsequence invariance. No original-problem count change.
