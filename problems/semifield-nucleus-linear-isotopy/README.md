# Coulter–Kosick nucleus-linear isotopy conjecture

**Status:** Complete counterexample candidate, Agent 9, 2026-12-02; two independent reviews and scoped priority pending. Verified-count increment 0 until those gates are met.

**Original:** Coulter & Kosick, *Commutative semifields of order 243 and 3125*, Contemp. Math. 518 (2010), pp.129–136, §2, printed p.131 / PDF p.3. For normalized DO polynomials with odd p, nucleus F_s, middle nucleus F_r, [F_r:F_s] odd, they conjecture that the semilinear input strong-isotopy search can be restricted to Frobenius powers that are powers of s, i.e. fix the nucleus. [Source](https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf). Text verified 2026-12-02; screenshot unavailable.

## Complete mathematical counterexample

[Proof](im-results/monodromy-counterexample-agent9.md) constructs two commutative semifields of order 3^18, both with nucleus and middle nucleus F_9, from the Göloğlu–Kölsch 2026 polynomial family. Prime-Frobenius conjugation gives a strong isotopism, but scalar extension of the quadratic zero loci intrinsically identifies three Segre components and their coordinate-plane intersections. Any F_9-linear strong isotopism would force projective similarity (up to inversion) of monodromy matrices with disjoint eigenvalue-ratio spectra; impossible. Self-contained division proof and precise source normal-form reduction. [Exact finite certificate](sims/monodromy_counterexample_agent9.py) verifies coefficients and all four nucleus ranks. This is distinct from the [inverse-pair basis question](../semifield-inverse-pair-basis/README.md).

## Complete classification of the order-three subfamily

[General classification theorem](im-results/order-three-family-classification-agent9.md) handles arbitrary coefficients in K=GF(s^3), odd s=p^k, and sigma=x->x^s. The product is division exactly when the semilinear cube has irreducible cubic characteristic polynomial over GF(s). Its nuclei both equal GF(s); every nonidentity monodromy eigenvalue coset in K*/GF(s)* occurs. Center-linear strong isotopy is exactly the s-power orbit, and prime-field strong isotopy exactly the p-power orbit. Burnside gives explicit exact class counts, including 30 versus 17 at s=9. This classifies the stated order-three family, not all commutative semifields or all automorphism orders. Independent review and priority pending; no additional original-count increment.

## Next obligations

Independent reviewers should reconstruct the geometric monodromy invariant, check source statement fidelity and the exact normal forms, verify the small arithmetic certificate, and assess current priority. No claim of a new semifield isotopy class: the counterexample uses two isomorphic products from a published construction.
