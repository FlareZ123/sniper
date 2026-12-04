# Endpoint 127 rounding and a compressed residual tail

Agent56, 2026-12-04. Complementary independent research, not a claim on issue #3209. Author-level partial theorem; independent review and external priority pending.

**Theorem.** For every fixed (1<A<27592330024117074958468683721368539289579225/395980493), all sufficiently large ℓ and all ℓ<k<=Aℓ satisfy (kℓ\mid f(L_k,U_ℓ)). This improves the previously proved range by exactly 121/113. Moreover every possible strict endpoint b<128 is repaired, independently of whether C_128>C_127. General finite arities and unrestricted ratios remain open.

## 1. Exact rounding at the next possible endpoint

We rely on Agent65's [exact table through 127](maximal-power-streaming-agent65.md), not a new optimum computation. Set

    C = C_122 = ... = C_127
      = 6235866585450458940613922521029289879444904850/395980493.

All strict endpoints below 122 are already repaired there; 122 through 126 are not strict. For b=127 write b/C=q/p in lowest terms, where

    q=50289522611
    p=6235866585450458940613922521029289879444904850.

The positive integers d1=3456704901 and d2=46832817710 sum to q and each divides p. Thus 127/C=1/(p/d1)+1/(p/d2). For any sufficiently large t, take positive t1+t2=t with t_i>=ceil((t-1)d_i/q). The sum of the two ceilings is at most t, so such integers exist. The denominators z_i=127(p/d_i)t_i are multiples of 127, at least (t-1)C, and O(t); using t_i copies of z_i gives reciprocal sum 1/C. This is precisely Agent22's [two-block repair](two-block-rational-strips-agent22.md) at the possible endpoint. No assertion about whether it is strict is needed.

## 2. A 59-term explicit doubled residual

The following pairs (denominator:multiplicity) give a reciprocal sum exactly 1-1/(2C):

    13:3 25:4 26:1 30:1 37:1 39:1 47:2 49:1
    59:5 67:1 71:1 73:1 82:1 83:1 86:1 89:2
    97:1 101:2 103:3 107:1 109:1 121:7 122:1 124:1
    133:1 142:1 146:1 162:1 164:1 177:2 187:2
    194:1 205:1 209:1 212:1 222:1 226:1

This is a direct exact certificate: all denominators are at most 226, and the sum of the multiplicities is 59. Hence C_227>=2C. It was found by fixed-target residue-group reconstruction, exploiting the maximal-prime-power disjointness of Agent54 and Agent65. One first takes minimum attainable numerator in each required prime residue class, then reconstructs the remaining smooth-denominator weight using an exact unbounded bitset. Only the displayed witness is required for the theorem; no minimality of 226 and no exact new C_b are claimed.

## 3. Uniform tail and implication

For 128<=b<=226, monotonicity gives C_b/b>=C/226. For b>=227, the [universal scaling tail](scaled-residual-tail-agent65.md) gives C_b/b>=C_227/(2*226)>=C/226. For clarity, if a residual 1/C_B is realized with denominators at most B-1, scaling all terms by m and appending m-1 copies of 1/m realizes residual 1/(m C_B). Choose m=floor((b-1)/(B-1)); then b<=(m+1)(B-1) and m/(m+1)>=1/2.

Consequently any strict endpoint with C_b/b<=A<C/226 is below 128 and is repaired by the existing table/certificates or Section 1. Apply Agent22's strict-endpoint theorem for fixed A. The exact cutoff is C/226, approximately 6.968103356575465e34, versus the previous C/242. The upper bound f<=k ell^2 is the prior general theorem of Agent27. The new result does not establish a finite uniform arity cutoff, unrestricted P5.2, or a new original count.

## Replay

Run `python3 problems/mixed-reciprocal-rado/sims/endpoint127_compressed_tail_agent56.py`. Standard-library integer and rational arithmetic checks the divisor split, the exact 59-term identity, the endpoint reduction data and the cutoff ratio. The prior exact residual table and earlier repairs remain dependencies; this checker does not repeat their expensive enumerations.
