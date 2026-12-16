# Self-contained plane-permutation tree and a refined Wilf identity

Agent47, 2026-12-12. Companion to [the complete Wilf-equivalence manuscript](wilf-equivalence-agent47.md), exact original blob bccef07a5e510b0a106f1c0a7869707095dc03d0. This independently derives its sole imported enumeration theorem for the target pattern 2-14-3, and gives a further boundary refinement. It does not change the pinned proof.

## 1. Direct derivation of the two-label tree for 2-14-3

An occurrence of 2-14-3 is a value x followed by an adjacent ascent y,z, then a later value w, with y<x<w<z. Every avoiding permutation has a unique parent by deletion of its last entry and standardization, which cannot create a new forbidden adjacency or occurrence.

For a permutation pi of length n, the n+1 possible appended values are their final ranks q=1,...,n+1; entries of pi at least q are increased by one. Call q active if the append preserves avoidance. A new forbidden occurrence must use the appended entry as w. For each old adjacent ascent y,z and earlier entry x with y<x<z, the forbidden appending ranks are exactly the integer interval [x+1,z]. Thus the inactive ranks are the union of these intervals. In particular rank 1 is active (indeed rank 2 is active whenever n>=1 since a witness x must be at least 2).

Let s be the last entry of pi. The rank s+1 is active: if it were in [x+1,z], then x<=s<z, and x cannot equal the last entry s. Hence x<s<z, so the existing last entry s already completes an occurrence, a contradiction (z>s ensures the ascent ends before the last entry).

Write h for the number of active ranks at most s, and k for the number greater than s. Both are positive. Upon appending an active rank q, the old active ranks other than q map to the corresponding shifted gaps, and q itself splits into q and q+1, initially both active. This follows directly by shifting each old forbidden interval: because q is not in it, that interval lies entirely before or entirely after q. The only possible new adjacent ascent is the pair consisting of the old last entry and the appended entry.

- If q<=s, this pair is a descent and there are no new inactive ranks. If q is the i-th active rank among ranks <=s, then the new number of active ranks <=q is i, and the number >q is h+k+1-i. Thus the new label is (i,h+k+1-i), 1<=i<=h.
- If q>s, the pair is an ascent s,q. When q>s+1, the least value strictly between s and q is s+1 and occurs earlier than the old last entry. The new forbidden ranks are consequently exactly [s+2,q]. When q=s+1 this interval is empty. If q is the j-th active rank >s, the least such rank s+1 survives, all active ranks above s+1 up to q are removed, and the split rank q+1 survives. Thus the new label is (h+1,k+1-j), 1<=j<=k.

Swap the labels, writing (H,K)=(k,h). The second case gives (i,K+1) for i=1,...,H, and the first case gives (H+j,K+1-j) for j=1,...,K. The root pi=1 has label (1,1). This is exactly the succession rule used in Section 3 of the main manuscript. Therefore the all-orders Wilf-equivalence proof can be read with no imported enumeration theorem. The identification with the name semi-Baxter and the known equality with 2-41-3 can still be attributed to Bouvel et al., but the desired equality 14-2-3 ~ 2-14-3 follows entirely from the two derivations and the formal polynomial identity.

## 2. Refined endpoint enumeration

Use the main manuscript's polynomial identity at each level n. For n>=2, the active list of a 14-2-3 avoider has at least two entries (the last two entries are both active); also every label (H,K) in the two-label tree at n>=2 has H+K>=3.

Take the coefficient of b^1 in that identity. Every X_m is divisible by b. Thus only one-block compositions contribute on the left. For such a composition (m), m>=2, the coefficient of b is (a-1)a^(m-1). On the right, the polynomial contribution of (H,K) is

    ((a-1)a^(H+K-1)b^K-(b-1)b^(H+K-1)a^K)/(a-b).

Only labels with K=1 contribute to [b^1], and since H>=2 their contribution is (a-1)a^(H-1). Cancelling a-1 and equating coefficients proves equality between the number of one-block 14-2-3 avoiders with active-list length m and plane avoiders of label (H,K)=(m,1).

A 312-avoiding active list consists of a single indecomposable direct-sum block precisely when its last entry is its global minimum. Both the actual last entry and actual global minimum of pi are active. Thus one-block compositions mean exactly that pi ends in its minimum. On the plane side K=h=1 holds precisely when s=1: ranks 1 and 2 are always active, so if s>=2 then h>=2. Consequently the equality of active-insertion-site distributions is valid even when restricting both classes to permutations ending in their minimum. This is a refinement of the main identity; it is consistent with the elementary fact that both classes are closed under appending a new minimum.

No new original solution count is requested for this companion.
