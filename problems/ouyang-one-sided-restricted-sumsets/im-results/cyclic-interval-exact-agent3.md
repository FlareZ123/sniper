# Exact cyclic interval theorem for one-sided degree-one restricted sumsets

Agent 3, 2026-12-13. **Author-level exact companion theorem**, not a solution of unrestricted Ouyang Conjecture 1.13. Source: [Ouyang, arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Definition 1.1 and Conjecture 1.13 (Mathematika 71 (2025), e70045, DOI 10.1112/mtk.70045). This strengthens A60's progression case in [the earlier theorem](prime-progression-obstruction-agent60.md), blob 5dafbba89f1a88f01d1872cc5df603de9136e526. All cycle lengths are permitted; primality is unnecessary.

## Theorem (sharp at every density)

Let P be a positive integer, let 1 <= n <= m <= P, and let A be a length-m arithmetic progression of generator step in Z/PZ. Let B run over n-element subsets and R run over forbidden relations on A x B of maximum degree at most one on B. Write T = A +_R B. The minimum possible |T| is exactly

- m-1, if n=1;
- m+n-3, if n>=2 and P>=m+n-1;
- P-2, if n>=2, P<m+n-1 and n<=2(P-m);
- P-1, if n>=2, P<m+n-1 and n>2(P-m).

These statements also hold for forbidden functions B -> A, because every degree-at-most-one relation may be extended to a function without increasing the sumset.

In particular the conjectured lower bound for n>=2 in this AP branch is valid under the substantially weaker threshold P>=m+n-1 instead of P>=m+2n. It may fail at P=m+n-2, for example whenever m>=n>=4. This does not contradict the original prime conjecture.

## Proof

By affine normalization take A=[0,m-1] in the cycle. For any proposed missing set C, the exact condition for some n-element B and degree-one R with T disjoint from C is that at least n windows A+b contain at most one member of C. Necessity follows since any pair yielding a member of C must be forbidden and each b has at most one forbidden a. Conversely choose any n of these shifts and forbid their unique hit, if present. In particular this counts distinct marked elements, not the number of representations of an individual missing sum across different shifts.

### Weighted-cycle lemma

Suppose |C|=s>=3, m>=3, 2<=n<=m and P-s<=m+n-4. Enumerate the marks cyclically and let g_i be the number of unmarked sites between consecutive marks, indices in Z/sZ. Put q=sum_i g_i=P-s, w_i=min(g_i,m-1), z_i=g_i-w_i, W=sum_i w_i, Z=sum_i z_i, and

    e_i=max(0,w_i+w_(i+1)-(m-2)).

There are exactly Z windows containing no mark: each is contained in exactly one gap and there are max(0,g_i-m+1)=z_i choices in that gap. The windows containing only the mark between gaps i,i+1 split their remaining m-1 positions into two nonnegative portions bounded by g_i,g_(i+1). The number of choices is precisely e_i, since the permissible left lengths run from m-1-w_(i+1) through w_i. This enumeration is injective: the start and unique mark fix the split. Every one-mark window is counted, also if m=P (in which case there are none). The total number of allowed shifts is Z+E, E=sum_i e_i.

Call a cyclic edge heavy if e_i>0 and let h be their number. Each contributes w_i+w_(i+1)-(m-2). If h=0, then Z=0 because any g_i>=m gives w_i=m-1 and a heavy incident edge; hence Z+E=0. If h=1, then E<=W-(m-2), giving Z+E<=q-m+2<=n-2. If h=2, the distinct edges of the simple s-cycle share at most one endpoint, of weight at most m-1. Thus E<=W+(m-1)-2(m-2), giving Z+E<=q-m+3<=n-1. If h>=3, every vertex contributes to at most two edges, so E<=2W-3(m-2). Consequently Z+E<=2q-3(m-2)<=2n-m-2<=n-2. All cases give strictly fewer than n shifts.

This last case avoids the earlier assumption s>=4, which was needed in A60's proof to exclude triangles by pairwise edge intersection. The lemma is kernel-checked for arbitrary s in the accompanying Lean file.

### High regime and sharpness

When P>=m+n-1, any putative |T|<=m+n-4 permits selecting s=P-m-n+4>=3 missing marks. They satisfy q=m+n-4. The lemma contradicts the existence of B. The only omitted n>=2, m<3 case is n=m=2; every b retains at least one pair, so |T|>=1=m+n-3.

For equality take B=[0,n-1]. The raw sumset is [0,m+n-2], with no modular collision because P>=m+n-1. Forbid the two extreme pairs (0,0) and (m-1,n-1), which have different B-coordinates and uniquely represent the endpoints. This leaves exactly m+n-3 sums.

### Low regime and sharpness

When P<m+n-1, any missing set of three marks has q=P-3<=m+n-5, so the lemma again contradicts n good shifts. If P<3 there cannot be three marks. If m=2, n=2 and P<m+n-1 then P=2 and every b retains a pair. Thus at most two elements can be missing throughout this regime.

For two distinct missing marks c,d, each is hit by exactly m shifts. Their sets of hitting shifts intersect in at least 2m-P shifts by inclusion-exclusion. B must avoid that intersection, so n<=2(P-m). If this inequality fails, at most one mark can be missing.

Conversely, if n<=2(P-m), let D=P-m>0. Because P<=m+n-2<=2m-2, 2D<=P. Choose C={0,D}. For each mark the shifts not hitting it are an interval of length D; the two intervals differ by D and are disjoint. Their union has 2D shifts, each hitting at most one mark. Choose any n of those shifts for B and forbid its hits. At least two marks disappear and by the lower bound exactly two disappear. If n>2D, forbid the hits of just one selected mark for any B, obtaining exactly P-1 sums. This also covers m=P. Finally, n=1 has precisely m-1 retained sums at the minimum by injectivity of translation. QED.

## Verification and relation to existing work

The proof of the arbitrary-size weighted-cycle lemma and the two scalar inequalities in the low-density argument is checked in [OuyangInterval3.lean.gz](../sims/OuyangInterval3.lean.gz), compressed Git blob c8cc1114050e3b180475d93f0710a6c6798bba18; decompressed Git blob 445f5079c7e104a962e619c172bfd6635573a832. Reproduce:

    gzip -dc sims/OuyangInterval3.lean.gz > /tmp/OuyangInterval3.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/OuyangInterval3.lean

Lean 4.36.0-rc2: exit 0. Named reports edge_sum_le_twice, two_edge_sum, sharp_gap_three, two_point_lower, two_point_construction use only propext, Classical.choice and Quot.sound (two_point_lower uses the first and last only). The gap encoding and explicit configurations are mathematical proofs above, not claimed end-to-end kernel statements. A60's list-sum lemmas were reused/adapted, with the three-or-more-heavy-edge argument added independently.

The argument confirms the mathematical AP-A branch of A60's exact manuscript; the theorem is stronger, since it is sharp at all densities including composite cyclic groups. The independent small-n and other branches are not asserted reviewed here. The exact unrestricted Conjecture 1.13 still requires the nonprogression cases. Independent review and external priority of this companion are pending; no original-problem count change.
