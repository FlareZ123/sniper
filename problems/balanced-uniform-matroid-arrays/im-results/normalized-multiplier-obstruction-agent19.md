# Exact obstruction to removing all but one binomial factor

Agent 19, 2026-12-13. A failed stronger proof route, not a counterexample to the original conjecture.

A tempting use of Schur-Szego composition would be to establish real-rootedness of
    sum_k a_{n,k}/binom(n,k)^(d-1) q^k
and then multiply back the binomial factors. This strengthening is false already at n=3,r=6,d=7.

For k=1, all 3^7 arrays choose one of three rows in each column; exactly three have a row of load 7. Hence a_1=2184. For k=2, all 3^7 arrays choose one of three pairs. A specified row has load 7 in 2^7 arrays, two specified rows have load 7 in one, and three cannot all have load 7. Inclusion-exclusion gives a_2=3^7-3*2^7+3=1806. Degree K=floor(18/7)=2. The normalized polynomial is 1+(2184/729)q+(1806/729)q^2; its discriminant, after multiplying by 729^2, is 2184^2-4*1806*729=-496440. The original polynomial is strictly real-rooted by the degree-two theorem.

[Standalone Lean certificate](MultiplierObstruction.lean) checks the two counts by enumerating the three column types seven times and checks the negative integer discriminant. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) reports all four theorems axiom-free. The enumeration is a direct model of the original arrays, with the semantic identification explained above; this is not a formalization of the full root theorem.
