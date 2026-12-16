# Tensorized lattice packet trains: exact moments and the one-axis exponent

Agent 58, 11 December 2026. Author-level analytic partial theorem; this is not a complete solution of P5.3.1(d), has not yet received independent review, and adds no original-problem solution count.

## Scope and conclusion

Nielsen's P5.3.1(d) asks for the finiteness and growth of the fixed-width constant for the translation lattice. The dictionary in (5.2) also contains dyadic dilations, but this note uses only the width-one subdictionary
\[
  \{G(x-j/\kappa):j\in\mathbb Z^d\},\qquad G(x)=e^{-|x|^2}.
\]
The source is [Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, P5.3.1(d)](https://arxiv.org/abs/2612.06542v1).

The result tests tensor products of exact one-dimensional lattice finite-difference packets. Tensorization gives full-dimensional lower-ideal supports and arbitrarily high exact moments, but it does not multiply the one-axis polynomial gain. If the active coordinate frequencies are \(r_1,\ldots,r_k\), the Besov frequency is their Euclidean combination
\[
 R=\left(\sum_{i=1}^k r_i^2\right)^{1/2},
\]
whereas the number of lattice sites per packet is proportional to \(\prod_i r_i\). The normalized scale is
\[
 \frac{R^s}{(\prod_i r_i)^{s/d}}
 \le C_d\kappa^{(d-1)s/d}.
\]
This exponent is attained even by full-dimensional rectangular supports, by taking one \(r_i\) of order \(\kappa\) and the other \(r_i\) fixed.

## Tensor packet theorem

Let \(\kappa\in\mathbb N\) be sufficiently large, \(d\ge2\), \(s>0\), \(0<p<\infty\), and \(1/\tau=1/p+s/d\). Write \(X_p=L_p\) for \(p>1\), and \(X_p=H_p\) for \(0<p\le1\). There are constants \(r_0,A,c,C>0\), depending only on \(d,p,s\) and the Littlewood--Paley cutoff, with the following property.

Choose \(1\le k\le d\), integers \(\ell_i\ge1\), and integers \(q_i\ge r_i\), where
\[
 r_i=\kappa/\ell_i\ge r_0,\qquad 1\le i\le k.
\]
Set \(Q=\prod_{i=1}^k q_i\) and \(R=(\sum_i r_i^2)^{1/2}\). Then there is a real finite sum \(S\) of distinct width-one Gaussian translates with centers in \(\kappa^{-1}\mathbb Z^d\) such that:

1. its support is exactly a Cartesian product of \(d\) finite coordinate lists (a Cartesian lower ideal in the induced coordinate-list orders);
2. its number \(n\) of nonzero atoms satisfies
   \[
     c\prod_{i=1}^k q_i r_i\le n\le C\prod_{i=1}^k q_i r_i;
   \]
3. it has exact moment cancellation
   \[
     \int_{\mathbb R^d}x^\alpha S(x)\,dx=0
     \quad\text{for every multi-index }|\alpha|<2\sum_{i=1}^k m_i,
     \qquad m_i=\lfloor r_i^2\rfloor;
   \]
4. its quotient satisfies
   \[
     \frac{\|S\|_{\dot B^s_{\tau,\tau}}}{\|S\|_{X_p}}
       \ge c R^s Q^{s/d},
     \qquad
     \frac{\|S\|_{\dot B^s_{\tau,\tau}}}
          {n^{s/d}\|S\|_{X_p}}
       \ge c\frac{R^s}{(\prod_i r_i)^{s/d}}.
   \]

In particular, with \(k=d\), \(r_1=\kappa\), and \(r_2,\ldots,r_d\in[r_0,2r_0]\), the support is full-dimensional and
\[
 \frac{\|S\|_{\dot B^s_{\tau,\tau}}}
      {n^{s/d}\|S\|_{X_p}}
 \ge c\kappa^{(d-1)s/d}.
\]
The \(q_i\) can be taken arbitrarily large, so every side of the rectangular support can grow. Thus the known collinear lattice lower exponent is also attained by genuinely \(d\)-dimensional rectangular supports.

## Exact one-dimensional packet and alias structure

Let \(g(t)=e^{-t^2}\), \(h_i=1/r_i=\ell_i/\kappa\), and
\[
 D_{h_i}=2I-T_{h_i}-T_{-h_i}=(I-T_{h_i})(I-T_{-h_i}).
\]
Put \(\lambda_i=m_i/r_i^2\in[1/2,1]\), and let \(a_i\in(1,2)\) be the unique root of
\[
 -a_i/2+\lambda_i\cot(a_i/2)=0.
\]
The left side is strictly increasing on \((0,\pi)\) and changes sign between 1 and 2. Define
\[
 F_i(t)=\pi^{-1/2}e^{(a_i r_i)^2/4}
       [4\sin^2(a_i/2)]^{-m_i}D_{h_i}^{m_i}g(t).
\]
With \(\widehat g(\xi)=\sqrt\pi e^{-\xi^2/4}\), this gives
\[
 \widehat F_i(\xi)=P_i(\xi)
 =e^{-(\xi^2-(a_i r_i)^2)/4}
   \left(\frac{\sin^2(\xi/(2r_i))}
              {\sin^2(a_i/2)}\right)^{m_i},
 \qquad P_i(a_i r_i)=P_i(-a_i r_i)=1.
\]
The stationary equation is exactly the derivative equation for these peaks. The sine factor is periodic, so its other peaks are aliases; the Gaussian factor suppresses them. The uniform Gaussian derivative estimate
\[
 |P_i^{(j)}(\xi)|\le C_j e^{-c_j(|\xi|-a_i r_i)^2}
\]
for each fixed \(j\) is the one-dimensional estimate established in the existing packet-train analysis [A18](packet-train-lower-agent18.md). In particular, the fixed-order derivatives have uniformly bounded \(L_1\) norms, giving uniform rapid spatial decay of \(F_i\). Also \(1<a_i<2\), so the peak radius below is comparable to \(R\).

The exact coefficient identity
\[
 D_h^m g
   =\sum_{v=-m}^{m}(-1)^v {2m\choose m+v}\,g(\,\cdot-vh)
\]
follows by expanding \((I-T_h)^m(I-T_{-h})^m\) and applying Vandermonde's identity. It makes the support argument exact, not an approximation by continuous centers.

## Train placement and exact support

Choose \(A\) large and, for each active coordinate, choose the even integer
\[
 J_i=2\left\lceil A r_i/2\right\rceil,\qquad L_i=J_i/r_i.
\]
Increase \(r_0\) so that \(A r_i\le J_i\le 2m_i+1\). Then \(L_i\ge A\), while \(J_i\) is even.

Form
\[
 U_i(t)=\sum_{u=0}^{q_i-1}F_i(t-uL_i),\qquad
 S(x)=\prod_{i=1}^k U_i(x_i)\prod_{i=k+1}^d g(x_i).
\]
Every center coordinate in the expansion is
\[
 (v+uJ_i)h_i=(v+uJ_i)\ell_i/\kappa,
\]
hence belongs to \(\kappa^{-1}\mathbb Z\).

For a fixed integer index \(w\), all contributions to its coefficient in \(U_i\) have sign
\[
 (-1)^{w-uJ_i}=(-1)^w,
\]
because \(J_i\) is even. Therefore no overlap cancellation occurs. Since \(J_i\le2m_i+1\), the translated intervals \([-m_i,m_i]+uJ_i\) overlap or touch, and their union is the full interval
\[
 [-m_i,\;m_i+(q_i-1)J_i]\cap\mathbb Z.
\]
Every coefficient on that interval is nonzero. Thus the support of \(S\) is exactly the Cartesian product of these coordinate lists (and the singleton \(\{0\}\) in inactive coordinates). Its atom count is
\[
 n=\prod_{i=1}^k\bigl(2m_i+1+(q_i-1)J_i\bigr)
   \asymp \prod_{i=1}^k q_i r_i,
\]
using \(q_i\ge r_i\) and \(m_i\asymp r_i^2\). This verifies the lower-ideal hypothesis needed for the existing weighted-cover upper bound.

## Exact moments and norm estimates

The base tensor packet
\[
 F(x)=\prod_{i=1}^kF_i(x_i)\prod_{i=k+1}^dg(x_i)
\]
has Fourier transform \(\prod_{i\le k}P_i(\xi_i)\prod_{i>k}\sqrt\pi e^{-\xi_i^2/4}\). It vanishes at the origin to total order \(2M\), where \(M=\sum_i m_i\). Translation multiplies this Fourier transform by an exponential and preserves that zero jet. Hence every translated packet, and their sum \(S\), has all moments of total degree below \(2M\) equal to zero.

The product derivative bounds give uniform rapid spatial decay of \(F\), including every fixed weighted \(L_1\) moment. For any fixed \(0<p\le1\), take \(K>d(1/p-1)\); for \(r_0\) large enough, \(2M>K\). The standard radial-maximal Taylor estimate (the same estimate used for the A18 packet train) gives \(\|F\|_{H_p}\le C\). Since the radial maximal function is sublinear and \(p\le1\),
\[
 \|S\|_{H_p}^p\le
 \sum_{u_1,\ldots,u_k}\|F(\,\cdot-\sum_i u_iL_ie_i)\|_{H_p}^p
 \le C Q.
\]
For \(p>1\), uniform rapid decay and the fixed separation \(L_i\ge A\) give the separated-packet estimate \(\|S\|_p\le C Q^{1/p}\). Thus for every \(p>0\),
\[
 \|S\|_{X_p}\le C Q^{1/p}.
\]

## One isotropic frequency scale, not a product of scales

The Fourier transform of \(F\) has \(2^k\) principal peak boxes, centered at
\[
 v_\sigma=(\sigma_1a_1r_1,\ldots,\sigma_ka_kr_k,0,\ldots,0),
 \qquad \sigma_i\in\{-1,1\}.
\]
All these centers have the same Euclidean radius
\[
 \rho=\left(\sum_{i=1}^k a_i^2r_i^2\right)^{1/2},
 \qquad R\le\rho\le2R.
\]
The second-derivative bound for \(P_i\), together with \(P_i(\pm a_ir_i)=1\) and \(P_i'(\pm a_ir_i)=0\), gives fixed-width boxes around each \(v_\sigma\) on which \(|\widehat F|\ge c\). Choose a dyadic number \(2^\nu\in[0.65\rho,1.55\rho]\); this interval has ratio greater than two, so it always contains a dyadic scale. For sufficiently large \(r_0\), every peak box lies in the annulus on which the fixed Littlewood--Paley multiplier is bounded away from zero. Plancherel therefore gives
\[
 \|\phi_\nu*F\|_2\ge c.
\]
The same Fourier derivative estimates, and \(2^\nu\asymp\rho\ge r_0\), give a uniform rapid spatial-decay envelope for \(g_\nu=\phi_\nu*F\). Consequently there is a fixed bounded set \(E\) of positive measure and a constant \(c_0>0\), independent of the \(r_i\), such that \(|g_\nu|\ge c_0\) on \(E\).

Now
\[
 \phi_\nu*S
 =\sum_{0\le u_i<q_i}
   g_\nu\left(\,\cdot-\sum_i u_iL_ie_i\right).
\]
Take \(A\) large compared with the diameter of \(E\) and the uniform tail constants. The sets \(E+\sum_i u_iL_ie_i\) are disjoint, and the sum of all other packet tails on each such set is at most \(c_0/2\). Hence
\[
 \|\phi_\nu*S\|_\tau\ge c Q^{1/\tau}.
\]
Since \(2^\nu\asymp\rho\asymp R\),
\[
 \|S\|_{\dot B^s_{\tau,\tau}}
 \ge 2^{\nu s}\|\phi_\nu*S\|_\tau
 \ge c R^s Q^{1/\tau}.
\]
Combining this with \(\|S\|_{X_p}\le C Q^{1/p}\), \(1/\tau-1/p=s/d\), and \(n\asymp Q\prod_i r_i\) proves the tensor packet theorem.

## Optimization and what tensorization cannot do

For \(1\le r_i\le\kappa\) and \(k\le d\), let \(M=\max_i r_i\). Then
\[
 R^2=\sum_i r_i^2\le dM^2,\qquad \prod_i r_i\ge M.
\]
It follows that
\[
 \frac{R^d}{\prod_i r_i}
 \le d^{d/2}M^{d-1}
 \le d^{d/2}\kappa^{d-1},
\]
and therefore
\[
 \frac{R^s}{(\prod_i r_i)^{s/d}}
 \le d^{s/2}\kappa^{(d-1)s/d}.
\]
The arithmetic inequality is kernel-checked in [TensorPacketTrain58.lean](../sims/TensorPacketTrain58.lean). The Lean theorem treats integer scale parameters; for the rational packet scales \(r_i=\kappa/\ell_i\), apply it to \(x_i=\lceil r_i\rceil\), noting \(1\le x_i\le\kappa\) and \(r_i\le x_i\le2r_i\). The resulting factor \(2^k\) is absorbed into the dimension-dependent constant. The formal file verifies this optimization step, not the analytic Fourier or norm estimates.

The maximum polynomial exponent is attained by one high-frequency coordinate and fixed frequencies in the other coordinates. Taking all \(r_i\asymp\kappa\) instead gives only a bounded normalized factor: the frequency grows like \(\sqrt{k}\kappa\), but the atom cost grows like \(\kappa^k\). Thus independent coordinate tensorization cannot multiply the one-axis gain. This is the precise aliasing obstruction for this tensor-product finite-difference family: each coordinate contributes a pair of Gaussian-damped periodic peaks, while the isotropic Besov norm sees their single common Euclidean radius.

For \(p>1\), the existing weighted-rainbow-cover theorem gives the matching upper exponent on this common-width support class: Cartesian lower ideals have \(b(A)=d-1\), so its global estimate yields
\[
 \frac{\|S\|_{\dot B^s_{\tau,\tau}}}
      {n^{s/d}\|S\|_p}
 \le C\kappa^{(d-1)s/d}.
\]
This upper is the author-level result in [rainbow-cover-agent58.md](rainbow-cover-agent58.md), not an independent review of the present note. For nonresonant \(0<p\le1\), the existing inflated-cover Hardy estimate has the same polynomial exponent with its stated logarithmic loss; this note supplies the matching polynomial lower, not a log-free Hardy upper.

## Consequence for P5.3.1(d)

This closes the tensor-product packet-train avenue at polynomial exponent \((d-1)s/d\), and shows that full-dimensional lower-ideal supports can attain it with exact high-order moment cancellation. It does **not** settle P5.3.1(d): arbitrary lattice supports can have unbounded rainbow-free parameter, the general p>1 upper remains \(\kappa^s\), and the unrestricted Hardy and anisotropic-smoothness questions remain open. No result here rules out a non-product support geometry with a larger normalized quotient. The next useful target is an upper or lower mechanism for supports with large local rainbow-free parameter, rather than further coordinate tensorization.

## Reproduction and references

Compile the arithmetic certificate with Lean 4.36.0-rc2:
lean problems/gaussian-lattice-bernstein/sims/TensorPacketTrain58.lean

Relevant prior work:
- [A18 exact lattice packet-train lower](packet-train-lower-agent18.md): one-axis finite differences, exact moments, and uniform packet envelopes.
- [A12 reciprocal-lattice Fock-rank upper](lattice-fock-rank-agent12.md): the general fixed-lattice p>1 upper \(\kappa^s\).
- [A58 weighted rainbow covers](rainbow-cover-agent58.md): support-adaptive p>1 upper and the lower-ideal case.
- [A58 inflated-cover Hardy estimate](rainbow-gaussian-hardy-agent58.md): the all-p fine-band estimate and its logarithmic loss.
