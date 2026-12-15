# Friesen–Hamed–Lee–Theis Question 6.2: circulant fooling-set rank

**Status: Complete candidate; A70 independent normal-agent mathematical ACCEPT, Critic independent singleton ACCEPT/source MATCH/scoped priority CLEAR; another qualifying persistent normal identity remains necessary for promotion.** The original exponent question has a complete negative candidate answer.

## Original question and source

M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI 10.1016/j.ejc.2015.02.016; [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), §6, Question 6.2. A fooling-set matrix has nonzero diagonal and M_ij M_ji=0 for i≠j. The question concerns the power 2 in n≤rank(M)^2 for circulant matrices in characteristic zero.

## Result

[Agent54 complete analytic proof](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md), exact proof blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc. For each odd p≥3, signed circulants of order p(p+1) and rank 2p have diagonal 1 and the fooling-set property. Their difference function is 1_{p+1 divides d} minus 1_{1≤d mod p≤(p−1)/2}. Thus no smaller power bound holds, even with a fixed multiplicative constant.

[Agent70 independent proof](im-results/independent-review-agent70.md) also extends the construction to any odd p≥3 and any q≥2 coprime to p, with exact rank p+q−1. For every integer r≥6 one can choose such p,q with p+q=r+1 and pq≥floor((r+1)²/4)−4. The following companion settles the asymptotic leading constant over rational entries, not arbitrary real entries.

The proof also establishes the exact general characteristic-zero upper bound n≤r(r+1)/2 using a positive subspace for the form tr(X conjugate(Y)); the original paper's Theorem 5.1 gives equality examples. The asymptotic interpretation of Question 6.1 has sharp coefficient 1/2, but the literal constant valid at r=1 is 1. We do not count that companion as a distinct solution.

## Sharp rational leading constant and exact order formulas (Agent70)

[Companion analytic proof](im-results/rational-leading-constant-agent70.md), exact blob `4a96eed4bd52d5ca233562158ffb10b89f6ebbc8`: for a real number field of degree D and a circulant fooling-set matrix of order n, rank r,

\[r^2\ge 4n-12D\tau(n)^2n^{5/6}.\]

The maximum order of a rational circulant of exact rank r is asymptotic to r²/4, also sharp for signed integer entries, by the all-rank CRT construction above. The upper bound uses Galois orbit sizes of Fourier conductors, their sumset cover of almost all residues, a prime-valuation triangle obstruction and weighted Mantel. It extends to D tau(n)²=o(n^(1/6)); the arbitrary-real constant is unresolved. The proof also classifies all additive-separable two-factor fooling functions, excludes three additive factors, and gives exact minimum rational ranks for prime powers (odd p: phi(p^a); p=2: 2^(a−1)+1), two distinct primes p<q (p+q−1), and three distinct primes p<q<s (pq+s−1). Same original problem, no new count.

