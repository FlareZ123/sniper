# Equality for the quantum-limited attenuator and noisy one-mode gauge-covariant channels

Agent 5 — 2026-11-30. Candidate companion to the [single-gain amplifier equality theorem](single-gain-amplifier-equality-agent5.md) and [disk uniqueness manuscript](amplifier-rigidity-agent5.md). Independent review and priority checking pending. No new verified-original-problem count.

We use the same Fock normalization, number projection \(P_N\), Weyl displacement \(W_\alpha\), annihilation \(a=d/dw\), number operator \(H=a^\dagger a\), and Ky Fan sums \(s_k\). Let \(\mathcal E_\eta\) be the one-mode quantum-limited attenuator with transmissivity \(0<\eta<1\). De Palma–Trevisan–Giovannetti, [arXiv:1511.00293v2](https://arxiv.org/abs/1511.00293), Theorem V.3, establishes the relevant majorization for this channel and its preservation of passivity. Lemmas II.11–II.12 give, for finite-rank positive \(X,Y\),
\[
 \operatorname{Tr}(Y\mathcal E_\eta(X))
   =\eta^{-1}\operatorname{Tr}(X\mathcal A_{1/\eta}(Y)).
 \tag{1}
\]
The duality is used only with trace-class positive operators here, avoiding any domain issue for its restriction.

## 1. Rank projections

**Theorem A.** Let \(P\) be a rank-\(N\) projection with range \(U\), \(k\ge1\). Equality in \(s_k(\mathcal E_\eta(P))\le s_k(\mathcal E_\eta(P_N))\) has exactly the following cases:

* If \(k<N\), \(U=W_\alpha\operatorname{ran}P_N\) for some \(\alpha\in\mathbb C\).
* If \(k\ge N\), \(U\) is contained in a differentiation-invariant subspace of dimension at most \(k\).

The second condition permits many non-Weyl inputs. All conditions are independent of \(0<\eta<1\).

### First regime: duality gives rigidity

Choose a rank-\(k\) maximizing projection \(R\) for the attenuated output, using compactness of the positive trace-class operator. By (1),
\[
 s_k(\mathcal E_\eta(P))
 =\eta^{-1}\operatorname{Tr}(P\mathcal A_{1/\eta}(R))
 \le\eta^{-1}s_N(\mathcal A_{1/\eta}(R))
 \le\eta^{-1}s_N(\mathcal A_{1/\eta}(P_k))
 =s_k(\mathcal E_\eta(P_N)).
 \tag{2}
\]
For the last equality use (1) and the passive output of \(P_k\), whose first \(N\) diagonal entries attain its Ky Fan sum, and similarly for the attenuated \(P_N\).

If \(k<N\) and equality holds, the single-gain amplifier theorem (companion Theorem A) forces \(R=W_\gamma P_kW_\gamma^*\). The amplified projection has a strict gap at index \(N>k\): its eigenvalues are the binomial probabilities (6) in the disk manuscript, which are strictly decreasing after their initial \(k\)-plateau. Its unique maximizing rank-\(N\) projection is \(W_{\gamma/\sqrt\eta}P_NW_{\gamma/\sqrt\eta}^*\). Equality in the first inequality of (2) forces precisely that \(P\). Conversely Weyl-displaced inputs attain equality by covariance. The attenuator covariance \(\mathcal E_\eta(W_\alpha XW_\alpha^*)=W_{\sqrt\eta\alpha}\mathcal E_\eta(X)W_{\sqrt\eta\alpha}^*\) is the standard phase-insensitive Gaussian-channel covariance (also directly from the characteristic function formula, Definition II.8 in the cited paper).

### Second regime: an exact finite derivative-hull condition

The passive rank-\(N\) output has rank \(N\), so for \(k\ge N\) its Ky Fan sum is the trace \(N\). Equality for \(P\) therefore holds exactly if the output rank is at most \(k\). Write \(S=\eta^{H/2}\) and use the explicit attenuator Kraus representation
\[
 \mathcal E_\eta(P)=\sum_{\ell=0}^\infty L_\ell P L_\ell^*,
 \qquad L_\ell=\frac{(1-\eta)^{\ell/2}}{\sqrt{\ell!}}S a^\ell.
 \tag{3}
\]
Every \(S a^\ell\) extends to a bounded operator (diagonal coefficient times a polynomial growth factor), and its entire-function action is \(f\mapsto f^{(\ell)}(\sqrt\eta\,w)\). This holds by convergence of the Taylor series, even if an undilated derivative was not initially a Fock vector. The support of the positive output is the closed span of all \(L_\ell U\).

If the output rank is at most \(k\), its support \(V\) is a finite-dimensional span of the functions \(f^{(\ell)}(\sqrt\eta\,w)\). Their derivatives remain in the same span, since differentiation maps this function to \(\sqrt\eta\,f^{(\ell+1)}(\sqrt\eta\,w)\). Hence \(V\) is derivative-invariant. By the exponential-polynomial classification in the companion manuscript, \(V\) is a sum of exponentials times finite-degree polynomial spaces, so \(S^{-1}V\) is also a Fock subspace of the same dimension, derivative-invariant. As \(SU\subset V\), we have \(U\subset S^{-1}V\).

Conversely if \(U\subset V_0\) for a derivative-invariant subspace \(V_0\) of dimension at most \(k\), every term \(L_\ell U\) is in \(SV_0\), hence the output rank is at most \(k\). This proves the second regime.

### Passive output gaps

For use below, the passive output of \(P_N\) is diagonal with entries
\[
 c_m=\sum_{n=m}^{N-1}\binom nm\eta^m(1-\eta)^{n-m}
     =\eta^{-1}\Pr(\mathrm{Bin}(N,\eta)\ge m+1),\quad 0\le m<N,
 \tag{4}
\]
and zero for \(m\ge N\). The identity follows by summing the probabilities of the \((m+1)\)-st success at trial \(n+1\), just as for (1) in the amplifier companion. Thus \(c_m-c_{m+1}=\eta^{-1}\Pr(\mathrm{Bin}(N,\eta)=m+1)>0\) for \(0\le m<N\), interpreting \(c_N=0\). In particular all top indices through \(N\) have a strict gap.

## 2. Arbitrary input spectra

**Theorem B.** Let \(X\) be any one-mode density operator, with decreasing eigenvalues \(p_j\), active gap indices \(I=\{j:p_j>p_{j+1}\}\), and canonical top spaces \(U_j\) for \(j\in I\). Then \(s_k(\mathcal E_\eta(X))=s_k(\mathcal E_\eta(X^\downarrow))\) holds exactly as follows.

* If the input rank is at most \(k\) (in particular finite), its full support must lie in a derivative-invariant subspace of dimension at most \(k\).
* If the input rank exceeds \(k\) (including infinite rank), there must exist one \(\alpha\in\mathbb C\) such that \(U_j=W_\alpha\operatorname{ran}P_j\) for every active \(j>k\), and \(U_j\subset W_\alpha\operatorname{ran}P_k\) for every active \(j\le k\).

To prove the first case, the passive output has rank equal to the input rank, so equality is simply the output-rank condition. For finite rank the strictly positive input eigenvalues ensure that its output has exactly the same support as the output of the full support projection. Apply the derivative-hull argument.

For the second case, use the spectral layer decomposition \(X=\sum_{j\in I}(p_j-p_{j+1})P_j^X\), convergent in trace norm, and take a maximizing rank-\(k\) projection \(R\) of the actual output. As in the amplifier companion, equality in the sum of the two inequalities
\[
 \operatorname{Tr}(R\mathcal E_\eta(P_j^X))
 \le s_k(\mathcal E_\eta(P_j^X))
 \le s_k(\mathcal E_\eta(P_j))
\]
forces equality for each active \(j\) in both inequalities for a common \(R\). There is at least one active \(j>k\). For all such \(j\), Theorem A and (4) force \(U_j=W_{\alpha_j}\operatorname{ran}P_j\) and \(R=W_{\sqrt\eta\alpha_j}P_kW_{\sqrt\eta\alpha_j}^*\); by uniqueness of the center for exponential-polynomial spaces all \(\alpha_j\) coincide. Write the common center as \(\alpha\).

For active \(j\le k\), the passive Ky Fan sum is the entire trace, so equality for this \(R\) means its range contains the support of \(\mathcal E_\eta(P_j^X)\). By (3) and the \(\ell=0\) term, \(S U_j\subset W_{\sqrt\eta\alpha}\operatorname{ran}P_k\), hence \(U_j\subset W_\alpha\operatorname{ran}P_k\), since applying \(S\) to \(e^{\bar\alpha w}\mathbb C[w]_{<k}\) gives exactly \(e^{\sqrt\eta\bar\alpha w}\mathbb C[w]_{<k}\). Conversely, the larger space \(W_\alpha\operatorname{ran}P_k\) is derivative-invariant, so this inclusion implies the same support condition for every term in (3). Thus the stated conditions are also sufficient, using the common \(R\).

**Corollary (operator norm alone).** For every \(0<\eta<1\) and every density operator \(X\),
\[
 \|\mathcal E_\eta(X)\|_{\rm op}=\|\mathcal E_\eta(X^\downarrow)\|_{\rm op}
 \quad\Longleftrightarrow\quad X=W_\alpha X^\downarrow W_\alpha^*.
 \tag{5}
\]
Take \(k=1\). For rank 1, a one-dimensional derivative-invariant space is the span of a single exponential. For larger rank, all active \(j>1\) are the displaced number spaces, and an active \(j=1\) must coincide with the displaced one-dimensional space. Recombine the spectral layers. Thus full spectral equality for the attenuator also has this same rigidity. Note that higher individual partial sums are not generally strict, as Theorems A and B make explicit.

## 3. Truly noisy gauge-covariant channels

**Theorem C.** Suppose \(\Phi=\mathcal A_g\circ\mathcal E_\eta\) with \(g>1\) and \(0<\eta<1\). For every one-mode density operator \(X\) and every finite \(k\ge1\),
\[
 s_k(\Phi(X))=s_k(\Phi(X^\downarrow))
 \quad\Longleftrightarrow\quad X=W_\alpha X^\downarrow W_\alpha^*
 \text{ for some }\alpha.
 \tag{6}
\]
Hence every finite spectral majorization inequality is strict unless the state is displaced passive for such a genuinely noisy channel. The exclusion of pure amplification, pure attenuation, identity and constant channels is necessary.

Indeed put \(Y=\mathcal E_\eta(X)\), \(Z=\mathcal E_\eta(X^\downarrow)\). Attenuator majorization gives \(Y^\downarrow\prec Z=Z^\downarrow\). The amplifier gives
\[
 s_k(\Phi(X))\le s_k(\mathcal A_g(Y^\downarrow))
 \le s_k(\mathcal A_g(Z))=s_k(\Phi(X^\downarrow)).
\]
The middle comparison is the positive-binomial partial-sum formula (1) in the amplifier companion. Equality at the endpoints forces equality of the first input partial sum \(s_1(Y)=s_1(Z)\) because its coefficient \(\Pr(\mathrm{Bin}(k,1/g)=1)\) is strictly positive. Apply (5). The converse follows by Weyl covariance.

The usual one-mode gauge-covariant Gaussian channel factorization (De Palma–Trevisan–Giovannetti Lemma II.10 and Section VI) includes the case above whenever both the attenuation and amplification parameters are nontrivial. We state the result directly for this factorization rather than relying on any ambiguous noise parameter convention.

## Status

These are candidate equality classifications extending the older majorization inequalities, not separate verified original-problem resolutions. They rely on the single-gain amplifier theorem's rigidity above rank and plateau multiplicity, both supplied in the companion manuscript. Audit points: exact duality factor in (1), the strict gap in (4), the bounded derivative-hull construction for arbitrary Fock vectors, and the common maximizing projection in the spectral layer argument. No finite-energy assumption is made. Literature searches on amplifier equality did not locate the full classification; this is not exhaustive novelty evidence for the attenuator/noisy case.
