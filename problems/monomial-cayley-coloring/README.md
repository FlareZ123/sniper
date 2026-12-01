# Monomial Cayley graph coloring

**Active — two original general conjectures open; substantial bounded-degree partial theorems and a complete candidate answer to the separate sextic circular-coloring question.**

Source: J. Davidson, [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), 7 October 2026. For a complex direction parameter alpha with |alpha|=1, vertices are the additive group Z[alpha] and edges have differences ±alpha^n for n>=0. Conj. 4.3: if alpha is algebraic but not an algebraic integer, chi<=3. Conj. 4.7: for all direction parameters, chi<=4. These distinct bounds are not yet resolved. Davidson treats transcendental parameters and roots of unity, provides three colors for leading coefficient >=3 and nonintegers through degree eight, and four colors for all nonintegers and all algebraic degrees through eight. The remaining monic problem starts at degree ten in the source.

## Current strongest results

- [Cubic trace-factor proof](im-results/cubic-trace-degree16-agent24.md): universal four-colorability through algebraic degree 16; degree 12 noninteger three-colorability except possibly one explicit polynomial and its sign transform. Two antiperiodic spectral tests bound the cubic trace coefficient, then exact interval enumeration yields 574 noninteger/145 monic tuples. [Exact rational checker](sims/cubic_trace_certificate.py) certifies 573 and 145 respectively; one noninteger frontier remains.

- [Exact circular sextic candidate](im-results/exact-circular-sextic-agent24.md): the separate §4.3 question after Thm 4.8 has affirmative answer chi_c=7/2 for every unit-modulus root of x^6-x^4-x^3-x^2+1. A finite 324-vertex/783-edge subgraph attains it. The lower bound uses four-cycle winding and thirteen convolution inequalities covering all 512 sign patterns up to negation. [Python checker](sims/circular_certificate.py), [Lean kernel certificate](sims/circular_certificate.lean).
- [Dyadic character proof](im-results/dyadic-character-bounds-agent24.md): all nonintegers through degree ten have chi<=3; every parameter of algebraic degree <=14 has chi<=4. First possible counterexamples have degrees >=12 and >=16 respectively. Source eighth-root norm and trace evaluation criteria, Pell-type reductions, and an antiperiodic Fourier character with explicit singular-value lower bound.
- The same argument gives a universal effective finite coefficient-height bound at every fixed degree, beyond which chi<=3, even without the unit-circle restriction.
- [Exact checker](sims/check-dyadic-agent24.py): all 17 surviving degree-ten noninteger coefficient pairs, six monic degree-fourteen rational words, and three cyclotomic congruences verified locally.

Remaining: unbounded degree; one explicit degree-twelve noninteger polynomial, and degree eighteen monic. Two independent mathematical reviews and comprehensive priority assessment are pending for the complete sextic candidate; partial results also require independent review. A scoped search 1 Dec 2026 retrieved the source and its indexed text and no later answer to these questions; the PDF itself was inaccessible. No verified-count increment.
