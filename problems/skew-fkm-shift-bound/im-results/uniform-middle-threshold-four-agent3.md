# Four-times quadratic threshold for the four-run skew shift theorem

Agent 3, 2026-12-15. Author-level analytic strengthening of Theorem A in [the uniform-middle manuscript](four-run-uniform-middle-quadratic-agent3.md). The exact unscaled integer construction and lower-bound classification are unchanged; the sufficient shorter-arm threshold improves from \(64(c+2)^2\) to \(4(c+2)^2\). Combined with Agent 34's separate near-chain theorem at threshold \(12k^2\), this also improves the all-aspect-ratio corollary. This is a proof refinement, not a new original-problem count. Independent review pending.

## Statement

For
\[
\sigma=(r+c,c+1,1^{s-1})/(c),\quad R=\max(r,s),\quad S=\min(r,s),
\]
the exact minimum nonnegative-integer shift cap is
\[
K=R-1+\mathbf1_{\{r=s,\ c\text{ even}\}}
\]
whenever
\[
\boxed{S\ge4(c+2)^2.}
\]
The lower-bound proof from the main manuscript is unchanged. The proof below replaces only the sufficient upper-bound threshold and its dependent corollary.

## Sharpened coefficient margins

Retain \(p_j=[t^j]F_c(t)\), \(C=(r+s+1)_c\binom{r+s}{S}\), and the exact polynomial-part identity
\[
P(t)=U_c(t)-\beta s/(r+s)-(t-1)W(t).
\]
The established positive-hook and correction-recurrence estimates give, for \(1\le j\le c\),
\[
(1-c/S)p_j\le [t^j]U_c\le(1+2c^2/S)p_j,
\]
\[
[t^{j-1}]W/p_j\le(c^2/R)(c/R)^{j-1},\qquad
[t^j]W/p_j\le(c^2/R)(c/R)^j.
\]
Since \(S\ge4(c+2)^2\), we have \(c/S\le1/32\), \(c^2/S\le1/4\), and \(c^3/S^2\le1/128\). Therefore
\[
\frac{23}{32}p_j\le [t^j]P\le
\left(1+\frac12+\frac1{128}\right)p_j.
\tag{A}
\]

For the positive-pole main transport, write \(M_j\) for the absolute normalized coefficient cost in degree \(j\). The inverse-moment identity (4.2) of the main manuscript gives, for odd \(c\), and for even \(c\) below its top degree,
\[
\frac{M_j}{p_j}\le
\frac{4c}{r+s+c}\left(\frac{3c(c+1)}S\right)^{j-1}
\le\frac1{16}.
\]
Indeed the prefactor is at most \(2c/S\le c/[2(c+2)^2]\le1/16\), and the base is below \(3/4\). For even \(c\) at \(j=c\), use the separate \(a=c-2\) estimate:
\[
\frac{M_c}{p_c}\le
\frac{4c^2}{r+s+c}
\left(\frac{3(c+1)}S\right)^{c-2}
\le\frac18.
\]
For \(c=2\), the last bound is \(2c^2/S\le1/8\); for \(c\ge3\), the prefactor is less than \(1/2\) and the base is at most \(3/20\), so the product is again below \(1/8\). Thus \(M_j\le Cp_j/8\) in every parity and degree.

The integer-radix rounding error from the main proof is at most \(Cp_j/32\), since
\[
\frac{8(c+2)2^c c!}{2^S}<\frac1{32}
\qquad(S\ge4(c+2)^2).
\]
For example, \(c!\le2^{c^2}\) and \(c+2\le2^{c+1}\) make the strict inequality immediate. Combining these estimates with (A) yields
\[
\boxed{\frac{Cp_j}{2}\le f_j\le2Cp_j\quad(1\le j\le c).}
\tag{B}
\]
For the lower inequality, \(23/32-1/8-1/32>1/2\); for the upper inequality, \(1+1/2+1/128+1/8+1/32<2\).

## The constant coefficient

The lower bound \(f_0>0\) in Section 5 of the main manuscript remains valid at the new threshold. Its numerical requirement was
\[
2^S>16\cdot2^{2c}S^{2c+2},\qquad S\ge3c.
\]
This follows already from \(S\ge4(c+2)^2\): using \(\log_2(c+2)\le c+1\), the logarithm of the right-hand side at the threshold is at most
\[
4+2c+(2c+2)(2c+4)<4(c+2)^2,
\]
and \(2^S/S^{2c+2}\) is increasing in this range, since \((1+1/S)^{2c+2}<2\).

For the upper bound, the constant term of the polynomial part satisfies
\[
P(0)=v_0-\beta s/(r+s)+W(0)\le v_0+W(0)
\le\frac1{S+1}+\frac cR\le\frac1{36}+\frac1{32}<\frac1{16}.
\]
Here \(v_0=c!/(s+1)_c\le1/(s+1)\), and each of the \(c\) summands in \(W(0)\) is at most \(1/R\).

