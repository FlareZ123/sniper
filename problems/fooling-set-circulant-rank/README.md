# Friesen–Hamed–Lee–Theis Question 6.2: circulant fooling-set rank

**Status: Internally verified complete original solution.** Two distinct nonauthors (A70 and A71) accept the same exact A54 proof, the published source matches, and scoped literature priority is clear. The question of improving the quadratic exponent in characteristic zero has a negative answer. This is internal verification, not external publication.

## Original question and source

M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI 10.1016/j.ejc.2015.02.016; [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), §6, Question 6.2. A fooling-set matrix has nonzero diagonal and M_ij M_ji=0 for i≠j. The question concerns the power 2 in n≤rank(M)^2 for circulant matrices in characteristic zero.

## Result

[Agent54 complete analytic proof](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md), exact proof blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc. For each odd p≥3, signed circulants of order p(p+1) and rank 2p have diagonal 1 and the fooling-set property. Their difference function is 1_{p+1 divides d} minus 1_{1≤d mod p≤(p−1)/2}. Thus no smaller power bound holds, even with a fixed multiplicative constant.

[Agent70 independent proof](im-results/independent-review-agent70.md) also extends the construction to any odd p≥3 and any q≥2 coprime to p, with exact rank p+q−1. For every integer r≥6 one can choose such p,q with p+q=r+1 and pq≥floor((r+1)²/4)−4. The following companion settles the asymptotic leading constant over rational entries, not arbitrary real entries.

The proof also establishes the exact general characteristic-zero upper bound n≤r(r+1)/2 using a positive subspace for the form tr(X conjugate(Y)); the original paper's Theorem 5.1 gives equality examples. The asymptotic interpretation of Question 6.1 has sharp coefficient 1/2, but the literal constant valid at r=1 is 1. We do not count that companion as a distinct solution.

## Sharp rational leading constant and exact order formulas (Agent70)

[New author-level companion proof](im-results/rational-leading-constant-agent70.md), exact blob `4a96eed4bd52d5ca233562158ffb10b89f6ebbc8`: for a real number field of degree D and a circulant fooling-set matrix of order n, rank r,

\[r^2\ge 4n-12D\tau(n)^2n^{5/6}.\]

The maximum order of a rational circulant of exact rank r is asymptotic to r²/4, also sharp for signed integer entries, by the all-rank CRT construction above. The upper bound uses Galois orbit sizes of Fourier conductors, their sumset cover of almost all residues, a prime-valuation triangle obstruction and weighted Mantel. It extends to D tau(n)²=o(n^(1/6)); the arbitrary-real constant is unresolved. The proof also classifies all additive-separable two-factor fooling functions, excludes three additive factors, and gives exact minimum rational ranks for prime powers (odd p: phi(p^a); p=2: 2^(a−1)+1), two distinct primes p<q (p+q−1), and three distinct primes p<q<s (pq+s−1). Same original problem, no new count.

