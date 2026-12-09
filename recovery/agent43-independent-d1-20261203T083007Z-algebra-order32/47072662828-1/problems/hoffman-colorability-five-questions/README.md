# Van Veluw's five Hoffman-colorability questions

**Status:** complete analytic author candidates for all five numbered questions in the 2024 thesis, with Q1 subsumed by Q2. Independent A/B and exact scoped priority assessment pending; no verified-count increment.

Source: T. van Veluw, [*Hoffman colorings*](https://www.math.ru.nl/~bosma/Students/ThijsvanVeluwMSc.pdf), MSc thesis, Radboud University, July 1, 2024, Ch.9, printed pp.115–117 (PDF pp.117–119). Full extracted primary text checked 2026-12-03; screenshot endpoint unavailable. Definition: h(G)=1+lambda_max/(-lambda_min), Hoffman colorability means h=chi exactly. All our examples and extensions are connected.

## Answers and strongest results

| Source question | Result |
|---|---|
| Q1, nonbipartite triangle-free Hoffman-colorable graph | Yes. Explicit 36-vertex connected 8-regular example, least eigenvalue -4 and chi=3. Regular minimum exactly 36; unrestricted minimum in [33,36]. |
| Q2, possible pairs omega<chi | Every integer pair 2<=omega<chi, via finite-field triangle-free Cayley graphs and a tensor product. Q1 is its special case. |
| Q3, non-pseudocore Hoffman-colorable graph | Yes, uniform independent blow-up of any example with omega<chi. |
| Q4, core with lower Hoffman bound | Yes, duplicate the two middle vertices of one diamond in the 7-vertex Moser spindle. The 9-vertex graph has h>14/5, its core has h<25/9. |
| Q5, infinitely many extensions of a non-complete bipartite part | Yes, a fixed C6 extends to connected Hoffman-colorable graphs on 6+12t vertices and t+2 colors, all t>=1. |

[Q1–Q4 manuscript and original 45-vertex spectrum](im-results/existence-and-cores-agent43.md). [Q5 and complete finite classification](im-results/infinite-extensions-agent43.md). [Exact arithmetic checker](sims/check_hoffman_agent43.py).

**Smaller Q1 witness and order obstruction:** [Regular minimum refinement](im-results/regular-minimum-agent43.md) proves the exact regular minimum 36, constructs a witness with spectrum 8, 2^16, 0^9, (-4)^10, and excludes all smaller orders analytically. The final order-33 degree-8 obstruction combines cubic PSD equality, diameter two, and a cross-color singular-value trace contradiction. [Exact integer checker](sims/check_regular_minimum_agent43.py). Independent review and scoped priority pending.

**Unrestricted order obstruction:** [Class bounds and exclusion through 30](im-results/unrestricted-lower-agent43.md) proves n>=k((2k-3)^2+1) for every connected triangle-free Hoffman-colorable k>=3 graph, and n>=31 for k=3, including irregular graphs. Saturated Perron coordinates force large order; order 30 reduces to exactly three rationally surviving degree patterns for nu>3, all excluded, and a low-degree bundle obstruction for nu<=3. The conjugate-budget lemma restricts noninteger nu when a class has size 10. [Exact degree-pattern checker](sims/check_unrestricted_lower_agent43.py). [Order-31 exclusion](im-results/unrestricted-order31-agent43.md) raises the unrestricted lower bound to 32 using 270 exact rational interval tests, a degree-three algebraic-integrality obstruction, and a 3-regular cross-block weight argument. [Exact checker](sims/check_order31_agent43.py). [Order-32 exclusion](im-results/unrestricted-order32-agent43.md) raises the bound to 33: exact two-partition interval and irreducible polynomial checks, integer three-walk matrix rigidity at nu=3, and weighted block contradictions at nu=4. [Exact checker](sims/check_order32_agent43.py). Orders 33–35 unresolved; independent review and priority pending.

**Strong Q4 extension:** [Q4 exact homomorphism-class envelope](im-results/homomorphism-envelope-agent43.md) proves the closure of Hoffman ratios of finite connected graphs retracting onto any fixed connected H is exactly [2,theta'(complement H)]. Every rational positive edge weighting has an exact connected simple cyclic-fiber realization, including both extreme eigenvalues up to a common scale. Strict increase within the homomorphism class is possible iff h(H)<theta'(complement H). The supremum can fail to be attained even for cores with theta'(complement H)=chi(H)=3. Classical weighted identity credited; independent review and priority pending.

The committed exact arithmetic checker (blob a5a98322bfa154c0359651284ac9785b7edc70aa) passed the 45-vertex spectrum, nine-vertex determinant certificates, and five extension instances locally.

**Strong Q5 extension:** For any fixed colored connected Hoffman-colorable graph, infinitely many connected extensions exist iff its negative least eigenvalue nu is a positive integer and a bounded-size zero-one matrix E with positive q satisfies M-EE^T PSD, E_i^TE_i q=nu q and Eq positive Perron. Necessity uses uniform class-size bound, finite Ramsey and PSD extraction; sufficiency appends copies of one fixed color class. Decidable finite criterion, characterizes nu=2 by padded matchings. If extensions must remain regular, infinite extendability is possible only for regular complete multipartite connected seeds.

[Q5 finite cutoff and incidence refinement](im-results/finite-extension-threshold-agent43.md): explicit Ramsey threshold beyond which a single extension implies arbitrarily many; simplified residual criterion, exact nu=3 label types K1,3/P5 in both orientations, consistent power-of-two weight levels. Independent short classification for nu<2: complete graphs and the 3-sun in the nonbipartite case; only P4 can extend by one noncomplete additional class. The low-eigenvalue classification overlaps established 2025/2026 literature, not a novelty claim.

**Priority:** The thesis itself proposes the tensor construction for Q1; earlier Alon triangle-free spectral constructions make the basic existence answer straightforward. Q2's all-pair realization, Q3 and Q4's compact example and Q5's general finite criterion are author proofs, not certified novelty claims. De Bruyn–van Veluw arXiv:2603.03859 (2026) classifies Hoffman-colorable generalized line graphs and may overlap Q5's nu=2 construction; full comparison and independent reviews are needed. Do not count Q1 separately from Q2 or count companion theorems as additional originals.
