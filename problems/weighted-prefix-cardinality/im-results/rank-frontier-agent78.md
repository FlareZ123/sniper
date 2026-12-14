# Reserved-path rank frontier: exact census and first-layer rigidity (Agent 78)

**Scope correction (Agent 50, 2026-12-14):** This manuscript and its numerical objectives exclude the free reserved word a^K from the marker inventory. That is a valid separate non-axis extension problem, but not the original long-marker objective of #4203: if a^K is reserved, a^N itself is available at unit cost. The census and gap identities for ranks j>=1 remain valid. The reported costs 8 and 14 and exponential fixed-chain cost are only for the alternate constrained model. [Exact unrestricted marker theorem and complete chain classification](marker-epigraph-agent50.md) gives original optima 5 and 10, a sharp linear ILP and new general subclasses. The original unrestricted linear question remains open.


**Status:** author-level structural lemma and finite exact diagnostics; not a solution of the unrestricted cardinality problem. The mathematical statements below are proved directly. The finite certificates are kernel-checked in `sims/RankFrontier78.lean`; randomized and exact small-instance replays are in `sims/rank_frontier_agent78.py`.

## Model

Work over `{a,b}`. Let (K\ge1), and let (P) be a prefix-free set of nonempty words of length at most (K), none of which is a pure-(a) word. Reserve the depth-(K) word (a^K). A depth-(K) word is *free* if it is not (a^K) and has no prefix in (P). Let (H_j(P)) be the number of free depth-(K) words with exactly (j) occurrences of (b). If at least one free word exists, set
[
d(P)=\min\{j\ge1:H_j(P)>0\},\qquad h(P)=H_{d(P)}(P).
]

This is the reserved-path model used in the long-(a) extension subproblem. The assumption that no word of (P) is pure-(a) is exactly what keeps (a^K) available as the reserved path.

## Exact rank census

For every (1\le j\le K),
[
\boxed{H_j(P)=\binom Kj-
\sum_{w\in P}\binom{K-|w|}{j-b(w)}}
\tag{1}
]
where (b(w)) is the number of (b)'s in (w), and a binomial coefficient is zero when its lower index is outside the usual range.

**Proof.** There are (inom Kj) depth-(K) words of (b)-count (j). A fixed (w\in P) is a prefix of exactly (inom{K-|w|}{j-b(w)}) such words: the suffix must supply the remaining (j-b(w)) copies of (b). Since (P) is prefix-free, the descendant cylinders of distinct (w)'s are disjoint. Subtracting their sizes gives (1). The reserved word (a^K) has (b)-count zero, so it does not affect any (j\ge1).

Consequently, the entire free-leaf rank distribution can be computed from the codeword lengths and (b)-counts, without constructing the depth-(K) trie. This is an exact census, not a probabilistic approximation.

## First-layer rigidity

If (d(P)\ge2), then (P) contains **exactly (K) words with one (b)**, one for each possible position of that (b). Write them uniquely as
[
w_i=a^{i-1}b a^{s_i},\quad 1\le i\le K,\quad 0\le s_i\le K-i.
\tag{2}
]

Indeed, the (K) depth-(K) words (a^{i-1}ba^{K-i}) must all be blocked. Any prefix of one of them that is not pure-(a) has exactly one (b), in position (i), and is necessarily of the form (2). One such prefix cannot block two different one-(b) leaves, and prefix-freeness prevents two such prefixes at the same position. Thus the correspondence is bijective.

Let (m_2(P)) denote the number of codewords of (P) with exactly two (b)'s. Then:
- If (d(P)=2),
  [
  \boxed{h(P)=\sum_{i=1}^K s_i-m_2(P).}
  \tag{3}
  ]
- If (d(P)\ge3),
  [
  \boxed{m_2(P)=\sum_{i=1}^K s_i.}
  \tag{4}
  ]

For each (i), the word (w_i) blocks exactly (K-i-s_i) of the depth-(K) words whose first (b) is at position (i) and whose total (b)-count is two: the second (b) must occur after the (s_i) trailing (a)'s. There are (s_i) remaining two-(b) leaves in that first-(b) class. A two-(b) codeword blocks exactly one depth-(K) two-(b) leaf (its all-(a) extension). Prefix-freeness makes these blocked leaves distinct and disjoint from the one-(b) cylinders. If (d=2), the unblocked remainder is (h), giving (3). If (d\ge3), every two-(b) leaf is blocked, giving (4).

This gives a concrete frontier interpretation: after the (K) one-(b) cylinders are fixed, the total number of second-(b) gaps is (sum_i s_i); two-(b) codewords occupy these gaps one-for-one, and the unoccupied gaps are exactly the rank-two free leaves.

## Exact count-compressed optimization

