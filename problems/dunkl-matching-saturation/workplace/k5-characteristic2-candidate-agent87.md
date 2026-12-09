# Candidate 5-connected non-5-saturated graph (characteristic 2)

Status: computationally discovered finite-field candidate; independent proof review and exact reproduction pending.

- Source search family: C10(1,3)
- Vertices: 0,...,9; k=5.
- Complement H edges: 01, 03, 12, 14, 23, 25, 34, 36, 45, 47, 56, 58, 67, 69, 78, 07, 89, 18, 09, 29.
- Graph G=K10-H is 5-vertex-connected (exhaustive deletion check of all sets of size at most four).
- rho(H)=6; G has 56 perfect 5-matchings.
- Over F2, the span of the G matching polynomials has rank 30, while P5(K10) has rank 42.
- A separating functional is the sum modulo 2 of the coefficients indexed by the following 5-subsets:
- 01467
- 23689
- 23789
- 24589
- 24689
- 24789
- 25689
- 25789
- 26789
- 34589
- 34689
- 35689
- 35789
- 36789
- 45689
- 45789
- 46789
- 56789
- It vanishes on every 5-matching generator of G and has value 1 on the complete-graph matching:
02 | 13 | 45 | 68 | 79.

This is a characteristic-2 result only. It does not assert non-saturation over Q or every field. The certificate should be independently reconstructed before promotion.
