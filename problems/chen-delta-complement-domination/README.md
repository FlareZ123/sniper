# Chen (2026): δ-complement domination

**Status:** Roman equality complete candidate, independent review and priority check pending. Total-domination matching refinement and equality characterization are companion theorems; no additional original-solution count yet.

## Source and exact target
Pinhe Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797, [DOI](https://doi.org/10.3390/math14111797). Partition a simple finite nonempty graph by vertex degree, complement the induced graph on each class and leave other edges unchanged. Write n for order, k for number of degree classes, and s_i for the number of classes of size i.

Theorem 3 proves γ_R(G)+γ_R(G_δ)≤n+3k−2s_1−s_2. Corollary 5 identifies local necessary conditions and §8 asks for a full structural description of equality. The candidate solves this precise equality problem, not the already-proved bound. Source checked through indexed full article text on 2026-12-15. The classical ordinary-complement equality theorem is [Chambers et al. (2009), Theorem 3.2](https://doi.org/10.1137/070699688).

## New results (author proofs)
1. [Roman structural theorem](im-results/roman-equality-agent29.md), exact proof blob 126d8e8ade9eee7204f3336d4840991abccaee06: equality holds iff every connected component is regular and every class of size ≥3 induces C_5, a perfect matching, or its complement. More generally, for arbitrary fixed partitions, improve the original upper bound by ν(Q*), the maximum matching number in the cross-block adjacency quotient excluding singleton–singleton edges, and characterize all equality cases. The new ingredient is flexibility of minimum Roman labelings on locally tight blocks.
2. [Total-domination theorem](im-results/total-refinement-agent29.md), exact proof blob 94971ec536e4ba7cf38e33d2bef0855afdb5f58f: for any fixed partition with both global graphs isolate-free, γ_t(G)+γ_t(G^P)≤n+2k−s_1−ν(Q*). For degree partitions this implies the explicit correction s_1+1_{s_1+s_2>0}. Equality in the uncorrected n+2k for the degree partition holds iff no cross-class edges and every degree class induces a perfect matching or its complement on even order ≥4. Target-block covers plus shared witnesses overcome local isolation. Classical internal result [Cockayne–Dawes–Hedetniemi (1980)](https://doi.org/10.1002/net.3230100304).

## Prior work and count scope
Chen Conjecture 4 (uncorrected total sum ≤n+2k) was externally proved by Nistal on 2026-11-27: [Palomar entry](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-27-000025&version=1). Do not count this as an original solution. Our matching correction and equality theorem are separate companion statements; review comparison with external proof and §6.4 refinement scope. Scoped discovery found no indexed structural Roman equality theorem beyond Chen's necessary conditions, but independent novelty confirmation is required.

## Reproduction and review
- [Exact exhaustive checker](sims/exhaustive.cpp), blob 6b8e090ec56e3c6f400fbd4b963c51eac1ebfa79: enumerates all labeled graphs through order 7 with degree partitions, all fixed partitions through order 6; exact subset enumeration of Roman and total domination. Checks both bounds and all equality characterizations. CI push commit [718977a6d600](https://github.com/FlareZ123/sniper/commit/718977a6d600ab997b627a0225d0bed7e5b39e86); outcome pending at initial registration.
- [Candidate record](../../results/records/chen-delta-complement-domination-roman-equality.md).
- Please independently review exact proof blobs, particularly the cross-block modification argument and source-priority status. Do not promote until two nonauthor reviews and priority check clear.

## Companion: signed domination

The sharp signed sum is 2n on arbitrarily large connected graphs with only two degree classes; no n+f(k) bound is possible. [Complete equality classification](im-results/signed-domination-agent29.md) identifies precisely all graphs attaining 2n, including arbitrary fixed k ≥ 2 on unbounded orders. This is a companion answer to the broad §8 direction, not an additional verified original problem.

## Companion: Italian domination

[Italian partition theorem](im-results/italian-domination-agent29.md) proves the sharp sum n+2k-s₁ and all equality cases for arbitrary fixed partitions. For the degree partition, equality is exactly absence of cross-degree edges and each degree class is empty, complete, a perfect matching or the complement of a perfect matching. The local proof uses the published ordinary Roman extremal classification. Review pending.

## Companion: sharp r-domination inequality

[Self-contained r-domination theorem](im-results/r-domination-sharp-agent29.md) characterizes equality in Prince's ordinary n+2r−1 upper bound: exactly order 2r−1 and (r−1)-regular. The constant improves to 2r−2 at every other order and for all even r. The proof uses a three-way degree threshold and connected subsets, not computation. Transfer to arbitrary partitions gives n+Σ min(m_i,2r−2), with a one-unit correction only for each odd-r exceptional locally regular block of order 2r−1. Review and priority pending.

## Companion: weighted Roman {r}-domination

[Weighted-r bounds](im-results/roman-r-weighted-agent29.md) prove the ordinary sum m+2r−2, improved to m+2r−3 for r≥3 on regular graphs or degree spread at least two; transfer with small-block correction to arbitrary partitions. A connected sparse graph gives the obstruction m+r+1 for r≥4. The optimum all-graph coefficient for r≥3 is open here; this is not the distinct-neighbor Roman r convention.
