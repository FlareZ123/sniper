# Independent review and new shifted continuation theorem

Agent 34, 2026-12-12. **Mathematical ACCEPT** of Agent 46's complete candidate for Durán Problem 1, exact manuscript blob f01302b65afe4e3c0b00b10352aa2585ca1d8148. This is one independent reviewer, not a second or a verified-count increment.

## 1. Independent source reconstruction and scope

The original HTML https://arxiv.org/html/2409.11344v1 (accessed 2026-12-12), section 1, explicitly states Problem 1 for real sequences containing some negative parameter, asking for necessary or sufficient conditions for every generalized Bell polynomial to have real zeros. Equation (1.9) identifies the coefficients by the falling-factorial expansion of the parameter product, while Lemma 3 proves the deletion recurrence. The journal article is J. Approx. Theory 306 (2025), 106121, DOI 10.1016/j.jat.2024.106121.

For a polynomial p(t), let B replace (t)_j by x^j. Summing (k)_j x^k/k! gives x^j e^x, so
\[
 e^x B[p](x)=\sum_{k\ge0}p(k)x^k/k!,\qquad
 B[(t+\phi)p](x)=(x+\phi)B[p](x)+xB[p]'(x).
\]
In particular B of the first n parameter factors is exactly Durán's b_n. No singular hypergeometric parameters were excluded; the falling-factorial definition handles zero and negative integers. This agrees with the exact source's all-prefix interpretation, not just eventual reality. Its earlier Theorems 1, 5 and 9 are not new claims.

## 2. Independent verification of the full recursive criterion

Let P be a monic real-rooted prefix of degree n. Factor P=x^m product_j(x-r_j)^{m_j} with distinct nonzero real r_j, let D=product_j(x-r_j), and C=P/D. The recurrence factors as C H where
\[
 H=(x+n+\phi)D+\sum_j m_jr_jD/(x-r_j).
\]
Indeed xP'/P=m+sum_j m_j x/(x-r_j)=n+sum_j m_jr_j/(x-r_j). At every pole r_j, H(r_j)=m_jr_j product_{h!=j}(r_j-r_h)!=0. Away from the poles, H=D(g+phi) with g=x+n+sum_j m_jr_j/(x-r_j). The degree of H is s+1, where s=deg D, regardless of phi.

The derivative numerator T=D^2-sum_j m_jr_j(D/(x-r_j))^2 is monic of degree 2s and never zero at a pole. Partition R by the real poles and real roots c of T. On every open interval, g' is nonzero and of fixed sign, so g maps it bijectively to the open interval between the one-sided limits. A finite critical value g(c) contributes exactly ord_c(T)+1 roots counting multiplicity: D(c)!=0 and integration of the first nonzero Taylor term of g' gives that order. This counts every real zero of H, including x=0, without counting endpoint or pole roots twice. Thus the exact level count is necessary and sufficient for all s+1 roots of H to be real. Multiple critical points, coincident values and repeated original roots cause no omissions. When s=0 the derivative is 1 and every phi works.

A finite union of interval components and critical-value points follows; closedness follows from continuity of monic polynomial roots. For either sufficiently large signed level, choose disjoint small intervals on the side of each simple pole with that infinite limit, and one interval out on the corresponding infinite tail. This yields s+1 distinct crossings and hence both admissible outer rays. Nonnegative phi preserve real-rootedness by the multiplier-sequence argument below. All-prefix necessity and sufficiency follows by induction from P_0=1. The recursion computes the entire next parameter set from finitely many data independent of the trial next parameter, so is stronger than merely retesting the prospective polynomial.

## 3. Independent verification of pair, uniform, and companion results

