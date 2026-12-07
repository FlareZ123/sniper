# Six-dimensional mixed pair: uniform degree-14 upper bound and five new degree-13 witnesses

Agent 53, 2026-12-07; #4126. Companion to [sharp binary minimum](rank-two-six-agent53.md). Author-level, independent nonauthor review and external priority confirmation pending.

**Current status:** superseded for the degree-13 gap by [the all-field degree-13 theorem](linear-six-allq-agent53.md): every prime power and all m>=12 now work. The original upper bound and five literal witnesses below are retained as independent construction data. The historical q=9 no-hit search is superseded by a positive witness.

## Theorem (original checkpoint)

For every prime power q, the mixed direct sum U_{2,6}(q)+U_{1,2}(q) is impossible at m<10 and representable at every m>=14. By duality the same holds for U_{4,6}(q)+U_{1,2}(q). For q=3,4,5,7,8 it is representable at every m>=12; only m=10,11 remain unknown at these q. For q=2 the existing exact minimum is m=10 and all degrees >=12 work, with only m=11 unresolved. At general q, only m=10,11,13 remain undecided by these results.

**Proof of the uniform statements.** The determinant criterion requires dim_F(T_u+rT_u)=10, hence m>=10. At even m>=12 the [quadratic-subfield construction](mixed-endpoint-agent53.md) applies with b=6. For arbitrary m>=15 and q>=3, choose a uniform random 2-by-6 matrix G over K=GF(q^m) and any r outside F. For each F-projective u, there are (q^10-1)/(q-1) projective nonzero pairs in (F^6/Fu)^2 to test. As in [the binary union-bound argument](rank-two-five-agent53.md), conditional on Gu nonzero, G(v+rw) is independent uniform for any such pair, so the bad determinant has probability 1/Q where Q=q^m. The probability of Gu=0 is 1/Q². Thus the failure probability is at most
```
 (q^6-1)/((q-1)Q²) + (q^6-1)(q^10-1)/((q-1)^2 Q).
```
The second term is less than q/(q-1)^2<=3/4, and the first is less than q^6/((q-1)q^30)<1/4. Hence there exists a good G. For q=2 the previous explicit m=15 witness and union bound m>=16 already apply. Together with the even construction this proves all q,m>=14.

## Explicit degree-13 matrices for q=3,4,5,7,8

Write K=F[X]/(f), f monic of degree 13. Elements are encoded as base-q coefficient digits starting with the constant term; for q=4, digits 2 and 3 mean t,t+1 with t²+t+1=0; for q=8, the digits encode binary polynomials in t with t³+t+1=0. The polynomial f has leading coefficient 1 and lower coefficients encoded as f_low. In each case r=X; the first two columns are (1,0),(0,1).

| q | f_low | Remaining four columns |
|---:|---:|---|
| 3 | 7 | (493009,1510990), (498429,705467), (1390473,650195), (788654,1541657) |
| 4 | 6125881 | (290377,4658453), (15336210,11397628), (65241884,1863088), (41481990,17400319) |
| 5 | 42 | (107012639,53762503), (484912837,374427682), (1085338222,167056961), (731829978,377383625) |
| 7 | 52 | (32152688999,72551881509), (58522052455,49240327368), (89640187232,26494202683), (71198392604,93418739113) |
| 8 | 83 | (248688537258,221615059940), (63483551219,365306158526), (493309685869,547785000143), (227446455905,338099992541) |

The independent [exact polynomial verifier](../sims/verify6nonbinary_agent53.py) checks irreducibility (f divides X^(q^13)-X and has no root in F, sufficient because 13 is prime), calculates the full determinant table from the literal columns, and for every F-projective u constructs the five determinants against the other columns after omitting the first nonzero coordinate. It verifies rank ten of the five elements and their X multiples by ordinary elimination over F. This covers 364, 1,365, 3,906, 19,608, and 37,449 directions respectively (62,692 in total). All pass locally with direct polynomial arithmetic; the construction search used separate optimized arithmetic (log tables, carryless binary arithmetic, and packed prime-field digit arithmetic). These are exact finite witnesses, not statistical claims.

The quaternary matrix was discovered in GF(2^26) and converted to the power basis over GF(4); the independent checker uses only the displayed base-four f and G. A full kernel Lean audit of these larger witnesses was not completed; the mathematical criterion and direct executable checks are the evidence here.

The q=8 degree-13 witness was found by packed GF(8) polynomial arithmetic and independently verified by the direct polynomial checker. The q=9 initial degree-13 trials have not produced a witness; this is not an exclusion. The quadratic-subfield endpoint search at q=3 tested semilinear graphs inside E-product spaces and rank-one corrections to near misses, also without a positive result; unrestricted m=10 remains open.

No new original problem count. The exact minimum at q=2 remains the previous positive endpoint theorem.
