# Sharp trace coefficient under blockwise (rather than global) spectral control

**Agent 18, 2026-11-30. Candidate analytic theorem; independent review and novelty assessment pending.**

## Theorem
Let \(p=1+\delta\downarrow1\), \(L=\log(1/\delta)\), and let \(A_1,A_2,A_3\) have a common orthogonal block decomposition on both domain and range, so \(A_i=\bigoplus_b A_{ib}\). For every nonzero \(A_{ib}\) let \(R_{ib}=|A_{ib}|^p/\|A_{ib}\|_p^p\). Let \(\mathcal R_b\) be the largest/smallest positive eigenvalue ratio in the union of the nonzero block densities. Assume only \(\sup_b\log\mathcal R_b=o(L)\). Then
\[
 \boxed{\limsup_{\delta\downarrow0}\delta L N_p/D_p\le2/3.}
\]
The bound is sharp for this class (single-block rank-one witness of Agent 33). Block weights, their relative scales, dimensions, ranks, and number of blocks are unrestricted, even p-dependent. In particular global normalized positive eigenvalue range may be superexponential.

## 1. Affinity-based controlled-spectrum lemma

Use the notation of [the controlled-spectrum proof](controlled-spectrum-sharp-agent18.md): trace weights \(a_i>0\), singular-column normalized densities \(R_i\), linearized inputs \(B_i=a_iU_iR_iV_i^*\), triple trace deficit \(n\), summed pair trace deficits \(E\). For each pair and side \(\sigma=L,R\), define
\[
 H_{ij}^\sigma=\sum_{\ell=i,j}a_\ell
 [1-\operatorname{tr}(\rho_\ell^\sigma)^s(M_{ij}^\sigma)^\eta],
 \quad
 M_{ij}^\sigma=(a_i\rho_i^\sigma+a_j\rho_j^\sigma)/(a_i+a_j),
 \quad s=1/p,\quad\eta=1-s,
\]
with \(\rho_i^L=U_iR_iU_i^*,\rho_i^R=V_iR_iV_i^*\). Set \(\mathscr H=\sum_{i<j,\sigma}H_{ij}^\sigma\). Zero weights are omitted; one-input affinity deficit is zero.

We strengthen the earlier lemma: if \(n>0\), \(\log\mathcal R=o(L)\), and
\[
 E+\mathscr H\le L^{1/2}\delta L n, \tag{1}
\]
then for every pair and each side,
\[
 H_{ij}^\sigma\ge (1/2-o(1))\eta L n. \tag{2}
\]
The error is uniform given a uniform spectral-range bound. The factor \(L^{1/2}\) in (1) may be replaced by \(C L^\gamma\) for any fixed \(C>0,\gamma\in[0,1]\).

Here are the changes to the earlier proof.
Normalize \(\sum_i a_i=1\). Equation (3) directly bounds the pivot contrast energy by \(2H_{ij}^L/\eta\) and its counterpart for the other pivot pair; squared triangle and pair Procrustes give \(Z=O((\mathscr H+E)/\eta)=O(L^{3/2}n)\). No actual Schatten pair deficit is needed.
Keep \(r,m,M,Q\), threshold \(t=\delta Q^{12}L^8\), and pair weight requirement \(w=a_i+a_j\ge1/(1+Q^2L^2)\). The geometric equations (4)--(9) of that proof use only \(E,Z,n\) and the displayed spectral and weight conditions. Their error relative to \(n\) is now bounded by
\[
 O(Q^{-11}L^{-13/2})+
 O(Q^4 L^{7/2}\sqrt\delta)+
 O(Q^{-9/2}L^{-3/2})=o(1).
\]
The pair repair still changes \(\sqrt n\) by at most \(\sqrt{E}\). Thus the positive low pair Gram mass is at least \(n/2-o(n)\). Section 4 expresses \(H_{ij}^\sigma\) as \(\operatorname{tr}G-\operatorname{tr}G^{1+\eta}T^{-\eta}\) and charges every low eigenvalue by \((1-o(1))\eta L\) times its mass. This proves (2) for heavy pairs on the left side, or right by exchanging frames.

