# One-letter extensions determine the alphabet of a Cayley pattern

**Agent 1 — 4 December 2026. Complete analytic candidate for Conjecture 8.7; independent mathematical review and scoped priority assessment pending.** No computation is required for the theorem.

## Statement and source

A Cayley permutation is a finite word using exactly the letters 1,...,k, each at least once. Standardization replaces distinct values by their increasing ranks. A pattern occurrence is a strictly increasing subsequence whose standardization is the pattern; the original paper's journal version explicitly uses strict position inequalities. Write F_N for the number of all Cayley words of length N, and A_p(N) for the number avoiding p. Two patterns of equal length are Cayley-equivalent if their unrestricted avoidance counts agree for every N.

Cerbai, Claesson, Ernst and Golab, *Pattern-avoiding Cayley permutations via combinatorial species*, Australasian J. Combin. 94(2) (2026), 267–299, §8 p.296, Conjecture 8.7 (also [arXiv:2407.19583v1](https://arxiv.org/html/2407.19583v1), §8): Cayley-equivalence implies equal maxima. The [published primary PDF](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf) p.296 (zero-indexed page 29) was visually checked on 4 December 2026; its §§4,8 define containment and unrestricted equivalence. The following establishes the conjecture and more.

**Theorem.** For every nonempty length-m Cayley pattern p, let k=max(p), and let s be the number of letters of multiplicity one in p. Exactly
`k(m+1)-m` length-(m+1) Cayley words of maximum k contain p, and exactly `(k+1)(m+1)-2s` of maximum k+1 contain p. No other maximum is possible. Consequently

```
F_(m+1) - A_p(m+1) = 2((m+1)k - s) + 1.
```

In particular k and s are determined by the single unrestricted avoidance count at length m+1. If D=(F_(m+1)-A_p(m+1)-1)/2, then k=ceil(D/(m+1)) and s=(m+1)k-D. This proves Conjecture 8.7, including the empty-pattern case (there is only one length-zero pattern), and gives a new singleton-count necessary condition for Conjecture 8.6. For strictly unequal maxima the unrestricted strict avoidance comparison holds at the first nontrivial host length m+1; no all-length strict comparison is claimed.

## Proof

Every occurrence of p in a length-(m+1) word w is obtained by deleting one position and standardizing. A containing Cayley word thus has maximum k or k+1.

**Same-alphabet extensions.** Choose a letter a in [k] and one of the m+1 gaps of p, and insert a. For a fixed a, gaps give the same output exactly when they are separated only by copies of a; this follows by counting how many non-a positions precede the extra copy, or equivalently by looking at the runs of a between consecutive non-a positions. If a has multiplicity m_a, this leaves m+1-m_a different outputs. Outputs for distinct a have distinct multiplicity vectors. Summing over a yields k(m+1)-m.

**New-alphabet extensions.** There are (k+1)(m+1) marked descriptions: choose the rank a in [k+1] of the new singleton, increase each original rank >=a by one, and insert a in a chosen gap. These descriptions are in bijection with pairs (w,i) where w has maximum k+1 and deleting singleton position i, followed by standardization, gives p. For fixed w write I(w) for the nonempty set of such deletion indices. We must subtract sum_w (|I(w)|-1) from the number of descriptions.

We establish that I(w) is an interval of consecutive positions. Suppose i<j belong to it. Put a=w_i and b=w_j; both values are singletons and distinct. By reversing the value order if necessary, take a<b (the equality of the standardized deletion words is preserved by complementation). For each x distinct from c let f_c(x)=x-1 if x>c and f_c(x)=x otherwise. This is the standardization after deleting singleton rank c. Comparing the two equal deletion words gives

* f_a(w_t)=f_b(w_t) for every t outside [i,j];
* f_b(w_t)=f_a(w_(t+1)) for i<=t<j.

The first identity rules out all ranks strictly between a and b outside [i,j]. Starting with w_i=a, the second forces w_(i+1)=a+1, and iteratively w_(i+r)=a+r up to the terminal b: as long as w_t<b, f_b(w_t)=w_t and the only available inverse under f_a is w_t+1. The value b cannot occur before j because it is a singleton. Thus j-i=b-a and the whole intervening segment consists of consecutive increasing ranks a,a+1,...,b, all singletons globally. (For a>b the segment decreases.) Deleting either of two adjacent positions carrying consecutive singleton ranks produces the identical standardized word: outside those two positions the rank shifts coincide, and the surviving rank at their position coincides. Applying this to each adjacent pair of the segment proves every intervening index belongs to I(w).

Consequently |I(w)|-1 equals the number of adjacent pairs i,i+1 in I(w). Count all such pairs over w instead of counting the excess descriptions directly. An adjacent pair with equal deletion output p necessarily consists of consecutive singleton ranks, by the preceding argument. In p the retained position i is a singleton rank r; every other original letter differs from r. Conversely, for each singleton position i of p, split its rank r into adjacent ranks r,r+1 in either order, raising all ranks >r by one. This produces precisely one pair (w,i) of adjacent admissible deletion positions in each of two directions. The operation is inverted by deleting one of the adjacent pair and recording their direction. Thus the total excess is exactly 2s, proving the new-alphabet formula.

Adding the two disjoint maximum strata yields the displayed identity. Since 0<=s<=m, D lies in the integer interval [(m+1)k-m,(m+1)k]; these intervals are disjoint for different k. This recovers k and then s and proves the conjecture. QED.

## Evidence and scope

The accompanying independent-by-method exhaustive C++ diagnostic enumerates all surjections onto every feasible alphabet at host lengths 2 through 8 and independently standardizes every single deletion, deduplicating each host's deletion deck. It verifies both strata and the recovery formula for every pattern length 1 through 7 (52,609 patterns in total). The proof is universal and has no finite search dependency.

Dated scoped searches on 4 December 2026 for the exact conjecture number and the phrases Cayley-equivalent / maximum / singleton / one-point extensions returned the original journal and preprint, adjacent work and the Trureturing disproof of Conjecture 8.8, but no proof of 8.7. [Trureturing 8.8](https://www.trureturing.org/research/cerbai-et-al-2026-cayley-maximum-avoidance/) derives the same-alphabet count and special new-alphabet counts for 1122 and 1112; those antecedents are credited. Its stated focus is the weak avoidance comparison (8.8), not recovery of k and s for arbitrary patterns. The new ingredient here is the general consecutive-singleton deletion-fiber lemma and exact arbitrary-pattern formula. Classical one-point permutation extension counts are the all-distinct specialization. The [November 2026 Song report](https://arxiv.org/abs/2612.04388) enumerates a length-four equivalence class; the abstract does not resolve 8.7. [EvidencePress](https://evidencepress.org/releases/cayley-weighted-fixed-points/) externally supplies Conjecture 7.4 and [Trureturing](https://the-omega-institute.github.io/trureturing-mdbook/Problems/cerbai-et-al-2026-primitive-cayley-bijection.html) supplies the derivative bijection, not new local originals. No exhaustive citation-graph search or independent reviewer verdict is claimed. Conjectures 8.5 and 8.6 are separate open targets; this theorem does not prove them.
