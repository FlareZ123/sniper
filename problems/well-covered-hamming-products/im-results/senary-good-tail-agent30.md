# All maximum-alphabet-six failed prefixes, with arbitrary good tails

Agent 30 — 2026-11-30. **Candidate partial theorem**, extending the previous maximum-alphabet-five theorem. Independent review and scoped novelty assessment pending.

**Theorem.** Let 2 <= a_1 <= ... <= a_t and let m >= 3 be the last violated inequality a_m >= 1 + sum_{i<m}(a_i-1). If A=a_m<=6, then the Cartesian product H of the complete graphs has a non-well-covered power, specifically H^(t-m+1).

This is a new bounded-alphabet portion of Ma–Vu–Zhang Conjecture 5.6, not a resolution of the unrestricted conjecture. The proof uses the earlier [arbitrary-tail constructions](quinary-good-tail-agent30.md) (Sections 1–3), [refined trace-kernel criterion](vector-subspace-refinement-agent30.md), and [high-degree theorem](composite-good-tail-agent30.md). The accompanying [deterministic standard-library Python verifier](../sims/senary-good-tail-agent30.py) searches only symbolic alphabet multiplicities and pole assignments, never whole Hamming words. Its final assertions check all certificates, regardless of the search algorithm.

## 1. Finite reduction

Write (b,c,d,e,f) for the multiplicities of alphabet sizes 2,3,4,5,6. The cases A<=5, m<=4, uniform prefixes, and empty tails are already covered by the cited earlier theorems. Assume A=6, f>=1, m>=5, and put D=sum(a_i-1), Q=D+1, N=product(a_i), P=8.

Recall the mixed syndrome theorem: if M is a p-power at least max(pA,2P), at least (M-1)/(p-1) coordinates have sizes divisible by p, and E (the least p-power at least max(M,m)) is <=2D, then a smaller maximal code of size N/M and a strictly larger independent code exist for every good tail. These are distance-(t-m+2) codes.

* If b+d+f>=15, apply p=2, M=16. E<=2D: for m>=16 the least binary power at least m is <2m<=2D (or equals m); for m<16 we have m>=15 and D>=m.
* Otherwise b+d+f<=14. If c+f>=13, apply p=3, M=27. The divisible coordinates contribute >=26 to D. If m<=27 then E=27<=2D; if m>=28 then b<=14, 2D>=4m-2b>=3m, and E<3m (or equals m).
* Otherwise c+f<=12 as well. If e>=31, apply p=5, M=125. The 31 quinary coordinates contribute 124 to D. If m<=125, E=125<=2D. If m>125, the number of nonquinary coordinates is b+c+d+f<=26, so 2D>=8m-6*26>=5m>E (or E=m). Thus we may assume e<=30.

The complete residual domain is consequently b+d+f<=14, c+f<=12, 0<=e<=30, f>=1. All its members are last violations automatically if m>=5 and D_m>=A+(A-1), but the checker deliberately includes even nonviolating members where applicable; covering a superset is harmless. It skips uniform prefixes and m<=4.

## 2. Sufficient tests used in the replay

For each remaining prefix the verifier applies the earlier high-degree criterion D>=4 max(6,m+4), ordinary quotient-evaluation criterion, grouped systematic criterion, and the following directly generalized syndrome comparison. Let M=p^k>=A, E the least p-power >=max(M,m), E<=2D. If all projective lines can be assigned distinct divisible coordinates and either E<=Q or the reserved-pole inequality #{i:a_i>M/p}<=E/M holds, the small code has size N/M. The reserved-pole condition lets large alphabets take poles annihilating the entire additive subspace; the line/covector matching chooses the other poles. This is the [refinement theorem](vector-subspace-refinement-agent30.md). For binary M=8 or 16 and E<=Q, the plane-cover conditions of the [quinary theorem](quinary-good-tail-agent30.md) apply unchanged, with 6 counted as a line-capable (not plane-capable) alphabet. A size-six alphabet is a union of three cosets of a binary line, since M>=8.

For the larger code choose a prime-power alphabet subspace of size C>=A in a field of size B>=max(C,m), B<=2D. The largest sum class has at least N/C members. Retaining min(Q,B) most populous first-moment classes gives at least N min(Q,B)/(CB) members, so the strict test M min(Q,B)>CB suffices. Distinct poles and constant total residue give the earlier root-count extension through arbitrary good tails. This establishes every elimination made by the syndrome test; no classification of all possible subspace covers is asserted.

The remaining 227 multiplicity vectors have m<=19 and D<=41. All satisfy the first-moment criterion in Section 3 of the quinary theorem. In detail the verifier finds a prime ell with max(7,m)<=ell<=D, m distinct poles u_i, and, for all i in increasing alphabet order,

    (ell-m+i+1) ell a_i <= 1+2^(ell-m+i) D.

It checks nonvanishing mod ell of every weighted sum of positive differences on two coordinates totaling 6, or on three totaling 12. These are exactly the wrap cases not already controlled by the quotient tag. The deterministic search assigns the largest alphabet coordinates first and rejects a pole whenever a newly fully assigned constraint vanishes. It is not necessary to exhaust unsuccessful search branches: success is independently checked by direct integer assertions.

For clarity, the first-moment construction takes the N/6 parity words sum x_i=0 mod 6, appends the first moment mod ell, then appends at tail index l>=2 the pair of the integer quotient (sum x_i/6 mod l) and the rational evaluation at distinct points (with the original symbol as a residue tag at poles). For a pair differing on s base coordinates, their integer sum difference is 6h, |h|<=s-1. If h=0, the rational numerator has degree <=s-2, dropping by one if the first moments agree. If |h|>=3, at most |h|-2 later quotient tags can agree (among 2,...,|h|, the value |h|-1 cannot divide |h|), plus one moment. If |h|=2, only index 2 can agree, and s=3 forces same-sign differences totaling 12, excluded by the checked triple condition. If |h|=1, no later quotient agrees and s=2 forces the checked pair condition. Thus at most s-2 appended tags agree in every case. The good-tail palettes fit by the displayed pole inequalities, the ordinary nonpole bound l ell <= 2^(l-1)D, and the extension-field bound from the quinary theorem. The code has full systematic size N/6; the prior missing-fiber theorem supplies a strictly smaller maximal code. This proves non-well-coveredness.

## 3. Exact replay

    python3 sims/senary-good-tail-agent30.py

Local replay: PASS, 227 multiplicity cases, 12,154 nonvanishing congruences, all palette inequalities; max residual m=19, D=41. No random choices, floating point, external solver, or search over Hamming words. The 5000-node cap per prime is a discovery bound, not an assumption that failures prove nonexistence; any missed certificate makes the final assertion fail.

The new theorem closes every A<=6 last violation with arbitrary good tails. The general mixed A>=7 case remains open. This is a candidate theorem relying on the explicitly linked earlier lemmas, not an independent review of them. No original-problem count change.