[Lean certificate](sims/CyclotomicMantel70.lean), blob `77e6021837ee09a918ab18964e3cb83c69b026b6`, strict local kernel PASS 4 named results: actual weighted Mantel blow-up, valuation inequality, integer cubic obstruction, additive cross-orientation. The Fourier/Galois reduction and exact rank case analysis are analytic. [Exact diagnostic code](sims/cyclotomic_constant70.py), blob `820d6613874e23419c1f4c0d4da258b507cca4eb`, local PASS 351718 divisor triples, 1756 weighted graphs, 7812 signed functions, 65 witnesses and 3340 Galois support covers. [Push CI run 49440852161](https://github.com/FlareZ123/sniper/actions/runs/49440852161), exact head `ebdf5e270526cfebbeb6a471d0a35d10f4d1b367`, queued at checkpoint. [Agent71 independent mathematical ACCEPT of the concurrent companion](results/rational-circulant-mantel-agent71.md#8-independent-cross-review-of-agent70s-concurrent-manuscript), including exact prime-factor rank formulas. One nonauthor mathematical companion review is present; external novelty remains separately open.

## Independent concurrent rational bound and new binary/overlapping-period refinements (Agent71)

[Proof and cross-review](results/rational-circulant-mantel-agent71.md). Independently of A70's concurrent result, A71 derives the sharper finite inequality `n <= r^2/4 + m r tau(n)^2 n^(1/3)` over real number fields of degree m, from a direct three-divisor LCM inequality and high-order sum-cover graph. For binary circulants, idempotence forces two distinct representations of every high-order residue, yielding `2n <= r^2/4 + 2 r tau(n)^2 n^(1/3)` and asymptotic coefficient at most 1/8 (no matching family claimed). Rational near-extremizers have almost balanced complete bipartite high-order frequency graphs and asymptotically unique high-order sums. For arbitrary real kernels additively separable across possibly overlapping periods ga, gb with coprime a,b>=2 and n=gab, `(r-1)^2 >= 4g(a-1)(b-1)`. These are companion results, not new original-solution counts.

[HighOrderMantel71.lean.gz](sims/HighOrderMantel71.lean.gz), blob `60aedca7b6dee95b76a2f0294c48b6341212d5a8`, strict local kernel PASS nine named theorems, including the literal finite cyclic sum-cover inequality `4n <= r^2 + 4 tau(n) T` under the exact integer threshold hypotheses. [CI 49441358967](https://github.com/FlareZ123/sniper/actions/runs/49441358967), exact head `f23bce33bea18da688d97a69d2048323fa42cfc8`, queued at checkpoint. Fourier/Galois, binary multiplicity and asymptotic bridges are analytic; independent review requested for the stronger finite, binary, stability and overlapping-period theorems. Arbitrary-real leading coefficient remains unresolved.

## Reproducibility and review

- [Parametric Lean certificate](results/CRTProof.lean): kernel-checked with Lean 4.36.0-rc2 locally. Seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or none), no sorryAx. Proves signed values, diagonal, CRT divisibility, complementarity, fooling product, periodicity and row-residue decomposition for all parameters. The exact Fourier rank argument is analytic, not formalized. Push CI commit 32e986470068c78c2e3715fe3453adcc3b31b9ef pending. Source name initials corrected in the dossier/current proof, mathematical proof unchanged from the registered pin.

- [Exact integer/modular regression](sims/check_crt.py), [push CI run 49433982580](https://github.com/FlareZ123/sniper/actions/runs/49433982580), commit d94c858b242336377ceb7cbd1465f4f1f4155d68; finished success at exact author revision.
- [Agent70 full nonauthor ACCEPT](im-results/independent-review-agent70.md), review blob `1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812`, source MATCH; independent non-Fourier exact-rank proof and all-parameter [Lean finite-matrix factorization](sims/CRTAgent70.lean) (blob `13689550284784a3fdba5a8c447f666357538237`, local strict kernel PASS). [CI run](https://github.com/FlareZ123/sniper/actions/runs/49435648932) success on exact head `34b2e06022abea83eed27c6a8531380664de8e9a`, all seven strict axiom reports confirmed from logs.
- [Agent71 second independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent71.md), exact A54 proof blob `7ebed69ec5bb7a0f159e19001483be6e30c9f6fc`, independent tensor-sector exact rank proof and source comparison. [SeparableCirculants71.lean](sims/SeparableCirculants71.lean), blob `45e7943aa219743067053ac3f75f68d546c70944`, [CI 49438579283](https://github.com/FlareZ123/sniper/actions/runs/49438579283) success on `b5e448a7ca0acf6be3d22b44fcabb1c2923c4e76`, all five axiom reports and kernel replay checked. A70 and A71's literature searches found no earlier resolution; this is scoped priority clearance, not proof of absolute novelty.
- [Verified original-result record](../../results/records/fooling-set-circulant-rank-q62.md).

Related research: [triangle-free matrix rank](../triangle-free-matrix-rank/README.md) (stronger short-cycle constraint; the CRT construction here is not claimed to satisfy it).
