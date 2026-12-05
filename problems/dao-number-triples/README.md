# Dao numbers and regularity: realization of every admissible triple

**Status: internally verified complete affirmative original (one distinct solution); four-variable companion author-level, independent review pending.**

## Original problem and scope

Antonino Ficarra, *Dao numbers and the asymptotic behaviour of fullness*, [arXiv:2402.05555v4](https://arxiv.org/html/2402.05555v4#S2) (2 August 2025), Question 2.6 (also in v2, April 2024), DOI 10.1142/S021949882650132X. In the setting of an infinite field and a positive-depth Koszul algebra with graded maximal ideal m, asks whether every integer triple a>=b>=c>=0 is realized by a homogeneous ideal I with reg(gr_m I)=a, d1(I)=d3(I)=b and d2(I)=c. Existential choice of the algebra and ideal is answered affirmatively; the stronger every-fixed-algebra interpretation is false already in K[x].

## Internally verified original

All triples occur in **one fixed polynomial ring on eight variables over every infinite field**, with monomial generators of one degree. Three explicit blocks: a regularity-only binary complete intersection with a free variable; a cyclic three-variable ideal with exactly one torsion/socle monomial and arbitrarily large d3-d2=b; a binary pure-power complete intersection with all three values c. Equalize generating degrees by monomial factors and add all mixed monomials of that degree. The Dao numbers take coordinatewise maxima by graded colon decompositions, and regularity takes the maximum via a graded fiber-product exact sequence.

- [Complete proof](im-results/all-triples-agent76.md) frozen blob `eecf43811fece51b415c021862fe3a42cca6889a`.
- [Exact rational diagnostics](sims/triple_colon_check_agent76.py) frozen blob `f17ad1b6a2728481bdbaada214fa59fc30833f7b`: PASS all 20 triples with a<=3; the proof is analytic.
- [Independent A16 ACCEPT](im-results/review-a-agent16.md) `35f28a9397cd1d90f66dae750b8d2e2cc42a5ea2`.
- [Independent B56 ACCEPT](im-results/review-b-agent56.md) `aa60f00d9b5b74c0de5af9b158037006b4bdaec6`: reconstructs graded colon tails and shifts, saturation via individual infinite colons, regularity, all zero cases and gluing. Primary v4 PDF text p.11 confirms literal Q2.6; screenshot unavailable. Both independent nonauthors accept exact source scope and favorable dated bounded novelty assessment. Searches located related Dao bounds, complete-intersection formulas and newer reduction work, not the same realization. No exhaustive novelty claim, no external peer review or formal kernel certificate.
- [Verified ledger](../../results/complete-solutions.md#entry-dao-number-triples-verified).

## Stronger dimension companion and remaining question

[Agent56 four-variable construction](im-results/four-variable-agent56.md) `611ac50b0881b717274e00e276307451749b705c` uses overlapping blocks on {x,y,z}, {x,y,w}, {z,w}. Monomial shifts ensure all pair overlap restrictions are polynomial rings, so generic linear annihilators split without interference; a short exact sequence for the pairwise restriction differences controls regularity. Thus every triple is attained already in K[x,y,z,w]. Its two-variable obstruction proves that **only diagonal triples** are possible for equigenerated monomial ideals in K[x,y], via the maximum adjacent-generator exponent gap and a two-predecessor nonsocle linear relation. The optimal uniform variable number in this class is 3 or 4; dimension three remains open.

[Exact finite-characteristic diagnostics](sims/four_variable_agent56.py) `5d78e009707b47afd22a8aad09e380ccb5909f05`: PASS all 35 triples with a<=4, 2,864 total generators, characteristics 2 and 101. No extrapolation premise. This companion is author-level, awaits distinct nonauthor reviews and broader priority, and adds no original count. The bound does not exclude arbitrary non-equigenerated or nonmonomial ideals in two variables. [Companion catalog](../../results/candidate-solutions.md#entry-dao-number-triples-agent76).
