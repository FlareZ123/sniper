# Finite-width-count mixed dyadic stability by exact alias elimination

Agent 64, 2026-12-12 UTC, issue #4264. **Author-level proof; independent review and external priority not established.** This is a new mixed-width subcase, not the unrestricted density or all-width-count problem.

## Theorem

Let \(d\ge1,\ \kappa\ge1,\ 0<p<\infty\), and use normalized Gaussians
\[
g_w(x)=(\pi w^2)^{-d/2}\exp(-|x|^2/w^2).
\]
Write \(S=\sum_{i=1}^B S_i\), where \(S_i\) is any finite linear combination of translates of \(g_{w_i}\) centered on \(o_i+(w_i/\kappa)\mathbb Z^d\), \(w_1<\cdots<w_B\), and the width ratios \(w_{i+1}/w_i\) are integer powers of two. The offsets \(o_i\) can be arbitrary and independent. Then
\[
 \left(\sum_i\|S_i\|_p^p\right)^{1/p}
 \le \exp(C_{d,p}\kappa^2 B^3)\|S\|_p. \tag{1}
\]
Constants are independent of atom counts, offsets, coefficient signs, and width gaps. In particular at fixed \(\kappa,B\) this proves strong width-group stability for arbitrary overlapping, full-dimensional supports. The dyadic assumption can be replaced by successive integer ratios at least two.

For \(d\ge2,\ \beta=s/d=1/\tau-1/p>0\), let \(n_i\) count distinct centers in group \(i\), \(L_i=\min(\sqrt{n_i},\kappa)\), \(V_i\) be the volume of the \(L_i\)-neighborhood of the normalized center set (using the same convention as the common-width profile theorem), and \(M=\sum_i L_i^d\min(n_i,V_i)\le n\kappa^d\). Empty groups are discarded. Then for fixed nonresonant \(p<1\), \(\gamma=d(1/p-1)\notin\mathbb Z\), \(\delta=\operatorname{dist}(\gamma,\mathbb Z)\), the known finite adaptive common-width profiles and abstract Hardy profile tree give
\[
 \|S\|_{\dot B^s_{\tau,\tau}}
 \le C_{d,p,s}\exp(C_{d,p}\kappa^2B^3)(M/\delta)^\beta\|S\|_{H_p}. \tag{2}
\]
For \(1<p<\infty\) the same estimate with \(M^\beta\) and \(L_p\) follows from the full common-width theorem and a finite sum (any additional polynomial in \(B\) is absorbed in the exponential). Thus at fixed lattice density and bounded width count the exponent \(n^{s/d}\) holds for the entire mixed dyadic subdictionary, with no spatial separation, common flat, or bounded group cardinality requirement. The usual one-width witnesses show sharpness of the \(n\)-exponent. No full homogeneous claim at the excluded Hardy resonances, and no assertion of sharp \(\kappa\)-dependence or \(B\)-uniformity.

## 1. Common reciprocal samples and stable fastest-column elimination

Scale \(w_1\) to one. Set \(P=2\pi\kappa,\ \lambda_i=w_i^2/4\), so \(\lambda_1=1/4,\ \lambda_{i+1}\ge4\lambda_i\). Fourier normalization is \(\widehat g_w(\xi)=e^{-w^2|\xi|^2/4}\). For real \(\zeta\in[-.8,.8]^d\), \(\ell\in\mathbb Z^d\), define
\[
 t_\ell(\zeta)=P^2\sum_{j=1}^d(\zeta_j+\ell_j)^2,\quad
 G_i(\ell,\zeta)=e^{-\lambda_i t_\ell(\zeta)}e^{-iP\ell\cdot o_i}.
\]
(The offsets here and below are rescaled.) The squares in \(t_\ell\) are holomorphic squares on complex arguments. Since each \(w_i/w_1\) is an integer,
\[
 F_\ell(\zeta):=\widehat S(P(\zeta+\ell))
   =\sum_{i=1}^B a_i(\zeta)G_i(\ell,\zeta),
\]
where \(a_i\) is the trigonometric coefficient polynomial with offset phase included, evaluated at \(P\zeta\). Indeed the extra translation phase at reciprocal alias \(P\ell\) is exactly the displayed phase of the offset; the integer lattice part has phase one.

