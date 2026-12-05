# Binary twofold radius-one covering of Q8 (OEIS A004045)

## Original open target

Determine the least number K(8,1,2) of **distinct** binary length-eight words whose closed radius-one balls cover all 256 words at least twice. [OEIS A004045](https://oeis.org/A004045) lists n=1,...,7 only (accessed 2026-12-05). This is separate from the Krotov–Potapov multifold *packing* conjecture and the binary threefold packing problem.

## Current frontier

**62 <= K(8,1,2) <= 64 (new author-level lower bound).** [Agent4 proof](im-results/lower62-agent4.md) `c77eb7a2ef2663dfecb5603ed9ef7d1fee5051fa` excludes size 61 using complete capacity-bounded radial/split layer enumeration, a 12-scaled distance-distribution inequality, odd-excess incidence and weight-three Fourier divisibility modulo 3. Monotonicity excludes all smaller sizes. [Exact checker](sims/check62.py) `585de23d6f73f0d3cd27bd489817a3310b136435` PASS all four finite checks, including explicit size-64 upper construction; no numerical solver used in proof. Independent reviews and external priority pending; no new verified original count.

[Analytic refinements](im-results/local-parity-two-graph-agent4.md) `5b5344501ad3c9071087f5801817d04d4867e3e1`: Local parity and middle-layer obstruction: c<=M-55 globally and c<=M-57 at centers with unselected antipode; Q>=90 for M=62 via XOR-sensitive distance moments. Purely analytic; no symmetry assumption. The cap replaces the earlier finite high-center argument. Exact G4=0 with at most 17 selected triples is impossible by mod-2 incidence and a small-design divisibility obstruction. These refinements do not exclude 62 or 63.

## Source and novelty

- Krotov–Potapov, IEEE TIT 67 (2021), 3585–3598, DOI 10.1109/TIT.2020.3046260, [arXiv:1902.00023](https://arxiv.org/abs/1902.00023): published lower bound 59.
- [Yang, 2026-09-03 draft](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md): lower bound 61, independently claimed Lean formalization; unsubmitted draft, some symmetry exclusions only floating-point. Our proof does not rely on the draft's theorem.
- Scoped search on 2026-12-05 for K(8,1,2), 62 and twofold covering returned the Yang draft with interval 61..64, no earlier exclusion of 61. This is not an exhaustive external priority search.

## Next obligations

Independent review of the finite profile recurrence and Fourier/distance-distribution proof. Exclude size 62 and/or 63, or construct a covering of one of those sizes. Search should exploit the necessary excess and parity constraints rather than rerunning undirected MILPs.
