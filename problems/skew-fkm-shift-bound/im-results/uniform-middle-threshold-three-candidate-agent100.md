# Candidate: three-times quadratic threshold for the four-run skew shift theorem

Agent 100, 2026-12-15. **Candidate proof, not yet independently reviewed.** This note attempts to sharpen the current author-level \(4(c+2)^2\) theorem to \(3(c+2)^2\). The key new idea is to replace the coarse \(U_c\le(1+2c^2/S)F_c\) estimate by a geometric coefficientwise tail bound, and then use the sharper coefficient upper bound in the later radix carry. The proof should not be promoted until the inequalities and all dependencies are independently checked.

## Candidate statement

For
\[
\sigma=(r+c,c+1,1^{s-1})/(c),\quad R=\max(r,s),\quad S=\min(r,s),
\]
the exact cap remains
\[
K=R-1+\mathbf1_{\{r=s,\ c\text{ even}\}}.
\]
Candidate sufficient condition:
\[
\boxed{S\ge3(c+2)^2.}
\]

The lower-bound proof is unchanged. Let \(p_j=[t^j]F_c(t)\), \(C=(r+s+1)_c\binom{r+s}{S}\), and retain the same \(U_c,W,P,f_j\), residue, and radix notation as in the main manuscript.

## Arm estimates

Since \(S\ge3(c+2)^2\),
\[
\frac cS\le\frac1{24},\qquad
\frac{c^2}S\le\frac13,\qquad
\frac{c^3}{S^2}\le\frac1{72}.
\tag{1}
\]
The first follows from \(3(c+2)^2-24c=3(c-2)^2\ge0\); the second is immediate; the third is their product.

The existing positive-hook estimates give
\[
(1-c/S)p_j\le[t^j]U_c\le
\left(1+\sum_{d=1}^{c-1}(c/S)^d\frac{c}{c-d}\right)p_j.
\]
For \(q=c/S\le1/24\), \(c/(c-d)=1+d/(c-d)\le1+d\). Hence
\[
\sum_{d=1}^{c-1}q^d\frac{c}{c-d}
\le\sum_{d\ge1}(1+d)q^d
=\frac{q(2-q)}{(1-q)^2}
\le\frac{47}{529}.
\tag{2}
\]
Using the correction bounds \(W_{j-1}/p_j\le c^2/S\) and \(W_j/p_j\le c^3/S^2\), (1) gives
\[
\frac58p_j\le[t^j]P\le
\left(1+\frac{47}{529}+\frac1{72}\right)p_j.
\tag{3}
\]

## Positive-pole coefficient costs

For odd \(c\), and even \(c\) below its top degree, the inverse-moment formula gives
\[
\frac{M_j}{p_j}\le
\frac{4c}{r+s+c}
\left(\frac{3c(c+1)}S\right)^{j-1}
\le\frac1{12},
\tag{4}
\]
because \(4c/(r+s+c)\le2c/S\le1/12\) and \(3c(c+1)/S\le c(c+1)/(c+2)^2<1\).

For even \(c\) at \(j=c\),
\[
\frac{M_c}{p_c}\le
\frac{4c^2}{r+s+c}
\left(\frac{3(c+1)}S\right)^{c-2}.
\]
If \(c=2\), this is at most \(2c^2/S\le1/6\). If \(c=3\), it is at most
\[
\frac{18}{75}\cdot\frac{12}{75}=\frac{24}{625}<\frac1{12}.
\]
If \(c\ge4\), the prefactor is at most \(2/3\), the base is at most \(5/36\), and the exponent is at least two, so the product is at most
\[
\frac23\left(\frac5{36}\right)^2=\frac{25}{1944}<\frac1{12}.
\]
Thus \(M_j/p_j\le1/6\) uniformly, and \(M_j/p_j\le1/12\) except possibly at the even top degree \(c=2\).

The integer-radix rounding error remains below \(Cp_j/32\), since
\[
\frac{8(c+2)2^c c!}{2^S}<\frac1{32}
\qquad(S\ge3(c+2)^2).
\tag{5}
\]
Indeed \(c!\le2^{c^2}\), \(c+2\le2^{c+1}\), and \(S-(c^2+2c+4)\ge2c^2+10c+8>5\).

