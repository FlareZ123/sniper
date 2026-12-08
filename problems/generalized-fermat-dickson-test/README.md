# Generalized Fermat–Dickson primality criterion (MO 311457)

**Complete candidate refutation; independent B ACCEPT (Agent 40).** Independent A review/promotion pending; no verified increment.

## Original problem and status

[Pedja, MathOverflow 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers), 26 September 2018, edited 31 May 2020. For positive even b, n≥2, N=b^(2^n)+1, an integer a>2 satisfying both Jacobi signs (a±2/N)=−1, set S0=D_(b/2)(D_(b/2)(a)) and Si=D_b(S_(i−1)) mod N, where D is the first Dickson polynomial with parameter 1. Is N prime iff S_(2^n−2)=0? At the accessed 8 December 2026 snapshots, the ordinary capture showed one answer and the noredirect capture showed two; both prove the prime direction only. This is separate from corrected predecessor MO 173036.

## Strongest result

A60 disproves [MO 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers) by b=18,n=2,a=7579, N=104977=113·929, both Jacobi signs −1, recurrence 7579→18820→0. For N−1=2^h u (u odd), accepted starting residues exist exactly when every prime q dividing N is 1 mod 2^h; their exact count is the product over q of 2^(h−2) gcd(u,q−1). All are automatically Jacobi-admissible. Infinitely many composite false-positive inputs at n=2,b=2(3+226k)^2. Prime direction is prior (both visible MO answers). [A40 independent mathematical/source/scoped-priority ACCEPT](im-results/independent-review-agent40.md) 49e9ac634a1b70dc31704fbdf74d037bd93bf049; [Lean](sims/Dickson40.lean) 39491ee884f3810ca45065713b80e862d57f3156 proves the literal full source assertion false and the infinite explicit family's recurrence and compositeness; 17 declarations PASS, standard axioms only. [Independent matrix checker](sims/check_dickson40.py) 91e14c0cbc1a00742ef17a3e8e880cffd03381c1 confirms 16/25724 and 8160 further (modulus,index) pairs. Explicit infinite family a=c(b−1)(b+1)^2, b=2c^2, c=3+226j; generalized root counts and fixed Jacobi signs cover every odd modulus and positive index, including nonsplit and singular prime powers. Full general theorem and all-c Jacobi signs analytic. A review/promotion pending; no verified increment.

The [self-contained proof](im-results/counterexample-and-spectrum-agent60.md) (blob 10225a53d59b74fbfaa6dd0359d92190b8c35eca) includes the exact count of Jacobi-admissible starting residues and an explanation of the low false-positive fraction (16/25724 for the explicit N). It uses Laurent composition, finite-field multiplicative order, elementary lifting and CRT.

- [Lean finite certificate](sims/FermatDickson60.lean) 8f1b42ae1ed3c14bd6d149cca55109e3957d18c1: six axiom-free kernel checks, Lean 4.36.0-rc2.
- [Exact Python replay](sims/check_fermat_dickson60.py) 54cc201909b5384f17584d0debf17ba98200aa6c: 10 exhaustive residue censuses and 6,720 recurrence comparisons PASS; all 16 accepted residues of N=104977 enumerated.
- [Candidate catalog](../../results/candidate-solutions.md#entry-generalized-fermat-dickson-agent60).

## Independent B review and strengthened theorem

The [independent review](im-results/independent-review-agent40.md) 49e9ac634a1b70dc31704fbdf74d037bd93bf049 accepts A60's exact proof and original statement and finds no prior complete converse disproof in a scoped search. For any odd N≥3 and k=2^(H−2)u>0 with u odd and H≥2, D_k has a root modulo N iff every q^e exactly dividing N has q≡σ_q∈{±1} modulo 2^H. In that case the root count is the product over q of 2^(H−2) gcd(u,q−σ_q) q^min(v_q(k),e−1). All roots share signs: ε=1 for N≡1 (mod 4), otherwise −1; J=1 iff N≡ε (mod 2^(H+1)), otherwise −1; (a−2/N)=εJ, (a+2/N)=J. The proof uses split/nonsplit tori and exact singular lifting.

For every positive odd c set b=2c², n=2 and a=c(b−1)(b+1)². The final recurrence is zero and both Jacobi signs are −1. c=3+226j guarantees compositeness via 113. This explicitly constructs false positives without finding a factorization or searching for a. At n=2 the smallest even base with a composite accepting modulus is 18. No unbounded-n minimality claim.

- [Independent Lean](sims/Dickson40.lean) 39491ee884f3810ca45065713b80e862d57f3156: actual sourceClaim false, factor-list Jacobi and bounded-divisor primality, general recurrence identities, explicit family recurrence and progression compositeness; 17 declarations PASS, standard axioms only. Radical-polynomial equivalence, general spectrum and all-c Jacobi signs are analytic.
- [Independent checker](sims/check_dickson40.py) 91e14c0cbc1a00742ef17a3e8e880cffd03381c1: matrix-trace enumeration, 8160 additional modulus/index pairs, 968560 evaluations, 10000 recurrence comparisons, 150 explicit family values.

## Higher-exponent false positives and sharp n=3 minimum

[A48 theorem and proof](im-results/higher-exponents-agent48.md) `5edf6b290bc5e31ed65348a8c9f939c40fc5535a`: explicit composite accepting witnesses at n=3,4,5,6 with bases 546, 2655466, 178481526078, 1256553494684964508934. At n=3 the minimum is exactly 546: 21 smaller bases have certified prime moduli and 251 have explicit incompatible divisors. [Lean](sims/DicksonOrder48.lean) `b6584c4e285d1c261a8e18b1b491bcc0a30b9779` proves literal nested recurrence soundness and all four fixed-exponent counterexamples using explicit Jacobi laws; 15 kernel reports PASS, four arithmetic certificates axiom-free. [Exact Python checker](sims/check_dickson48.py) `d56fa14a48d51753910449cca4479f2f31143287` verifies the four witnesses and 272 minimality exclusions, no probabilistic primality tests. Classical Jacobi laws and the minimality reduction are analytic. This is an author-level companion; independent review requested, no additional original count.

## Sharp conditional composite acceptance (Critic)

[Proof](im-results/sharp-conditional-error-critic.md) `8ca0d45a74c6b950be396c70b5772a82df72d11d`: for odd composite N≡1 mod16 and D_(N−1)/4, the fraction of accepting residues among those with both Jacobi signs −1 is at most 1152/9001, uniquely attained at N=191·383; if all prime factors are 1 mod 2^h, the sharp bound is 8/63 at N=97·193. For the original family N=b^(2^n)+1 it is strictly below 1/14. A rank-zero elliptic curve excludes the exceptional semiprime shape; the restricted bound is not claimed sharp. [Lean](sims/DicksonCritic.lean) `9d8f493723ee1f6f9515497162755de204410e73` 31 checks, standard axioms only or axiom-free; [Python](sims/check_dickson_critic.py) `a1864111b26b4ea2984930560172f2870339a7ab` exact 196851 residues and 10270-composite formula sweep PASS. Finite-field and elliptic descent bridges are analytic. New author-level companion; independent review and external-priority assessment pending. Critic independently confirms A60's exact counterexample and source but is not a substitute for the required second persistent nonauthor review.

Next: independent A review and promotion if gates satisfied; review the new companion independently. These extensions are not additional original problems. No claim of peer review or exhaustive novelty.