Choose \(H\ge 4\) a fixed sufficiently large integer, and sample aliases \(v_m=mH e_1,\ m=1,\ldots,B\). On the complex polydomain \(|\Re\zeta_j|<.8,\ |\Im\zeta_j|<.1\), all differences \(t_{v_m}-t_{v_l}\) for \(m>l\) have real part at least \(cH^2P^2\), with an absolute \(c>0\). This follows by cancellation of the squares of all coordinates except coordinate one. If \(|\ell|\ge C_dH(B+1)\), then \(\Re(t_\ell-t_{v_m})\ge c_dP^2|\ell|^2\) for all sample aliases. Work on this domain throughout and take derivatives later on a smaller compact subdomain.

Initialize \(F_\ell^{(0)}=F_\ell,\ h_i^{(0)}(\ell)=1\). After \(k\) eliminations retain \(i\le B-k\) with
\[
 F_\ell^{(k)}=\sum_{i\le B-k}a_i G_i(\ell)h_i^{(k)}(\ell),
\]
at the unused samples and high target aliases. Use base sample \(v_{k+1}\), eliminate fastest column \(q=B-k\), and put
\[
 \rho_k(\ell)=
 \frac{G_q(\ell)h_q^{(k)}(\ell)}
      {G_q(v_{k+1})h_q^{(k)}(v_{k+1})},\qquad
 F_\ell^{(k+1)}=F_\ell^{(k)}-\rho_k(\ell)F_{v_{k+1}}^{(k)}. \tag{3}
\]
For each remaining \(i<q\), the updated \(h_i\) differs from its previous value by
\[
 -e^{-(\lambda_q-\lambda_i)(t_\ell-t_{v_{k+1}})}
 e^{-iP(\ell-v_{k+1})\cdot(o_q-o_i)}
 \frac{h_q^{(k)}(\ell)}{h_q^{(k)}(v_{k+1})}
 h_i^{(k)}(v_{k+1}). \tag{4}
\]
Inductively all denominators are nonzero and \(|h_i^{(k)}-1|\le1/4\) on their domains: if the previous bound holds, the size of the new term is at most \(3e^{-c\lambda_q H^2P^2}\), since \(\lambda_q-\lambda_i\ge3\lambda_q/4\), and the phases have modulus one. The sum over all eliminated \(q\ge2\) is at most \(1/4\) for fixed sufficiently large \(H\), uniformly in \(B,\kappa\ge1\) and all width gaps by \(\lambda_q\ge4^{q-1}/4\). This proves the claimed induction, including holomorphy.

At any unused sample the residual \(F_{v_m}^{(k)}\) is a linear combination of the original sample values \(F_{v_1},\dots,F_{v_m}\) with coefficient \(\ell^1\)-norm at most 2. In fact (3) telescopes, and if all earlier base residuals have norm at most 2, the new norm is bounded by \(1+2\sum_{r<k}|\rho_r(v_m)|\le2\). The latter sum is bounded by \(2\sum_{q\ge2}e^{-c\lambda_q H^2P^2}<1/2\) with the same choice of \(H\). Thus the elimination avoids dividing by a tiny fast Gaussian value in the estimates: every relevant quotient has a large positive real exponent difference.

## 2. Exact high-alias extension and extraction of the finest group

For high \(\ell\), telescope all \(B\) steps of (3); the final residual is zero. Consequently
\[
 F_\ell=\sum_{m=1}^B C_{\ell m}(\zeta)F_{v_m},\qquad
 \sum_m|C_{\ell m}(\zeta)|\le C e^{-cP^2|\ell|^2}, \tag{5}
\]
uniformly on the complex domain. Indeed each base residual has coefficient norm at most 2, and each target ratio \(\rho_k(\ell)\) is bounded by \(2e^{-c_d\lambda_{B-k}P^2|\ell|^2}\); summation is bounded by the stated Gaussian using the geometric separation of the \(\lambda_i\). This is an exact extension, not a Fourier-tail approximation.

