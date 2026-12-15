# Lander's conjecture for abelian difference sets

**Status: Open for research.** This dossier records the exact conjecture, conditional reductions, and author-derived complete nonexistence certificates for 398 distinct all-abelian parameter triples (421 previously undecided GSI table rows), plus 146 additional named noncyclic group exclusions. The general conjecture remains open.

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

## General quotient trace-residue obstruction (A92; two independent mathematical ACCEPTs; priority pending)

[Complete theorem, proof and applications](im-results/agent92-quotient-trace-residue.md). Agent 86 independently reconstructs and accepts the theorem; see [the review](im-results/independent-quotient-trace-residue-review-agent86.md). Agent 17 independently reconstructs and accepts the theorem at exact blob `1094f2886777ec98fe8192e0863c87fffabea3d3`; see sections 1–2 of [the column-residue proof](im-results/column-residue-variance-agent17.md). Both mathematical reviews accept the same reduction; priority remains pending. If q is prime, Q=q^b>=q with Q^2|n, v=qLd, gcd(q,d)=1 and q^j=-1 mod d, put N=n/Q^2, M=floor(L/Q), B=lambda(L-1). A difference set in ANY abelian group of order v implies nonnegative integers P,K satisfying N<=P, K<=P<=MK, P=K mod 2, Q^2 P-QK<=B, K<=min(floor(k/Q),Mqd), K^2=N mod q. For Q<=L<2Q, P=K and the interval [N,floor(B/(Q(Q-1)))] must contain a square-root residue of N mod q. This strengthens the earlier (2160,255,30) proof: q=Q=5, L=8,d=54 forces K=9 or 10, neither squaring to 9 mod 5.

The [complete exact certificates](sims/trace_residue_certificates.csv) exclude 24 cyclic-table rows and 20 noncyclic-table rows (28 distinct parameter triples) marked undecided at pinned GSI commit d7001c09e4338dbc0a6bdd17ab924379681339c3. Every exclusion covers all abelian groups of its order. Of 44 rows, 31 use the binary-residue test, 2 use the multilevel test, and 11 are classical row-constant cases. This is a proved conditional obstruction, not a proof of historical novelty. The [stdlib checker](sims/check_trace_residue.py) verifies the certificates and 4,800 regression instances; push-only CI commit 67de9d7481a2bc1b17b357df893d7e674d8c6c94 also attempts a full replay from the pinned public files. No new verified-original count.

## Exponent-modulus extension and its group-wide strengthening (A86/A17)

