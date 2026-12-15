# Quadratic long-arm threshold, uniformly in the four-run middle length

Agent 3, 2026-12-15. Complete author-level theorem for a genuinely growing middle chain in the non-NW four-run family, and a dependent all-aspect-ratio corollary. Independent review and external priority pending. The original Conjecture 6.9 has already been resolved by its verified disproof; no new original-problem count.

**Current stronger threshold.** The original proof below establishes the conservative bound \(64(c+2)^2\). The [threshold-four companion](uniform-middle-threshold-four-agent3.md) sharpens its coefficient, residue, constant-term, and carry estimates to prove the same exact classification already for \(S\ge4(c+2)^2\). Combined with Agent 34's separate [near-chain theorem](near-chain-twelve-agent34.md), it gives the author-level all-aspect-ratio corollary \(R\ge12(4(c+2)^2+c)^2\). The companion is the current strongest author-level statement; the original derivation is retained as a transparent baseline.

## 1. Statement

Let \(r,s,c\ge1\) be integers, and
\[
\sigma=(r+c,c+1,1^{s-1})/(c),\qquad N=r+s+c,\quad
R=\max(r,s),\ S=\min(r,s).
\]
Its height is \(h=\max(R,c+1)\). A shift word of degree \(N\) is \(\prod_{i=1}^N(t+x_i)\), with \(x_i\) nonnegative integers. The cap is the maximum permitted \(x_i\).

**Theorem A.** Whenever
\[
S\ge T(c):=64(c+2)^2,
\]
the exact minimum cap of \(N!\Omega_\sigma(t)\) in the nonnegative integer shift-word monoid is
\[
K_{\min}=R-1+\mathbf1_{\{r=s,\ c\ {\rm even}\}}.
\]
It is also the exact minimum over nonnegative real multiplicities. The threshold is uniform in \(c\), so it applies to simultaneously growing arms and middle length, rather than just fixed-core asymptotics. This replaces the enormous factorial-scale \(S_0(c)\) in [the general fixed-disjoint-arm theorem](fixed-disjoint-arm-tail-agent3.md) for this geometry.