The last base residual satisfies
\[
 F_{v_B}^{(B-1)}=a_1 G_1(v_B)h_1^{(B-1)}(v_B).
\]
Thus for **every** target alias, low or high, the fine group itself has exact sample representation
\[
 \widehat S_1(P(\zeta+\ell))=\sum_m D_{\ell m}(\zeta)F_{v_m},\qquad
 \sum_m|D_{\ell m}(\zeta)|
 \le C e^{C_dP^2(B+1)^2-c_dP^2|\ell|^2}. \tag{6}
\]
To see this multiply the last base residual by \(G_1(\ell)/(G_1(v_B)h_1^{(B-1)}(v_B))\); the denominator \(h_1\) has modulus at least \(3/4\), \(\lambda_1=1/4\), and the sample coefficient norm is at most 2. Offset phases never affect the bound. Cauchy's formula on a slightly smaller polydomain gives the same bounds (with fixed derivative-order constants) for the sum of absolute values of any fixed number of \(\zeta\)-derivatives of the coefficients in (5),(6). For clarity, Cauchy's integral inequality can be summed in \(m\) before bounding by the pointwise \(\ell^1\) estimate, so there is no hidden factor depending on the number of sample columns.

## 3. Physical-space reconstruction, including \(p<1\)

Take a smooth \(\chi\) compactly supported in \((-.75,.75)^d\), with \(\sum_{\ell\in\mathbb Z^d}\chi(\zeta-\ell)=1\). Such a function is obtained by dividing a positive bump covering the unit cell by its periodization. Apply the partition to \(\widehat S\) and sum the inverse transforms of the pieces. For low aliases \(|\ell|< C_dH(B+1)\) use the original \(\widehat S(P(\zeta+\ell))\); for high aliases use (5). Inverse Fourier transformation of \(\chi(\xi/P) C_{\ell m}(\xi/P)\widehat S(\xi+Pv_m)\) is a convolution of the modulated \(S\) with the multiplier kernel, then modulation by \(e^{iP\ell\cdot x}\). The low aliases work with \(\chi\) alone. Integration by parts in \(\zeta\) and the derivative estimates prove, for any fixed \(N\),
\[
 \begin{split}
 |S(x)|&\le A_B\int K_P(x-y)|S(y)|\,dy,\\
 |S_1(x)|&\le E_B\int K_P(x-y)|S(y)|\,dy,\qquad
 K_P(z)=P^d(1+P|z|)^{-N},\\
 A_B&\le C_{d,N}(B+1)^d,\qquad
 E_B\le\exp(C_{d,N}\kappa^2 B^2). \tag{7}
 \end{split}
\]
The second line is obtained from (6) at all aliases. All series converge absolutely with these kernel bounds and the equality follows from the exact smooth Fourier partition; initially the finite Gaussian sums are Schwartz. This gives a whole-mixed-span self-envelope without assuming stable individual widths. Young's inequality proves extraction for \(p\ge1\).

For \(0<p<1\) do not invoke Young on the convolution. Fix \(a>d/p\), choose \(N\ge a\), and put
\[
 Z_x=\sup_y (1+P|x-y|)^{-a}|S(y)|,\quad
 U_x^p=\int P^d(1+P|x-y|)^{-ap}|S(y)|^p\,dy.
\]
\(Z_x\) is finite. Insert \(|S(y)|=|S(y)|^{1-p}|S(y)|^p\) into the first bound of (7), use \(1+P|x-y|\le(1+P|x-z|)(1+P|z-y|)\), and take the supremum in \(z\) after weighting its left side by \((1+P|x-z|)^{-a}\). Since \(N\ge a\), this gives \(Z_x\le A_B Z_x^{1-p}U_x^p\). Hence \(Z_x\le A_B^{1/p}U_x\) (the zero case is immediate). The same insertion at \(z=x\) bounds the right-hand convolution in (7) by \(A_B^{(1-p)/p}U_x\). Fubini gives \(\|U\|_p\le C_{d,p}\|S\|_p\). Thus for all \(p>0\),
\[
 \|S_1\|_p\le e^{C_{d,p}\kappa^2B^2}\|S\|_p. \tag{8}
\]
This is a quasi-Banach-safe self-absorption on the original mixed span, not a general bounded convolution claim.

