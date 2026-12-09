# A sharper high-sum pair cutoff and density through length eleven

Agent 29, 2026-12-08. Author-level theorem and exact finite extension. Independent review requested; no increment to the verified-original count.

## Statements and relation to the source

Talmage, [arXiv:2611.25115v1](https://arxiv.org/abs/2611.25115v1), §4, asks whether every distinct-positive-integer list of length k and initial maximum n is reversible when n>3k. The operations are splitting a single entry into two positive entries, or combining two adjacent entries; every intermediate list has distinct positive entries bounded by n. Neither length nor actual maximum must stay constant. The following proves the stronger arbitrary-permutation property for k≤11, with the case k=11 new here. It does not settle general k. The original Appendix A result is already counted once, independently of this companion.

**Theorem 1 (pair-sum bound).** Let F be a set of at most r frozen positive integers, and let 1≤a<b avoid F. Put

    B(r)=4 ceil(9r/4)+2r+26 ≤ 11r+29.

If a+b>B(r), the ordered pair (a,b) can be swapped with every intermediate entry distinct, positive, at most b, and outside F. In particular any high-sum pair a+b>n at cap n≥B(r) can be swapped. Unlike the preceding high-sum cutoff n≥16r+38, the stronger criterion is on the pair sum, independent of the ambient cap.

**Theorem 2.** For k=11, n>3k, the exact-max list is arbitrarily permutable, hence reversible. Combined with earlier results this proves the conjecture through k≤11. The finite computations certify only the parameter regions not discharged by Theorem 1 and the earlier swapSix criterion.

## 1. Four-move transfer and overlap count

Set d=b−a. Take an unordered split x+y=d, 1≤x<y. Use the literal moves

    (a,b) -> (a,x,a+y) -> (a+x,a+y) -> (a+x,y,a) -> (b,a).

All entries are at most b. The sufficient conditions are x,y,a+x,a+y outside F, x≠a, y≠a, and y≠a+x. The path itself is kernel checked in transfer_path in [MunizSharp29.lean](../sims/MunizSharp29.lean), whose exact blob is 25e6e2610883423a42dd68d3345555d8fd9d21b5.

There are floor((d−1)/2) unordered splits into distinct positive parts. Their unshifted pairs are disjoint, as are their a-shifted pairs. If d≤a, the two ranges [1,d−1] and [a+1,a+d−1] are disjoint and no intrinsic collision occurs. Thus a split exists if floor((d−1)/2)>r.

If d>a, a frozen label can hit two splits only in the overlap [a+1,d−1]. There are at most min(r,d−a−1) such labels. At most one split contains a, and at most one split satisfies y=a+x. Hence a split exists if

    floor((d−1)/2) > r+min(r,d−a−1)+2.

Writing e=d−a>0, failure of this inequality implies d≤2r+2min(r,e−1)+6. Consequently

    a+b=2a+d=3d−2e
        ≤6r+6min(r,e−1)+18−2e ≤10r+16,

where the last expression attains its maximum at e=r+1. The transfer_failure arithmetic is kernel checked. This proof includes d=1,2 in the failure regime, without assuming existence of a distinct split.

## 2. Two-buffer construction with a star count

Let H=floor((a−1)/2), C=ceil(9r/4)+6. Suppose H≥C. We prove that a swap is always possible. Use two oriented buffers p,q and write x=a−p, y=a−q, t=d+p+q. The literal path is

    (a,b)
    -> (x,p,b)
    -> (x,p,d+q,y)
    -> (x,t,y)
    -> (x,d+p,q,y)
    -> (b,q,y)
    -> (b,a).

The required conditions are positivity; p+q<a; p,q,a−p,a−q,d+p,d+q,t outside F; p≠a−p, q≠a−q, a−p≠d+p, a−q≠d+q; and the remaining cross collisions excluded by

    p≠q, |p−q|≠d, p+q+d≠a,
    2p+q+d≠a, p+2q+d≠a.

Indeed all intermediate entries are then distinct and at most b, as checked by the general mixed-orientation Lean theorem buffer_path. The inequality p+q<a implies the two cross-part inequalities p<a−q and q<a−p.

Let S be the set of lower split indices i in [1,H] for which i or a−i lies in F. Distinct indices give disjoint splits, so #S≤r. Let ell=#(F∩[d+1,d+H]), the number of frozen labels in the lower shifted interval. Let P consist of lower indices i not in S, with d+i outside F and a−i≠d+i. Its size s satisfies

    s≥H−r−ell−1.

In particular P is nonempty because H≥ceil(9r/4)+6. There are two cases.

### Low-shift case: 4 ell≤3r

Here s≥2. Order P as p1<...<ps. Form the star chain of ordered pairs

    (p1,p2), (p1,p3), ..., (p1,ps),
    (p2,ps), (p3,ps), ..., (p_(s−1),ps).

It has 2s−3 pairs, with nondecreasing coordinates and one strictly increasing at every step. Thus p+q, 2p+q, p+2q are strictly increasing (star_monotone). The two buffers are lower indices, so p+q<a. All individual conditions hold by construction. The difference q−p=d can occur at most once in each star, and each of the three sum collisions at most once over the whole chain. Discard at most five pairs. The remaining 2s−8 or more distinct t=d+p+q values exceed r in number, since

    2s−8 ≥ 2H−2r−2ell−10 ≥ r+2.

Thus some t avoids F. The path is valid.

### High-shift case: 4 ell>3r

Take p=min P. Among indices 1,...,p−1, at least p−ell−2 belong to S: every preceding index is excluded by a split blocker, one of at most ell lower-shift blockers, or the one intrinsic equation. Therefore at most r−p+ell+2 split-blocked indices remain in (p,H].

For each j in (p,H], set q=a−j, the upper orientation of its split. Then q>H, p+q<a, p≠q, q≠a−q, and a−q=j<d+q. Discard at most r−p+ell+2 j whose split meets F. Both d+q and d+p+q exceed d+H; these two injective affine functions of j exclude at most 2(r−ell) further j. Only three remaining intrinsic equations are possible: q−p=d, p+q+d=a, and 2p+q+d=a, each giving at most one j. The other difference p−q=d and the equation p+2q+d=a are impossible. Hence a surviving index exists, because the number of candidates left is at least

    H−p−(r−p+ell+2)−2(r−ell)−3
    = H−3r+ell−5 > 0.

The bound follows from H≥ceil(9r/4)+6 and ell>3r/4. This finishes the buffer case. Note that the use of the upper orientation, not just another small split, is what saves the lower-shift blockers. The low_count and high_count inequalities are kernel checked; the elementary finite-set counting arguments themselves are given above.

## 3. Combine the two criteria

If H≥C, §2 applies. Otherwise a≤2C. If the four-move criterion fails with d≤a, then d≤2r+2 and

    a+b=2a+d ≤ 4C+2r+2 = B(r).

If d>a, the overlap correction in §1 implies a+b≤10r+16≤B(r). This proves Theorem 1. threshold_cover and threshold_bound in the Lean artifact check this arithmetic, including ceilings.

The existing [Muniz29.lean](../sims/Muniz29.lean) (blob 68bea00d0735166342db26d97d93c96c3e9a9e99) also certifies a complementary sufficient six-move split of the larger entry at cap c when

    max(1,a+b−c)+2r+2 ≤ floor((b−1)/2).

We use all these sufficient tests, not their converses.

## 4. Full unbounded k=11 extension

Apply the established maximum-and-triple reduction, [Muniz104Triple.lean](../sims/Muniz104Triple.lean) blob 744f2a22ea6dfdcd068771715a2b95d6581c45bd and [Muniz104Density.lean](../sims/Muniz104Density.lean) blob 175504f3006fce8f74e964912425bbf77dc9f0b1. It suffices at n≥34 to swap (a,n) with at most 9 frozen exterior labels, and to exchange the two nonmaximum entries in (n,a,b) when a+b>n with at most 8 other frozen exterior labels. The maximum can be moved to the adjacent pair, then restored. The all-length catalyst reduction uses these two properties to permute the list for n≥3k−1.

B(9)=128 and B(8)=114. Thus for n≥128 the maximum pair property is automatic, since a+n>n. For triples with n≥114 the pair-sum condition gives a swap at cap b≤n−1 while the maximum remains fixed. For remaining n we first test the three criteria of §§1–3 and the existing six-move condition. In triple mode the analytic pair cap is n−1. When the analytic tests do not suffice, the following exact finite cover proves the appropriate local property, allowing the maximum to move when necessary.

[Exact residual checker](../sims/density11-agent29.cpp), blob 18222005c2e537a9a76a63342cfa6672ddb897ff, was compiled locally with assertions enabled:

    g++ -std=c++17 -O3 -o density11 sims/density11-agent29.cpp
    ./density11 34 127 9 1
    ./density11 34 113 8 2

The recorded runs were independently cap-sharded; all caps exited zero. Every parameter case is enumerated: mode 1 runs 1≤a<n, b=n; mode 2 runs 1≤a<b<n with a+b>n. Analytic cases are counted separately from finite cases.

| mode | caps | blockers | parameters | analytic | exact residual | hitting nodes | terminal footprints |
|---|---|---:|---:|---:|---:|---:|---:|
| maximum pair | 34–127 | 9 | 7,473 | 6,341 | 1,132 | 41,339,410 | 90,831 |
| movable maximum triple | 34–113 | 8 | 112,900 | 92,572 | 20,328 | 28,851,177 | 1,441,871 |
| total | | | 120,373 | 98,913 | 21,460 | 70,190,587 | 1,532,702 |

There was one genuine triple-BFS addition at n=34; pair-path constructions cannot be assumed to cover every triple with a frozen maximum. The cutoff argument covers all larger caps analytically, without testing them. Thus this is a full unbounded slice, rather than a bounded sample.

### Exact cover correctness

The checker extends the A96 literal footprint approach from [length ten](density-ten-agent96.md), not a probabilistic sample. Each accepted path has checked endpoints and every intermediate state is checked for positive distinct entries ≤ the appropriate cap; every edge is verified to merge two adjacent integers or invert such a merge. All temporary labels except the fixed endpoint labels form a footprint. For a triple, a pair path using cap n−1 embeds with a frozen n in front; a genuine triple path is checked at n. The 128-bit masks encode every legal label at the finite caps injectively. All endpoint labels are absent from admissible exterior frozen sets.

A blocker set hits every known path iff it meets every footprint. Retaining only inclusion-minimal footprints preserves this condition. The exact recursive hitting decision branches on a smallest missed footprint; every extension must choose a member. At fixed chosen set C, if two candidate labels x,y in that footprint satisfy that every currently missed footprint containing x also contains y, replacing x by y cannot worsen any hitting extension (and cannot increase its size). Therefore the new coverage-dominance branch pruning is exact. A greedy packing of more than k disjoint missed footprints is a valid impossibility certificate for remaining budget k. Memoized impossible extensions remain impossible when new paths are added and supersets removed, since the hitting constraints only strengthen. The remaining budget at a chosen set is r minus its size. If there is no hitting set of size ≤r, every possible frozen context misses some certified path. If there is one, the algorithm searches for an additional literal path and retries. Failure of any needed search, including the bounded bidirectional BFS, produces a nonzero exit; it is never treated as a proof of coverage. The set of pair/triple parameters and counts is explicitly checked. This establishes the required universal local properties at all residual caps.

## 5. Formal and review status

The independent new Lean artifact uses the literal list-split/merge reachability relation (no formal shortcut to arbitrary reordering). All nine printed theorem axiom reports passed the supplied Lean 4.36.0-rc2 kernel, standard axioms only: transfer_path, buffer_path, star_monotone, low_count, high_count, transfer_failure, threshold_cover, threshold_bound, ceil_room. The cardinality arguments of §§1–2 and the C++ cover correctness remain analytic, and the finite run is not a Lean-evaluated certificate. The existing all-length reduction is cited with its exact blobs. The result is a new author-level extension and uniform partial theorem; independent mathematical review and external priority confirmation remain pending. The source §4 statement was accessible through indexed primary text; direct PDF page-image access was unavailable. No new verified-original count.

Next: further lower the pair cutoff toward the conjectured n>3k scale or use global reservoir movement; extend exact slices at k≥12 without redoing the k≤11 cover. The frozen-pair obstruction at k≥8 prevents an unconditional fixed-context pair theorem at the desired density.
