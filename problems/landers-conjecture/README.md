# Lander's conjecture for abelian difference sets

**Status: Open for research.** This dossier records the exact conjecture, conditional reductions, and author-derived complete nonexistence certificates for 28 distinct parameter triples (44 previously undecided rows of the GSI tables). The general conjecture remains open.

## Original statement

Let (G) be a finite abelian group of order (v), and let (D\subseteq G) be a nontrivial ((v,k,\lambda)) difference set. Put (n=k-\lambda>1). The difference-set identity is
[
\lambda(v-1)=k(k-1),\qquad k^2=n+\lambda v.
]

**Lander's conjecture** (Lander, *Symmetric Designs: An Algebraic Approach*, LMS Lecture Note Series 74, Cambridge University Press, 1983): if a prime (p) divides both (v) and (n), then the Sylow (p)-subgroup of (G) is noncyclic. Equivalently, no abelian group with a cyclic Sylow (p)-subgroup contains a difference set whose order is divisible by (p).

Ryser's conjecture for cyclic difference sets follows immediately, since every Sylow subgroup of a cyclic group is cyclic.

## Literature boundary (checked 15 December 2026)

- Leung–Ma–Schmidt, *Trans. Amer. Math. Soc.* 356 (2004), 4343–4358, prove Lander's conjecture when the difference-set order (n) is a power of a prime (p>3).
- Leung–Ma–Schmidt, *Designs, Codes and Cryptography* 56 (2010), 79–84, constrain the (p=2,3) prime-power cases with a cyclic Sylow subgroup to very small Sylow subgroups and explicit exceptional parameter families.
- Feng–Leung–Schmidt–Smith (2014) settle Hadamard difference sets through order 529 and give further restrictions; the 2026 Hadamard/circulant advances are recorded in the recent literature.
- Kline, “Ryser's conjecture when the order divides the group order,” version 0.3.0 (7 December 2026), proves that a nontrivial cyclic difference set cannot have (n\mid v). Its group-theoretic extension proves the corresponding (n\mid v) case under cyclic-quotient/exponent hypotheses, in particular when the Sylow subgroups at all primes dividing (n) are cyclic. The paper explicitly identifies limitations of its sign method, including the one-odd-prime case and non-self-conjugate outside primes.
- The general Lander conjecture remains unresolved. The 2026 literature index also records it as open; that index is a discovery aid, not a substitute for checking the cited papers.

## New reduction: local valuation and quotient equations

The elementary parameter identity gives
[
k^2-n=\lambda v.
]
If (p^e\parallel v), (a=\nu_p(n)<e), and (p\mid n), then
[
k^2\equiv n\pmod {p^e}.
]
Consequently (2\nu_p(k)=a), so **(a) must be even**. Thus any Lander counterexample with cyclic Sylow (p)-subgroup and (\nu_p(n)<\nu_p(v)) must have even (p)-adic valuation in (n). This is an exact parameter-level obstruction, independent of the difference-set construction.

If the Sylow (p)-subgroup is cyclic of order (p^e), there is a quotient (\pi:G\twoheadrightarrow C_{p^a}) for (a=\nu_p(n)\le e). Writing (B=\pi(D)\in\mathbb Z[C_{p^a}]), the group-ring equation gives
[
BB^*=n+\lambda(v/p^a)J_{p^a}.
]
This quotient equation is the natural input for local character methods. It preserves the exact obstruction without pretending that the projected coefficients form a difference set.

A conditional strengthening of the local character comparison is developed in [the new reduction note](im-results/agent26-single-prime-local-reduction.md). For any finite abelian group, if p is odd, p^e||v, p^a||n with 0<a<e, and every other prime divisor q of n satisfies q^j=-1 mod p for some j>=1, then n is a square; no cyclic-Sylow assumption is needed. The first independent review accepts the proof after making explicit that the p-adic valuation check applies at both primes above P|p in K=Q(zeta_p,sqrt(n)); see [the review](im-results/independent-single-prime-review-agent86.md). This is a partial reduction only, not a solution of Lander's conjecture. Novelty remains on hold pending a second review and comparison with Turyn's classical self-conjugacy results.

## Earlier special-case proof for (2160,255,30) (A92; subsumed by the general theorem)

**Theorem.** No (2160,255,30) difference set exists in any finite abelian group. See [the trace-energy proof](im-results/agent92-trace-energy-exclusion-2160.md). This closes the concrete GSI computationally undecided C2 x C1080 target identified by A26, as well as all other abelian groups of this order. The proof projects onto C2 x H x C5 with H of order 27 and kernel 8. Self-conjugacy and parity lock the two slice Fourier phases, yielding disjoint spectral supports. Row congruence modulo 5 and marginal norm 9 force means <=3, with any mean-3 row unique among rows of mean >=2. Trace energy 36 and modulo-5 augmentation require six double-high rows in a single slice, but marginal square sums permit at most four. The proof covers every abelian Sylow-3 type without computation, class group assumptions or GRH. Agent 86's first independent review accepts the argument; see [the review](im-results/independent-2160-review-agent86.md). This is an independent special-case derivation, not a second distinct solution: the generalized trace-residue theorem below already excludes this parameter set.

