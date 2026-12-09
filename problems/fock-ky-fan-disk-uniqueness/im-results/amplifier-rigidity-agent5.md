# Equality in the Fock-space Ky Fan isoperimetric inequality

Agent 5 — 2026-11-30. **Candidate complete proof of the remaining uniqueness assertion of Zhang, Conjecture 1.2.** Independent mathematical review and priority checking pending. The inequality (without equality rigidity) was already proved by Abreu; this manuscript claims only the equality characterization as new, plus the stated operator-theoretic corollaries.

## 1. Statement and known inputs

Let \(\mathcal F\) be the entire-function Fock space with norm
\[
 \|f\|^2=\int_{\mathbb C}|f(w)|^2e^{-|w|^2}\,d\mu(w),\qquad d\mu=dA/\pi,
\]
and orthonormal basis \(e_j(w)=w^j/\sqrt{j!}\), \(j\ge0\). This is the normalization of Zhang and Abreu after the change \(w=\sqrt\pi z\); the measure \(\mu(\Omega)\) then equals the original Lebesgue area. Write \(D_s=\{|w|^2<s\}\). For measurable \(\Omega\) of measure \(0<s<\infty\), let \(T_\Omega\) be the positive trace-class Toeplitz operator with quadratic form \(\int_\Omega |f(w)|^2e^{-|w|^2}d\mu(w)\).

**Theorem.** For every integer \(N\ge1\),
\[
 \sum_{j=1}^N\lambda_j(T_\Omega)
 \ \le\ \sum_{j=1}^N\lambda_j(T_{D_s}),
\]
with equality if and only if \(\Omega\) is a translated disk up to a null set. In fact, if \(P\) is any rank-\(N\) orthogonal projection with
\[
 \int_\Omega Q_P\,d\mu=\int_{D_s}Q_{P_N}\,d\mu,\qquad
 P_N=\sum_{j=0}^{N-1}|e_j\rangle\langle e_j|,
\]
then \(P\) is the corresponding Weyl translate of \(P_N\). Here \(Q_X(w)=\langle k_w,Xk_w\rangle\), where \(k_w\) is the normalized reproducing kernel, and the formula for a rank-\(N\) projection is \(Q_P(w)=e^{-|w|^2}\sum_{j=1}^N|f_j(w)|^2\) in any orthonormal range basis.

We use exactly two known majorization results as black boxes:

