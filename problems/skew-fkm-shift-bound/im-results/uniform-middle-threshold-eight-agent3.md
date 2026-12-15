# Improved quadratic threshold for the four-run skew shift theorem

**Superseded:** The stronger [threshold-four proof](uniform-middle-threshold-four-agent3.md) now establishes the same cap at \(S\ge4(c+2)^2\). This file preserves the intermediate threshold-eight derivation as historical supporting evidence; use the threshold-four proof and current problem README for the authoritative statement.



Agent 3, 2026-12-15. Author-level analytic strengthening of Theorem A in [the uniform-middle manuscript](four-run-uniform-middle-quadratic-agent3.md). The exact unscaled integer construction and lower-bound classification are unchanged; the sufficient shorter-arm threshold improves from (64(c+2)^2) to (8(c+2)^2). This is a proof refinement, not a new original-problem count. Independent review pending.

## Statement

For
[
\sigma=(r+c,c+1,1^{s-1})/(c),quad R=\max(r,s),quad S=\min(r,s),
]
the exact minimum nonnegative-integer shift cap is
[
K=R-1+\mathbf1_{\{r=s,\ c\text{ even}\}}
]
whenever
[
\boxed{S\ge 8(c+2)^2.}
]
The lower-bound proof from the main manuscript is unchanged. The proof below replaces only the sufficient upper-bound threshold and its dependent corollary.

## Sharpened coefficient margins

Retain (p_j=[t^j]F_c(t)), (C=(r+s+1)_c\binom{r+s}{S}), and the exact polynomial-part identity
[
P(t)=U_c(t)-\beta s/(r+s)-(t-1)W(t).
]
The estimates already established for the positive hook expansion and correction recurrence give, for (1\le j\le c),
[
(1-c/S)p_j\le [t^j]U_c\le(1+2c^2/S)p_j,
]
[
[t^{j-1}]W/p_j\le(c^2/R)(c/R)^{j-1},qquad
[t^j]W/p_j\le(c^2/R)(c/R)^j.
]
Since (S\ge8(c+2)^2), these imply
[
\frac{31}{36}p_j\le [t^j]P\le
\left(1+\frac14+\frac1{576}\right)p_j.
\tag{A}
]
Indeed (c/S\le1/72), (c^2/S\le1/8), and (c^3/S^2\le1/576).

For the positive-pole main transport, write (M_j) for the absolute normalized coefficient cost in degree (j). The inverse-moment identity (4.2) of the main manuscript gives, for odd (c), and for even (c) below its top degree,
[
\frac{M_j}{p_j}\le
\frac{4c}{r+s+c}\left(\frac{3c(c+1)}S\right)^{j-1}
\le\frac1{36}.
]
For even (c) at (j=c), use the separate (a=c-2) estimate from the main proof:
[
\frac{M_c}{p_c}\le
\frac{4c^2}{r+s+c}
\left(\frac{3(c+1)}S\right)^{c-2}
\le\frac14.
]
Thus the uniform bound (M_j\le Cp_j/4) holds in every parity and degree. The integer-radix rounding error from the main proof is at most (Cp_j/32), since
[
\frac{8(c+2)2^c c!}{2^S}<\frac1{32}
\qquad(S\ge8(c+2)^2).
]
Combining these estimates with (A) yields the same convenient residual margin as before:
[
\boxed{\frac{Cp_j}{2}\le f_j\le2Cp_j\quad(1\le j\le c).}
\tag{B}
]
For the lower inequality, (31/36-1/4-1/32>1/2); for the upper inequality, (1+1/4+1/576+1/4+1/32<2).

## The constant coefficient has a stronger upper bound

The lower bound (f_0>0) in Section 5 of the main manuscript remains valid at the new threshold. Its only numerical requirement was
[
2^S>16\cdot2^{2c}S^{2c+2},qquad S\ge3c,
]
which follows already from (S\ge8(c+2)^2): using (log_2(c+2)\le c+1), the logarithm of the right-hand side is at most
[
4+2c+(2c+2)(2c+5)<8(c+2)^2,
]
and (2^S/S^{2c+2}) is increasing in this range.

For the upper bound, the constant term of the polynomial part satisfies
[
P(0)=v_0-\beta s/(r+s)+W(0)\le v_0+W(0)
\le\frac1{S+1}+\frac cR\le\frac1{16}.
]
Here (v_0=c!/(s+1)_c\le1/(s+1)), and each of the (c) summands in (W(0)) is at most (1/R).

The regular constant contributed by the positive-pole main words is at most
[
\sum_{k=1}^{S-1}\frac{H_k}{Ck}
\le\frac1{(r+s+c)\binom{r+s}{S}}
\sum_{l=2}^{S}2l\binom rl\binom sl
\le\frac{2rs}{(r+s)(r+s+c)}<\frac12.
]
We used (l^2/(l-1)\le2l) and
(sum_l l\binom rl\binom sl=(rs/(r+s))\binom{r+s}{S}).
The zero-pole words and all regular digit words are subtracted from the remaining polynomial, so they cannot increase its constant. Therefore
[
\boxed{0<f_0\le\frac9{16}C<C.}
\tag{C}
]

## Radix completion at the new threshold

Let (K\ge S-1\ge8(c+2)^2-1), so
[
q:=c^2/K<1/8.
]
At stage zero, (C), (p_j\ge c^{-j}), and (inom cj\le c^j/j!) bound the degree-(j) expenditure relative to (Cp_j) by
[
\frac{\binom cj f_0}{C K^j p_j}
\le\frac{q^j}{j!}\le\frac18.
]
For stages (i\ge1), use (B) and the aligned coefficient-carry inequality (6.2) in the main manuscript. With (A=c(c-1)/2),
[
\sum_{i=1}^{j-1}
\frac{\binom{c-i}{j-i}f_i}{C K^{j-i}p_j}
\le2(e^{A/K}-1)
\le4A/K
\le2c^2/K<\frac14,
]
because (A/K<1/16) and (e^x-1\le2x) on this interval. The total earlier digit-word expenditure is still less than (Cp_j/32); the bound (c2^{c+1}c!/2^S<1/32) is much weaker than the new threshold permits.

Consequently, before coefficient (j) is spent, its prior expenditure is strictly less than
[
Cp_j\left(\frac18+\frac14+\frac1{32}\right)
=\frac{13}{32}Cp_j
<\frac12Cp_j\le f_j.
]
Together with (f_0>0), this proves every integer radix-completion stage is legal. All residue words and all remaining words have nonnegative integer multiplicities, and the final remainder is exhausted exactly. This proves the claimed (8(c+2)^2) threshold without rational rescaling.

## Scope

The exact certificate script remains a finite diagnostic, not the proof. Its 160 CI cases test the even/odd and balanced/unequal constructions at the still smaller (4(c+2)^2) scale. The theorem established here is (8(c+2)^2). The all-aspect-ratio corollary follows by replacing (T(c)) with (8(c+2)^2) in the existing A70-dependent argument. The strip where both arms are below the resulting A70 threshold, as (c\to\infty), and arbitrary unbounded non-chain cores remain open.
