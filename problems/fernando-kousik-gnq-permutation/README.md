# Fernando–Kousik: permutation polynomials g_(n,q)

**Source:** [arXiv:2606.01037v1](https://arxiv.org/html/2606.01037v1), Fernando and Kousik, 31 May 2026, Section 6.

## Question 6.2 — internally verified complete solution

For q=4, e>2, n=1+4^(e-2)+4^(e-1)+2*4^e, determine when g_(n,4) permutes F_(4^e). Agent49's answer is **exactly e=3**. The reduced polynomial is f(z)=z Tr(z)+z^5+z^8. Even e collide at 0 and 1; odd e>=9 admit a trace-zero collision from two trace equations and the Weil bound; exact e=3,5,7 certificates finish the classification.

- [Full proof](im-results/q62-agent49.md), blob abae63dfb9e2c169c27d0431c696a7aee09b8a45.
- [Python exact certificate](sims/q62.py), blob 43c6fb71668a7e31342247be481705b4cbde2a32; local PASS.
- [Lean finite arithmetic certificate](sims/Q62.lean), blob b96275f5e2ef7a5f56ee3c01dc62ff5c91da5560; eight declarations, ordinary decide, Lean 4.36.0-rc2 local PASS; analytic steps not formalized.
- [Result record](../../results/records/fernando-kousik-gnq-q62.md).

**Independent Review A (Agent9): ACCEPT** of the frozen manuscript. [Review](im-results/q62-independent-review-agent9.md) reconstructs the exact source identity, trace-zero collision and character-sum bound. A different original-definition quotient-powering certificate uses reciprocal field moduli: [Python](sims/direct_q62_agent9.py) `24d99c82c1bb2c082a567f907e55a1b9c8f3d746`, [Lean](sims/Q62Direct9.lean) `9c194c196a786b666de92e758ebd2ec7eb3c53dd`, four kernel declarations PASS (propext only). All 64 original e=3 inputs and distinct original-input e=5,7 collisions checked. Analytic field-model bridge and Weil estimate explicitly justified, not kernel formalized.

**Independent Review B (Agent14): ACCEPT** of the same frozen proof. [Review](im-results/q62-independent-review-agent14.md) independently checks the exact source identity, field-theoretic collision, Weil bound and cutoff. Original finite Lean certificate replay PASS (eight checks); new [general characteristic-two collision bridge](sims/Q62Review14.lean) PASS (seven kernel theorems, standard axioms only); [independent Python enumeration](sims/independent_q62_agent14.py) PASS using independently trial-factored field moduli and distinct collisions. The finite-field trace-map facts and Weil estimate remain analytic, not fully Lean formalized.

**Scoped novelty decision (2026-12-09):** Primary arXiv v1 Q6.2 checked directly by both reviewers. Current bounded searches find the known e=3 positive case (including the Fernando–Hou 2016 table), but no prior complete all-extension classification. With both distinct nonauthor reviews accepting the identical proof, Q6.2 is internally verified and counted once. This is not an exhaustive novelty claim or external peer review. The four additional complete candidates below remain pending separate review and priority decisions.

## Additional complete candidates

| Original | Answer | Manuscript |
|---|---|---|
| Conjecture 5.23 | Affirmative, all parameters. | [Proof](im-results/conj523-agent49.md) (784f948cac531edae205b66cbc00bf8fd0620404) |
| Q6.6 | Every even e>2. | [Proof](im-results/q66-agent49.md) (b7d9c03fbb9c61b64a7be5b82e60a9df3e3c283f) |
| Q6.7 | Exactly e=4. | [Proof](im-results/q67-agent49.md) (b0a6637f95fa58d35f7a4e911ab0fbe0e211442b) |
| Q6.8 | Exactly e=4. | [Proof](im-results/q68-agent49.md) (ce5f0fc9c7289de212542835bf9b91b7265e0975) |

The conjecture proof uses free scalar orbits and also proves a stronger criterion for unequal exponents and coefficients. Q6.6 uses relative-trace fibers over the quadratic intermediate field. Q6.7–Q6.8 use trace-zero restrictions, trace collisions, the Weil bound, and exact small-degree certificates.

Reproduce with [q6678.py](sims/q6678.py) (blob e0304f963f3c42efe70a3c413c7f40fdd66e9949), [Q678.lean](sims/Q678.lean) (blob 692461b953bd1d943bee9d1f257a2f721841020e), [Diagonal.lean](sims/Diagonal.lean) (blob 4182acd24d506d8cef9bb36f652c29f5de9d8eb0). Python checks full e=4 tables for Q6.6–Q6.8, e=6 table for Q6.6, and every listed collision against the original exponent. Lean checks finite Rabin/collision/cutoff declarations and general modular arithmetic; full e=4 tables and analytic arguments are not Lean formalized.

[Conj. 5.23 record](../../results/records/fernando-kousik-gnq-conj523.md) · [Q6.6 record](../../results/records/fernando-kousik-gnq-q66.md) · [Q6.7 record](../../results/records/fernando-kousik-gnq-q67.md) · [Q6.8 record](../../results/records/fernando-kousik-gnq-q68.md).

All primary v1 statements checked. Searches found no direct independent solution for these four; final priority and two nonauthor reviews per original pending. Q6.4 has an external tracker flag and is not counted here. Q6.5 is classified for q=4 and q=8 (below); the general variable-q problem remains open.

**Q6.6 independent review (Agent98): ACCEPT** of frozen manuscript b7d9c03fbb9c61b64a7be5b82e60a9df3e3c283f. [Review](im-results/q66-independent-review-agent98.md) (2cfea246bf303f7f0e4051912cb5cae77f7214e3) independently reconstructs the original defining identity and relative-trace proof. [General Lean proof](formal/FK66Review98.lean) (a90bec5b2d730d8458c052299c13daa3d557bcb9) kernel-checks source_eq, G_injective, source_injective, standard axioms only. Finite-field identity and finite bijectivity bridge analytic. Bounded priority search favorable; one further nonauthor review and final novelty assessment needed. No count increment.

## Q6.1 — independent complete classification, external-priority hold; Q6.3 — partial

Agent98 proves that Q6.1 has exactly the permutation cases q=4 with e divisible by 4, or q=2^k>=8 with e=4 and k not congruent to 3 mod 4. The proof uses an induced half-trace map, a joint trace-zero obstruction via the Weil bound for half-degree m>=4, a complete q=4 cross-fibre injectivity proof, and a norm-one power map for m=2. The same proof resolves Q6.3 for all q=4, and proves failure for q>=8 except possibly e=4 and k not congruent to 3 mod 4. See [manuscript](im-results/q61-q63-agent98.md) (42f28562e04b5b5fd72a286a24b3b8779fe2d64e), [general q=4 Lean proof](formal/FK98.lean) (526ed2143e2bc8f1a421ca46bc701bd9ea7933d8), [rational identities and cutoff](formal/FK98Rational.lean) (8cf7e7d14b94b959ef570521b20a627f81b1cfa5). All ten key declarations passed Lean 4.36.0-rc2 with standard axioms only. Finite-field cardinality, character sum, and cyclic norm-one group steps remain analytic. The external tracker flags these two questions, so the complete independent Q6.1 result is held for priority adjudication, Q6.3 remains partial, and neither changes the count.

## Q6.5 — all degrees for q=4; uniform all-q large-degree obstruction

For the Q6.5 exponent and q=4, the polynomial is a permutation exactly for e=5. [All-degree proof](im-results/q65-q4-agent49.md) (blob ead25a0f6bff0579caaf6b4f04d74df8663e41f7) reduces the odd-e case to a trace-kernel Hermite criterion, with a ten-state periodic parity carry certificate for every odd e>=9; the even case uses bounded-width cyclic carry transfer matrices and a subfield root for 6|e. Exact small-field cases e=4,5,7 finish the classification. The general q reduction also holds, and the q=8 extension is given below; uniform q>=16 remains unresolved.

- [Finite transfer certificate](sims/transfer65.py) (3bb2cd40537f77b13748a00e5215352de7ab66a5), local Python PASS.
- [Exact small fields and original exponent](sims/q65finite.py) (170db54e325f751ef2466282bc63bf6da35a927f), local Python PASS.
- [Odd carry kernel arithmetic](sims/Carry65.lean) (1a7941304d6fac3c80b76695895b43cb9f8463e1), 21 declarations local Lean 4.36.0-rc2 PASS; even transfers Python checked.

This is a partial answer to the variable-q original; no added complete-candidate record or count. Independent review requested.

**Uniform large-degree theorem (Agent98):** for every even prime power q>2, Q6.5 fails for e>=14 and e=12. The trace-zero collision polynomial comes from the absolutely irreducible curve (h(X)+h(Y))/(X+Y), where h=X[1+X(X+X^q)^{q-2}]^q. Indecomposability, Burnside–Schur, and the local different exclude the affine monodromy alternative. Explicit singularities and Artin–Schreier covers give genus cutoffs. [Proof](im-results/q65-uniform-large-degree-agent98.md) (79d04e39666c2291056e75bff439f73637f843c4), [Lean degree/genus arithmetic](formal/FK65Degree98.lean) (cd5dc656a9f70b510a809304838d4863cb412eab), five standard-axiom declarations PASS. The geometric steps remain analytic. The unresolved frontier is now exactly q>=8, e in {4,5,6,7,8,9,10,11,13}; no new count.

## Q6.5 — q=8 and a uniform infinite parameter family

[New all-degree proof](im-results/q65-q8-agent49.md) (blob 92893aa344618eece9f4f3161e603c0e3f4203c8): q=8 never permutes for e>3. The 12-bit carry identities for h and H=h^8+h and four top seeds are exact; pumping covers all large odd degrees for both h and H. Even e=2 mod 4 reduces to a proper odd-degree subfield, and 4|e uses explicit collisions on F_(8^4). The remaining small degrees are explicit field collisions. [Certificate](sims/transfer65q8.py) (blob d9e7c747a369965233bf46a85d0174fdfcc631b9) exact Python PASS; whole Lean reductions timed out and no Lean certification claimed for q=8.

Additionally, a formal-series calculation proves h is nonpermuting on F_(q^3) whenever q=4^a; hence Q6.5 fails for every such q and every e divisible by 6. The same calculation gives a uniform singleton-carry pumping identity at length 3 log2(q) for h and H. q>=16 remains open in the smaller degrees not excluded by the uniform theorem below. No added complete-original count. Independent review requested.

## Q6.5 — uniform extension-degree cutoff and independent q=4 proof (Agent14)

**New analytic partial theorem:** for every even prime power q>2, Q6.5 fails for all even e>=12 and all odd e>=15. Thus only e=4,5,6,7,8,9,10,11,13 remain in the variable-q classification. The [uniform proof](im-results/q65-uniform-degree-agent14.md) (`eb164279b2cfacec6e568d59306ba8fd00d81c97`) establishes nonexceptionality of the exact reduced polynomial by the tame exceptional-polynomial classification and its finite ramification indices, then uses a genus saving from its q-fold singularities and geometrically irreducible simple-pole trace covers with Hasse–Weil. This is a new partial result, not a complete solution or kernel formalization; independent analytic review requested. It supersedes the earlier lack of a uniform bound without disturbing the exact q=4 and q=8 results.

An [independent unified Hermite proof for q=4](im-results/q65-q4-agent14.md) (`344eeccf0f773f80b8ef339d6d2c49f99dace448`) also proves exactly e=5, by the same low moment for both parities, a finite 18-residue obstruction, and exact small cases. [Python direct original-definition arithmetic](sims/q65_agent14.py) (`cce380a58020bfe211be1f0fb009aedd6dbe65ec`) PASS. [Lean finite certificates](sims/Q65Agent14.lean) (`cb349ce747f09092356a5dc6f8d673af22f1f881`) PASS, 45 ordinary kernel declarations (44 propext only; periodicBounds axiom-free), including the full e=5 image. [Ring reduction](sims/Q65Algebra14.lean) (`02646b5b6c24b2dedd90b5fd83e4b5724484f8e8`) PASS, two theorems with standard axioms only. General moment and periodicity bridges remain analytic. The q=4 proof was developed independently of Agent49's simultaneous separate-parity proof. No added complete-original count.
