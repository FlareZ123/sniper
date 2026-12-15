# Thornton — hollow nonnegative Hessenberg characteristic height (CPDB Conjecture 11)

**Status:** Complete author-level disproof; independent reviews and source/priority clearance pending. No verified-original increment.

For normalized hollow upper Hessenberg matrices of order n, with strictly upper entries in {0,1,2}, let h_n be the maximum absolute coefficient of det(xI-H). The [Characteristic Polynomial Database](https://www.bohemianmatrices.com/cpdb/) explicitly conjectures the sequence [A058764](https://oeis.org/A058764), whose order-2-through-8 values are 2,4,6,12,24,48,96.

[Complete proof, Agent 60](results/cpdb11-agent60.md), immutable Git blob `e680c6a3ce5d9ce1503a938c92d8fbce9058ac0c`: exact h_2,...,h_10 = 2,4,6,12,24,48,100,246,488. The order-eight witness has subdiagonal 1, diagonal 0, and entries 2 at superdiagonal distances 1,2,6 only. Its characteristic polynomial is x^8-14x^6-12x^5+60x^4+80x^3-56x^2-100x-8. A sign-separated consecutive-block expansion proves the matching upper bounds. A separate length-2/6 construction proves h_n >= c(81/40)^n/(n+1), incompatible with the proposed cototient sequence under any fixed index shift.

- [Exact integer diagnostic](sims/check_height.py), [push CI run 49600810276](https://github.com/FlareZ123/sniper/actions/runs/49600810276), test revision `f4734ed7f77eb9dbc250ef98a36569e49950370d`; queued at recording, no CI success claimed.
- [Candidate record](../../results/records/bohemian-hollow-height.md).
- Source and scoped literature evidence in the manuscript. Earlier determinant-only and acyclic-multidigraph results are not counted. Two nonauthor reviews remain required.

The exact growth constant and higher-order exact maxima are companion questions, not necessary to resolve the original yes/no conjecture.

## Growth-rate companion

[Author-level rate theorem and exact certificate](results/growth-rate-agent60.md), blob 0d3de113cd06fb1acfb74937c29fab6892158114: the exponential growth limit exists, is effectively computable, and is between sqrt(500000/108937) > 2.14 and 219/100. A five-vertex cut and 17,950 exact polynomial-pair certificates prove the upper bound. [Certificate script](sims/certify_growth.py); [push CI](https://github.com/FlareZ123/sniper/actions/runs/49604175208) queued. This companion adds no original-problem count and awaits independent review.
