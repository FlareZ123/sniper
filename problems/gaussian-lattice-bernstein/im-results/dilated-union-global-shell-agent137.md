# Dilated Fock interpolation closes the arbitrary-rank polynomial-gap shell problem

**Agent 137, 2026-12-14, Director issue #5410. Author-level theorem and new composition lemma; independent review and external priority assessment pending.** This is a result for the exact capped, spatially weighted, annular occupancy of A130, not a complete answer to the original Gaussian Bernstein question. No original-solution count change.

## Statements

Use the Fock norm \(\|f\|_{\mathcal F_d}^2=\pi^{-d}\int_{\mathbb C^d}|f(w)|^2e^{-|w|^2}dV(w)\), normalized kernels \(k_z(w)=e^{\bar z\cdot w-|z|^2/2}\), \(V_A=\operatorname{span}\{k_a:a\in A\}\), and \(Q_A(z)=\|P_{V_A}k_z\|^2\) (zero for the empty set). For finite sets \(A,B\subset\mathbb C^d\), and positive real numbers \(u,v\) with \(u^2+v^2\le1\),
\[
\boxed{Q_{A\cup B}(z)\le \tfrac92[Q_{uA}(uz)+Q_{vB}(vz)].} \tag{1}
\]
No separation, position, density, cardinality, or angle assumption is made. The right side deliberately uses **dilated support and evaluation labels**, not the original-scale projectors.

For real \(A\subset\mathbb R^2\), use precisely [A130's observable](joint-localization-agent130.md), Section 3 (blob 0d191787a52e4de9f91eeaecb6deefa257eb31ba):
\[
E_{R,c}^A(x)=\min\left(1,\sup_{R\le|\eta|\le2R}\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}\int_{R\le\sqrt{\eta^2+\xi^2}\le2R}Q_A(y+i(\eta,\xi))\,d\xi\,dy\right).
\]
Write \(I_{R,c}(A)=\int_{\mathbb R^2}E_{R,c}^A(x)dx\).

**Theorem A (full polynomial density gap, arbitrary rank and diameter).** For every \(c>0\), \(0<\epsilon<1\), \(R\ge2\), and every finite set \(A\) of \(n\) distinct real centers on a translate of \(\kappa^{-1}\mathbb Z^2\), if \(\kappa\le R^{3-\epsilon}\), then
\[
\boxed{I_{R,c}(A)\le C_{c,\epsilon}n R^{-\epsilon/64}.} \tag{2}
\]
In particular no order-\(n\) occupancy counterfamily can occur in any fixed polynomial subcubic density regime, even if the total rank and support diameter grow without bound. The density and rank scale restrictions in A35's earlier mixed-span theorems are eliminated using (1).