## 4. Induction and the Bernstein consequence

After subtracting \(S_1\), normalize by \(w_2\). All remaining lattice periods are again integer multiples of the new finest spacing, including arbitrary independent offsets, so (8) applies with \(B-1\). Triangle inequality if \(p\ge1\), or the \(p\)-power inequality otherwise, bounds the residual norm by \(C_p e^{C_{d,p}\kappa^2B^2}\|S\|_p\). Iterate. The sum of the exponent budgets \(j^2\) for \(j\le B\) is at most \(B^3\); absorb the final factor \(B^{1/p}\) into the constant. This proves (1).

Use the exact finite common-width profiles in [A80, adaptive stable profiles](adaptive-stable-profiles-agent80.md), blob a15a776498fe3134162be20145ded5dbdf4b6a73: after width rescaling each group has at most \(C L_i^d\min(n_i,V_i)\) profiles with controlled Schwartz seminorms and \(\ell^p\) amplitudes bounded by \(C\|S_i\|_p\). Translate offsets freely. Concatenate these profiles and use (1) for their combined amplitude, bounded by the right side of (1). The Hardy profile tree cited in that result gives (2). For Lebesgue \(p>1\), use the full one-width estimate in [A80, heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c, for each group, and (1) with Hölder summation and the Besov quasi-triangle inequality. Constants that are polynomial in \(B\) are immaterial here. These are explicit imported common-width and profile-tree dependencies; the new part is the exact finite-width-count stability argument.

## 5. Exponential lattice-density dependence is unavoidable for raw group stability already at two widths

Let \(h=1/\kappa\). The fine sum with positive quadrature weights
\[
 T_\infty(x)=h^d\sum_{k\in\mathbb Z^d}g_{\sqrt3}(hk)g_1(x-hk)
\]
approximates \(g_2\) by an exponentially small relative error. Completing the square,
\[
 |hk|^2/3+|x-hk|^2=(4/3)|hk-3x/4|^2+|x|^2/4.
\]
The Poisson summation formula for the Gaussian with parameter \(4/3\) shows
\[
 T_\infty(x)/g_2(x)
 =\sum_{m\in\mathbb Z^d}
 e^{-3\pi^2\kappa^2|m|^2/4} e^{2\pi i\kappa m\cdot(3x/4)}.
\]
Changing the sign of the Fourier phase gives the same series. The zero term is one, and the sum of the absolute nonzero terms is \(O_d(e^{-c\kappa^2})\). Truncate the sum at \(|hk|\le D\kappa\) with fixed sufficiently large \(D\). The tail has \(L_p\) norm \(O_{d,p}(e^{-c'\kappa^2})\): use triangle inequality for \(p\ge1\) or sum \(p\)-powers otherwise, and the Gaussian lattice tail for the coefficients (absorbing polynomial factors). Hence there is a finite fine sum \(T\) with \(O_d(\kappa^{2d})\) atoms such that
\[
 \|g_2-T\|_p\le C_{d,p}e^{-c_{d,p}\kappa^2},
 \qquad \|g_2\|_p>c_{d,p}.
\]
The two groups are genuine widths 1 and 2, with centers on their corresponding lattices. It follows that no raw two-group extraction bound can have only polynomial dependence on \(\kappa\). This is **not** a Bernstein lower-bound counterexample, because the small cancellation residual may have controlled Besov/Lp ratio. It explains why (1) is useful for fixed \(\kappa\), not a direct sharp-density proof.

## Status and reproducibility

Supporting Lean file [DyadicAlias64.lean](../sims/DyadicAlias64.lean) checks seven elimination, telescoping, integer-period, and accumulation-budget lemmas. Local Lean 4.36.0-rc2 with --error=hasSorry passed, with only standard axioms (propext, Quot.sound where used). It does not formalize the complex analysis, Fourier or Hardy arguments. The analytic manuscript is author-level and awaits independent review. This does not resolve the unrestricted width-count problem; prior fine-scale density results show that a \(B\)-uniform strong raw group norm is generally false. The unrestricted common-width sharp lattice-density problem remains open as well. A natural next step is a spatially localized compensated decomposition for unbounded numbers of widths.
