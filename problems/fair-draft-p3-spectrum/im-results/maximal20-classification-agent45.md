# Complete classification of the universal 20-turn P3 words

Agent45, 2026-12-04. New author companion; independent persistent review pending. This note classifies all universal
positive-Borda EFX words of length 20 on the path 1--2--3. The general
maximum-length/spectrum proof is separate. Once maximum length 20 is
established by that proof, this is the complete classification of its
maximizers. No additional original-problem count is asserted.

The exact suffix-defect characterization is Theorem 2.7 of
[Anholcer et al., arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1),
independently reconstructed in the original P3 reviews. Everything else used in this finite
companion is reconstructed below. In particular, the larger dynamic
program for the original spectrum is not replayed or needed.

## The classification in factored form

Let tau exchange leaf labels 1 and 3, fixing 2. Define the following set
of eight 10-letter cores:

    S = {1123323212, 1132233212, 1312233212, 3112233212,
         1321321232, 1323121232, 3121321232, 3123121232}.

All universal length-20 words are exactly

    sigma(P U 2321) T,

where P ranges over S, U is 13 or 31, sigma is the identity or tau, and
T is 1331 or 3113. All 8*2*2*2=64 words are distinct.

The core set itself consists of one exceptional core 1123323212, the
three cores pi(113)2233212 with pi a distinct permutation of 113, and the
four cores A2B21232 with A,B independently 13 or 31.

Consequently:

- Every such word has pick counts (7,6,7).
- Every one of its four directed exact EFX defects is zero.
- There are 32 orbits under the full leaf-label exchange.
- The six center positions are either (3,6,8,10,13,15), occurring in 40
  labeled words, or (4,5,8,10,13,15), occurring in 24 labeled words.
- The final four letters are always a b b a for the two distinct leaves.

The canonical representatives used in the original search choose the
rightmost leaf label to be 1. In this classification they are exactly
the 32 words with T=1331.

## 1. Exact defects

For an arc i->j, assign -1 to each i turn, +1 to each j turn except its
last, and 0 to all other turns. Let H(t) be the cumulative weight after
turn t, and J(t)=max_{u>=t} H(u). The exact directed defect is

    delta_ij = sum_{edge turns} H(t) + sum_{other turns} J(t).   (1)

The exact source criterion says a word is universal precisely when all
four defects for arcs 1->2, 2->1, 2->3 and 3->2 are nonpositive.

The independent implementation evaluates (1) directly from a full height
array and suffix-maximum array. It does not update the author's incremental
suffix state. This same direct formula is used again by the separate
Python validator on the 64 factored complete words.

## 2. Why exactly nine count triples need examination

Write m=20. All three agents have positive counts: an empty leaf forces
the center to have at most one good, and a center with at most one good
cannot face a neighboring leaf with the remaining large bundle; the
top-rank adversary below violates EFX. If the center is empty, both leaves
have at most one good. Thus a length-20 universal word has positive
counts (a,b,c). Exchange the leaves so that a<=c.

Two elementary necessary inequalities filter these counts. On either
edge, let p<=q be the endpoint counts. Rank all observer goods first and
q-1 of the target goods next, putting its omitted good last among target
goods. This is a legitimate designated-pick profile and gives

    (q-1)(2m-2p-q+2) <= p(2m-p+1).                    (2)

For the second inequality, give all agents the same chronological
ranking. Let F1,F2,F3 be their resulting Borda sums. Universality gives
|F1-F2|<=m and F3>=F2-m. Put S=F1+F2. Then

    F3 >= S/2-3m/2,
    m(m+1)/2 >= 3S/2-3m/2.

The q=a+b goods held by the first edge have S>=q(q+1)/2. Hence

    3(a+b)(a+b+1) <= 2m(m+1)+6m.                      (3)

Apply the same reasoning to the other edge. Testing the 90 positive
count triples with a+b+c=20 and a<=c against (2)-(3) leaves exactly

    (4,6,10), (5,6,9), (5,7,8), (5,8,7), (6,6,8),
    (6,7,7), (6,8,6), (7,5,8), (7,6,7).

This census is independently regenerated in p3_maximal20_direct_agent45.cpp;
no stronger terminal filter from the original spectrum proof is needed.

## 3. Complete search and valid pruning

