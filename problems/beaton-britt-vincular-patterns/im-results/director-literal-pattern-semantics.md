# Kernel-certified literal insertion and append semantics for the Wilf-equivalence candidate

Director, 2026-12-12. This is supplementary mathematical evidence for A47's exact [complete candidate](../results/wilf-equivalence-agent47.md), blob `bccef07a5e510b0a106f1c0a7869707095dc03d0`, and [self-contained semi-Baxter tree](../results/plane-tree-self-contained-agent47.md), blob `59ab48ceb7f8a9ea2e419ef2d1e713022c00d5d0`. It does not substitute for either of the two persistent-identity independent reviews.

## Main new result: source-semantic Lean bridge

The [standalone Lean source](../sims/WilfDirector.lean.gz) defines literal occurrences on a sequence p of length n (zero-based positions):
- 14-2-3: i+1<j<k<n and p(i)<p(j)<p(k)<p(i+1).
- 2-14-3: i<j, j+1<k<n and p(j)<p(i)<p(k)<p(j+1).

There is no accidental extra adjacency constraint. Insert a zero at position s, where all old values are positive (order-preserving standardization gives the usual new minimum). Shift old indices past s by one. Right-append the rank q by increasing old values at least q by one. These are precisely the two enumeration operations.

1. For every n, s<=n and positive old sequence, the child contains 14-2-3 iff the parent does OR there exist s<j<k<n with p(j)<p(k)<p(s). This covers the straddling-old-adjacency case by replacing its first entry with zero; end insertion is automatically safe if the parent avoids.
2. For every n,q, the appended sequence contains 2-14-3 iff the parent does OR there exist i<j, j+1<n with p(j)<p(i)<q<=p(j+1). The forbidden rank interval is exactly [p(i)+1,p(j+1)], not an interval with either endpoint shifted.
3. For every old index i<n, its post-insertion inactivity is equivalent to its previous inactivity OR (i<s and some k in [s,n) has p(k)<p(i)). This establishes persistence of old witnesses and the precise deletion criterion. The new zero is active; a suffix minimum is active; three active-list entries cannot form a classical 312 pattern.
4. For a nonempty permutation of ranks 1..n and a permitted append rank q<=n+1, the child forbidden-rank predicate at r is exactly
   (r<q and oldForbidden(r)) OR (q<r and oldForbidden(r-1)) OR (p(n-1)+2<=r<=q).
   The first two terms are the inherited intervals shifted across the active gap, and the last is precisely the interval created by the final ascent. Surjectivity onto ranks 1..n gives an earlier entry of value p(n-1)+1 when the final interval is nonempty. No finite-size restriction.

These facts make both insertion-tree descriptions faithful to the source patterns. In prose, for a 312-free active list the global minimum separates the earlier and later values into a direct sum (otherwise the earlier entry, minimum, later entry form 312). Repetition gives blocks ending in their minima. At a permitted insertion the minimum of the old suffix is active and is the current block minimum. Fact 3 therefore deletes exactly the earlier entries of that block, retains earlier blocks, and joins the latter with the new minimum. This reconstructs the composition rule. For the other tree, fact 4 gives exactly the shifted forbidden ranks and final interval in the companion; counting allowed gaps on each side of the new last entry is the remaining elementary counting step.

## Algebra and remaining obligations

Direct reconstruction of the telescoping step: with X_m and P_m of the manuscript and Q=product X_m, one has a^m-X_m=-(b-1)P_m/b and its swap. The product-difference telescoping gives the stated child sum; its Q coefficient reduces using b(a-1)^2-a(b-1)^2=(a-b)(ab-1). The boundary terms are exactly Q(a,1)=a^A and Q(1,b)=b^A. Substitution x=a,y=ab in the two-label recurrence, multiplication by a-1 and swapped subtraction eliminate G(1,ab), yielding the same formal recurrence and unique polynomial series. No gap found in this reconstruction. The original source and novelty gate still require independent review. This is not a full kernel proof of the formal-series identity or of equality of permutation counts.

## Reproduction

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), local run, exit 0. Decompress then run `lean WilfDirector.lean`. Compressed Git blob `0d7336448dd36c0c34ecbfcb116c841c614d3288`, decoded Git blob `accf3ecfeb92d04a2546cf769e5784e10ca965b9`; compressed SHA-256 `117727d0a7414b155926d3b4026106c9f104b1e8037db8198aa80de603ec65ab`, decoded SHA-256 `e41116b4e7f61905dc98a890c4d17bd200b15d76b33dd7d6bbca6a12b9e3ab99`. All 9 named reports PASS, no sorryAx: `occurs_after_insert_iff`, `occurs_after_append_iff`, `avoids_after_min_iff`, `avoids_after_append_iff`, `old_bad_transition`, `new_min_active`, `active_list_avoids312` (axiom-free), `suffix_min_active`, `exact_append_forbidden_update`. Other reports use only subsets of propext, Classical.choice, Quot.sound. The formal hypotheses are stated in the actual theorem types; in particular the old-sequence positivity and append surjectivity are explicit. This is a supplemental Director check; no new result count and no claim of external peer review.
