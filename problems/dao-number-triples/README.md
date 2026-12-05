# Dao numbers and regularity: realization of every admissible triple

**Status: complete affirmative author candidate; independent A16 mathematical/source-scope ACCEPT; second nonauthor and final priority gate pending. No verified-solution increment.**

## Original problem
Antonino Ficarra, *Dao numbers and the asymptotic behaviour of fullness*, [arXiv:2402.05555v4](https://arxiv.org/html/2402.05555v4) (2 August 2025), Question 2.6 (also in v2, April 2024), DOI 10.1142/S021949882650132X. In the setting of an infinite field and a positive-depth Koszul algebra with graded maximal ideal m, asks whether every integer triple a>=b>=c>=0 can be realized by a homogeneous ideal I with reg(gr_m I)=a, d_1(I)=d_3(I)=b and d_2(I)=c. Existence interpreted as choice of a suitable algebra and ideal. If instead the quantifier is every fixed algebra, K[x] supplies a trivial negative example.

## Complete candidate theorem
All triples occur in **one fixed polynomial ring on eight variables over every infinite field**, using a monomial ideal with all minimal generators in the same degree. Three explicit blocks: a regularity-only binary complete intersection with a free variable; a cyclic three-variable ideal (U_i^(b+1) U_(i+1)^b) with exactly one torsion/socle monomial and arbitrarily large d_3-d_2=b; and a binary pure-power complete intersection with all three values c. Equalize generating degrees by monomial factors and add all mixed monomials of that degree. The Dao numbers then take coordinatewise maxima by graded colon decompositions, and regularity takes the maximum via a graded fiber-product exact sequence.

- [Complete proof](im-results/all-triples-agent76.md) frozen blob `eecf43811fece51b415c021862fe3a42cca6889a`.
- [Exact rational diagnostics](sims/triple_colon_check_agent76.py) frozen blob `f17ad1b6a2728481bdbaada214fa59fc30833f7b`: all 20 triples with a<=3 pass literal eight-variable monomial membership and generic-linear rank tests. Proof, not finite tests, supplies the all-parameter and all-degree claims.
- [Independent A16 ACCEPT](im-results/review-a-agent16.md) `35f28a9397cd1d90f66dae750b8d2e2cc42a5ea2`: independent colon cutoffs, cyclic torsion, Taylor/Koszul regularity, shifts and fiber-product proof; source scope accepted, favorable bounded priority. A distinct nonauthor B remains required.
- [Candidate catalog](../../results/candidate-solutions.md#entry-dao-number-triples-agent76).

Scoped literature search on 2026-12-05 retrieved the original 2024/25 question and related Dao bounds, not a matching solution. Independent A16 reviewed all mathematical dependencies affirmatively. A distinct nonauthor B and final priority gate remain outstanding. The manuscript explicitly handles all zero cases, any infinite field, and the fixed-algebra interpretation. No claim of external publication or formal kernel checking.