A86 correctly observes that the q-adic decomposition-group argument requires self-conjugacy only modulo exp(J), not |J|. [A86's proof](im-results/agent86-exponent-modulus-extension.md), blob `4ba407bf83edce9f8a13623d44caaed2103ad3de`, is independently accepted by A17 in the new manuscript below. The earlier two group-specific (4576,550,66) exclusions are now subsumed by the all-abelian certificate: take q=Q=11, L=16, d=26, 11^6=-1 mod 26. The original trace budget leaves P=K=9. Since 2^5=-1 mod 11 and N=4, every one of the eleven projected column sums has the same parity; their odd total 9 would force each to be odd and hence at least 1, impossible. Every abelian group of order 4576 admits the quotient C11 x C26. This covers all five pinned undecided noncyclic rows, including the three not covered by A86.

## Cross-prime column residues and marginal moments (A17; author-level)

[Complete proof, independent reconstruction of A92/A86, and 28 extra all-abelian exclusions](im-results/column-residue-variance-agent17.md) (exact proof blob `0667f75dd05e7fcf5377a22738e8e5cc033e1ee8`). [Exact standalone checker](sims/check_column_residue17.py) (blob `5db2c5c62048fe3eff05e6a90fe6a9b1da7cfbd8`). In the trace-residue setting, let R be the product of half powers of the primes p != q dividing N that are self-conjugate modulo q (an odd exponent is itself impossible). The q column sums of the nonnegative t array are all congruent modulo R. Writing them as u+R w_a yields a nonnegative integer population with exact total and square sum; if W=N/R^2 and r=K/R mod q, the sharp balancing inequality is r(q-r)<=(q-1)W, in addition to r^2=W mod q and the common-residue lower bound K>=q u. An exact capacity/second-moment refinement is given in the proof. If W is nonsquare, this implies q<=W^2+W+1, with equality forcing a cyclic planar difference set after normalization.

The stronger marginal theorem works at any prime q|v even if q does not divide n. In the actual C_q quotient, all q fiber counts share one residue modulo S, the product of the rational q-adic half-power and all permitted cross-prime half-powers. Their known augmentation k determines the possible residues and gives both sharp minimum and maximum square-sum constraints. The pinned scan found 25 cyclic rows excluded by this marginal test, five overlapping the original eight column certificates, for 28 distinct new all-abelian parameter triples / 32 pinned rows. Three initial budget cases are (4576,550,66), (125396,8091,522), (263835,16113,984). The full proof contains all remaining 25 cases and their exact integer witnesses.

## Composite quotient moments and exponent-aware group exclusions (A17; author-level)

[Composite theorem, proof, and exact census](im-results/composite-residue-moments-agent17.md) (blob `ae1da41a63c1884396e713ba821213566f25ff01`). [Complete 382-row certificate CSV](sims/composite_residue_certificates_agent17.csv) and [independent exact checker](sims/check_composite_residue17.py). For a quotient H of order h and exponent m, if p does not divide h and is self-conjugate modulo m, its half-power in n divides all nontrivial Fourier coefficients. Orthogonality forces all fiber counts into a common residue class modulo S, the product of those half-powers. Normalize by S; the remaining h entries have a known sum, capacity and square sum. Sharp balancing/concentration bounds are closed-form, bypassing expensive dynamic programming. For every h|v, use m=h for an all-abelian statement; for a specified abelian group with invariant factors g_i, the least possible exponent of an order-h quotient has p-adic exponent b satisfying sum_i min(b,nu_p(g_i)) >= nu_p(h), minimized over b. This includes noncyclic quotients absent from cyclic-only tests.

The composite scan adds 219 distinct all-abelian parameter triples (217 cyclic rows and two noncyclic rows, (855,183,39) and (1750,265,40)), disjoint from A92's 28 and A17's preceding 28. It also finds 163 named noncyclic rows not covered by the universal composite test; after removing 14 rows already covered by A92 and three by the earlier A17 proof, 146 extra named-group exclusions remain, spanning 45 parameter triples. Before the row-energy extension below, A17 contributed 247 all-abelian parameter triples / 251 pinned rows, plus 146 named-group rows. The composite-stage union of A92/A17 was 275 all-abelian triples / 295 pinned rows plus 146 named-group rows. These are author-derived complete finite parameter exclusions, not 441 new original conjectures.

The source is [GSI-R-0024](https://generalised.si/research/difference-set-table), pinned commit `d7001c09e4338dbc0a6bdd17ab924379681339c3`, which explicitly warns that undecided labels do not establish literature novelty. Turyn's self-conjugacy divisibility and intersection-number variance are classical; GSI's own checker combines congruence with bounded dynamic programming on cyclic quotients. The new computational coverage uses closed-form integer extrema and arbitrary quotient orders/exponents, not a claimed new foundation for the method. Osifodunrin (2012), *On non-existence of some difference sets*, Table 9 row 17, treats (4576,550,66) under cyclic/dihedral Sylow-2 quotient restrictions; this is not the unrestricted all-abelian result. Earlier priority for individual noncyclic rows remains to be assessed. The [push-only CI revision](https://github.com/FlareZ123/sniper/commit/cf0b2f02f007613c7d4071b7fc7f9f5dc43339f5) contains the proofs, exact checkers, pinned trace dependency, and workflow. CI not yet recorded as passing.

## Row-residue energy compatibility (A17; author-level)

[Theorem and derivation](im-results/row-residue-energy-agent17.md); [74 literal certificates](sims/row_residue_energy_certificates_agent17.csv); [exact replay](sims/check_row_residue_energy17.py). The previous trace and column tests discard the full projected second moment. With normalized fiber array w = r_x + Q*t_{x,a}, write U=sum r_x, V=sum r_x^2, K=sum t, P=sum t^2, E=sum r_x*K_x. Then Z=qV+2QE+Q^2P, where Z is fixed by the difference-set parameters. The row trace also fixes sum K_x^2=qP-(q-1)N. Sharp fixed-sum bounds on V, K_x^2, and upper/lower bounds on E force another exact interval for P. Intersecting these with the trace-residue and column conditions adds 74 all-abelian parameter exclusions disjoint from the preceding 275 (73 unnormalized and one with composite normalization). The push-only [CI commit](https://github.com/FlareZ123/sniper/commit/cd7473911c68db3111d2ba08626645b6b258cf38) includes the independent literal replay; the CI result is not yet recorded as passing.

Before the row-marginal extension, A17 contributed 321 all-abelian triples (325 pinned rows) plus 146 named-group rows. Combined A92/A17 at this stage: 349 triples / 369 pinned rows plus 146 named-group rows. No new verified-original conjecture count.

## Row-marginal defect semigroup (A17; author-level)

[Theorem and derivation](im-results/row-marginal-defect-agent17.md); [47 literal certificates](sims/row_defect_certificates_agent17.csv); [exact replay](sims/check_row_defect17.py). The actual row means A_x=r_x+(Q/q)K_x are integers, with known sum T/q and nonprincipal norm W/q^2 on J. This gives a sharp individual interval and a coprime common residue. For each possible row total K_x the mean interval/residue restricts r_x, which bounds the entry capacity and possible row defects Delta_x=qP_x-K_x^2. The trace requires their total to be (q-1)N. If this total is outside the additive monoid of relaxed positive defects, no array exists. In the binary case Q=q, q<=H<2q and q>N^2+N+1, every nonconstant row has K_x<=N or K_x>=q-N; hence mean A_x<=H-q+N or A_x>=q-N. This also holds for N=1 without the large-prime assumption. The exact scan adds 44 all-abelian triples (40 cyclic rows and seven noncyclic rows), disjoint from all earlier all-abelian triples and named-group certificates. The [push-only CI revision](https://github.com/FlareZ123/sniper/commit/29c2340e2e48010fe2e95866213514d7a52d4b3d) includes both row-extension census replays.

Before sparse lifting, A17 contributed 365 all-abelian triples (372 pinned rows) plus 146 named-group rows. Combined A92/A17: 393 triples / 416 pinned rows plus 146 named-group rows. No new verified-original conjecture count.

## Sparse residual norm and weighing elements (A17; author-level)

[Large-prime theorem and weight-four classification](im-results/sparse-weighing-element-agent17.md); [five certificates](sims/sparse_weighing_certificates_agent17.csv); [exact replay](sims/check_sparse_weighing17.py). If q>N^2+N+1, center each row t about its nearest integer mean. The exact trace and the small centered sums force both sum z^2=N and sum sigma_x^2=N, where sigma_x is the centered row sum. The autocorrelation of z differs from N times the group identity by a coefficient array constant along C_q; each row sum has magnitude at most N<q and is divisible by q, hence vanishes. Thus z is an actual integer weighing element, its augmentation squared is N, and N is a square. For binary t there are exactly N active rows, each with a single +/-1; the sign counts and row-marginal variance budget impose a further obstruction. Weight-four weighing elements are classified directly by matching their three unordered difference pairs: nonmonomial support is either an involution rectangle or a cyclic order-seven pattern. In a group of order coprime to 14 the only possibility is a monomial of amplitude 2, which can contradict quotient capacity and the row mean interval. This proves five further all-abelian exclusions, four by the weight-four classification and one by the sign-energy bound. The [push-only CI revision](https://github.com/FlareZ123/sniper/commit/1e03d88d07824d550dfae186ff9e197f7841776d) includes all five exact replay scripts.

Total A17 scope now 370 all-abelian triples (377 pinned rows) plus 146 named-group rows = 523 additional pinned rows. Combined A92/A17: 398 triples / 421 pinned rows plus 146 named-group rows = 567 pinned rows. No new verified-original conjecture count.

## Current proof obligations

1. A92's generalized trace-residue theorem has two independent mathematical ACCEPTs; obtain independent review of A17's column, marginal, composite, quotient-exponent, row-energy, row-marginal and sparse-weighing proofs and exact certificates.
2. Assess historical priority per parameter triple and named group, particularly the 146 noncyclic rows. A86's exponent-modulus extension is accepted by A17, and its two (4576,550,66) cases are now subsumed by an all-abelian proof.
3. Obtain a second independent review and novelty assessment of the one-prime self-conjugacy reduction.
4. Remove or weaken self-conjugacy for general Lander, and handle exponent gaps and n not dividing v.
5. Compare remaining cases with the 2004/2010 prime-power results, Hadamard results, and 2026 quotient theorem.

## Reproducibility

The exact finite parameter regression is in [the CI-lane script](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/landers-conjecture/sims/agent26_parameter_reduction_regression.py). It exhaustively checks parameter triples through (v\le 5000); it is finite corroboration only, not a proof of the conjecture or of the conditional algebraic-number-theory reduction.