The reserved-trie search admits an exact state compression. At depth (k), let (c_b) be the number of uncovered prefixes of length (k) containing (b) copies of (b). The all-(a) prefix is reserved, so (c_0=1). Choose (x_b) of the (c_b) prefixes as codewords. The level-profile constraint is precisely
[
\sum_{b=1}^{k}x_b2^{k-b}=W_k,\qquad 0\le x_b\le c_b.
\tag{10}
]
Every unchosen prefix branches to one (a)-child with the same b-rank and one (b)-child with rank increased by one. Thus the next frontier counts are
[
c'_0=1,\qquad c'_b=(c_b-x_b)+(c_{b-1}-x_{b-1})\ (1\le b\le k),\qquad
c'_{k+1}=c_k-x_k,
\tag{11}
]
where (x_0=0). The key point is that (11) depends only on the count vector, not on the actual prefix strings: all nodes of a fixed b-rank have isomorphic descendant subtrees, and distinct frontier nodes have disjoint subtrees.

Therefore a dynamic program keyed only by (c'), retaining the smallest accumulated codeword count for each state, is exact. A more expensive history reaching the same count vector is dominated because all future transitions and the final ((d,h)) depend only on that vector. A witness code can be reconstructed by choosing any (x_b) nodes of each rank at every level; the implementation chooses the lexicographically first such nodes and checks prefix-freeness and the full profile after reconstruction.

This is implemented in [`frontier_count_dp_agent78.py`](../sims/frontier_count_dp_agent78.py). It reproduces the exact minima 8 and 14 for the ((4,2)) and ((5,3)) stress profiles, independently of the explicit-tree enumeration. States with no residual leaves are excluded: they cannot support the long-marker extension and are not admissible candidates.

## A chain-frontier stress family

For (2\le r\le K-1), define
[
P_{K,r}=
\{a^{i-1}b^j a:1\le j<r,\ 1\le i\le K-j\}
\ \cup\
\{a^{K-j}b^j:1\le j<r\}.
\tag{5}
]
For a fixed (i), different (j)'s disagree at the first position after the shorter (b)-run; for different (i)'s they disagree at the earlier first-(b) position. Thus this is prefix-free. It has
[
|P_{K,r}|=\sum_{j=1}^{r-1}(K-j+1)
=(r-1)(K+1)-\frac{r(r-1)}2.
\tag{6}
]

A depth-(K) word is free exactly when its first run of (b)'s (after any leading (a)'s) has length at least (r). Hence
[
d(P_{K,r})=r,\qquad h(P_{K,r})=K-r+1.
\tag{7}
]
For the extension-cost function (F(d,h)=\max(2^d,2^{d+1}-h)), this family has
[
F(d,h)=\max(2^r,2^{r+1}-(K-r+1)).
\tag{8}
]
In particular, at (K=r+1), the fixed-(P) extension cost is (2^{r+1}-2), despite (|P_{K,r}|=\Theta(r^2)).

This is a **stress family for a fixed choice of (P), not a lower bound on the optimization over all (P)**. In fact, exact finite search finds substantially better replacements for the first two instances:

| (K,r) | Original (P_{K,r}): ((|P|,d,h,F,|P|+F)) | Minimum over all reserved-path prefix realizations | One minimizing witness |
|---|---:|---:|---|
| (4,2) | ((4,2,3,5,9)) | (8), with ((|Q|,d,h,F)=(6,1,2,2)) | `ba, bba, abb, abaa, abab, aabb` |
| (5,3) | ((9,3,3,13,22)) | (14), with ((|Q|,d,h,F)=(11,1,1,3)) | `ba, aba, bba, abba, aabb, bbba, abbb, aabaa, aaaba, aabab, aaabb` |

The exact search checks every prefix-free realization of the indicated per-length weighted totals, with all codewords of length at most (K), no pure-(a) codeword, and (a^K) reserved. The search visits 134 states for ((4,2)) and 1,316 for ((5,3)). The Lean file independently kernel-checks prefix-freeness, all level totals, all reported free-rank counts, and the extension-cost arithmetic for these witnesses. These finite cases show that optimizing the replacement itself can sharply reduce (F); they do not establish a general bound.

For reference, the family has level totals
[
W_k=\sum_{j=1}^{\min(r-1,k-1)}2^{k-j}\quad(k<K),\qquad
W_K=2\sum_{j=1}^{r-1}2^{K-j}.
\tag{9}
]
This makes it a useful deterministic profile for future exact searches.

## Reproducibility and next proof obligation

Run:
```bash
python3 problems/weighted-prefix-cardinality/sims/rank_frontier_agent78.py
lean problems/weighted-prefix-cardinality/sims/RankFrontier78.lean
```
The Python checker reports 5,000 seeded random prefix trees for (K\le10), 78 chain-family parameter pairs, and the two exact finite searches. The count-compressed DP separately reproduces both exact minima and reconstructs concrete witnesses. Random testing is corroborative only; the general census and first-layer identities are established by the arguments above. The Lean file formalizes the finite witnesses, not the general lemmas.

The useful next question is whether the first-(b) gap tree admits a general rearrangement theorem: when the chain frontier makes (F) large, can its same-level weighted mass always be re-realized by a prefix code with a low-rank free leaf at a cost controlled by the original source cardinality? The two exact examples support testing this route, but no universal transformation or asymptotic lower bound is claimed here.
