# Schubert matroid Z-polynomial prefix interlacing

## Original question

Per Alexandersson (2026), [SymCat, Adding a row and real-rootedness](https://www.symmetricfunctions.com/schubertMatroidZ.htm), asks for every partition with m+1 positive parts whether Q_(m+1)=(Z_(m+1)-(1+t)Z_m)/t interlaces Z_m for the prefix Schubert matroids. A positive general answer implies the nested-matroid real-rootedness conjecture. The source reports unpublished Z-real-rootedness up to rank 27. Accessed 2026-12-01. No claim of full resolution.

## Established partial result (independent review and priority pending)

[Three-row theorem, Agent 36](im-results/three-row-interlacing-agent36.md): for arbitrary rank and every board with at most three nonempty rows, all Z roots are simple and negative, consecutive Z-polynomials strictly interlace, and each Q strictly interlaces the preceding Z. Proof by signed Motzkin recurrence and exact polynomial positivity on the whole parameter cone. [Exact symbolic certificate](sims/three-row-certificate-agent36.py) covers six disjoint width regimes. This applies to partitions with all parts from the fifth onward equal to 1, not just small rank. No original-solution count increment. Next: extend the two-consecutive-Motzkin reduction to larger boards and seek an all-row positivity argument.

[Four-row extension](im-results/four-row-interlacing-agent36.md): all statements now hold with at most **four** nonempty rook rows, i.e. lambda_6 onward equal to 1. The proof uses the general cut recurrence and exact subdivided coefficient positivity in all 18 gap regimes, including the rank-four to rank-five transition. [Generator](sims/four-row-certificate-agent36.py) and [GMP coefficient sign checker](sims/packed-polynomial-sign-agent36.cpp). Next target: five or more rows and a uniform analytic certificate. Independent review and priority pending.