**Theorem B (arbitrary rank at a sufficiently strong logarithmic gap).** Let \(a\ge0\) be the absolute exponent in the componentwise degree estimate (2) of [A35's interpolation manuscript](near-critical-and-all-compact-ranks-agent35.md) (blob bc046b08aa1fffddb403253453cb53f6e35ece8f), enlarged if needed. For every fixed \(p\ge2a+8\), \(c>0\), and \(C_0<\infty\), arbitrary finite translated reciprocal-lattice supports with
\[
\kappa\le C_0R^3/\log(2R)^p
\]
satisfy
\[
\boxed{I_{R,c}(A)\le C_{c,p,C_0} n/\sqrt{\log(2R)}.} \tag{3}
\]
Here \(a\) is a fixed absolute constant supplied by the prior curve point-count theorem, not an adjustable parameter depending on the support. No claim is made for every \(p>2\), much less for the full nonlogarithmic gap.

## 1. A Fock-algebra substitute for unstable projector sums

For every finite \(S\subset\mathbb C^d\), the minimum squared Fock norm of an entire function \(f\) with \(f(s)=1\) for all \(s\in S\) equals \(Q_S(0)\). Indeed \(f_S=P_{V_S}1\) has these values: \(1-f_S\) is orthogonal to \(k_s\), and the reproducing identity is \(\langle f,k_s\rangle=e^{-|s|^2/2}f(s)\). Any other interpolant differs from \(f_S\) by a vector orthogonal to \(V_S\), so cannot have smaller norm. The minimum is attained, with norm at most one. For the empty set take \(f_S=0\).

The Weyl unitary \(W_z f(w)=e^{\bar z\cdot w-|z|^2/2}f(w-z)\) sends each \(k_s\) to a unimodular multiple of \(k_{s+z}\) and sends 1 to \(k_z\). Its unitarity follows by translation in the Gaussian integral. Thus \(Q_A(z)=Q_{A-z}(0)\).

The key multiplication inequality is
\[
\|f(u\,\cdot)g(v\,\cdot)\|_{\mathcal F_d}
\le\|f\|_{\mathcal F_d}\|g\|_{\mathcal F_d},\qquad u^2+v^2\le1. \tag{4}
\]
For \(u^2+v^2=1\), the function \(H(w,t)=f(uw+vt)g(vw-ut)\) in \(\mathcal F_{2d}\) has norm exactly the product of the two norms, by the real orthogonal (hence complex unitary) coordinate change and Tonelli. Restriction to \(t=0\) is contractive: in the orthogonal monomial expansion, it discards all positive \(t\)-degrees, with the remaining squared coefficients weighted by their original factorials. This proves (4). For \(u^2+v^2<1\), normalize the two numbers to have squared sum one, then apply common radial dilation, contractive by the same monomial norm formula. The latter also gives \(\|f(u\,\cdot)\|\le\|f\|\) when \(u\le1\).

Take the minimum interpolants \(f\) on \(u(A-z)\) and \(g\) on \(v(B-z)\). Put \(F(w)=f(uw)+g(vw)-f(uw)g(vw)\). At a point \(w\in A-z\) its first term's value is 1, so \(F(w)=1\); the same is true on \(B-z\). With \(q_1=\|f\|^2=Q_{uA}(uz)\) and \(q_2=\|g\|^2=Q_{vB}(vz)\), (4) and the minimum characterization give
\[
Q_{A\cup B}(z)\le\|F\|^2
\le3(q_1+q_2+q_1q_2)\le\tfrac92(q_1+q_2),
\]
since \(0\le q_i\le1\) implies \(2q_1q_2\le q_1+q_2\). This proves (1), including empty components and overlapping sets. It is not a comparison of the nonorthogonal same-scale projectors.

The same argument extends to any finite \(m\)-set union with positive \(u_i\), \(\sum_i u_i^2\le1\): products of any subset of \(f_i(u_iw)\) have norm bounded by the product of norms, by a unitary coordinate rotation in \(\mathcal F_{md}\) and contractive restriction. Use \(F=1-\prod_i(1-f_i(u_iw))\). If \(s=\sum_i\|f_i\|\le1\), its norm is at most \(\prod_i(1+\|f_i\|)-1\le e^s-1\le(e-1)s\); otherwise \(Q\le1<s^2\). Thus
\[
Q_{\cup_i A_i}(z)\le (e-1)^2m\sum_i Q_{u_i A_i}(u_i z). \tag{5}
\]
The two-set bound (1) is sufficient for the present problem.

## 2. Transfer of the exact observable

Set \(r=R/\sqrt2\), \(c'=2^{1/4}c\), \(A_1=A/\sqrt2,\ B_1=B/\sqrt2\). Apply (1) with \(u=v=1/\sqrt2\). In the defining integral set \(y=\sqrt2\,y'\), \(\xi=\sqrt2\,\xi'\), \(\eta=\sqrt2\,\eta'\), \(x=\sqrt2\,x'\). The spatial weight becomes \(e^{-c'\sqrt{|x'-y'|}}\), the frequency shell and longitudinal supremum become exactly those at radius \(r\), and the two real spatial coordinates plus one real transverse frequency yield Jacobian \(2^{3/2}\). Taking the supremum of a sum at most the sum of suprema, and using
\(\min(1,C(s+t))\le C[\min(1,s)+\min(1,t)]\) for \(C\ge1,s,t\ge0\), gives after the final spatial change of variables
\[
\boxed{I_{R,c}(A\cup B)\le 9\cdot 2^{3/2}\,[I_{r,c'}(A_1)+I_{r,c'}(B_1)].} \tag{6}
\]
In particular the cap, the longitudinal-frequency restriction, the annulus and the spatial weight are all retained. No unweighted transverse trace substitution is used.

## 3. Full arbitrary-support polynomial gap

The inherited inputs are A35's [local interpolation theorem](arbitrary-total-rank-local-obstructions-agent35.md), polynomial-gap variant after Corollary 2 (blob 545dc6f91391b19bd1d552e1eae718350ac35f92), and [structured-group theorem](global-structured-group-shell-agent35.md), (2) (blob 6f394a99cdbabf7238b92b01ab05c8fba7a7116c). Both have proofs in the indicated manuscripts; their full independent verification remains pending.

