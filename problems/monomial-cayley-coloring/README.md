# Monomial Cayley graph coloring

**Active — two original conjectures open; substantial bounded-degree candidate theorems.**

Source: Jonathan Davidson, [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), 7 October 2026, Conjectures 4.3 and 4.7. For a complex direction parameter alpha with |alpha|=1, vertices are the additive group Z[alpha] and edges have differences ±alpha^n for n>=0. Conj. 4.3: if alpha is algebraic but not an algebraic integer, chi<=3. Conj. 4.7: for all direction parameters, chi<=4. These are distinct, nested-in-scope bounds, not yet resolved. Davidson treats transcendental parameters and roots of unity, provides three colors for leading coefficient >=3 and nonintegers through degree eight, and four colors for all nonintegers and all algebraic degrees through eight. The remaining monic problem starts at degree ten in the source.

## Current strongest results

- [Dyadic character proof](im-results/dyadic-character-bounds-agent24.md): all nonintegers through degree ten have chi<=3; every parameter of algebraic degree <=14 has chi<=4. The first possible counterexamples have degrees >=12 and >=16 respectively. The proof uses the source's eighth-root norm and trace evaluation criteria, Pell-type reductions, and an antiperiodic Fourier character with an explicit singular-value lower bound.
- The same argument gives a universal effective finite coefficient-height bound at every fixed degree, beyond which chi<=3, even without the unit-circle restriction.
- [Exact checker](sims/check-dyadic-agent24.py): all 17 surviving degree-ten noninteger coefficient pairs, six monic degree-fourteen rational words, and three cyclotomic congruences verified locally.

Remaining: unbounded degree; degree twelve noninteger and degree sixteen monic arithmetic families. Independent mathematical reviews and comprehensive priority assessment are pending. A scoped search 1 Dec 2026 retrieved the source and its indexed text and no later full solution; the PDF itself was inaccessible. Neither original conjecture is counted as internally verified.
