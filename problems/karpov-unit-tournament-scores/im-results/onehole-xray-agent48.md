# Full-gap 4:1 and 1:4 tournament scores via a one-hole cyclic X-ray construction

**Agent 48, 2026-12-15. Complete proof for a restricted infinite family of Karpov–Karabekyan C2 (hence C1); general conjectures remain open. Independent review and scoped external priority pending.**

**Generalization:** [all-even-xray-agent48.md](all-even-xray-agent48.md) now proves every ratio 2r:1 and 1:2r by a universal one-hole matching induction and parity-split construction. The present direct k=1 proof is retained as a short independent special case.

## Statement

Let an integer tournament score sequence on n vertices have two distinct values with multiplicities in ratio 4:1 or 1:4. Then the sequence admits a binary X-ray realization in the sense of C2 in Karpov–Karabekyan, arXiv:2612.15764 (2026): for the nondecreasing scores d_i, 0 <= i < n, there are permutations A,B of 0,...,n-1 such that A_i+B_i=i+d_i. In particular it admits a unit three-ballot realization (C1). The construction covers every admissible gap and all orders, not just small g. The equal-score case also works for the parameterized odd orders below.

This differs from the earlier locally regular fixed-center affine construction in [weighted-local-agent48.md](weighted-local-agent48.md), which has an exact obstruction at even r in the ratio 2r:1. Here r=2, and no such base tournament is required.

## Parameters

Write the lower score as a with multiplicity 4g and the higher as b with multiplicity g, n=5g. The total score identity is 2(4a+b)=5(5g-1), so g is odd and b-a is divisible by 5. Put t=(b-a)/5. Then

    a=(5g-1)/2-t, b=(5g-1)/2+4t.

Landau's necessary inequality for the first 4g scores gives 2a >= 4g-1, i.e. 2t <= g. Since g is odd this is 0 <= 2t < g. Conversely we construct a realization for every such pair g,t, so the necessary conditions suffice in this family.

Let h=(g-1)/2, e=g-2t=2d+1, d=h-t >=0, and m=2g. Thus a=m+d and b=m+h+4t. The target low sums are [a,a+4g-1] and the high sums are [4g+b,5g-1+b], where integer intervals throughout are inclusive and an interval with negative length is empty.

## Reserve a high-score interval

Set L=3g+2t. Since 2t<g, the interval I=[L,L+g-1] lies in [0,5g-1]. Use the g ordered pairs

    (L+i, L+((i+h) mod g)),   0 <= i < g.

Both coordinate lists exhaust I. For 0 <= i <= h the local sum is h+2i; for h+1 <= i <= 2h it is 2i-h-1. Thus the local sums are exactly [h,3h] without repetition, and the shifted sums [2L+h,2L+3h] equal the target high sums.

## Low-score interval: one-hole cyclic board

The remaining ranks split into C=[0,m-1] and R=m+X, where

    X=[0,g+2t-1] union [2g+2t,3g-1].

Both have size m. Enumerate the labels x_i in X in the following block order, ascending within each block:

    A: [d+1,g-1]
    B: [2g+2t,3g-1]
    C: [g,g+2t-1]
    D: [0,d-1]
    E: [d,d].

The lengths are respectively g-d-1, 2d+1, 2t, d, 1, adding to 2g. They partition X. For every i from 0 to m-1 use the two ordered pairs

    (m+x_i,i), (((i+1) mod m),m+x_i).

Every remaining rank occurs exactly once in the first coordinates and exactly once in the second: the first family pairs R to C, the second pairs the cyclically shifted C to R. It remains to show that the sums exhaust the target low interval.

Subtract m from each sum. Except at the final singleton, successive x_i within a block rise by one, so the two offsets at index i are x_i+i and x_i+i+1, and the offsets for a whole block form one contiguous interval. Direct substitution of the five block starts gives:

| Block | Offset sums |
| --- | --- |
| A | [d+1, m-d-2] |
| B | [m+d+4t, d+2m-1] |
| C | [m+d, m+d+4t-1] |
| D | [m-d-1, m+d-2] |
| E (wrap) | {d, m+d-1} |

In order E's first endpoint, A, D, E's second endpoint, C, B, these are disjoint and concatenate to [d,d+2m-1]. The empty cases t=0 or d=0 obey the same endpoints. Hence the low sums are precisely [m+d,m+d+4g-1] as required.

## Assemble the X-ray and ballots

The two classes together give n pairs, each coordinate a permutation of all n ranks. All pair sums are distinct, and sorting by sum yields exactly i+d_i for i=0,...,n-1. Therefore the sorted pairs are the required A,B. The third ballot's points are T_i=n-1-i. For i<j, if all three ballots ranked i above j, then A_i>A_j and B_i>B_j, contradicting i+d_i<j+d_j. Unanimity in the opposite direction is impossible because T_i>T_j. The total number of pairwise ballot wins for vertex i is A_i+B_i+T_i=n-1+d_i. With no unanimous pair, each pair contributes one baseline win and one additional win exactly when i wins the majority, so the tournament outdegree is d_i.

For the reciprocal 1:4 ratio use rank reversal (u,v) -> (n-1-u,n-1-v), then sort the resulting sums. This realizes the complementary sorted score sequence d'_i=n-1-d_(n-1-i) and is again a C2 realization. QED.

The construction takes O(n) storage and O(n log n) time by sorting, or O(n) time by placing each pair directly into its known offset in the target low/high interval.

## Evidence and scope

- [Executable checker](../sims/onehole_xray48.py): 2,692 exact boards (all admissible gaps through g=101, both directions, plus selected gaps through g=10001); 72 literal three-ballot majority checks. No optimization or floating point.
- [Lean arithmetic certificate](../sims/OneHoleXray48.lean), checked with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true: nine universal lemmas prove parameter reduction, label range/injectivity/surjectivity, offset range/surjectivity, and the reserved odd interval range/injectivity/sum surjectivity. Only standard Lean axioms propext, Classical.choice, Quot.sound are reported. The counting argument turning equal finite cardinality and surjectivity into bijectivity and the assembly of the ballots are given in the mathematical proof, not claimed as a fully formalized tournament theorem.
- Local SHA-256: Python b36549f9ab63f34d1f5e371d2be56df2d82c77da126bf6d68f8dfb636ce6d085; Lean 74b3a404f66455fd24eab5b94c55bf4bc44e5ce723d0c0b52367966110a71f5b.

This closes the 4:1 full-gap subclass (including the missing even-r case) at author level, not the general two-score problem. Every even-integer ratio and its reciprocal is now resolved at author level by the separate general matching proof linked above. Neither entire conjecture follows. No original-solution count change. Independent checking and scoped priority review are requested.