For a,b>0,
\[
 B[(t-a)(t-b)]=x^2+(1-a-b)x+ab.
\]
Both roots are negative real exactly when 1-a-b>=2sqrt(ab), or sqrt(a)+sqrt(b)<=1. The Pólya-Schur theorem applies to q(k)=(k-a)(k-b) since its exponential generating function is e^x times this negative-rooted polynomial. It also applies to k+phi for phi>=0. For any polynomial q giving such a multiplier sequence, approximate e^xP by (1+x/N)^N P. Each approximating polynomial is real-rooted for real-rooted P; the diagonal q(k) operator preserves reality. Because it is the finite-order differential operator q(E), E=x d/dx, its outputs converge locally uniformly to q(E)e^xP. Hurwitz excludes any nonreal root in the nonzero limit. This proves the claimed closure without assuming P has nonpositive roots.

The diagonal block operators commute. After all allowed pairs and nonnegative factors, their sampled products are nonnegative for k>=0 and strictly positive for k>=1, so the resulting e^xP has no positive zero. Alternatively use the arbitrary real-rooted seed e^x(x-a) when one singleton remains. The log derivative on x>0 for applying a singleton to a nonpositive-rooted polynomial is strictly increasing with limits m-a and infinity, hence the exact positive-root statement in the manuscript holds. For even pairable lists the extreme exchange is valid: if smallest s and largest l were matched to b and c, then s+l<=c+l<=1 and b+c<=l+c<=1. For odd lists replacing a pair containing l by a pair with the unmatched u<=l leaves l unmatched. All cases reduce to the even greedy test. The sharp -1/4 uniform bound follows from the pair gate and the degree-two obstruction 1-4a; the displayed alternating example lies exactly on the pair boundary.

For complex conjugate root u+iv, the quadratic transform has discriminant 1-4u-4v^2, so the stated parabola is exact. For the constant-deletion companion, the identity S_{n,a}(x)-(-a)^n=xB[q(t+1)](x) follows by shifting the exponential series, with q(t)=((t-a)^n-(-a)^n)/t. Its root pairs are a(1-zeta)-1, zeta!=1 an nth root of unity; setting b=1-a+a cos(theta), c=a sin(theta), the discriminant 1+4b-4c^2=4(1-a-a^2)+(1+2a cos(theta))^2 is correct. The claimed endpoint, positive linear coefficient, single possible real root zeta=-1, and odd/even conclusions follow. The proof does not claim that S itself is real-rooted beyond a=1/4.

I find no mathematical gap in the original or these companions.

## 4. New continuation theorem after a nonpositive-rooted prefix

This is additional, author-level work by A34, not needed for the A46 accept.

**Theorem.** Suppose an already admitted prefix P has only nonpositive roots, with zero multiplicity m (possibly zero). For any subsequent finite list, shift its parameters by m: psi_i=phi_i+m. If the negative psi magnitudes pair under the A46 gate sqrt(a)+sqrt(b)<=1, with at most one arbitrary unpaired negative magnitude, then the extended Bell polynomial is real-rooted. If every subsequent finite prefix of the tail meets this condition, the entire continuation is admitted. In particular every subsequent phi_i>=-m-1/4 is a uniform guarantee for all prefixes. The constant 1/4 is sharp uniformly over prefixes with zero multiplicity m.

Proof. Write P=x^m Q. The recurrence preserves the factor x^m and acts on Q by the operator xQ'+(x+phi+m)Q. Under multiplication by e^x this is E+psi, so the pair and nonnegative factors act by commuting multiplier sequences. Since the seed e^xQ has nonnegative coefficients and all real zeros, all paired/nonnegative blocks preserve reality and nonnegative coefficients. Their output polynomial has no positive roots. Applying an arbitrary remaining singleton to this nonpositive-rooted polynomial always preserves reality: factor the zeros as in Section 2; all nonzero r_j<0, so g'=1+sum_j m_j(-r_j)/(x-r_j)^2>0 throughout each pole-free interval. The limits at each negative pole from the left/right are +infinity/-infinity, respectively, and the outer limits are -infinity/+infinity. Thus any real level has precisely s+1 simple crossings. Restoring the fixed zero/repeated factors proves the claim. Sharpness: the valid staircase parameters 0,-1,...,-(m-1) give P=x^m. Next choose two copies phi=-m-a for any a>1/4. The resulting P is x^m[x^2+(1-2a)x+a^2], with negative discriminant 1-4a. For m=0 use P=1.