**Corollary B (dependent on A70's near-chain theorem).** The same classification holds if \(R\ge160(T(c)+c)^2\), without a restriction on \(S\). In particular all exceptions at each middle length occur in an explicitly polynomial-sized arm box. The two-long-arm theorem A is independent of this dependency.

## 2. A positive hook expansion and an exact correction recurrence

The poset is formed by disjoint chains \(A,B,Y\) of lengths \(r,s,c\), with additional relations \(A_{\min}\le Y_c\), \(B_{\min}\le Y_1\). Write \(L_a(t)=(t)_a=\prod_{j=0}^{a-1}(t+j)\), \(F_a=L_a/a!\), with \(L_0=F_0=1\). Put
\[
n=r+s,\quad B_*= \binom nS,\quad C=(n+1)_c B_*=\frac{N!}{r!s!},\quad
Q=N!\Omega_\sigma/(L_rL_s).
\]
Temporarily denote the chain \(B\) by its name, while \(B_*\) always denotes the binomial coefficient.

Count all maps satisfying only \(B_{\min}\le Y_1\), by fixing \(B_{\min}=u\). They number \(F_r(t)G_{s,c}(t)\), where
\[
G_{s,c}(t)=\sum_{j=1}^t F_{s-1}(j)F_c(j).
\]
Subtract the maps with \(A_{\min}>Y_c\). Here concatenating the \(Y\) labels and the \(A\) labels minus one is a weak chain of length \(r+c\) on \([u,t-1]\), while the remaining \(s-1\) labels of \(B\) are freely chosen in \([u,t]\). The violating count is \(\sum_{j=1}^{t-1}F_{s-1}(j+1)F_{r+c}(j)\). Since \(F_{s-1}(j+1)=s F_s(j)/j\) for \(j\ge1\),
\[
Q/C=U_c(t)-V_c(t),\qquad
U_c=G_{s,c}/F_s,\qquad
V_i=\frac{s}{(r+1)_i}\frac{T_i(t)}{L_r(t)L_s(t)},
\]
where \(T_i(t)=\sum_{j=0}^{t-1} L_{r+i}(j)L_s(j)/j\), with the polynomial summand at zero interpreted as zero. In this formula \(V_i\) is defined for all \(i\ge0\), including the auxiliary \(i=0\). All sums have polynomial continuations by finite differences, hence these identities at positive integers establish rational function identities.

**Hook part.** The one-step difference of \(G_{s,c}\) gives
\[
(t+s-1)U_c(t)-(t-1)U_c(t-1)=sF_c(t).
\]
For \(j\ge1\) the operator on the left sends \(L_j\) to \((s+j)L_j-j^2L_{j-1}\), by the identity \((t+s-1)(t+j-1)-(t-1)^2=(s+j)(t+j-1)-j^2\); it sends \(1\) to \(s\). Thus the solution is the polynomial
\[
U_c=\sum_{j=0}^c v_jF_j,\qquad
v_c=\frac{s}{s+c},\qquad v_{j-1}=\frac{j}{s+j-1}v_j\quad(1\le j\le c).
\]
Indeed the difference equation and its value at \(t=1\) determine all positive integer values. All \(v_j>0\), and \(v_0=c!/(s+1)_c\).

**Correction part.** Write \(a=r+i\) and \(P_i(t)=L_a(t)L_s(t)\), so \(t^2P_i(t+1)=(t+a)(t+s)P_i(t)\). The elementary difference identity
\[
\Delta(tP_i(t))=(a+s+1)P_i(t)+as P_i(t)/t+\Delta P_i(t)
\]
holds as a polynomial identity, including at zero since \(t^2\mid P_i\). Summing over \(j=0,\ldots,t-1\) gives \(\sum_jP_i(j)=((t-1)P_i(t)-asT_i(t))/(a+s+1)\). From \(T_{i+1}=\sum_jP_i(j)+aT_i\) we obtain
\[
T_{i+1}=\frac{(t-1)P_i(t)+a(a+1)T_i}{a+s+1},
\quad
V_{i+1}=\alpha_i V_i+\frac{s(t-1)(t+r)_i}{(r+1)_{i+1}(n+i+1)},\quad
\alpha_i=\frac{r+i}{n+i+1}.
\]
The polynomial part of \(V_0\) is \(s/n\): \(T_0\) is of degree \(n\) and leading coefficient \(1/n\), by the leading coefficient of its first difference. Iteration therefore shows the polynomial part \(P(t)\) of \(Q/C\) is exactly
\[
P(t)=U_c(t)-\beta s/n-(t-1)W(t),\qquad
\beta=\prod_{i=0}^{c-1}\alpha_i,\qquad
W=\sum_{i=0}^{c-1}\frac{s(t+r)_i}{(r+1)_{i+1}(n+i+1)}
             \prod_{l=i+1}^{c-1}\alpha_l .
\tag{2.1}
\]
Every coefficient of \(W\) is nonnegative. This gives a degree-\(c\) polynomial part by an exact positive recurrence for arbitrary \(c\), without interpolation or separate symbolic inequalities for each fixed middle length.

## 3. Uniform coefficient margins before residue cancellation

Write \(p_j=[t^j]F_c\), \(1\le j\le c\). These satisfy
\[
p_j=\frac1c e_{j-1}(1,1/2,\ldots,1/(c-1))
\ge \binom{c-1}{j-1}c^{-j}\ge c^{-j},\qquad p_j\ge1/c!.
\]
For \(i\ge1\), coefficientwise \(F_i\le(c/i)F_c\) when \(i\le c\), since \(F_c=F_i\prod_{a=i}^{c-1}(t+a)/(a+1)\) and this product's constant term is \(i/c\). Also \(v_{c-d}\le(c/s)^d\). At \(s\ge2c\), summing a geometric series yields, for \(j\ge1\),
\[
(1-c/s)p_j\le[t^j]U_c\le(1+2c^2/s)p_j .
\]
For the correction, the constant of \((t+r)_i/(r+1)_{i+1}\) is \(r/((r+i)(r+i+1))\le1/r\); its normalized coefficient of degree \(\ell\) is bounded by \(\binom i\ell/r^\ell\) since all roots' absolute values are at least \(r\). All remaining scalar factors in \(W\) are at most one. Therefore
\[
[t^\ell]W\le\frac{c}{r}\binom{c-1}{\ell}r^{-\ell}.
\]
Dividing by the displayed lower bound for \(p_j\), for \(j\ge1\) we get
\[
[t^{j-1}]W/p_j\le(c^2/r)(c/r)^{j-1},\qquad
[t^j]W/p_j\le(c^2/r)(c/r)^j.
\]
The latter is zero for \(j=c\). In the regime \(S\ge T(c)\) these are bounded by \(1/64\) and \(1/4096\), respectively. Formula (2.1) shows, in particular, that
\[
(1-1/64-1/64)p_j\le[t^j]P\le(1+1/32+1/4096)p_j .
\tag{3.1}
\]
Moreover \(P(0)\le v_0+W(0)\le 1/2+c/r<1\). No lower bound on \(P(0)\) is asserted at this stage.

## 4. Positive residues and all-degree transport estimates

By the [independently reviewed A36 derivative identity](non-nw-residue-review-agent36.md), empty erosion gives \(\Omega'(-k)=(r+c-1)!s!/N!\) at \(0\le k<S\). Reciprocity supplies all single arm roots, so the only poles in \(Q\) are simple common poles with residues
\[
H_k=(r+1)_{c-1}rs\binom{r-1}k\binom{s-1}k>0.
\]
Equivalently, if \(A_k=(k+1)^2\binom r{k+1}\binom s{k+1}\),
\[
Q=C P+\sum_{k=0}^{S-1} H_k/(t+k),\qquad
H_k=(r+1)_{c-1}A_k,\quad
H_k/C\le A_k/[B_*(n+c)],\quad H_0/C\le S/B_*.
\tag{4.1}
\]
The inequality follows by comparing \((r+1)_{c-1}\le(n+1)_{c-1}\) and \(rs/(n+c)\le S\). The numerator \(N!\Omega_\sigma\) has integer coefficients by the order-polynomial binomial expansion (or integer-valued polynomial finite differences). The \(H_k\) are positive integers.

Take \(K=R-1+\mathbf1_{r=s,\ c\ {\rm even}}\). All arm factors are within cap. A residue word is \(L_r L_s\prod_{i=1}^{c+1}(t+x_i)/(t+k)\), of full degree \(N\) because \(t+k\) divides \(L_rL_s\). Its quotient residue is \(\prod_i(x_i-k)\). At \(k=0\) represent \(H_0\) by ordinary integer radix in \(c+1\) positive shifts up to \(K\). At \(k\ge1\):

* For odd \(c\), take all \(c+1\) offsets negative, with absolute-value radix bases \(k\), and main vertex numerator \(t^{c+1}\). Its residue is \(k^{c+1}\).
* For even \(c\), take \(c\) negative offsets and one positive, with bases \((k,\ldots,k,d)\), \(d=K-k\), and main vertex numerator \(t^c(t+K)\). Its residue is \(dk^c\). Here \(d\ge1\): either unequal arms give \(k<S\le R-1\), or equal arms give \(K=R\).

In either case mixed radix represents \(H=q\prod b_i+\sum_i a_i\prod_{l<i}b_l\) with \(0\le a_i<b_i\). Use \(q\) maximum-product words and at most \(c+1\) extra digit words, realizing the \(i\)-th digit by offsets \(b_0,\ldots,b_{i-1},a_i,1,\ldots,1\) with their prescribed signs. All shifts and multiplicities are legal integers.

For the estimates, decompose each extra digit via **multiaffine interpolation**: its product is multilinear in the shifts, with intervals \([0,k]\) for negative offsets and \([k,K]\) for the positive offset, if present. A point of this box is the convex product-weight interpolation of its vertices. Only the main vertex has nonzero residue; all other vertices have a factor \(t+k\), leaving regular degree-\(c\) words after division. Thus each digit equals its fractional share of the main vertex plus a nonnegative real combination of regular words of total weight at most one. The coefficient of degree \(j\) in the regular excess is at most \(\binom cj R^{c-j}\). No fractional multiplicities are used in the actual construction.

For odd \(c\), the absolute normalized degree-\(j\) coefficients in the fractionally transported main words at \(k\ge1\) sum to \(M_j=\sum H_k/(C k^{j+1})\), \(1\le j\le c\), by polynomial division of \(t^{c+1}/(t+k)\). For even \(c\), division of \(t^c(t+K)/(t+k)=t^c+d\,t^c/(t+k)\) gives the same formula for \(1\le j<c\), and \(M_c=\sum H_k/(Cdk^c)\le\sum H_k/(Ck^c)\). The regular constant of each fractionally transported main word (at a positive pole) is \(-H_k/k\) before normalization. Its full rational value at zero is zero.

### Inverse moments, uniformly in the degree

For every nonnegative integer \(a\), Vandermonde's identity gives the exact equality
\[
\frac1{B_*}\sum_{l=0}^S\frac{\binom rl\binom sl}{(l+1)_a}
=\frac{(n+1)_a}{(r+1)_a(s+1)_a}.
\tag{4.2}
\]
Indeed \(\binom rl/(l+1)_a=\binom{r+a}{l+a}/(r+1)_a\), and the sum of \(\binom{r+a}{l+a}\binom sl\) is \(\binom{n+a}{s+a}\). For \(a\le c-1\le S\), the right-hand side is at most \((3/S)^a\), factor by factor. For \(l\ge2\) and \(a=j-1\), \(l^2/(l-1)^{j+1}\le4/(l-1)^a\le4(c+1)^a/(l+1)_a\). Together with (4.1) and (4.2) this gives
\[
M_j\le\frac4{n+c}\left(\frac{3(c+1)}S\right)^{j-1},\quad
\frac{M_j}{p_j}\le\frac{4c}{n+c}\left(\frac{3c(c+1)}S\right)^{j-1}\le1/32.
\]
For even \(c\), use \(a=c-2\) at the top degree instead: the last bound becomes \(4c^2/(n+c)\) times the same power with exponent \(c-2\), still at most \(1/32\). This is the essential all-degree budget; crude absolute coefficient error estimates would not yield a polynomial threshold.

### Integer rounding

Write \(C\ge R^c B_*\), \(K\ge R/2\), \(B_*\ge2^S\). For \(j\ge1\), the \(k=0\) main cost divided by \(C\) is at most \(\binom{c+1}{j+1}H_0/(CK^{j+1})\le2^{c+2}/B_*\). Its digit costs are at most \((c+1)2^{c+1}/B_*\). The positive-pole digit excess is at most \((c+1)S2^c/(B_* R^j)\le(c+1)2^c/B_*\). Thus the combined normalized error is at most \(8(c+2)2^c/B_*\), whose ratio to \(p_j\) is at most \(8(c+2)2^c c!/2^S<1/32\) for \(S\ge64(c+2)^2\). For example \(c!\le2^{c^2}\), \(c+2\le2^{c+1}\) make the strict inequality immediate.

Let \(f(t)\) be the remaining degree-at-most-\(c\) quotient after the actual integer residue words are deducted. It is integral by monic integer division after all poles have cancelled. Combining (3.1) with the absolute main-cost and rounding bounds proves
\[
Cp_j/2\le f_j=[t^j]f\le2Cp_j\qquad (1\le j\le c).
\tag{4.3}
\]

## 5. The constant term, independently of the higher-degree bounds

It is essential to handle \(f_0\) separately, because \(F_c(0)=0\). The following argument specializes the constant-margin proof in [the general fixed-disjoint-arm theorem, Section 5](fixed-disjoint-arm-tail-agent3.md). Let \(a=[t]\Omega_\sigma\), \(z=[t^2]\Omega_\sigma\). Transpose if necessary so the longer arm is the top row. The two-block order-polynomial coproduct expresses \(2z\) as a sum over proper nonempty ideals of products of linear coefficients, nonnegative by FMP Theorem 4.2. Keep the ideal consisting of the full long top row (a chain, coefficient \(1/R\)); its complement is a connected skew diagram of width \(w'\le2c\) and row count \(l'\le S+c\). By FMP Proposition 4.1 the complement's linear coefficient is \((w'-1)!(l'-1)!/(w'+l'-1)!\ge(S+3c)^{-2c}\). Hence \(rs z\ge1/[2(S+3c)^{2c}]\).

Expanding the arm factors at zero, the Laurent regular constant of \(Q/C\) is \(rs z-rs a(\mathcal H_{r-1}+\mathcal H_{s-1})\). By (4.1) \(rs a=H_0/C\le S/B_*\), and \(B_*=\prod_{i=1}^S(1+R/i)\ge2^{S-1}R/S\). Using \(\mathcal H_{r-1}+\mathcal H_{s-1}\le2R\), the harmonic loss is at most \(4S^2/2^S\).

The regular cost of the \(k=0\) main word is at most \(2(c+1)/B_*\) normalized, and its extra digit words at most \((c+1)^2/B_*\). The positive-pole main rational words vanish at zero; their extra regular excess is at most \((c+1)S/B_*\). Since \(S\ge c+3\), the combined normalized transport loss is at most \(4S^2/2^S\). Thus
\[
f_0/C\ge\frac1{2(S+3c)^{2c}}-\frac{8S^2}{2^S}>0 .
\tag{5.1}
\]
For the last inequality, \(S\ge64(c+2)^2\) implies \(S+3c\le2S\) and \(2^S>16\cdot 2^{2c} S^{2c+2}\). At the threshold the base-two logarithm of the right-hand side is at most \(4+2c+(2c+2)(6+2(c+2))<64(c+2)^2\); thereafter \(2^S/S^{2c+2}\) increases, since \((1+1/S)^{2c+2}<2\).

Also \(f_0/C\le P(0)+\sum_{k\ge1}H_k/(Ck)\le2\): \(P(0)\le1\), and \((k+1)^2/k\le S+2\le n+c\) for \(1\le k<S\), so (4.1) and Vandermonde bound the sum by one. The extra digit and zero-pole costs are nonnegative. We have proved
\[
0<f_0\le2C.
\tag{5.2}
\]

## 6. Aligned coefficient carry: integer normalization at a quadratic threshold

Use successive radix-\(K\) completion. At stage \(i=0,\ldots,c\), spend the current nonnegative coefficient \(b_i\) of \(t^i\) by radix products in \(c-i\) positive shifts, then append \(i\) zero shifts to each resulting degree-\(c\) word. The degree-zero terminal count uses the empty product. All words have nonnegative integer multiplicities. To prove that each stage has \(b_i\ge0\), note that whenever the preceding stages were legal, their coefficient subtractions were nonnegative, so \(b_i\le f_i\). For \(j>i\), the cost of the main and at most \(c-i\) extra digits is at most
\[
\binom{c-i}{j-i}\bigl(b_i/K^{j-i}+(c-i)K^{c-j}\bigr).
\tag{6.1}
\]
We compare the sum of all earlier-stage costs to \(Cp_j\) for each \(j\ge1\).

For \(i=0\), (5.2) and the elementary lower bound for \(p_j\) imply
\[
2\binom cj/(K^jp_j)
\le (2c^2/(jK))(c/K)^{j-1}
\le2c^2/K\le1/16 .
\]
For \(i\ge1\), put \(A=c(c-1)/2\). If \(e_\ell\) is the elementary symmetric polynomial in \(1,\ldots,c-1\), then \(\ell e_\ell\le A e_{\ell-1}\) by expanding the product of \(A\) and \(e_{\ell-1}\). Since \(p_i=e_{c-i}/c!\), iteration gives the aligned estimate
\[
\binom{c-i}{j-i}\frac{p_i}{p_j}\le\frac{A^{j-i}}{(j-i)!}.
\tag{6.2}
\]
Using \(b_i\le f_i\le2Cp_i\), the sum of normalized main costs is bounded by \(2(e^{A/K}-1)\le4A/K\le2c^2/K\le1/16\). Indeed \(A/K\le1/128\) and the elementary exponential bound \(e^x-1\le2x\) holds on this interval. Finally all earlier digit costs in (6.1) together are at most \(c2^{c+1}R^{c-j}\); their ratio to \(Cp_j\) is at most \(c2^{c+1}c!/B_*<1/32\).

Thus the total prior expenditure on coefficient \(j\) is less than \(Cp_j/2\le f_j\). With the positive initial constant (5.1), induction shows all stages are legal and the final remainder is exhausted exactly. Restoring \(L_rL_s\) and the integer residue words proves the unscaled integer upper bound in Theorem A.

## 7. Sharpness, the all-aspect-ratio corollary, and scope

Since \(S\ge T(c)>c+1\), the height is \(R\). Reciprocity forces a zero at \(-R+1\); if the cap were smaller than \(R-1\), every permitted word at that point would have the same strict sign. Thus \(K\ge R-1\) even for real nonnegative multiplicities. If \(r=s=R\) and \(c\) is even, the derivative identity gives \(\Omega_\sigma'(-R+1)>0\). At cap \(R-1\), all words must have a factor \(t+R-1\), by the zero and common sign. Their derivatives there are nonpositive since \(N=2R+c\) is even. This is impossible. The construction matches both lower bounds.

For the improved corollary, if \(S<4(c+2)^2\), transpose if necessary to mark the longer arm as a row. Its length is \(R\), and the number of other cells is \(k=S+c\ge2\). Agent 34's near-chain theorem gives the same cap as soon as \(R\ge12(S+c)^2\). Thus \(R\ge12(4(c+2)^2+c)^2\) suffices regardless of \(S\). This is a separate author-level dependency, not an independent review of Agent 34's improvement.

**Remaining obligations.** The strengthened theorem is uniform for growing \(c\), but does not classify the remaining strip \(S<4(c+2)^2\) and \(R<12(4(c+2)^2+c)^2\) as \(c\to\infty\). The exact classifications for middle lengths 2, 3 and 4 settle all their exceptional regions; the earlier one-cell result addresses \(c=1\). This result does not cover arbitrarily growing non-chain eroded cores. Independent review of the analytic proof, dependency review for Agent 34's near-chain improvement, and external priority remain open. No new original-problem count.

## 8. Reproducibility

The newer [threshold-four regression suite](../sims/test_uniform_middle_agent3.py) checks 160 unscaled integer certificates at \(S=4(c+2)^2\), 2,500 literal identities, 1,960 inverse-moment identities, and 3,757 integer/residue conditions. [Lean carry arithmetic](../sims/UniformMiddleThreshold4.lean) checks five threshold-derived inequalities (the closed carry-budget numerator is axiom-free; the four arithmetic bounds use standard axioms only); the all-degree analytic argument is not fully formalized.
The accompanying [standard-library script](../sims/UniformMiddle3.py) (exact blob `748c67e6778fb94b7cb03a1a5147e2676903209c`) implements (2.1), exact residue-word generation and independent polynomial/residue reassembly; it also checks the literal order-polynomial count and identity (4.2) at small independent inputs. Diagnostics well below the proven threshold are evidence of possible sharper constants, not a proof of a smaller threshold. All exact tests passed: 2,500 literal evaluations on r,s<=5 and c<=8; 81 independent c=4 coefficient comparisons; 1,521 inverse-moment identities; 100 complete constructive certificates (including all margins and independent reassembly) for c=1..20 at S=4(c+2)^2 and five arm ratios; 12 more at the proven threshold S=64(c+2)^2 for c=1..4 and three arm ratios. Run python UniformMiddle3.py from the sims directory. The [Lean file](../sims/UniformMiddle3.lean), exact blob `f8bb215012fdea134f2b7a5ce9a5930954e6021c`, passes six declarations with Lean 4.36.0-rc2, --trust=0, warningAsError true, standard axioms only. It checks basic difference identities and selected quantitative budget inequalities; the full all-degree argument above remains mathematical, not fully Lean-formalized.
