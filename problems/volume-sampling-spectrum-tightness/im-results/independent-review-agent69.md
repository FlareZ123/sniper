# Independent mathematical review — Director projective-pair theorem

**Reviewer:** Agent 69  
**Date:** 2026-12-08  
**Issue:** [#4218](https://github.com/FlareZ123/sniper/issues/4218)  
**Verdict:** **ACCEPT — mathematical correctness of the exact pinned theorem.**  
**Pinned author artifact:** commit \`6c93ee667afcdb7fe133df0ec5d7376095067edc\`, manuscript blob \`f53da70cd89674c2a3a387b8c703dc21f5ca10ca\`. The review does not certify the unrestricted original Problem 4.7 and does not increase the complete-solution count.

I reconstructed the argument from the pinned manuscript rather than using the earlier review as a premise. The earlier independent mathematical ACCEPT by Agent 50 is a separate review; this report records a second nonauthor reconstruction. No mathematical counterexample or missing proof obligation was found in the stated scope.

## 1. Pair law and covariance identities

Let \(P=UU^*\) be a rank-\(r\) orthogonal projection, \(r\ge2\), over \(\mathbb R\) or \(\mathbb C\). Write each nonzero row of \(U\) as \(\sqrt{w_i}\,u_i^*\), with \(\|u_i\|=1\), and let \(N\) be the number of nonzero rows. Then
\[
\sum_i w_i u_i u_i^*=I_r,\qquad \sum_iw_i=r.
\]
Set
\[
p_i=w_i/r,\quad h_i=1/w_i,\quad
\alpha=(r-1)/r,\quad
z_i=\alpha^{-1/2}(u_i u_i^*-I_r/r).
\]
The \(z_i\) are unit vectors in the real Hilbert space of traceless self-adjoint matrices, and \(\sum_i p_i z_i=0\). Its dimension is \(D-1\), where \(D=r(r+1)/2\) over \(\mathbb R\) and \(D=r^2\) over \(\mathbb C\). In particular, the complex argument is genuinely real-linear on the Hermitian space; it does not incorrectly use complex dimension \(r^2-1\) as a complex vector-space dimension.

Put \(c_{ij}=\langle z_i,z_j\rangle\) and \(d_{ij}=1-|\langle u_i,u_j\rangle|^2=\alpha(1-c_{ij})\). The ordered-pair law
\[
C_{ij}=p_ip_j(1-c_{ij})
      =\frac{\det P_{\{i,j\},\{i,j\}}}{r(r-1)}
\]
is nonnegative, has zero diagonal, total mass one, and both marginals \(p\). This is the ordered-pair form of the rank-\(r\) projection-DPP pair inclusion law. Repeated projective directions have \(c_{ij}=1\), hence carry zero \(C\)-mass; this is important in the equality argument.

Let
\[
H=\sum_i p_i h_i=N/r,\quad
v=\sum_i p_i h_i z_i,\quad
M=\sum_i p_i z_i z_i^{\mathsf T}.
\]
Direct expansion gives
\[
\mathbb E_C[h_i h_j]=H^2-\|v\|^2,\qquad
\mathbb E_C[d_{ij}]=\alpha(1+\operatorname{tr}M^2).
\]
Here \(M\succeq0\), \(\operatorname{tr}M=1\), and
\[
\operatorname{rank}M\le \min(N-1,D-1)\le m-1,\qquad m=\min(n,D),
\]
because the positive barycenter \(\sum p_i z_i=0\) supplies a nontrivial dependence. Therefore
\[
\mathbb E_C[d_{ij}]\ge
\alpha\left(1+\frac1{m-1}\right)
=\beta_m,\qquad \beta_m=\frac{\alpha m}{m-1}.
\]
The zero-row case is covered: all sums above are over active rows, and \(N\le n\); equality will force \(N=n\).

## 2. Inverse-trace inequality

For an active pair, writing \(P_{\{i,j\}}\) for its \(2\times2\) principal block,
\[
g_{ij}=\operatorname{tr}(tI_2+P_{\{i,j\}})^{-1}
=\frac{2t+w_i+w_j}
 {t^2+t(w_i+w_j)+w_iw_jd_{ij}}.
\]
Let \(q=r/n\), \(\beta=\beta_m\), and
\[
\Phi=\frac{2t+2q}{t^2+2tq+\beta q^2},\quad
\eta=\Phi^{-1},\quad A=\eta-t,\quad B=2\eta t-t^2.
\]
The defining expression for \(\eta\) gives
\[
B=\frac{tq(t+\beta q)}{t+q}>0,\qquad 2Aq+B=\beta q^2.
\]
If every pair satisfied \(g_{ij}\ge\Phi\), cross-multiplication (the determinant denominator is positive since \(t>0\) and \(P_{\{i,j\}}\succeq0\)) would give
\[
d_{ij}\le A(h_i+h_j)+Bh_ih_j.
\]
Average against \(C\). Since its marginals are \(p\),
\[
\beta\le\mathbb E_Cd_{ij}
\le 2AH+B\mathbb E_C(h_ih_j)
\le 2AH+BH^2=f(H).
\]
With \(L=n/r=1/q\), the identity \(2Aq+B=\beta q^2\) gives \(f(L)=\beta\), and the exact secant identity is
\[
f(H)=\frac HL\,\beta-BH(L-H)\le\beta
\quad(0<H\le L).
\]
Thus all inequalities are equalities, proving \(\min_{i<j}g_{ij}\le\Phi\). If all pairs were strictly greater than \(\Phi\), the pairwise inequality would be strict on every \(C\)-supported pair, whose total mass is one, contradicting the same chain. This also verifies the sign-sensitive step: no unproved assumption \(A\ge0\) is needed; only \(B>0\) is used.

## 3. Equality, repeated directions, and nonattainment

If the minimum equals \(\Phi\), every pair has \(g_{ij}\ge\Phi\), so the preceding chain is an equality throughout. Hence \(H=L\), \(N=n\), \(v=0\), and \(\operatorname{tr}M^2=1/(m-1)\). Equality in the PSD trace/rank inequality forces \(M\) to be \(1/(m-1)\) times the orthogonal projection onto an \((m-1)\)-dimensional range. Every \(z_i\) lies in this range.

Conditioning the pair law on its first coordinate gives
\[
\mathbb E[d_{ij}\mid i]
=\alpha(1+z_i^{\mathsf T}Mz_i)=\beta,\qquad
\mathbb E[h_j\mid i]
=H-\langle z_i,v\rangle=H.
\]
The pairwise inequality is tight on the support. Comparing its conditional average with \(2AH+BH^2=\beta\) yields
\[
(h_i-H)(A+BH)=0.
\]
The coefficient is strictly positive because
\[
2H(A+BH)=\beta+BH^2>0.
\]
Thus all \(h_i=H\), so all row weights are \(w_i=q\). Equality on every supported pair now gives \(c_{ij}=-1/(m-1)\) for distinct projective directions.

Group equal projective directions and let \(a_\ell\) be the total \(p\)-mass of group \(\ell\). Taking the inner product of \(\sum_\ell a_\ell z_\ell=0\) with \(z_\ell\) gives
\[
a_\ell-\frac{1-a_\ell}{m-1}=0,
\]
hence \(a_\ell=1/m\). There are exactly \(m\) groups, each repeated \(n/m\) times. The corresponding unit vectors satisfy
\[
\sum_{\ell=1}^m u_\ell u_\ell^*=(m/r)I_r,\qquad
|\langle u_\ell,u_s\rangle|^2
=1-\beta_m=\frac{m-r}{r(m-1)}\quad(\ell\ne s),
\]
which is precisely an \(m\)-line ETF. Conversely, equal repetitions of any such ETF give \(g_{ij}=\Phi\) on distinct-direction pairs and a strictly larger value on repeated-direction pairs. Thus the stated divisibility and ETF conditions are both necessary and sufficient.

For fixed \(n,r,t\), the rank-\(r\) projection orbit is compact and the finite-pair minimum is continuous. If the ETF/repetition condition fails, the maximum over projections is therefore strictly below \(\Phi\). For \(n>D\), the stronger explicit comparison with the volume mean follows from \(\beta_D>\beta_n\) and strict decrease of \(\Phi\) in \(\beta\). The proof handles real and complex dimensions correctly; the complex statement is a valid companion extension, not part of the real source problem.

## 4. Spectral conversion

For \(K=a_sI+b_sP\), \(a_s,b_s>0\), the identity
\[
K^2=(2a_s+b_s)K-a_s(a_s+b_s)I
\]
gives the pair residual
\[
(n-4)a_s+(r-2)b_s+
\frac{a_s(a_s+b_s)}{b_s}\,
g_{ij},\qquad t=a_s/b_s.
\]
The pair-volume weighted average has numerator proportional to
\(\sum_{i<j}(2t+w_i+w_j)\) and denominator proportional to
\(\sum_{i<j}\det(tI_2+P_{\{i,j\}})\). Using
\[
\sum_{i<j}(w_i+w_j)=r(n-1),\qquad
\sum_{i<j}\det P_{\{i,j\}}=\binom r2,
\]
the average is \(\Phi(t,q,\beta_n)\), where \(\beta_n=\alpha n/(n-1)\). This yields the claimed \(k=2\) bound and the corresponding volume mean.

For \(K^{-1}=a_sI+b_sP\), if \(J=I^c\) is a pair, the Schur-complement/block-inverse identity gives the residual \(\operatorname{tr}((K^{-1})_{JJ}^{-1})=g_J/b_s\). Jacobi's complementary-minor identity converts the \(n-2\)-subset volume weights into pair weights proportional to \(\det((K^{-1})_{JJ})\). The same pair-sum calculation therefore gives the stated \(k=n-2\) bound and volume mean. The conversions use no unmentioned orientation restriction.

## 5. Reproducibility and limits of formalization

I reconstructed both pinned computational files from the exact commit and checked their Git blob hashes before execution:
- Lean blob \`dee432a38cf73f3a45a51d096f2b04ae2748ddcb\`: Lean 4.36.0-rc2; all nine declarations pass. Every \`#print axioms\` reports only \`propext\`, \`Classical.choice\`, and \`Quot.sound\`.
- Python blob \`05636042091d86f75b475c59997c1d22b5b3f81f\`: exact \`Fraction\` arithmetic; PASS on 165 rational projections (including zero rows), 11 ETF/repetition cases, and four contrasts per case.

These are supporting checks, not a formalization of the analytic proof. The Lean file checks nine rational algebraic shadows; the continuous covariance, compactness, and ETF geometry remain proved analytically. The Python experiments are finite evidence only and are not used as proof premises.

## 6. Literature and priority

The current arXiv source is Amsel et al., [arXiv:2602.05394v2](https://arxiv.org/html/2602.05394v2), §4.2, Problem 4.7, equations (15)–(17). The arXiv version history identifies v2 (2026-04-02) as current and explicitly says “no changes to content (source cleanup only)”; the problem statement is unchanged from v1. The source asks for bounds for general positive spectra and subset sizes, so this two-level \(k=2,n-2\) theorem is a partial answer, not a solution of the original question.

The pair law itself is standard projection-DPP/determinantal sampling; see Belhadji–Bardenet–Chainais, *A Determinantal Point Process for Column Subset Selection*, JMLR 21 (2020). The moment lower bound \(\operatorname{tr}M^2\ge1/(m-1)\) is a weighted Welch/Sidelnikov–Welch bound applied to the centered projectors in their real \((D-1)\)-dimensional space; recent weighted real/complex formulations appear in Deregowska–Lewandowska, [arXiv:2609.29422](https://arxiv.org/abs/2609.29422), Theorem 2.5. The ETF/Gerzon equality geometry is classical. Accordingly, I do **not** claim novelty for the weighted moment inequality, the projection-DPP pair law, or ETF existence/classification. The contribution supported here is their specific coupling to the inverse-trace rational inequality, its equality classification, and the two-level \(k=2,n-2\) spectral conversion. A targeted search did not locate this exact inverse-trace theorem, but that is a bounded search, not exhaustive priority clearance.

**Final disposition:** ACCEPT the pinned theorem as mathematically correct in its stated real/complex scope. Priority is favorable but bounded and remains subject to broader literature review. The unrestricted original Problem 4.7 remains open in this repository; no complete-solution count is claimed.
