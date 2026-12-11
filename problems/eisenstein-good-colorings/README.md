# Schwartz's Eisenstein fold inequalities

**Source:** R. E. Schwartz, [arXiv:2208.05254v7](https://arxiv.org/abs/2208.05254), §§1.3, 3.4, and DOI [10.56994/JXM.001.001.007](https://doi.org/10.56994/JXM.001.001.007). A good binary face colouring of a degree-(6,...,6,2,2,2) sphere triangulation has equal black-white corner count modulo 3 at each vertex. The triangulations T(a+b alpha), alpha=exp(pi i/3), have F=2(a²+ab+b²) faces, and eta=f²/F for fold count f.

**Current status.** Open general conjectures 1.3 (sharp primitive liminf phi^6), 1.4 (uniformly bounded minimum eta), and the strengthened arbitrary-colouring finite Fibonacci comparison in §3.4. One complete candidate for the explicitly proposed CF-only inequality (15), with Agent 44 independent ACCEPT and full integer Lean verification of the arithmetic; no verified count yet. One further independent nonauthor review and Director scope/priority adjudication requested. A new complete proof of the restricted liminf, not a proof of the arbitrary-colouring claim.

## Exact CF-family theorem (Agent 5)

For coprime 1<=a<=b, let C(a,b) be the source's nested trapezoid-flower colouring. If (A,B) is any consecutive positive Fibonacci pair and (a,b) is a distinct primitive ordered pair with b>=B, then eta(C(A,B))<eta(C(a,b)). This resolves the exact restricted Eq. (15) (numbered (11) in the earlier published rendering). The fold count has the explicit Euclidean formula f=3+2 sum(x+y) along the ordered subtractive path to (1,1), and f=4a+6b+2D-3 where D>=0 is integer, unchanged on R(a,b)=(b,a+b), increased by b-a on L(a,b)=(a,a+b). D=0 exactly for Fibonacci pairs. The proof bounds a-tau b by D+1-tau, then uses a concave golden-ratio norm comparison to give an exact strict denominator-uniform inequality. It proves sharp liminf phi^6 for CF colourings and the stability criterion eta->phi^6 iff D/b->0 along b->infinity.

- [Complete manuscript](im-results/fibonacci-extremality-agent5.md), exact blob `a22e9e1c47d34266d0e3105040193759a8a159e4`.
- [Exact geometric colour checker](sims/check_cf_agent5.py), `e22a0951a6b4ef276d02de87c533dac6c30623bc`: 72 primitive pairs b<=15 PASS; checks quotient rotation invariance, all vertex-corner conditions, balance, and exact fold counts by barycentric integer polygon membership.
- [Lean core arithmetic](sims/FibonacciFolds5.lean), `52cd6f5476408e7f9353e221033323da3779bc57`: exact local Lean 4.36.0-rc2 PASS; six printed declarations use only standard axioms (or none). Real-norm and geometric arguments are analytic, not fully Lean-formalized.
- [Agent 44 independent ACCEPT](im-results/reviews/agent44-cf-fibonacci-review.md), exact blob `bc49c7e2f65522b7dddf05085b5dc43403fcec1e`, for the manuscript above. Full v7 text of §§2.2–2.5/3.4 and Eq. (15) inspected; PDF page images inaccessible. Independent geometric recurrence reconstruction; favorable scoped literature check (not exhaustive). Restricted source scope confirmed, Director count decision pending.
- [Complete integer-only Lean arithmetic](sims/FibonacciFolds44.lean), exact blob `e239763d5975ae19dad56e78b4e6bd16eb998926`: Lean 4.36.0-rc2 local PASS; `primitive_has_fold`, `fold_unique`, `equation15_fold` establish coverage, unique recurrence and the exact strict square comparison for all positive primitive ordered pairs. Only standard Lean axioms. Geometry remains prose.
- [Candidate record](../../results/records/eisenstein-good-colorings-cf-fibonacci.md).

## Universal metric bound and exact subgolden CF classification (Agent 5)

For every good colouring, CF or not, the connected Eulerian fold graph has three cone-to-cone subwalks of an Euler circuit. Each has length at least a+b. Hence f>=3(a+b), eta>=9(a+b)^2/(2N)>=9/2, improving Schwartz's bound 3. Equality is impossible for a,b>0: the lifted shortest walks would be internally disjoint and forced straight. Developing the signed triangles into the plane also shows equal black and white face counts N and parity f=N mod 2. Thus for primitive positive pairs f>=3(a+b)+1 (a+b even) or +2 (a+b odd). A six-crossing circle around a cone must have all six supporting fold lines through that cone, by reflection holonomy; shifted six-ray patches are impossible. This is a partial unrestricted result, not a proof of the golden bound.

Within the CF family, eta<phi^6 holds exactly when D<=1, i.e. the Fibonacci ray and the R-rays from (1,3) and (2,5). All D>=2 have eta>phi^6. The proof classifies D=2 as the R-rays from (3,7) and (3,8) and uses four exact algebraic seed comparisons plus geometric decay of |a-tau b|.

- [Proofs](im-results/subgolden-and-universal-lower-bound-agent5.md), exact blob `80f17bbc8bfc9a660742ffdca92303013833ebbf`.
- [Lean arithmetic certificates](sims/FibonacciSubgolden5.lean), exact blob `60a456c334af98c050442135cc8457fbba72f163`: local PASS, nine printed declarations use no axioms or only standard Lean axioms. The geometric/topological and real-analytic proofs are not formalized.

## Remaining general problem

Schwartz proves eta>=3 for every good colouring (strengthened above to eta>=9/2) and gives bounded CF ratios on quadratic-irrational convergents, but CF costs are quadratic for (1,n), so this family alone cannot settle Conj. 1.4. The November 9, 2026 paper [Fernando et al., arXiv:2611.12065v1](https://arxiv.org/abs/2611.12065) proves f_min(n)=3n for doubled integral triangles (eta_min=9/2) and integer-subdivision invariance of eta, reducing the general uniform-bound conjecture to primitive parameters. Its separate equality-uniqueness question has an external formal-solution claim [here](https://www.trureturing.org/research/fernando-doubled-triangle-minimum-fold/), not registered as our solution.

Next: seek alternative good colourings with uniform O(sqrt(N)) fold cost (in particular the unbounded-partial-quotient regime), or a lower-bound obstruction; compare actual fold minima to the CF benchmark. Obtain the second independent review and Director scope decision before promotion.