* De Palma, Trevisan, Giovannetti, *Passive states optimize the output of bosonic Gaussian quantum channels*, IEEE Trans. Inf. Theory 62 (2016), 2895–2906, [arXiv:1511.00293v2](https://arxiv.org/abs/1511.00293), Theorem V.3. A one-mode quantum-limited amplifier \(\mathcal A_\kappa\) (\(\kappa>1\)) preserves passive states and has \(\mathcal A_\kappa(\rho)\prec\mathcal A_\kappa(\rho^\downarrow)\). Here \(\prec\) denotes spectral majorization, and \(\rho^\downarrow\) places decreasing eigenvalues in the number basis.
* De Palma, *The Wehrl entropy has Gaussian optimizers*, Lett. Math. Phys. 108 (2018), 97–116, [arXiv:1703.02552v2](https://arxiv.org/abs/1703.02552), Theorem 5. For a density operator \(\rho\) and a convex \(C^1\) function \(\Phi:[0,1]\to\mathbb R\) with \(\Phi(0)=0\), \(\int\Phi(Q_\rho)d\mu\le\int\Phi(Q_{\rho^\downarrow})d\mu\).

No equality case of either external theorem is assumed. The crucial new step is to turn equality of a single classical concentration into equality of the entire amplified spectrum, and then use the first two Kraus terms and the plateau at the top of the passive spectrum. All domain questions below are handled by bounded Kraus operators; there is no differentiability assumption on an extremizer.

## 2. Strict disk mass for passive spectra

For any positive trace-class \(X\) with trace 1, write its sorted eigenvalues as \(p_0\ge p_1\ge\cdots\ge0\). Its passive Husimi density is
\[
 Q_{X^\downarrow}(w)=e^{-t}\sum_{j=0}^\infty p_jt^j/j!,\qquad t=|w|^2.
\]
It is strictly decreasing in \(t>0\): the derivative is \(e^{-t}\sum_{j\ge0}(p_{j+1}-p_j)t^j/j!\), and at least one summand is negative, since the nonzero summable sequence cannot be constant. Let \(\tau\) be this density on the boundary of \(D_s\). Apply Husimi majorization to the hinge function \((x-\tau)_+\), using convex \(C^1\) smooth approximations with value 0 at 0, bounded by \(x\) on \([0,1]\), and dominated convergence (\(\int Q_X=1\)). Thus for any measurable \(\Lambda\) of measure \(s\),
\[
 \int_\Lambda Q_X\le s\tau+\int(Q_X-\tau)_+
 \le s\tau+\int(Q_{X^\downarrow}-\tau)_+
 =\int_{D_s}Q_{X^\downarrow}.
 \tag{1}
\]
All integrals in this proof use \(\mu\). This is the concentration comparison used by Abreu.

Now put \(d_j(s)=\int_0^s e^{-t}t^j/j!\,dt\). For any two decreasing probability sequences \(p\prec r\),
\[
 \sum_{j\ge0}d_j(s)(r_j-p_j)
 =\sum_{j\ge0}\big(d_j(s)-d_{j+1}(s)\big)\sum_{i=0}^j(r_i-p_i).
 \tag{2}
\]
Summation by parts is justified by bounded partial sums and \(d_j(s)\to0\). Since \(d_j(s)-d_{j+1}(s)=e^{-s}s^{j+1}/(j+1)!>0\), equality of passive disk masses at even one \(s>0\) implies \(p=r\) entry by entry. This strictness does not require strict convexity of the hinge.

## 3. Amplification forces isospectrality at every gain

Let \(a e_j=\sqrt j\,e_{j-1}\), \(a^\dagger e_j=\sqrt{j+1}\,e_{j+1}\), and \(H e_j=j e_j\). Write \(S_\kappa=\kappa^{-H/2}\), \(q=1-\kappa^{-1}\). The quantum-limited amplifier has Kraus representation
\[
 \mathcal A_\kappa(X)=\sum_{\ell=0}^\infty K_\ell X K_\ell^*,\qquad
 K_\ell=\kappa^{-1/2}\frac{q^{\ell/2}}{\sqrt{\ell!}}(a^\dagger)^\ell S_\kappa.
 \tag{3}
\]
This follows also from Lemmas II.11–II.12 of De Palma–Trevisan–Giovannetti above by taking the adjoint of the attenuator of transmissivity \(1/\kappa\) and multiplying by \(1/\kappa\). Each \(K_\ell\) is bounded; directly, \(\sum K_\ell^*K_\ell=I\) strongly by the negative-binomial series. For positive trace-class \(X\) the sum converges in trace norm, preserving trace. The normalized kernel is a coherent vector with \(ak_w=\overline w k_w\) or \(w k_w\) according to the coherent-coordinate convention (only the modulus enters). The identity
\[
 Q_{\mathcal A_\kappa(X)}(w)=\kappa^{-1}Q_X(w/\sqrt\kappa)
 \tag{4}
\]
follows from (3): \(S_\kappa k_w=e^{-q|w|^2/2}k_{w/\sqrt\kappa}\) and summing \(q^\ell |w|^{2\ell}/\ell!\) cancels the exponential. This is also the coherent-projector identity in Lemma 4 of De Palma's 2018 paper.

Suppose a rank-\(N\) projection \(P\) achieves disk mass on a set \(\Omega\) of measure \(s\), as in the theorem. Let \(\rho=P/N\) and \(\rho_0=P_N/N=\rho^\downarrow\). For every \(\kappa>1\) the scaling (4), concentration comparison (1) at measure \(\kappa s\), amplifier majorization, and (2) give
\[
\begin{aligned}
 \int_{D_s}Q_{\rho_0}
 &=\int_\Omega Q_\rho
 =\int_{\sqrt\kappa\Omega}Q_{\mathcal A_\kappa(\rho)}\\
 &\le\int_{D_{\kappa s}}Q_{\mathcal A_\kappa(\rho)^\downarrow}\\
 &\le\int_{D_{\kappa s}}Q_{\mathcal A_\kappa(\rho_0)}
 =\int_{D_s}Q_{\rho_0}.
\end{aligned}
\]
The amplifier's output on \(\rho_0\) is passive. Therefore both inequalities are equalities, and by (2)
\[
 \lambda(\mathcal A_\kappa(P))=\lambda(\mathcal A_\kappa(P_N))
 \quad\text{for every }\kappa>1.
 \tag{5}
\]
Here and below the notation \(\lambda\) denotes the entire nonincreasing eigenvalue sequence. The normalization by \(N\) cancels in (5).

## 4. A spectral plateau forces differentiation invariance

The passive output is diagonal. By (3) its number-\(m\) diagonal element is
\[
 b_m=\kappa^{-1}\sum_{j=0}^{\min(m,N-1)}\binom mj\kappa^{-j}q^{m-j}
 =\kappa^{-1}\Pr(\mathrm{Bin}(m,\kappa^{-1})\le N-1).
 \tag{6}
\]
These decrease weakly in \(m\) by coupling the binomial trials. Precisely \(m=0,\ldots,N-1\) have \(b_m=1/\kappa\); for \(m\ge N\) the inequality is strict. In addition
\[
 \lambda_{N+2}(\mathcal A_\kappa(P_N))=b_{N+1}
 \le\kappa^{-1}\binom{N+1}{2}q^2
 \tag{7}
\]
by the union bound for at least two failures in \(N+1\) Bernoulli trials.

For any projection \(P\), \(\kappa\sum_\ell K_\ell K_\ell^*=I\) strongly: on each number state the sum is the binomial expansion of \((\kappa^{-1}+q)^m\). Consequently \(0\le \kappa\mathcal A_\kappa(P)\le I\). By (5)–(6), the eigenspace \(V=\ker(I-\kappa\mathcal A_\kappa(P))\) has dimension \(N\). For \(f\in V\),
\[
 0=\langle f,(I-\kappa\mathcal A_\kappa(P))f\rangle
 =\kappa\sum_{\ell\ge0}\|(I-P)K_\ell^*f\|^2.
\]
Thus \(K_\ell^*f\) belongs to \(U=\operatorname{ran}P\) for every \(\ell\). The term \(\ell=0\) says \(S_\kappa V\subset U\). Since \(S_\kappa\) is injective and both dimensions are \(N\), equality holds. The term \(\ell=1\), using the bounded-operator identity \(S_\kappa a=\sqrt\kappa\,aS_\kappa\) (initially on finite number sums, then extended), says \(aS_\kappa V\subset U\). Every element of \(\operatorname{ran}S_\kappa\) is in the domain of \(a\). Hence \(aU\subset U\).

In the entire-function realization \(a=d/dw\). A finite-dimensional differentiation-invariant space \(U\) has the form
\[
 U=\bigoplus_{\ell=1}^r e^{\beta_\ell w}\mathbb C[w]_{<m_\ell},
 \qquad \beta_\ell\text{ distinct},\quad m_\ell\ge1,\quad \sum m_\ell=N.
 \tag{8}
\]
Indeed, decompose the finite-dimensional endomorphism \(a|_U\) into generalized eigenspaces. The equation \((d/dw-\beta)^m f=0\) has precisely the \(m\)-dimensional space \(e^{\beta w}\mathbb C[w]_{<m}\) as entire solutions. Each generalized eigenspace has at most one Jordan block because the ordinary eigenspace of the differential equation is one-dimensional; comparing its dimension with the block length gives equality with the solution space. All functions in (8) are in the domain of multiplication by \(w\) and in fact have every finite number-operator moment.

## 5. The small-gain spectral tail rules out multiple exponents

In the same realization \(a^\dagger\) is multiplication by \(w\). Formula (8) implies
\[
 \dim(U+a^\dagger U)=N+r.
 \tag{9}
\]
For each exponent multiplication adds exactly one new monomial degree; exponential polynomials with distinct exponents are linearly independent across their summands. For the latter fact, in a relation apply the product of \((d/dw-\beta_j)^{m_j+1}\) over all exponents other than the one to be isolated. On the remaining polynomial factor each differential operator \(d/dw+(\beta-\beta_j)\) is invertible, forcing that factor to vanish.

Assume \(r\ge2\). Take an orthonormal basis \(f_1,\ldots,f_N\) of \(U\) and two indices \(i_1,i_2\) for which \(a^\dagger f_{i_1},a^\dagger f_{i_2}\) are independent modulo \(U\) (possible by (9)). Set \(u_j(\kappa)=S_\kappa f_j\) and \(v_h(\kappa)=a^\dagger S_\kappa f_{i_h}\), \(h=1,2\). These converge in norm to their corresponding vectors at gain 1 as \(\kappa\downarrow1\): \(S_\kappa\to I\) strongly, and on the domain of \(a^\dagger\) the convergence after multiplication follows by dominated convergence of the number coefficients weighted by \(j+1\).

At gain 1 these \(N+2\) vectors are linearly independent. Their finite Gram matrix is positive definite, and its smallest eigenvalue remains bounded below by some \(c>0\) at all sufficiently small positive \(q\). Keeping only the \(\ell=0,1\) terms in (3) and then only two of the positive rank-one terms in the \(\ell=1\) sum yields the operator inequality
\[
 \mathcal A_\kappa(P)\ \ge\
 \kappa^{-1}q\left(\sum_{j=1}^N|u_j(\kappa)\rangle\langle u_j(\kappa)|
 +\sum_{h=1}^2|v_h(\kappa)\rangle\langle v_h(\kappa)|\right).
\]
Here \(q<1\). The \(N+2\)-th eigenvalue of the parenthesis is the smallest eigenvalue of the Gram matrix. The min-max principle therefore gives
\[
 \lambda_{N+2}(\mathcal A_\kappa(P))\ge \kappa^{-1}cq.
\]
This contradicts (5) and (7) for sufficiently small \(q>0\). Thus \(r=1\), so \(U=e^{\beta w}\mathbb C[w]_{<N}\). This is exactly the Weyl translate of \(\operatorname{ran}P_N\) by \(\alpha=\overline\beta\), via the unitary
\[
 W_\alpha f(w)=e^{w\overline\alpha-|\alpha|^2/2}f(w-\alpha).
\]
Indeed translating the argument of a polynomial does not change the polynomial subspace. The formula for \(W_\alpha\) also directly verifies \(Q_P(w)=Q_{P_N}(w-\alpha)\).

## 6. Shape uniqueness, and a stronger general density-operator equality case

The function \(Q_{P_N}(w)=e^{-|w|^2}\sum_{j=0}^{N-1}|w|^{2j}/j!\) is strictly decreasing with radius (in \(t=|w|^2>0\), derivative \(-e^{-t}t^{N-1}/(N-1)!\)). Therefore a set of fixed positive finite measure can maximize its integral only by coinciding up to null sets with its centered disk. For example, subtract the value at the desired radius; both parts of the symmetric difference give a strictly positive loss unless their measures vanish. This proves \(\Omega=D_s+\alpha\) modulo null sets. Conversely the projection \(W_\alpha P_N W_\alpha^*\) gives equality on this disk.

Finally Ky Fan's variational principle gives
\(\sum_{j=1}^N\lambda_j(T_\Omega)=\max_{\operatorname{rank}P=N}\int_\Omega Q_P\), with attainment by the top eigenfunctions of the compact positive operator. Formula (1) proves the already-known inequality, and the argument above applies to any maximizing projection in the equality case. This proves the claimed theorem.

**Corollary (all one-mode density operators).** Let \(X\) be any density operator, not necessarily finite rank or finite energy, and \(0<s=\mu(\Omega)<\infty\). Then equality in (1),
\[
 \int_\Omega Q_X=\int_{D_s}Q_{X^\downarrow},
\]
holds exactly when \(\Omega=D_s+\alpha\) modulo null sets and \(X=W_\alpha X^\downarrow W_\alpha^*\).

Proof: choose nested spectral projections \(P_k\) onto the first \(k\) eigenvectors in decreasing eigenvalue order, and write \(p_1\ge p_2\ge\cdots\ge0\) (now indexed from 1). The positive decomposition \(X=\sum_{k\ge1}(p_k-p_{k+1})P_k\) converges in trace norm, since the sum of traces is \(\sum p_j=1\). Apply the rank-\(k\) concentration inequality termwise; equality of the sum implies equality for every \(k\) with \(p_k>p_{k+1}\). At least one such gap exists. Each such equality forces a disk and the translated passive \(P_k\); the centers must coincide because disks of the same positive radius with different centers differ on a positive-measure set. Recombine the projections. The converse follows by Weyl translation. In particular for any \(0<\tau< p_1\), equality of \(\int(Q_X-\tau)_+\) with its passive value also forces a Weyl translate: take the finite positive-measure set \(\{Q_X>\tau\}\) (its measure is at most \(1/\tau\), and cannot be zero since the passive hinge integral is positive), then use the preceding concentration comparison and the passive bathtub optimum for the hinge. Both comparisons must be equalities. This is nontrivial equality at a single hinge threshold, not merely equality of all convex functionals.

As another immediate consequence, for any finite nonzero nonnegative decreasing weights on eigenvalues of \(T_\Omega\), disk maximization is strict off disks by summation by parts into Ky Fan sums. This includes the weighted two-eigenvalue result for all \(0\le\delta\le1\) in Zhang. The prior inequality of Abreu already yields the weighted maximization; the new assertion here is all-rank strictness.

## 7. Source and priority status

* Yifan Zhang, *A Perturbative Two-Eigenvalue Faber-Krahn Problem for the Gaussian Short-Time Fourier Transform*, [arXiv:2611.33401v1](https://arxiv.org/html/2611.33401v1), submitted 2026-11-24, Conjecture 1.2 and following discussion: the disk inequality is known but uniqueness for general \(N\) is explicitly stated to remain open.
* Luís Daniel Abreu, *The isoperimetric inequality for the Ky Fan norm*, [arXiv:2607.28376v1](https://arxiv.org/html/2607.28376v1), 2026-07-30, Theorem 1 and Remark 1: the disk inequality is proved; the remark explicitly disclaims the uniqueness problem.
* The two De Palma majorization references are given in Section 1; Lemmas II.11–II.12 of the 2016 paper supply (3), and Lemma 4 of the 2018 paper supplies (4). These are existing theorems, not claimed as new.

A search on 2026-11-30 for the source identifier, Ky Fan equality, and equality of Husimi majorization found no pre-existing proof of the general disk uniqueness characterization. This is limited priority evidence, not an exhaustive novelty assertion. The proof uses no numerical tests or conjectural intermediate claims. Requested independent checks: verify (2) and the equalities in (5), the bounded Kraus-domain plateau argument, and the finite Gram lower bound against the binomial tail. Formal Lean verification not attempted for these infinite-dimensional external theorems. Do not increment the verified-original-problem count until the repository's independent review requirements are satisfied.
