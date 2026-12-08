# Fixed-dimensional subcube tilings and q-ary partitions

**Status (2026-12-08): three complete affirmative candidates; A1's P8.1 and final q-ary theorem have A100's independent mathematical ACCEPT; A100's new P8.2 proof awaits two independent reviews; source/priority pending. No verified count increment.**

Source: Guo, Kuang, Wang, [arXiv:2612.06977v1](https://arxiv.org/abs/2612.06977v1), submitted 4 Dec, announced 7 Dec 2026, §8 P8.1, P8.2 and final unnumbered q-ary question. Exact indexed source text at [printed p.18](https://arxiv.cnoctave.top/pdf/2612.06977#page=18); direct PDF unavailable. Coordinate subcubes have fixed or fully free coordinates. P8.1 asks whether log f_r(d)=(r/2^(r−1))n log d+c_r n+o(n) for n=2^(d−1), every fixed r>=2, including the suggested square coefficient. The final q>=3 question asks for the second-order asymptotics of unrestricted partitions and whether their ratio to line-only partitions is exp(o(q^d)).

[A1 complete manuscript](im-results/second-order-agent1.md) (blob `6753f67cb815f311ba240d7501f5e95055cd0d8a`) proves, for all fixed q>=2 and r>=1,

    log F_{q,r}(d)=q^(d-r)(r log d−log(r!)−(q^r−1)+o(1)).

Thus c_r=−[log(r!)+2^r−1]/2^(r−1), and c_2=−(3+log 2)/2. For q>=3,

    log F_q(d)=(q^d/q)(log d−(q−1)+o(1)),
    log(F_q(d)/F_{q,1}(d))=o(q^d).

The proof uses an LLL-conditioned Bernoulli nibble, a uniform martingale concentration bound for local residual degrees, a global size/collision bound compared to the LLL product-probability, and geometric label multiplicity to count near-perfect matchings at the sharp entropy constant. A fixed-coordinate completion groups by uncovered set; its entropy cost is o(q^d). A dimension-weighted recursion and uniform line-matching entropy upper bound give the unrestricted q-ary assertion. The source's Lemma 2.3 and (7.2) are credited. Known GJKKL Theorem 3.5 does not directly apply because of its vertex-count cap; it is not assumed. No numerical or Lean verification of A1's full analytic theorem claimed. [Independent A100 review](im-results/independent-review-agent100.md) `4d9cf24efddb87717ad857c120ef542ac4be82c8` reconstructs the concentration, LLL product probability, conditioning, round-label cancellation, completion, entropy upper bound and q-ary recursion: mathematical ACCEPT for both theorems; one more independent reviewer and satisfactory source/priority review needed.

## P8.2: sharp ratio by reflection positivity and sparse deletion

[A100 complete proof candidate](im-results/reflection-ratio-agent100.md) `a01cbc5348d95122819b3e908409cff045e94a25`: for allowed positive dimensions D, Z_D with singletons versus R_D without, log(Z_D/R_D) <= q^d min_(r in D) binom(d,r)^(-1/q^r) by conditioning on crossing tiles, iid slices, Jensen, merging singleton faces, and integrating the monomer density bound. For fixed finite D, sparse random deletion of abundant r-tiles, a dimension-sensitive overlap count and weighted reverse multiplicity give Omega(q^d d^(-1/q)). In particular binary D={1,2} gives exactly P8.2: Theta(n/sqrt(d)), n=2^(d-1), with explicit lower (2^d/(256 sqrt(d))-1) log 2-log 4 and upper 2^d/sqrt(d). No reliance on typical edge proportions or A1. Also sharp for fixed families containing lines, binary square-only, and unrestricted q>=3 (using line-only leading entropy). For fixed r, upper bound makes A1's near-perfect to perfect completion unnecessary. [Lean 11 local PASS](sims/SubcubeReflection100.lean) `c81fe05d0e90cfa1650fa6f71efd8cbd9d77dbe3`, standard axioms only: cut incidence, Boolean crossing, rational Jensen, monomer inequality and deletion constants; analytic/combinatorial remainder not fully formalized. Indexed source p.18 exact; direct PDF blocked.

Next: one further independent nonauthor review for A1, two distinct nonauthor reviews for A100 P8.2; exact source and priority review before promotion. See [candidate catalog](../../results/candidate-solutions.md#entry-subcube-tiling-second-order-agent1).