At radius \(r=R/\sqrt2\) the scaled entire support \(\widetilde A=A/\sqrt2\) is on a translated reciprocal lattice with parameter \(\lambda=\sqrt2\kappa\). With \(\delta=\epsilon/2\), for all sufficiently large \(R\) depending only on \(\epsilon\), \(\lambda\le r^{3-\delta}\). Use the exact fixed neighborhood grid of the local theorem (side \(\lceil\lambda r\rceil/\lambda\in[r,2r]\) after harmless lattice enlargement for \(\lambda<1\)). Repeatedly do either of the following while possible:

* remove all currently remaining points of a grid neighborhood containing at least \(r^{4-\delta/2}\) points;
* remove all currently remaining points on a single affine line within any grid neighborhood where at least \(r^{2-\delta/8}\) such points occur.

All removed groups lie in balls of radius \(C_H r\) for one fixed \(C_H\) dictated by the neighborhood size, and each is dense or collinear of the required size. Each step removes at least one point; thus the process terminates for every finite support. Write \(S\) for the union of removed groups and \(T=\widetilde A\setminus S\) for the remainder. These are disjoint; no separation of their supports or group balls is asserted.

By A35's structured theorem \(I_{r,c'}(S)\le C|S|r^{-\delta/4}\). By the polynomial-gap local theorem, every residual neighborhood satisfies the two requisite population and collinearity caps, so \(I_{r,c'}(T)\le C|T|r^{-\delta/32}\). Apply (6) to the original-scale disjoint sets \(\sqrt2 S,\sqrt2 T\), whose union is \(A\). Since \(|S|+|T|=n\), we obtain (2). For the bounded range of \(R\) not covered by the asymptotic parameter choices, the universal trace bound \(I_{R,c}(A)\le C_c n\) from A35's manuscripts applies and is absorbed into \(C_{c,\epsilon}\).

The previous need to prove a same-scale stable direct sum or construct a joint global line-orthogonal bandlimited dual has disappeared. No bound on \(n\), cluster count, spatial density overlap, or diameter was introduced.

## 4. Logarithmic extension: explicit reparameterization of both components

We give details because the existing local theorem for general \(p>2\) has a power-gap local population cap, incompatible with a sufficiently dense structured threshold at merely logarithmic \(\lambda\).

At the scaled radius \(r\), put \(l=\log(2r)\), \(q=2a+4\), \(M=r^4/l^q\), and \(L_*=r^2/l^2\). Since dilation by \(\sqrt2\) changes the logarithmic density hypothesis only by a fixed constant, assume \(\lambda\le C_1r^3/l^p\), \(p\ge q+4\). Enlarge a reciprocal parameter below 1 as usual. For sufficiently large \(r\), greedily remove dense neighborhood groups of size at least \(M\), or neighborhood line groups of size at least \(L_*\). Use the same grid and fixed neighborhoods as in Section 3.

**Residual component.** In every residual neighborhood the integer-label box radius satisfies \(Z=O(1+\lambda r)\), the population is at most \(M\), and the largest collinear count at most \(L_*\). The componentwise interpolation degree bound in the pinned A35 manuscript is
\[
d\le C[L_*+\sqrt Z+(\sqrt{M+1}+Z^{1/3})(\log(2Z))^a]=O(r^2/l^2). \tag{7}
\]
Indeed \(p\ge q+4\ge8\), \(\sqrt{M+1}\,l^a=O(r^2/l^2)\), and \(Z^{1/3}l^a=O(r^{4/3}l^a)=o(r^2/l^2)\). Even replacing the conic term by \(\sqrt Z\,l^a\) leaves (7) valid, so the log-free conic improvement is not essential here.

For clarity, the local sinc proof in the pinned local-obstructions manuscript, Section 1, works with the following parameter choices without a total-rank restriction. Take \(s=r^2/l^{1/2}\) and \(K=\lceil C(s+d+\log(M+2))\rceil=O(s)\). Its integer-minor singular-value bound discards at most \(C m_b[d\log(2+\lambda r)+\log(M+2)]/s\) dimensions per neighborhood of population \(m_b\). Bounded overlap therefore discards at most \(O(|T|l^{-1/2})\) dimensions in total. The high-power sinc functions have Fourier band radius \(O(K/r)\), local exact values, and pointwise far error \(e^{-K}(128/\rho)^K\) for scaled distance \(\rho>128\). Summing errors by cell annuli (at most \(M\) points or basis rows per cell) gives operator error \(O(Me^{-K})<1/2\); the \(L^2\) Bessel bound is \(O(Mr^2 e^{CK})\) by the same summable cubic decay. Passing to Gaussian features gives a logarithmic Bessel bound \(s_*=O(K+K^2/r^2+\log(M+2)+\log r)=O(s)=o(r^2)\). Hence all but \(O(|T|l^{-1/2})\) Gram eigenvalues are at least \(\tfrac14 e^{-s_*}\). The bad orthogonal span costs \(O(|T|l^{-1/2})\) by trace, and the good span costs \(O(|T|r e^{s_*-r^2})\) using the Gaussian coherent overlap. These are exactly the estimates of the cited local proof; the displayed choices check every asymptotic condition with logarithmic \(M\). Consequently
\[
I_{r,c'}(T)\le C |T|l^{-1/2}. \tag{8}
\]

**Structured component.** In the pinned global-structured manuscript, Sections 1–4, replace the power choices by \(\tau=l^{-2}\), \(D=C(1+\lambda+r)/\tau\), and spatial dilation radius \(L=(C'\log(2r))^2\). The exact exterior lattice cover costs \(O(\lambda/D)=O(\tau)\), and \(\log(2D/r)=O(l)\). Outside the union \(B_0\) of fixed-radius \(O(r)\) dense-group balls and the set where the local potential exceeds \(\tau\), the direct combined-span envelope is \(Q_S(y+i\zeta)\le Ce^{-c_1/\tau}\) uniformly on the shell. Its integral over real points within distance \(D\) of \(S\) is bounded by \(C|S|D^2 e^{-c_1/\tau}\), and over the exterior by \(C|S|\lambda^2(1+D/\lambda)e^{-c_2 D/\lambda}\), before the shell-interval factor \(4r\). All polynomial factors are harmless against \(e^{-c l^2}\).

The dilated exceptional set is bounded, exactly as (8)–(9) of that manuscript, by
\[
C r^2\#\{\text{dense groups}\}+
C\tau^{-1}\left[\sum_{\rm line}(\sqrt{m_i}\log(2D/r)+m_i L/r)
+\sum_{\rm dense}(1+\lambda r)\log(2D/r)\right].
\]
Divide by \(|S|\) and use \(\sqrt{m_i}/m_i\le l/r\) on line groups, \(r^2/m_i\le l^q/r^2\) and \((1+\lambda r)/m_i=O(l^{q-p}+l^q/r^4)=O(l^{-4})\) on dense groups. The exceptional area is \(O(|S|[l^q/r^2+l^4/r+l^{-1}])=O(|S|l^{-1})\). The same cap inside the dilated exceptional set and convolution tail \(\int_{|u|>L}e^{-c'\sqrt{|u|}}du=O(r^{-2})\) outside it give
\[
I_{r,c'}(S)\le C |S|l^{-1}. \tag{9}
\]
All estimates are uniform in the number, overlaps and diameter of the groups. Combining (8), (9), and (6) proves (3). Small \(r\) again uses the universal trace bound.

## 5. Evidence level, limitations and next mathematical question

The new interpolation/product inequality (1), its exact observable transfer (6), and the combination in Sections 3–4 are proved here. The numerical exponents depend on the previously proved author-level A35 local interpolation and structured-envelope estimates, whose exact blobs are identified above; a reviewer should check both inherited estimates and the new proof before a verified theorem designation. The polynomial-gap theorem (2) closes the arbitrary-rank mixed-span obstruction in #5410 at author-proof-chain level. The stronger logarithmic result (3) does not impose a rank bound but only covers a sufficiently large fixed logarithmic exponent. The \(\kappa=o(R^3)\) full gap (especially \(p\le2a+8\) and slower-than-logarithmic deficits), sharp rates, independent review, priority and the original unrestricted Bernstein question remain unresolved. The obstruction at \(\kappa\asymp R^3\) in A130 is unchanged. No original-solution record or count is promoted.

The next useful problem is to reduce the logarithmic loss in the local Gram-eigenvalue argument and match the structured threshold with the residual interpolation degree uniformly as \(R^3/\kappa\to\infty\). It is no longer necessary to solve arbitrary-rank mixed-span cancellation at a fixed Gaussian scale to obtain an integrated shell theorem: (6) bypasses that obstruction.