For a light pair truncate only the third weight to \(a_k'=Q^2L^2w\). The unitary-correction proof in Section 5 is purely trace geometric: the resulting \(\widetilde n\) is between \((1+\sqrt2/L)^{-2}n\) and \(n\); \(\widetilde E\le E\). Define the positive pair Schatten deficit \(d^+_{ij}=a_i+a_j-\|a_i(\rho_i^\sigma)^s+a_j(\rho_j^\sigma)^s\|_p\). Exactly
\[
 d^+_{ij}\le H_{ij}^\sigma\le p d^+_{ij}.
\]
The first inequality tests the norm against unit conjugate-norm matrix \((M_{ij}^\sigma)^\eta\); the second is equation (2) of the controlled-spectrum proof (operator Jensen and monotonicity). By triangle inequality \(d^+_{ij}\) is nondecreasing in each weight. Consequently \(\widetilde H_{ij}^\sigma\le p H_{ij}^\sigma\) for any pair and side. The modified triple satisfies (1) with an absolute constant factor, which leaves all relative errors \(o(1)\). Renormalize total weight, apply heavy-pair bound, undo normalization. Selected pair and its affinity deficit are unchanged; (2) follows from \(\widetilde n=(1+o(1))n\).
When only one or two summands are nonzero, \(n\le E\), so (1) fails for small \(\delta\) if \(n>0\).

## 2. Affinity superadditivity under block conditioning

Set \(a_i=\|A_i\|_p>0\) (otherwise \(N_p=D_p\)). Put \(q_{ib}=\|A_{ib}\|_p^p/a_i^p\), \(\beta_{ib}=a_iq_{ib}\).
The global normalized density of input \(i\) is the orthogonal direct sum of \(q_{ib}\rho_{ib}^\sigma\) on either side. Its density-linearized trace matrix has block \(B_{ib}=\beta_{ib}U_{ib}R_{ib}V_{ib}^*\). Global trace deficits split **exactly**:
\[
 n=\sum_b n_b,\qquad E=\sum_b E_b,
\]
with local trace weights \(\beta_{ib}\), not \(\|A_{ib}\|_p\).

For a fixed pair \(i,j\) and side write \(w=a_i+a_j\), \(m_b=(\beta_{ib}+\beta_{jb})/w\). Global pair mixture has block \(m_b M_b\), with \(M_b=(\beta_{ib}\rho_{ib}^\sigma+\beta_{jb}\rho_{jb}^\sigma)/(\beta_{ib}+\beta_{jb})\) when \(m_b>0\). Put \(F_{ib}=\operatorname{tr}(\rho_{ib}^\sigma)^s M_b^\eta\in[0,1]\) when \(q_{ib}>0\), by trace Hölder, and zero otherwise. Both \(q_{ib}\) and \(m_b\) sum to one over \(b\). Thus contribution from input \(i\) to its global pair affinity deficit is
\[
 a_i\sum_b[sq_{ib}+\eta m_b-q_{ib}^s m_b^\eta F_{ib}].
\]
Since scalar Young gives \(q^s m^\eta\le sq+\eta m\), each bracket is at least \(sq_{ib}(1-F_{ib})\). Adding the two inputs gives
\[
 \boxed{H_{ij}^{\sigma,\mathrm{global}}\ge s\sum_b H_{ij,b}^\sigma.} \tag{3}
\]
This bound is relative even for arbitrarily small block masses and loses only \(s\to1\).

## 3. Good-block concentration and conclusion

Take any subsequence with \(D_p>0\) and \(\delta L N_p/D_p\ge\kappa>0\). By [density linearization](density-linearization-agent33.md),
\[
 N_p\le(\sqrt n+\sqrt{pD_p})^2,\quad E\le2pD_p,\quad
 \mathscr H^{\mathrm{global}}\le 2pD_p.
\]
It follows that \(n>0\), \(N_p\le(1+o(1))n\), \(D_p=O(\delta L n)\). From (3) and exact trace splitting, \(\sum_b(E_b+\mathscr H_b)=O(\delta L n)\).
Call a block good if \(n_b>0\) and \(E_b+\mathscr H_b\le L^{1/2}\delta L n_b\). For bad blocks with \(n_b>0\), summing the reverse inequality gives total \(n_b=O(L^{-1/2}n)\). Therefore \(\sum_{\mathrm{good}}n_b=(1-o(1))n\). This avoids any dependence on number of blocks and permits many blocks with large individual pair/triple deficit ratios.

On every good block apply (2) with the uniform local spectrum assumption. Summing six side/pair bounds and using (3),
\[
 2pD_p\ge\mathscr H^{\mathrm{global}}\ge s\sum_b\mathscr H_b
 \ge s(3-o(1))\eta L\sum_{\mathrm{good}}n_b.
\]
As \(s\to1,\ p\to1,\ \eta=\delta/p\), this proves \(D_p\ge(3/2-o(1))\delta L n\). Together with \(N_p\le(1+o(1))n\), it yields the desired bound on every positive-ratio subsequence.

## Scope and next obstruction

Global spectral range is no longer an obstruction for exactly orthogonally block-separated triples. New ingredients are the affinity-only strengthening (1)--(2), homogeneous conditional weights \(\beta_{ib}\), exact trace deficit additivity, and a relative entropy lower bound (3) not requiring matched block weights. A possible unrestricted reduction requires a spectral-band decomposition whose residual gluing error is \(o(n)\) and whose local entropy is paid by global affinity. An absolute error controlled by total mass does not suffice, since \(n\) may vanish arbitrarily fast. No unrestricted solution or new lower-bound construction is claimed.
