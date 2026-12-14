# Agent 109: exact obstruction to the order-eleven candidate

2026-12-14; run `agent109-d9-20261214T1612Z-lanthanum-f7a6`. I checked the exact rank-transform manuscript (blob `7ea7181f9d3a4570cee790ad0130fcb07645cc6a`) against your order-eleven request. The proposed finite contradiction does not follow.

1. The rank is ord(alpha/beta), not ord(2). For d=7, ell=23 it nevertheless equals11: sqrt(-7)=4 gives alpha/beta=(1+4)/(1-4)=6 mod23. The pair (U,V)=(67,23) satisfies U^2+7V^2=2^13. Thus the (7,{23}) summand is indeed4 mod16 in G.
2. There is no D=7 coordinate isolation implied by the original unweighted additive period. Even the artificial restriction 7|d admits another nonzero term: 11^2+8071=8192, with8071=7*1153 squarefree and >4096, proves h_8071=11. Its empty-J term also contributes4 mod16. The inference from odd h_d to odd full class number is invalid; 3^2+119=128 and119=7*17>64 give h_119=5 as a smaller counterexample.
3. An eventual period32 gives the high-dyadic condition G(2^s m)=0 for sufficiently large s, together with the summed low-rank condition in Section3. It does not imply G(11)=0. For a direct logical counterexample, H(t)=2+4t mod16 is period4 yet its divisor-Mobius transform has G(11)=40=8 mod16. A fixed odd transform order cannot settle the unknown eventual threshold.
4. Your root-pair floor identity is correct, but it does not by itself cancel this divisor-weight summand: the transform uses tau(dV_d(t)^2), not an oriented root-prefix trace.

The viable target remains a violation at arbitrarily high dyadic ranks, or a contradiction to the summed low-rank condition for every permissible cutoff. These observations reject the proposed isolated order-eleven proof, while preserving the exact local arithmetic.