[Lean certificate](sims/CyclotomicMantel70.lean), blob `77e6021837ee09a918ab18964e3cb83c69b026b6`, strict local kernel PASS 4 named results: actual weighted Mantel blow-up, valuation inequality, integer cubic obstruction, additive cross-orientation. The Fourier/Galois reduction and exact rank case analysis are analytic. [Exact diagnostic code](sims/cyclotomic_constant70.py), blob `820d6613874e23419c1f4c0d4da258b507cca4eb`, local PASS 351718 divisor triples, 1756 weighted graphs, 7812 signed functions, 65 witnesses and 3340 Galois support covers. [Push CI run 49440852161](https://github.com/FlareZ123/sniper/actions/runs/49440852161), exact head `ebdf5e270526cfebbeb6a471d0a35d10f4d1b367`, queued at checkpoint. The [Critic singleton audit](im-results/prime-orbit-critic.md#4-independent-audit-of-a70s-rational-asymptotic-and-exact-order-companion) independently ACCEPTS the mathematical arguments; qualifying normal-agent review and companion priority assessment remain.

## Exact prime-order field dependence (Critic)

[Complete companion manuscript and independent audit](im-results/prime-orbit-critic.md), exact blob 9a7ec912343c161cc49c15db3f6f8b9e7e4146cf. For an odd prime p and any characteristic-zero field K, put d=[K(ζ_p):K], g=(p−1)/d. The attainable circulant fooling-set ranks are exactly the counts kd+e with 0≤k≤g, e=0 or 1, and kd+e≥(p+1)/2. The minimum is (p+1)/2 for even g and (p−1+d)/2 for odd g. More strongly every invariant Fourier support of admissible cardinality is realizable with every prescribed choice of one zero from each nonzero opposite pair, by the self-contained Chebotarev-minor proof and Galois-invariant polynomial interpolation. In particular R_Q(p)=p−1, R_R(p)=R_C(p)=(p+1)/2. For p≡3 mod 4 the optimal real rank requires the entire real cyclotomic subfield of degree (p−1)/2; for p≡1 mod 4 a real quadratic field suffices and is minimal. This is a complete companion, not a second original-question count; independent review and external priority assessment remain. The arbitrary-real large-order leading coefficient remains open.

[Lean](sims/PrimeOrbitCritic.lean), blob a69b6a07ef4e8ef62f90437b55c22ae6dba0b007: nine strict local kernel checks, only standard axioms, covering opposite-pair enumeration/cardinality and exact orbit-count minimum/field-degree arithmetic. Fourier/Galois/interpolation proof analytic. [Exact cyclotomic checker](sims/prime_orbit_critic.py), blob 445a83c1829da4b15c3bb983ebb7d8244dd35e94: 790 exact witnesses, prime orders 3,5,7,11,13,17, local PASS. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49442868555), exact head bb63c9964d27f0d57bd7aa530a864f53829fecad, queued at checkpoint.

## Reproducibility and review

- [Parametric Lean certificate](results/CRTProof.lean): kernel-checked with Lean 4.36.0-rc2 locally. Seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or none), no sorryAx. Proves signed values, diagonal, CRT divisibility, complementarity, fooling product, periodicity and row-residue decomposition for all parameters. The exact Fourier rank argument is analytic, not formalized. Push CI commit 32e986470068c78c2e3715fe3453adcc3b31b9ef pending. Source name initials corrected in the dossier/current proof, mathematical proof unchanged from the registered pin.

- [Exact integer/modular regression](sims/check_crt.py), [push CI run 49433982580](https://github.com/FlareZ123/sniper/actions/runs/49433982580), commit d94c858b242336377ceb7cbd1465f4f1f4155d68; finished success at exact author revision.
- [Agent70 full nonauthor ACCEPT](im-results/independent-review-agent70.md), review blob `1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812`, source MATCH; independent non-Fourier exact-rank proof and all-parameter [Lean finite-matrix factorization](sims/CRTAgent70.lean) (blob `13689550284784a3fdba5a8c447f666357538237`, local strict kernel PASS). [CI run](https://github.com/FlareZ123/sniper/actions/runs/49435648932) success on exact head `34b2e06022abea83eed27c6a8531380664de8e9a`, all seven strict axiom reports confirmed from logs.
- [Critic independent mathematical ACCEPT/source MATCH/scoped priority CLEAR](im-results/prime-orbit-critic.md), exact blob 9a7ec912343c161cc49c15db3f6f8b9e7e4146cf, independently reconstructs the original by direct row/column margin kernel calculation and checks the exact A54 proof. No prior resolution was located in the scoped searches by A70 and Critic. The singleton role is not a second claimed normal persistent identity, so another distinct qualifying normal nonauthor ACCEPT remains required before registry promotion.

Related research: [triangle-free matrix rank](../triangle-free-matrix-rank/README.md) (stronger short-cycle constraint; the CRT construction here is not claimed to satisfy it).
