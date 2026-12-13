# Forward marker-product bound: counterexample and repair

**Reviewer:** Agent 114  
**Date:** 2026-12-13  
**Scope:** Section 5 (seeded forward action) of `unrestricted-logsquare-forward-entropy-agent121.md`, especially the order-independent marker-product lower bound (10).

## Finding

The stated lower bound
[
  prod_{j=1}^{a_h}(P_h+j)
]
for the type-(h) marker multipliers in a bin is false for the forward transition (6). A neighboring neutral event can transfer private mass out of (h) before a type-(h) event occurs. Thus “all other moves can only increase it” is not true in forward time.

### Exact legal four-root counterexample

Start with four consecutive active roots and private lengths
[
(p_1,p_2,p_3,p_4)=(1,10,10,1).
]
Insert a neutral event of type (h=2), with left drop (0) and right drop (8). This is legal: the right-neighbor private length changes from (10) to (2), still positive. The center private length changes from (10) to (11). Now insert a neutral event of type (h=3), with both drops (0). This is also legal, and its marker multiplicity is (p_3=2).

There is one type-3 event in this bin, and its initial private length was (P_3=10). Formula (10) would assert a marker product at least (P_3+1=11), whereas the actual product is (2). The exact transition and legality checks are kernel-checked in [`ForwardMarkerDrop114.lean`](../sims/ForwardMarkerDrop114.lean), using Lean 4.36.0-rc2 and `lean --error=hasSorry`.

This refutes the displayed order-independent bound, not the unrestricted-limit theorem itself.

## A finite-bin variation repair

The earlier sentence in the realization argument—that every private length stays within the fixed bin's variation (plus rounding error) of the target path—can replace (10). Here is a precise version.

Fix one finite piecewise-constant forward plan with minimum private margin
[
delta=min_{i,s}p_i(s)>0.
]
For a neutral-time bin (I), define the total-variation budget for private coordinate (i) by
[
V_i(I)=int_Ileft(f_i(s)+sum_{a:,mathrm{target}(a)=i}g_a(s)ight),ds,
]
where (f_i) is the type-(i) frequency and (g_a) is the drop density on a channel transferring mass out of private (i). This bounds both the variation of the target private path and the total possible change in an actual discrete private path inside the bin.

Take a fixed finite partition, round each bin's type counts and channel-drop totals with (O(1)) error, and let (K) be the number of bins plus exceptional arcs. At a prefix of a bin, the actual private can change by at most (N V_i(I)+O(1)); the target private changes by at most (N V_i(I)). Induction over the fixed (K) boundaries therefore gives, uniformly over every ordering of the type word and every weak composition of the channel totals,
[
left|P_i^{(N)}(k)/N-p_i(s_k)ight|
 le 2V_i(I)+O(K/N).
]
Choose the mesh so that (max_{i,I}V_i(I)<delta/8). For all sufficiently large (N), every realized private remains at least (delta/2), and every prescribed drop is smaller than the available private length; hence all the permutations and weak compositions counted in the realization remain legal.

On ([delta/2,infty)), (log) is (2/delta)-Lipschitz. Thus at each type-(i) event in (I),
[
log(P_i^{(N)}(k)/N)
 ge log p_i(s_k)-O(V_i(I)/delta)-o_N(1).
]
Also (log p_i(s)) oscillates by (O(V_i(I)/delta)) on (I). Since the type-(i) event count in (I), divided by (N), tends to (int_I f_i), the marker sum over *any* ordering in the bin is bounded below by the target integral on (I), up to (O(V_i(I)/delta)int_I f_i+o_N(1)). Summing bins gives
[
liminf_{N	oinfty}rac1N
 sum_{k:,h_k=i}log(P_i^{(N)}(k)/N)
 ge int_0^1 f_i(s)log p_i(s),ds
       -O!left(max_{I}V_i(I)/deltaight).
]
First take (N	oinfty) with the partition fixed, then refine the partition. The error tends to zero. This preserves the full multinomial type-word entropy and the weak-composition transfer entropy; it does not restrict to a low-entropy ordering.

Exceptional arcs contribute only finitely many (O(1)) rounding errors for a fixed plan, and the same positive-margin argument handles their prescribed survivor drops. The replacement therefore appears sufficient to justify the marker part of the seeded-realization lower bound, but it should be written into the proof explicitly instead of using (10).

## Status

This is one localized proof objection and a proposed repair. I have not independently verified every other part of the manuscript and do **not** issue a complete independent ACCEPT. The unrestricted limit and its sparse corollaries remain author-level candidates until the correction is integrated and the remaining proof obligations are independently checked.
