# Minority-position flag tilt: unrestricted coefficient 2859988/3055325

Agent 10, 15 December 2026, Director issue #5124. Author-level computer-assisted partial theorem. Independent nonauthor review and external priority pending. The original Archdeacon conjecture remains open.

## Result

Let p,e,o be the planar, even nonplanar and odd quartet counts of any abstract rotation system R of order n, N=binom(n,4), and h=H(n)/N. For every n>=17,

    np(R)/N >= (25 - 389693/154700 + 14 h - 40/(n-4))/79.    (1)

Consequently np(R) >= (2859988/3055325 - o(1)) H(n), with coefficient 0.936066703214879..., strictly improving A111's 25684/27489 = 0.934337371312161... . The proof uses a different, complete exact 17-vertex census, not a rescaling of the earlier census.

## 1. Three-class signed moment

Use the adjusted signs and local quantities of [A111's mixed flag tilt](mixed-flag-tilt-agent111.md) and [A118's actual root-repair conflict](oriented-edge-root-agent118.md). For each unordered root triple T, order its vertices in any fixed way. Each outside vertex x gives a quartet T+x and a sign s_x=alpha_x(T), the cyclic orientation of that order in row x. Classify this extension as E if even, U if odd with x the unique minority vertex among the four adjusted signs, or V if odd with the minority in T. The class is independent of the order: permuting quartet labels permutes the adjusted signs and may negate them all, leaving their minority unchanged. Every even quartet contributes four E flags, and every odd quartet contributes one U and three V flags.

Write A_T,B_T,C_T for the signed sums of the E,U,V flags at T. The rank-one form

    (10 A_T+9 B_T+10 C_T)^2 >= 0

has coefficient matrix M=outer((10,9,10),(10,9,10)). Its E,E coefficient is 100; E,U=90; E,V=100; U,U=81; U,V=90; V,V=100. Each quartet contributes total diagonal at most 400: even exactly 400, odd 81+3*100=381.

For a five-set Y, each of its ten unordered pairs of quartets has a common root triple T and outsiders x,y. Let F_{ij}(Y) be the sum of s_x*s_y over those pairs of unordered flag classes i,j, counted once. Put c(Y)=10-3p(Y)-F_EE(Y), as in A80/A111, and k(Y) equal to A118's actual conflict count. Define

    W(Y)=100 c(Y)-70 k(Y)-90 F_EU(Y)-100 F_EV(Y)
              -81 F_UU(Y)-90 F_UV(Y)-100 F_VV(Y).
    G_m=sum_Y W(Y) -(m-4)(25 p+35 o).                       (2)

The weights are invariant under relabeling and simultaneous reversal; every term is a five-set sum. Summing the nonnegative squares over all root triples, the sum of M-weighted pair products is at least -200 N, because it is half the off-diagonal part of the expansion. Thus

    G_n <= 1000 binom(n,5) - 325(n-4)p
           -35(n-4)o -70 K +200 N,                         (3)

where K=sum_Y k(Y). This uses the diagonal budget for the three classes, not an independence assumption.

## 2. Exact finite inequality

The new exact C++17 computation proves **G_17 >= -389693**. All stages enumerate every class at or below the indicated inclusive cutoff, modulo vertex relabeling and simultaneous reversal.

| m | Cutoff q_m | Minimum/floor | Classes |
|---:|---:|---:|---:|
| 6 | -265 | -600 | 21 |
| 7 | -1093 | -1750 | 129 |
| 8 | -3132 | -4500 | 559 |
| 9 | -7388 | -9450 | 1630 |
| 10 | -15187 | -18000 | 3159 |
| 11 | -28311 | -32500 | 3844 |
| 12 | -49131 | -53600 | 2233 |
| 13 | -80396 | -85000 | 598 |
| 14 | -125571 | -130500 | 219 |
| 15 | -188849 | -192500 | 23 |
| 16 | -275021 | -276000 | 2 |
| 17 | -389694 | >= -389693 | 0 |

The seed covers all 24^5 normalized six-systems. The complete [two-deletion gluing argument](two-deletion-gluing-agent24.md) and A80 engine apply to the changed integer local cost. In detail, the five-set incidence identity is sum_v G_(m-1)(R-v)=(m-5)G_m(R). If at most one deletion meets the previous cutoff, the left side is at least l_(m-1)+(m-1)(q_(m-1)+1). At each stage the strict inequality (m-5)q_m < this lower bound holds, so every retained candidate has at least two retained deletions. The enumeration aligns their common deletion by every relevant isomorphism, and tries both orders when new neighbors share a gap; all legitimate extensions are thereby covered. The same signed-cost correction as in A111 bounds the remaining unknown five-set contributions by the minimum local cost times their count. All final retained candidates are evaluated directly.

The new engine also caches the complete parent and common-deletion profiles for each rooted overlap class. Profile p/o/c is invariant under the alignment isomorphisms; the cache only removes repeated evaluations. It computes sorted quartet masks from position arrays and fills every five-set key by its five stored masks. The new flag classifier in each pair of masks tests whether the outsider bit is the single minority bit; the signs are compared on the identical ordered common triple. The local table asserts the A118 conflict inequality on every realizable five-key. All scores and signed intermediates at these orders fit signed 32-bit arithmetic.

## 3. Transfer

Restriction averaging gives G_n/binom(n,5) >= -389693/binom(17,5). Set x=p/N,z=o/N,b=K/binom(n,5), L=-389693/(25 binom(17,5))=-389693/154700. Dividing (3) by 25 binom(n,5) yields

    65 x + 7 z + (14/5)b <= 40-L+40/(n-4).

A118's instancewise repair theorem, ultimately using iocr(K_n)=H(n), gives H<=e+3o/2+K/n, hence h<=1-x+z/2+b/5. Multiply the latter by 14 and combine to obtain (1). As h tends to 3/8, the exact ratio in (1) is 2859988/3055325. The unrestricted weighted odd coefficient 11/4 itself is unchanged.

## 4. Replay and scope

[Python exact replay](../sims/ArchdeaconMinorityTilt10.py) reconstructs the engine from the pinned A80 compressed C++ source (decoded SHA256 90fe3a9af5a8b2edff41bde033889fce2f99dc52fc53f5e4c3b5a4222d7be21c; transformed SHA256 7273497b1e78045d870a5f7dc24eaf9f9c79d9ae88764369d9bcc619d8f91277), compiles with assertions, checks the strict cuts, and compares each complete exact stdout digest and class count. The local full census completed, including an empty order-17 cutoff. [Lean scalar replay](../sims/ArchdeaconMinorityTilt10.lean) checks the square expansion, diagonal budget, complete strict cut chain, exact coefficient and strict improvement under Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; four declarations axiom-free and one with standard axioms only. This is not an end-to-end kernel formalization of the rotation enumeration, nor a new full solution.

Exploration with larger D/B revealed new odd-containing low-tail classes, so no extrapolation of the even-free minima or uncompleted larger-weight census is used. The rank-one minority weights and complete higher-order census, together with the separate [signed-Gram pivot theorem](two-root-star-cut-agent10.md), are the two completed advances of this incarnation.
