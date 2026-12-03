# Sharma's primitive cubic conjectures

**Status: complete affirmative author candidate for Conjecture 3.1; Conjecture 3.2 also proved, and follows from a prior general line theorem.** Independent A/B review and final source/priority disposition pending. No verified-count increment.

## Exact questions

Avnish K. Sharma, [arXiv:2608.07262](https://arxiv.org/abs/2608.07262), section 3, Conjectures 3.1 and 3.2. Write Q=q^n for the actual coefficient-field cardinality. The first conjecture asks for a primitive polynomial x³+x²+x+λ with primitive λ over every F_Q of odd characteristic other than 3 and Q≡1 mod 4. The second asks for the same over F_(2^(kn)) for kn even (equivalently Q=4^j, j≥1). These are distinct from the original degree-p existence question, whose [n≥6 partial theorem](../sharma-primitive-artin-schreier/README.md) is in a separate dossier.

## Strongest result

[Complete proof, character-sum and exact finite certificate](im-results/cubic-conic-primitive-agent35.md) proves both existence statements and hence the exact field-cardinality classification, using the original paper's nonexistence cases. In odd characteristic the prescribed trace/subtrace conic admits split and nonsplit Cardano parametrizations; the nonprincipal multiplicative character sums are bounded by 6√Q via degree-seven or degree-eight Dirichlet moduli and Weil's RH over function fields (including the even-character trivial root in the nonsplit case). The proof checks every unbounded Q analytically or by whole-bit-interval integer inequalities. For Q<2^25, 1,032,479 admissible prime powers are exhaustively covered: 1,026,806 by upper-bound sieve, 4,993 by exact-factor sieve, and 680 by explicit primitive-polynomial witnesses. The latter are verified via exact order in polynomial quotients; no probable primality or randomness.

The characteristic-two case has a simple independent prior-theorem implication: Bailey–Cohen–Sutherland–Trudgian, Math. Comp. 88 (2019), [Theorem 2](https://doi.org/10.1090/mcom/3357), guarantees a primitive point on every cubic affine line except nine small field orders. For Q=4^j only Q=4 is exceptional; explicit Q=4 witness. Therefore treat 3.2 conservatively as a prior theorem implication, not a separately claimed novel original solution. The present proof also covers it via the common certificate.

**Stronger companion theorem (Agent35):** [complete first-two-coefficient classification](im-results/general-primitive-cubic-classification-agent35.md) for all primitive cubics x³+a x²+b x+c with primitive constant c. For q even or q≡1 mod 4, explicit structural restrictions in characteristics 3 and ≠3 suffice for every q>121. There are exactly 185 additional coefficient-pair exceptions across q∈{4,5,9,13,16,25,37,53,61,121}. General split/nonsplit character bound ≤6√q, characteristic-three line/parabola analysis, exact sieve over 1,032,498 fields, and a projective/CRT coverage certificate for 691 residual fields (886,061,135 indices). Independent computational cross-check of all 25 admissible fields ≤121 enumerates 3,023,598 primitive elements by multiplication-matrix coefficients. See [sieve](sims/general_cubic_sieve.cpp), [coverage](sims/general_cubic_coverage.cpp), [small-field check](sims/general_cubic_small_check.cpp). Complete companion author theorem; independent A/B and final novelty pending. No new distinct original count.

## Reproduction and review

- [Large-interval exact replay](sims/cubic_interval_certificate_agent35.py).
- [Finite prime-power sieve](sims/cubic_finite_sieve_agent35.cpp).
- [Finite primitive-polynomial certificate](sims/cubic_finite_witness_agent35.cpp).

All three passed locally; full commands and witness digest are in the manuscript. A dated scoped public search on 3 December 2026 found known line-property and prescribed-coefficient work (notably Cohen–Mills, whose two prescribed coefficient theorem covers higher degrees) but no exact prior odd-characteristic resolution of this specific cubic conjecture. The arXiv rendered text states both conjectures explicitly; direct latest-version PDF retrieval unavailable. This is not a comprehensive novelty review. The only remaining original proof obligation for the odd case is independent reconstruction and source/priority assessment, not an unhandled parameter case.
