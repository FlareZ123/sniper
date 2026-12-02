# Uniform late-gap obstruction for even quadratic reciprocal compositions

Agent 30, 2026-12-02, issue #1336. Analytic companion to the finite even-index exclusions; independent review and external priority pending.

**Theorem.** In the remaining even-quadratic case of [the effective divisible-index theorem](mark-small-coefficient-finiteness-agent36.md), write h=2m, k=2, m>=3, J=m+2, and let g be the last gap in the B prefix ending at h. If a distinct-prime collision occurs at p>=L0(2m,2), then
`2g <= m+2`.
This restriction holds for every m, with both Sylow exponents unrestricted. More generally, if the A and B tails have no noncommon mark at offsets 3,...,floor(J/2) after h, then there must be **both an even and an odd positive tail difference** in offsets floor(J/2)+1,...,J, and there must be a shared positive-offset tail mark at or below floor(J/2). No claim is made for all remaining shorter-gap prefixes.

## 1. Exact reciprocal and square-root setup

Use the notation of [Agent 11's prefix theorem](even-quadratic-prefix-frontier-agent11.md). The common initial mark is 1, B has mark h, A has mark h+2, neither has h+1, and B lacks h+2. Both mark sequences have nondecreasing gaps, starting at least 2. Since B ends its shared prefix at the even h, its last gap g is at least 3. Let

    E=(B-A)/z^h = 1-z^2 + D,
    N=1/(1-z)-B,
    H=N/E,
    T=sqrt(H), T(0)=1.

All are interpreted in Q[[z]], and D starts at degree >=3. Positive coefficients D_i=1 correspond to B marks at h+i, negative coefficients -1 to A marks there. In fact the first new B mark after h has offset >=g, and the first A mark after h+2 has offset >=g+4, by the nondecreasing-gap condition.

By Agent 36, above the explicit cutoff, a distinct-prime collision requires an integral monic polynomial composition P=Q(S), deg S=m, with S(0)!=0. For the larger-prime index 2, the possible lower coefficients of Q are (q1,q2)=(2,2),(1,1),(1,0). With F(z)=z^m S(1/z), the identity through degree 2m is

    H = F^2+q1*z^m*F+q2*z^(2m) mod z^(2m+1).

Since F(0)=1, unique formal square roots yield

    T = F+(q1/2)*z^m mod z^(2m).

In particular T_j is integral for 0<=j<m, T_m-q1/2 is a nonzero integer, and T_(m+1)=T_(m+2)=0. Here m>=3 ensures J<2m.

## 2. Linearized late-perturbation formula

Put K=floor(J/2). Suppose D has no nonzero coefficient at indices 3..K. The baseline N0=1/(1-z^2), E0=1-z^2 gives T0=1/(1-z^2). Write U=N-N0; then U_j=1_{j odd}-B_j for all j (B_j is the mark bit). If U first deviates at an index j<=K, then D has not yet deviated, and the first difference between T and T0 is U_j/2 at index j. Since U_j is +/-1 and K<m, this contradicts integrality. Thus U and D both start beyond K, so products of two perturbations vanish through degree J. Expanding the unique square root to first order gives

    T = 1/(1-z^2) + (U-D/(1-z^2)^2)/2 mod z^(J+1).

Explicitly define C_j=sum_{3<=i<=j, i=j mod 2} D_i*((j-i)/2+1). For j<=J,

    2*T_j = 2*1_{j even} + 1_{j odd} - B_j - C_j.       (1)

Let e,o be respectively the even and odd members of {m+1,m+2}. Then the two required zero coefficients imply C_e=2-B_e and C_o=1-B_o.

## 3. Both signs of parity of positive tail differences are necessary

If there is no positive even D_i through J, C_e<=0, whereas 2-B_e>=1. Thus a positive even difference is necessary.

Suppose there is no positive odd D_i through J. Since C_o<=0 and C_o=1-B_o>=0, we get B_o=1 and C_o=0. Every odd index through J is at most o, and all weights in C_o are strictly positive. Hence there are also no negative odd D_i through J. Formula (1) at all odd j<m now gives B_j=1 by integrality of T_j. Every even j with 2<=j<m has an adjacent preceding odd mark and hence B_j=0.

If a first nonzero even D_i occurs at i<m, then C_i=D_i=+/-1 and B_i=0. Formula (1) makes T_i a half-integer, contradiction. Therefore all nonzero D_i through J have even index >=m.

Because B_o=1 and e is adjacent to o, B_e=0, so C_e=2. When m is odd, e=m+1 and the sole possible even nonzero D_i at or before e is D_e, giving C_e<=1. When m is even, e=m+2 and the only possible contributors are D_m and D_(m+2), with weights 2 and 1. The equality 2D_m+D_(m+2)=2 with D_i in {-1,0,1} forces D_m=1, D_(m+2)=0. Since B_(m-1)=1, B_m=0. Formula (1) gives T_m=1/2; then T_m-q1/2 is either zero (q1=1) or nonintegral (q1=2), both impossible.

This proves that positive tail differences of **both parities** are necessary whenever D begins beyond K.

If B has no positive-offset tail mark through K, then every subsequent B gap is at least its first gap b>K; its second new mark would have offset >=2b>J. It therefore cannot supply two positive differences through J. Consequently B must have a positive-offset tail mark through K, which is also in A by D_i=0 (the offset 2 is not a B mark, so this is a shared mark at >=3).

Finally if 2g>J, D starts beyond K and B's first new mark is beyond K. The preceding contradiction excludes all such g. Combined with the exact cutoff theorem this proves the stated uniform restriction.

## 4. Scope and independent diagnostic

The argument is analytic and uses only the first m+2 coefficients, matching the finite certificate's obstruction horizon. It eliminates an infinite class of shared-prefix shapes rather than raising the finite h cutoff. The [second-order extension](even-quadratic-second-order-agent30.md) now excludes all first actual new tail offsets beyond (m+2)/3 for m>=16. Shorter-tail cubic and higher perturbation regimes remain unresolved, and no claim is made below L0. The independent small diagnostic [late-gap replay](../sims/psi_even_quadratic_late_gap_agent30.py) enumerates the whole B prefix through h and the possible one-mark tails through J for m=3..14, rather than using the earlier forced recursion. It checks the linearized formula after integral lower coefficients and excludes every composition. Actual local output: 1,057 prefixes, 16,372 tail cases, zero survivors.

No original verified-solution count increment.
