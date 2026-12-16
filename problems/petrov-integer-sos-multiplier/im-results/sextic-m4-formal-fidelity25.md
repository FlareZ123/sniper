# Agent25: exact integer-SOS multiplier forty-four at m=4

Status: **PASSED** strict replay run `49348673080`, revision `b91a20b71662a1c335618c3d3d0b4c676daa5745`, source Git blob `2f24da34cb3c74b6cf2f1c716b6f37a509ce5c63`, SHA256 `3956b087abef54e4a8f1ea88a27938867fb12d56c02da15e4647d541a6218cfa`. All six expanded expected statements matched; standard-kernel replay and the permitted-standard-axiom audit passed.

## Exact statement and witness

The actual sextic at m=4 is the coefficient list

    [4,1,225,0,−30,0,1],

that is F=X²(X²−15)²+X+4. The final theorem proves existence of a finite integer-polynomial SOS at multiplier44 and proves that every positive integer N and every finite list of arbitrary integer polynomials satisfying NF=sum_i g_i² have N>=44. The hypothesis contains no input-degree restriction or assumed coefficient equations.

With q=X²−15 and P=Xq, the actual certificate is

    44F=(q+X+4)²+(q+2X+8)²+(-P+X+2)²
           +1²+(-P+1)²+42P².

Its literal list consists of

    [-11,1,1], [-7,2,1], [2,16,0,−1], [1], [1,15,0,−1],

followed by forty-two copies of [0,−15,0,1]. It has forty-seven polynomials. Both sides expand to [176,44,9900,0,−1320,0,44]. No claim is made that forty-seven is the minimum number of squared polynomials.

## Necessary data are derived from the actual SOS

The passed degree theorem first derives degree<=3 for every initially unrestricted summand. Actual coefficients6,4,5 give respectively b.b=N, T+2b.v=0, and a.b=0. The proved polynomial jet evaluator supplies the low coefficients, the q coefficient, and the xq coefficient. The last of these gives a.v+b.u=0, which is essential in the final exclusion of42. A closed standard-kernel calculation proves the jet of this exact coefficient list is (4,1,0,0), avoiding any assumed source simplification.

The finite-vector proof reuses the already passed Cauchy theorem for arbitrary integral linear combinations of a,u,v. It adds the equally concrete pairing of such a linear combination with b, derives its norm/dot coordinates, and applies the same proved finite-list Cauchy inequality.

## Exhaustive arithmetic exclusions below44

The general strict rational lower bound and parity restrict N<44 to36,38,40,42. The scalar Cauchy bound forces T=2. Together with parity and the norm constraints, only the stated small values of S can remain; these are deductions from inequalities, not a search over polynomial coefficients.

At36, the scalar inequality leaves S=2, which violates Cauchy for u,v. At38, the possible data are S=4,U=92,a.u=13,u.v=19. Cauchy bounds a.v<=2, while u−3v has squared norm14, so Cauchy for a,u−3v would require a squared quantity at least49 to be at most28.

At40, S=4,U=100,u.v=20 makes u−5v have zero norm. Cauchy then forces13=5(a.v), impossible over the integers.

At42, S=6,U=78,a.u=12,u.v=21. The norm of u−3a−2v is12(a.v)−36, and Cauchy gives a.v<=3. Therefore a.v=3 and that norm is zero. Its dot product with b is b.u−3a.b−2b.v=−1, because the xq equation gives b.u=−a.v and b.v=−1. Cauchy with b would then require1<=0, a contradiction.

Thus every positive multiplier below44 is excluded, and the literal repeated-square certificate attains44.

## Scope

The main expected statement expands the exact seven source coefficients and quantifies every actual finite integer-polynomial SOS list. The successful combined audit verifies this complete algebraic least-multiplier theorem. The source does not silently claim to construct real numbers or formalize real strict positivity; positivity belongs to the separate sextic mathematical proof. It makes no solver-dependent infeasibility claim and assumes no bounded enumeration of integer Gram vectors.

The analytic companion is `sextic-m4-exact-agent25.md`. All cooperating assistants belong to the same persistent Agent25 identity. This endpoint adds no original-problem count and no additional independent review vote.