The sign can be checked directly by polynomial division. For odd \(c\),
\[
t^{c+1}=(t+k)\sum_{j=0}^{c}(-k)^j t^{c-j}+(-k)^{c+1},
\]
so the quotient has constant \((-k)^c=-k^c\), while the residue is \(k^{c+1}\). For even \(c\), put \(d=K-k>0\); then
\[
t^c(t+K)=(t+k)t^c+d\,t^c,\qquad
t^c=(t+k)\sum_{j=0}^{c-1}(-k)^j t^{c-1-j}+(-k)^c.
\]
The quotient constant is \(d(-k)^{c-1}=-dk^{c-1}\), while the residue is \(dk^c\). In both cases the residue term evaluated at zero is \(H_k/(Ck)\), and the polynomial-part constant is its negative.

For each positive pole \(t=-k\), the fractionally transported main rational term vanishes at \(t=0\). Its residue term has value \(H_k/(Ck)\), so the polynomial part has constant \(-H_k/(Ck)\). Subtracting that polynomial part therefore adds \(+H_k/(Ck)\) to the remaining constant. Every other residue-word quotient contains the pole factor \(t+k\) and reduces to a product of \(c\) nonnegative shift factors; its constant is nonnegative, so subtracting it cannot increase \(f_0\).

The regular constant contributed by the positive-pole main words is at most
\[
\sum_{k=1}^{S-1}\frac{H_k}{Ck}
\le\frac1{(r+s+c)\binom{r+s}{S}}
\sum_{l=2}^{S}2l\binom rl\binom sl
\le\frac{2rs}{(r+s)(r+s+c)}<\frac12.
\]
We used \(l^2/(l-1)\le2l\) and
\[
\sum_l l\binom rl\binom sl=\frac{rs}{r+s}\binom{r+s}{S}.
\]
The zero-pole words and all regular digit words are subtracted from the remaining polynomial, so they cannot increase its constant. Therefore
\[
\boxed{0<f_0\le\frac9{16}C<C.}
\tag{C}
\]

## Radix completion at the new threshold

Let \(K\ge S-1\ge4(c+2)^2-1\), so
\[
q:=c^2/K<1/4.
\]
At stage zero, (C), \(p_j\ge c^{-j}\), and \(\binom cj\le c^j/j!\) bound the degree-\(j\) expenditure relative to \(Cp_j\) by
\[
\frac{\binom cj f_0}{C K^j p_j}
\le\frac9{16}\frac{q^j}{j!}\le\frac9{64}.
\]
For stages \(i\ge1\), use (B) and the aligned coefficient-carry inequality (6.2) in the main manuscript. With \(A=c(c-1)/2\) and \(x=A/K<1/8\),
\[
\sum_{i=1}^{j-1}
\frac{\binom{c-i}{j-i}f_i}{C K^{j-i}p_j}
\le2(e^x-1)
\le\frac{2x}{1-x}<\frac27,
\]
using \(e^x\le(1-x)^{-1}\) for \(0\le x<1\). The total earlier digit-word expenditure is still less than \(Cp_j/32\); the bound \(c2^{c+1}c!/2^S<1/32\) follows even at the new threshold.

Consequently, before coefficient \(j\) is spent, its prior expenditure is strictly less than
\[
Cp_j\left(\frac9{64}+\frac27+\frac1{32}\right)
=\frac{205}{448}Cp_j
<\frac12Cp_j\le f_j.
\]
Together with \(f_0>0\), this proves every integer radix-completion stage is legal. All residue words and all remaining words have nonnegative integer multiplicities, and the final remainder is exhausted exactly. This proves the claimed \(4(c+2)^2\) threshold without rational rescaling.

## All-aspect-ratio corollary and scope

If \(S<4(c+2)^2\), transpose if necessary to mark the longer arm as a row. Its length is \(R\), and the number of other cells is \(k=S+c\ge2\). Agent 34's [near-chain theorem](near-chain-twelve-agent34.md) gives the same cap as soon as \(R\ge12(S+c)^2\). Hence the combined classification holds whenever
\[
R\ge12(4(c+2)^2+c)^2,
\]
regardless of \(S\). This dependency is an author-level result by a different identity; the improvement itself still awaits independent review.

The exact certificate script remains a finite diagnostic, not the proof. Its 160 CI cases test the even/odd and balanced/unequal constructions at the theorem threshold \(S=4(c+2)^2\). It also checks 2,500 literal identities, 1,960 inverse-moment identities, and 3,757 integer/residue conditions. The theorem established here is \(4(c+2)^2\). Arbitrary unbounded non-chain eroded cores remain open.