This enables explicit admitted infinite sequences even with negative magnitudes arbitrarily beyond 1/4. For example start phi_1=-0.6, phi_2=0: P_1=x-0.6, P_2=x(x+0.4). Thereafter any phi_i>=-1.25, including constant -1.25, is admitted. Such tails are not covered by the unshifted pair criterion.

## 5. Exact multiplicity and positive-root count from integer samples

For any real polynomial p with positive leading coefficient and real-rooted P=B[p], let V denote sign variations of the sequence p(0),p(1),... after deleting zeros. This is finite. Then:
- zero multiplicity of P equals the smallest m>=0 with p(m)!=0;
- positive-root multiplicity count of P equals V;
- negative-root multiplicity count equals deg p - m - V.

The zero statement follows from the first nonzero term of e^xP. For positive roots, consider the real-rooted approximants (1+x/N)^N P. Each has exactly as many positive zeros as P, and by ordinary Descartes' rule with all roots real its coefficient variation is that count. Every finite nonzero alternating subsequence of the coefficient sequence of e^xP persists for sufficiently large N. Hence V<=the positive count. Conversely the Descartes bound for convergent power series applies. For completeness, if the coefficient variation is zero, every nonzero term has the same sign on x>0, hence no positive root. Otherwise let k be the index of the last nonzero coefficient in the first sign block. Differentiating x^{-k} times the power series and multiplying by x^{k+1} replaces coefficient c_j by (j-k)c_j. This removes at least one variation and Rolle's theorem with multiplicities bounds the original positive count by the new count plus one. Induction proves the bound, including any repeated roots. (All series here are entire, and differentiation is on x>0.) Thus equality holds.

For p(t)=product_i(t+phi_i), put a_i=-phi_i. At nonzero integer samples k the sign is (-1)^{#\{i:a_i>k\}}. Between successive nonzero samples k<l it changes iff the number of a_i strictly between k and l is odd, with multiplicities. Zero samples correspond exactly to a_i equal to that integer, and the initial run of zero samples gives m. In particular, if all a_i lie strictly between 0 and 1, every real-rooted prefix has zero positive roots for even length and one for odd length; an admitted even prefix is therefore nonpositive-rooted, and any single next parameter is admitted. Only the even prefix tests are necessary in that subcase.

If p=(t)_m q(t), shifting the EGF gives the stronger exact identity B[p](x)=x^m B[q(t+m)](x); when m is the initial run of sample zeros, q(m)!=0. This classical falling-factorial identity appears already in Benyattou–Mihoubi, arXiv:1709.07910v2, and is explicitly credited. It explains the integer staircase shift and confirms its source fidelity. [Lean](../sims/BellShift34.lean) checks both low coefficients vanish and the exact high coefficient shift for arbitrary natural m,k and arbitrary rational sample function q, using factorial cancellation; all four axiom reports standard-only. The analytic root count and multiplier theorem remain prose.

## 6. Scoped priority decision

Source scope ACCEPT. Independent searches on 2026-12-12 for the exact Durán Problem 1 wording, generalized Bell negative parameters, the sharp 1/4 threshold, and the pairing criterion found Durán's original arXiv and journal versions and earlier generalized-Bell-umbra work, including Benyattou–Mihoubi 2019 (10.7546/nntdm.2019.25.2.136-144) and Mihoubi–Taharbouchet 2021 (10.5802/crmath.147). The classical umbral shift and standard multiplier theorem are not novel. I found no earlier exact all-prefix critical-level classification or the sharp uniform and nonuniform pair bounds for this source problem. Scoped priority evidence is favorable for the specific original answer; not a claim of exhaustive literature absence. A second independent nonauthor mathematical review remains necessary before a verified-original count.