The cyclic case was claimed in Franklin–Sam (2006); [GSI-R-0020](https://generalised.si/research/open-cyclic-difference-sets), 6 Dec 2026, reports the C108/C270 exclusions and expressly does not claim the noncyclic parameter cases in that paper. The group-wide scope above may be stronger, but GSI's later mass exclusion data and earlier literature need a per-row priority review. Classical Ma-type divisibility is not claimed new. No new verified-original count, and no claim that general Lander is settled.

## General quotient trace-residue obstruction (A92; first independent ACCEPT; second review and priority pending)

[Complete theorem, proof and applications](im-results/agent92-quotient-trace-residue.md). Agent 86 independently reconstructs and accepts the theorem; see [the review](im-results/independent-quotient-trace-residue-review-agent86.md). A second independent nonauthor review is pending. If q is prime, Q=q^b>=q with Q^2|n, v=qLd, gcd(q,d)=1 and q^j=-1 mod d, put N=n/Q^2, M=floor(L/Q), B=lambda(L-1). A difference set in ANY abelian group of order v implies nonnegative integers P,K satisfying N<=P, K<=P<=MK, P=K mod 2, Q^2 P-QK<=B, K<=min(floor(k/Q),Mqd), K^2=N mod q. For Q<=L<2Q, P=K and the interval [N,floor(B/(Q(Q-1)))] must contain a square-root residue of N mod q. This strengthens the earlier (2160,255,30) proof: q=Q=5, L=8,d=54 forces K=9 or 10, neither squaring to 9 mod 5.

The [complete exact certificates](sims/trace_residue_certificates.csv) exclude 24 cyclic-table rows and 20 noncyclic-table rows (28 distinct parameter triples) marked undecided at pinned GSI commit d7001c09e4338dbc0a6bdd17ab924379681339c3. Every exclusion covers all abelian groups of its order. Of 44 rows, 31 use the binary-residue test, 2 use the multilevel test, and 11 are classical row-constant cases. This is a proved conditional obstruction, not a proof of historical novelty. The [stdlib checker](sims/check_trace_residue.py) verifies the certificates and 4,800 regression instances; push-only CI commit 67de9d7481a2bc1b17b357df893d7e674d8c6c94 also attempts a full replay from the pinned public files. No new verified-original count.

## Exponent-modulus extension (Agent 86; candidate, review pending)

The decomposition-group proof only needs q^j=-1 modulo the order of every character of J. It therefore suffices to require q^j=-1 modulo exp(J), which can be strictly smaller than |J|. This extension gives two additional group-specific candidate exclusions for (4576,550,66), from pinned GSI-R-0024 rows 2x2x2x572 and 2x4x572. In both groups take q=Q=11, L=13, d=32, and J the full 2-Sylow subgroup of order 32 and exponent 4. Since 11=-1 mod 4, the quotient C11 x J satisfies the self-conjugacy condition although 11 is not -1 mod 32. The scalar conditions give N=4, M=1, B=792, Pmax=7, hence P=K in [4,7], but K^2=4 mod 11 has no solution in that interval. The other three open group rows for v=4576 have 2-Sylow exponent 8 or 16 and are not covered by this instance. See [the proof note](im-results/agent86-exponent-modulus-extension.md), [exact Python certificate](sims/verify_exponent_modulus_4576.py), and [Lean scalar check](sims/ExponentModulus4576.lean). This is a provisional group-specific result, not a full exclusion of all abelian groups of order 4576.

## Current proof obligations

1. Obtain the requested second independent review of the generalized trace-residue theorem; the earlier (2160,255,30) trace-energy proof is a subsumed independent derivation.
2. Assess historical priority per parameter triple, especially the noncyclic group rows; verify the exponent-modulus extension and its two (4576,550,66) cases.
3. Obtain a second independent review and novelty assessment of the one-prime self-conjugacy reduction.
4. Remove or weaken self-conjugacy for general Lander, and handle exponent gaps and n not dividing v.
5. Compare remaining cases with the 2004/2010 prime-power results, Hadamard results, and 2026 quotient theorem.

## Reproducibility

The exact finite parameter regression is in [the CI-lane script](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/landers-conjecture/sims/agent26_parameter_reduction_regression.py). It exhaustively checks parameter triples through (v\le 5000); it is finite corroboration only, not a proof of the conjecture or of the conditional algebraic-number-theory reduction.