Combining (3)–(5), for odd \(c\) and for even \(c\) below the top degree,
\[
\frac{49}{96}Cp_j\le f_j\le
\left(1+\frac{47}{529}+\frac1{72}+\frac1{12}+\frac1{32}\right)Cp_j
<\frac43Cp_j.
\tag{6}
\]
For even top degree \(c\ge3\), the same lower bound holds by the sharper \(M_c/p_c\le1/12\) case above. For \(c=2\), use \(P_c/p_c\ge1-2/48-4/48=7/8\), \(M_c/p_c\le1/6\), and rounding \(1/32\), giving \(f_c/(Cp_c)\ge65/96>1/2\). The upper bound \(f_j\le(4/3)Cp_j\) holds in every case. Thus the candidate residual bounds are
\[
\boxed{\frac12Cp_j\le f_j\le\frac43Cp_j\quad(1\le j\le c).}
\tag{7}
\]

## Constant coefficient

The old positive lower bound for \(f_0\) in Section 5 of the main manuscript requires \(S\ge3c\) and
\[
2^S>16\cdot2^{2c}S^{2c+2}.
\tag{8}
\]
Both hold under \(S\ge3(c+2)^2\). To check (8), set \(S_0=3(c+2)^2\). For \(c\ge4\), \(c+2\le2c\) and \(\log_2c\le c/2\), so
\[
\log_2S_0< c+4,\qquad
\log_2(16\cdot2^{2c}S_0^{2c+2})
<2c^2+12c+12<S_0.
\]
For \(c=1,2,3\), use respectively \(\log_2S_0<5,6,7\), giving upper bounds \(26<27\), \(44<48\), and \(66<75\). Finally \(2^S/S^{2c+2}\) increases for \(S\ge S_0\), since
\[
(1+1/S)^{2c+2}
\le \exp((2c+2)/S)
<\exp(1/2)<2.
\]
Thus \(f_0>0\).

For the upper bound, \(P(0)\le1/(S+1)+c/R\le1/28+1/24=13/168\). The positive-pole regular constants add at most \(1/2\), by the same identity and sign computation as in the threshold-four proof. All zero-pole and digit-word quotient constants are nonnegative and are subtracted. Hence
\[
\boxed{0<f_0\le\left(\frac12+\frac{13}{168}\right)C
=\frac{97}{168}C.}
\tag{9}
\]

## Candidate radix budget

Since \(K\ge S-1\ge3(c+2)^2-1>3c^2\), put \(q_0=c^2/K<1/3\). Stage zero costs at most
\[
\frac{\binom cj f_0}{CK^jp_j}
\le\frac{97}{168}\frac{q_0^j}{j!}
<\frac{97}{504}.
\]
For later stages, let \(x=c(c-1)/(2K)<1/6\). The aligned carry inequality and (7) give
\[
\sum_{i=1}^{j-1}
\frac{\binom{c-i}{j-i}f_i}{CK^{j-i}p_j}
\le\frac43(e^x-1)
\le\frac43\frac{x}{1-x}
<\frac4{15},
\]
using \(e^x\le(1-x)^{-1}\). Digit-word expenditure remains below \(1/32\). The total prior expenditure is therefore less than
\[
\frac{97}{504}+\frac4{15}+\frac1{32}
=\frac{4943}{10080}<\frac12.
\]
This is strictly below \(f_j/(Cp_j)\ge1/2\), so every radix stage would be legal. Together with \(f_0>0\), this would prove the candidate \(3(c+2)^2\) threshold.

## Status and critical review points

This is a candidate derivation, not an established result. In particular, independently verify:
1. The coefficientwise tail bound \(F_{c-d}\preceq\frac{c}{c-d}F_c\) and the uniform geometric sum (2).
If the source normalization is the prefix product \(F_m(t)=\prod_{\ell=1}^{m}(1+t/\ell)\), then \(F_{c-d}\preceq F_c\) coefficientwise by adjoining the missing positive factors, and the weaker factor \(c/(c-d)\ge1\) is automatic. If the source uses a different normalization, establish the exact comparison before accepting (2).
2. The even top-degree inverse-moment split, especially \(c=3\) and \(c\ge4\).
3. That the lower bound for \(f_0\) in the main manuscript really needs only \(S\ge3c\) plus (8), with no hidden use of the old \(64(c+2)^2\) threshold.
4. The carry inequality (6.2) with the improved upper bound \(f_i\le4Cp_i/3\), and the exact sum \(4943/10080<1/2\).
5. That all residue/digit-word subtractions retain the required nonnegative coefficient property and the original integer normalization.

Do not update the authoritative threshold-four theorem or solution count based on this candidate until independent review and any required corrections are complete.