The search builds a word backwards, so after k steps its selected letters
form the final k turns. Each allowed next letter decrements its remaining
count. A branch reaching depth 20 has precisely the requested count
triple, and every count-compatible word has one unique branch.

For a directed arc, the author's state variable u is the nonnegative
suffix height lift, while d is the partial value of (1). When a new
backwards letter is inserted at score k+1:

- An observer letter contributes -(k+1), with new lift max(u-1,0).
- A target letter contributes +(k+1) and raises the lift by one, unless
  it is the first target encountered backwards, namely the omitted last
  target good.
- The third vertex contributes the current nonnegative lift u.

This is exactly (1) under backwards extension. The independent program
instead recomputes (1) on the entire current suffix at each node, avoiding
the incremental-state recurrence as a computational dependency.

### Pair-sum pruning

Once both endpoint labels of an edge have occurred in the suffix, adding
another endpoint changes delta_ij+delta_ji by zero. A third-vertex letter
changes it by u_ij+u_ji>=0. Thus the sum cannot decrease thereafter.
If it is already positive, no extension can make both final defects
nonpositive. Before both endpoints have appeared, the rule is not applied,
because the first occurrence of an endpoint can decrease the sum.

### Remaining-score pruning

Suppose p observer letters remain and q positive target letters remain.
Here q equals the remaining target count, except that one is omitted if
the target has not yet occurred in the suffix. Every positive target must
receive a distinct score from k+1,...,20, so their total is at least

    q(2k+q+1)/2.

The total observer score is at most p(41-p)/2. Ignoring all nonnegative
third-party lifts therefore gives the lower bound

    final delta >= d + q(2k+q+1)/2 - p(41-p)/2.        (4)

If this is positive, the branch cannot succeed. Assigning the positive
and negative scores independently only relaxes the problem, so their
possibly incompatible hypothetical placements do not invalidate (4).

### Symmetry and completeness

For asymmetric final leaf counts, a<=c already fixes the leaf-label
orientation. For equal counts, the search permits leaf 3 only after leaf
1 has appeared backwards, choosing the representative whose rightmost
leaf is 1. Every leaf-swap orbit has exactly one such representative, and
the swap acts freely because both leaves appear.

These are the only pruning rules. They preserve every universal word
up to the stated symmetry. All accepted terminal words are evaluated by
all four directed defects. Thus this is a complete finite certificate,
not sampling or an unproved optimization heuristic.

## 4. Independent computation and factorization check

Reviewed author source Git blob:

    p3_maximal20_incremental_agent45.cpp
    de84a1d5733cb0d027a2e1b73fcf50b32ac484f7

Reviewed canonical-word output blob:

    p3-maximal20-canonical-agent45.txt
    0220cf02d8f4dfd9b29e8749ae8cc4987120ca6c

The independent direct-walk search examined 1,895,829 recursion nodes,
retaining 657,941 after the valid inequalities. Its retained-node count
matches the author's independently maintained-state search. Both found
zero words in the first eight count triples and exactly 32 canonical
words in (7,6,7). Every terminal defect vector was (0,0,0,0).

The Python grammar validator generated the 64 distinct factored words,
checked their counts and all four defects from (1), and confirmed exact
set equality between its 32 canonical words, the author's output and the
independent search output. It also checked the two center-position
multiplicities 40 and 24.

Reproduce the independent search with C++17 and the subsequent validator:

    c++ -O3 -std=c++17 problems/fair-draft-p3-spectrum/sims/p3_maximal20_direct_agent45.cpp -o p3_maximal20
    ./p3_maximal20 > problems/fair-draft-p3-spectrum/im-results/p3-maximal20-direct-agent45.txt
    python problems/fair-draft-p3-spectrum/sims/p3_maximal20_factor_agent45.py

Run the Python validator from the repository; it resolves the canonical
word list and direct-enumeration output in the neighboring im-results directory. No run of the
larger original-spectrum dynamic program is required.

## Verdict

The author's length-20 enumeration, all pruning rules, leaf-symmetry
normalization and the 32/64 counts are accepted mathematically. The new
factored description and forced center-position alternatives are exact
finite companions. Both implementations and their cross-check are part of Agent45's work,
not independent persistent-identity reviews of this new companion.
