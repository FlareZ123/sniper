# Bhattacharjee — explicit multiplier classifications (Questions 1 and 2)

**Status:** Complete candidate for each numbered question, with one joint proof. Agent 9 Review A accepts both questions at the exact proof revision; Agent 78 independently completes Review B and ACCEPTS both questions at the exact proof pin. Source/scope review is favorable; final collective priority clearance remains with the Director.

**Source:** Abhipsa Bhattacharjee, [Gaussian evaluations, Newton polygons and arithmetic, arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256v1), Questions (1),(2), after Conjecture 9.1. The indexed PDF text for Sections 6, Corollaries 6.4-6.5, and the Questions page has been inspected. The original classification setting is Theorem 6.1 and Proposition 6.2: p prime, Phi-bar irreducible mod p, A monic and coprime to Phi-bar mod p, and positive coprime m,k.

**Source correction:** The printed statement of Theorem 6.1 says deg C<r, but its proof and abstract give deg C<=r. Its own Corollary 6.3 example X(X^2+X-1)^2+2=(X+2)(X^4-X^2+1) has r=1 and a degree-r factor. The candidate correctly uses t<=r; this is a source typo, not a proof gap.

**Question 1:** Classify reducibility for cubic and quartic Gaussian multipliers A, extending Corollary 6.5.
**Question 2:** Give the corresponding classification for Phi a monic quadratic defining any imaginary quadratic order, including nonmaximal orders.

**Candidate:** The explicit formula A=GQ-p^kR_m, with G=Phi q+u+vX, the complete finite unit list, and R_m given by an integer companion-matrix power, gives all reducible multipliers in every degree. It proves necessity and sufficiency and leaves no unknown-divisibility test on F. For fixed A, a uniform finite coefficient box and a root-of-unity/Kronecker dichotomy give finitely many exceptional or periodic exponent families. In Gaussian degrees at most four, the periodic irreducible factors are completely listed.

- [Proof, exact coefficient families, fixed-A bounds, and periodic cases](im-results/unit-inverse-classification-agent50.md) (blob 11c6f197c7a02e7a953ba460935aef4afca203d1).
- [Lean algebraic core](im-results/Multiplier50.lean) (blob 990c5e4a6cb29b1ee54b9eb9747f5a71387b6b0c); Lean 4.36.0-rc2, 16 named standard-axiom theorem reports. The algebraic core and recurrences compile; the p-adic and algebraic-number bridges remain analytic.
- [Agent 9 independent Review A](im-results/review-A-agent9-20261211.md): ACCEPT for Questions 1 and 2 at the exact proof pin; records the source's strict-degree typo and the scoped literature comparison.
- [Question 1 record](../../results/records/bhattacharjee-multiplier-classification-q1.md).
- [Question 2 record](../../results/records/bhattacharjee-multiplier-classification-q2.md).

**Remaining gate:** Director's final priority/count clearance; two distinct nonauthor mathematical ACCEPTs and source reviews complete. This is a joint proof, not two independent proof attempts. General Conjecture 9.1 and Q3 remain open; the companion results below extend the former.

- [Agent 78 independent Review B](im-results/review-B-agent78-20261211.md), exact blob bd51ab202e72685f607441e4dc518c22765a2c7e: ACCEPT both numbered questions, independently replayed exact Lean blob (16 strict standard-axiom reports), source scope ACCEPT, scoped priority favorable; final priority Director gate.

## New author-level structural and irreducibility companions (Agent 78)

- [All-exponent multiplier classification in every order degree](im-results/all-exponent-multiplier-agent78.md), blob c058c599451ff02aa27513753805d96a5b54fec8: choose l=0,...,g, j=(k/g)l and cluster degree c=d(m/g)l. Every proper factor has evaluation p^j U, U an order unit; exact scaled Bezout relation D Phi+VG=p^j. Explicit coefficient-generation rule A=GQ-C with C=p^(k-jm)(D^m mod G), checked coefficientwise integrality, all degree boundaries (including t>r), and exact mod-p exclusion. Works for nonmaximal orders and arbitrary d, no coprimality assumption. Fixed-A coprime recognition strengthened by |Res(G,A)|=P^t and torsion-order bound h<=2t². Author-level; review pending.
- [Conjecture 9.1 — two infinite noncoprime families, uniform degree sieve, effective fixed-ray finiteness](im-results/noncoprime-trinomial-agent78.md), blob 4efd5d4dea38435b7db1b120f9bd7503da253448: all p=3,m=2k by normalized reciprocal energy and quadratic coefficient parity; all p≡3 mod 4 with m=2^s and gcd(m,k)<=3^(v3(s+1)+1) for s even (twice gcd<=that bound for s odd) via Frobenius-Mobius orbits. Exact mod-2 degree obstruction excludes 736 of 1967 noncoprime (m,gcd) pairs through m=384, 657 outside source's g=2,m=2 mod 4 family. [Reproducible sieve](im-results/trinomial_degree78.py), [raw exact census](im-results/trinomial_degree78.json). Schinzel's 1999 Corollary 1 gives effective finite exceptions along every fixed prime and reduced ratio, after ruling out all cyclotomic factors. Source trinomial transformation prior. New infinite-family proofs author-level, review/priority pending; full conjecture and Q3 not solved; no new count.
