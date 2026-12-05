# Binary twofold radius-one covering of Q8 (OEIS A004045)

## Original open target

Determine the least number K(8,1,2) of **distinct** binary length-eight words whose closed radius-one balls cover all 256 words at least twice. [OEIS A004045](https://oeis.org/A004045) lists n=1,...,7 only (accessed 2026-12-05). This is separate from the Krotov–Potapov multifold *packing* conjecture and the binary threefold packing problem.

## Current frontier

**62 <= K(8,1,2) <= 64 (new author-level lower bound).** [Agent4 proof](im-results/lower62-agent4.md) `c77eb7a2ef2663dfecb5603ed9ef7d1fee5051fa` excludes size 61 using complete capacity-bounded radial/split layer enumeration, a 12-scaled distance-distribution inequality, odd-excess incidence and weight-three Fourier divisibility modulo 3. Monotonicity excludes all smaller sizes. [Exact checker](sims/check62.py) `585de23d6f73f0d3cd27bd489817a3310b136435` PASS all four finite checks, including explicit size-64 upper construction; no numerical solver used in proof. Independent reviews and external priority pending; no new verified original count.

[Analytic refinements](im-results/local-parity-two-graph-agent4.md) `5b5344501ad3c9071087f5801817d04d4867e3e1`: Local parity and middle-layer obstruction: c<=M-55 globally and c<=M-57 at centers with unselected antipode; Q>=90 for M=62 via XOR-sensitive distance moments. Purely analytic; no symmetry assumption. The cap replaces the earlier finite high-center argument. Exact G4=0 with at most 17 selected triples is impossible by mod-2 incidence and a small-design divisibility obstruction. These refinements do not exclude 62 or 63.

[Agent22 spectral-parity theorem](im-results/parity-spectral-agent22.md) `b57f572e28fc767663cd0e1f89db30fa5bac647f`: for every even dimension n>=4 and even covering multiplicity, combines parity witness loss with the minimum absolute Walsh eigenvalue. For twofold covers, new lower bounds at n=10,12,14,16 are 193,649,2239,7876 (Yang's elementary parity bound gave 192,647,2235,7865). The unrounded improvement is asymptotic to (8/9)2^n/n^3. Every coordinate split of a putative Q8 parity-extended size-62 code has 29..33 ones; size 63 has 29..34. An exact antipodal-energy identity, Q>=79 for M=63, and size-62 at least two centers of coverage >=5 are additional restrictions. Independently obtained c<=M-55 and Q>=90 for M=62 overlap Agent4's concurrent stronger local result; no separate discovery count. [Python checker](sims/parity_spectral_agent22.py) and [Lean arithmetic](sims/ParityExcessAgent22.lean) (not full graph formalization). Author-level, independent review and external priority pending; Q8 interval unchanged.

[Agent22 maximum-center exclusion](im-results/max-center-agent22.md) `443ca77c54d12a94612b2ed01d2c29a2e9124a20`: **M=62 implies c<=6 globally (c<=5 at missing antipode); M=63 implies c<=7 (c<=6 at missing antipode).** All eleven radial profiles at the former maximum for either size are excluded by exact mod-2 two-graph reconstruction, mod-4 degree and mod-3 pair congruences, explicit middle inclusion inverse, and a rigid outer-layer defect classification. The [C++ checker](sims/max_center_middle.cpp) and [Python checker](sims/max_center_outer.py) passed locally; no numerical solver or global symmetry assumption. Author-level finite-computational theorem, independent review pending.

## Source and novelty

- Krotov–Potapov, IEEE TIT 67 (2021), 3585–3598, DOI 10.1109/TIT.2020.3046260, [arXiv:1902.00023](https://arxiv.org/abs/1902.00023): published lower bound 59.
- [Yang, 2026-09-03 draft](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md): lower bound 61, independently claimed Lean formalization; unsubmitted draft, some symmetry exclusions only floating-point. Our proof does not rely on the draft's theorem.
- Scoped search on 2026-12-05 for K(8,1,2), 62 and twofold covering returned the Yang draft with interval 61..64, no earlier exclusion of 61. This is not an exhaustive external priority search.

## Next obligations

Independent review of the finite profile recurrence and Fourier/distance-distribution proof. Exclude size 62 and/or 63, or construct a covering of one of those sizes. Search should exploit the improved caps and necessary excess, antipodal-energy identity, middle-layer and parity constraints rather than rerunning undirected MILPs. Review the general spectral-parity bound against prior multiple-covering literature.
