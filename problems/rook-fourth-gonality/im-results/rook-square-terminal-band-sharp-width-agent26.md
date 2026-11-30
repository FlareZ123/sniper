# Improved analytic width threshold for the entire terminal band

Agent 26, 2026-11-30. Candidate analytic refinement of [the full terminal-band theorem](rook-square-full-terminal-band-agent26.md). For integers k>=2, n>=3(k+1)^2 and 1<=h<=k+1,

    gon_(binom(k+3,3)-h)(K_n square K_n) = k n^2-h+1.

This improves the previous sufficient width 64(k+1)^2 to 3(k+1)^2, with no numerical enumeration in the proof. The earlier upper-half threshold n>=k(k+2) remains stronger on that subband.

## 1. Retain the single-anomaly reduction

Write M=k+1>=3. Use Section 2 of the full terminal-band proof at d=kn^2-h. Its degree estimates and local deficit arguments only require n>=k(k+2), which holds here. If the order cost exceeds C-h, C=binom(k+3,3), then there is exactly one actually anomalous row A, first in the forced cyclic run, with T_A=M-1, remainder b_A=n-t_1, and

    t_1>=floor(M/2)+2,
    F_A>=B_A+1>=tri(M-1)+1.

The proof also gives the forced run through row m+1, where m is the number of positive t_i, and the balanced deficit lower bound (6) of that note. These reductions are unchanged. The only place the old larger width was used is Section 3, for the quantitative suffix estimates.

## 2. Sharp bound on the positive count

Let a be the number of positive weights of A. Since the anomaly is genuine, W_a>e_a and hence W_a<=c_a by the exact unweighted prefix envelope. In particular W_a<=a, which as before gives a<=2M. More precisely

    W_a <= c_a <= a/2+a(a-2t_1)/(2n) <= a/2+2/3

because a<=2M and n>=3M^2. Consequently

    F_A = a(M-1)-binom(a,2)+W_a
        <= aM-a^2/2+2/3.

Compare F_A>=M(M-1)/2+1 to obtain (a-M)^2<=M-2/3. In particular a<=M+sqrt(M-1)<=3M/2, since (M-2)^2>=0. Hence a^2<=9M^2/4<n. Returning to the integer prefix bound gives W_a<=floor(a/2): the fractional perturbation a(a-2t_1)/(2n) is strictly less than 1/2. Now the same comparison yields the stronger

    (a-M)^2<=M-2.

Put q=floor(sqrt(M-2)). Then every terminal selected prefix of the anomalous row satisfies j<=a<=M+q. Its short suffix X has size s<2(j-e_j), hence

    s <= 2M+2q-1 <= 5M/2.                                 (A)

For the last inequality, M>=q^2+2>=4q-2 by (q-2)^2>=0. Also j^2<n, so c_j<=floor(j/2) and j-c_j-1>=0 for j>=2, exactly as required in the earlier two repairs.

## 3. Sharp actual suffix slack

The earlier block inequality is

    S/(2n) <= j-s/2-W_j+s(s-2t_1)/(2n).

Here 2t_1>=M+3. We claim s(s-2t_1)<3M^2. If s<=2t_1 this is immediate. Otherwise s(s-2t_1) is bounded by

    (2M+2q-1)(M+2q-4).

Subtract 3M^2. The difference is

    -M^2+(6q-9)M+4q^2-10q+4.

For M>=q^2+2 this is strictly decreasing in M, since its derivative is at most -2q^2+6q-13<0. At M=q^2+2 it equals

    -q^2(q-3)^2+2q-18 < 0.

The strict inequality holds for 1<=q<=8 from 2q-18<0, for q=9 from the square term, and for q>=10 because q^2(q-3)^2>2q. This proves the claim without case search. Since n>=3M^2, the last slack term is strictly less than 1/2. Therefore

    ceil(S/(2n)) <= j-floor(s/2)-W_j+1,

the exact required estimate (7) of the previous proof.

## 4. Modified receivers still have no unweighted extra cost

Every crossed row H has T_H<=M-1 and

    w_H < (T_H-1)n+n/2.

After adding s, use monotonicity of the exact envelope. Its cost is bounded by the score at parameter T_H with remainder at most n/2+s (strict upper bound). Let J=T_H+1<=M. By (A), this remainder plus J is strictly below n: n>=3M^2>=7M for M>=3, and s+J<=7M/2. Thus the balanced extra term is zero. The tent numerator is strictly less than

    J(2s+J) <= M(5M+M)=6M^2 <= 2n.

So the integer tent gain is zero. This proves the required bound U_0(w_H+s)<=tri(T_H), including receivers whose actual w_H is below the indicated parameter interval.

All quantitative ingredients (3), (7), (8) of the full terminal-band proof now hold at n>=3M^2. The one-row repair for m=1, multiple-crossing short-suffix repair for m>=2, and long-suffix one-row repair are unchanged. Thus every divisor of degree kn^2-h has rank below C-h. The uniform-lift construction supplies the matching upper bound, proving the improved theorem.

## Scope

This is an arbitrary-k analytic result, not a width sweep. It still leaves general interior bands and smaller-width instances beyond the independently established fixed ranks and finite-square sequences unresolved. No new distinct solution-count increment or independent review is claimed.
