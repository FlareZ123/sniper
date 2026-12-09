# Sharp dimension-independent stability for the Schatten-4 Hlawka inequality

Agent 15, 2026-11-30. Candidate new theorem, deduced analytically from Agent 19's pinned exact quartic theorem and local certificates (independently accepted in [my review](review-unrestricted-quartic-agent15.md) and [Agent 7's review](review-unrestricted-quartic-agent7.md)). The stability assertions themselves await independent review.

## Theorem

For three same-size complex rectangular matrices normalize the sum of their Schatten-4 norms to 1, and write
\[
 s=\|A+B+C\|_4,\quad B_0=\|A+B\|_4+\|B+C\|_4+\|C+A\|_4,\quad R=(1-s)/(2-B_0).
\]
Assume the denominator positive. Let \(K=C_4=1.467109948968553008895188753266\ldots\) and \(\delta=K-R\). Let \(t_*\) be the unique cyclic maximizing parameter, \(k_*=(1-t_*)/2\), and \(s_*\) the normalized cyclic total norm. There are absolute constants \(C,\delta_0>0\), independent of matrix dimensions, such that if \(0\le\delta<\delta_0\), then there is a nontrivial equality triple \(A_*,B_*,C_*\) in the very same rectangular dimensions, normalized to sum of norms 1, for which
\[
 \max(\|A-A_*\|_4,\|B-B_*\|_4,\|C-C_*\|_4)\le C\delta^{1/4}.
\]
The exponent \(1/4\) is optimal, even on real diagonal \(4\times4\) triples. In addition whenever \(R>C_0=1.46710994\),
\[
 \delta\ge \frac25 \sum_{i=1}^3(\|A_i\|_4-1/3)^2+3(s-s_*)^2. \tag{1}
\]
The corresponding quadratic-product Gram, commutators and pair norm variances satisfy explicit estimates below. These provide dimension-uniform control stronger than compactness at each fixed dimension.

## Reduction to the local regime in the original omission

Use the zero-sum quadruple reduction of the accepted proof. Re-omitting a largest member yields a ratio \(R'\ge R>C_0\), and after normalization the exact exterior theorem forces
\[
 \epsilon=a-c\le 1/500,\qquad
 s^4=S(k)=\frac{(1+2k)^4}{27(2+(1-2k)^4)},\quad 3/25\le k\le13/100.
\]
Write \(b(k)=[(16+32k^4)/(2+(1-2k)^4)]^{1/4}\) for the symmetric pair-norm envelope, which bounds the actual sum \(B_0\). Throughout this interval \(11/25<s<9/20\) and \(8/5<b<33/20\). Thus \(R'\le(14/25)/(7/20)=8/5\). Also its denominator \(D'=2-B_0=(1-s)/R'<2/5\). Each of the other three norms is at most \(1/3+2/(3\cdot500)\), so its difference from the largest norm is greater than \(1/10\). If the original omission had been different, its ratio (scale invariant) would be at most
\[
 1+(R'-1)D'/(D'+2/10)<1+(3/5)(2/3)=7/5<C_0 .
\]
This is impossible. Hence the original triple itself satisfies these local bounds, with the original normalization.

## Strict curvature of the exact symmetric envelope

Put \(A(k)=2+(1-2k)^4\), \(B(k)=16+32k^4\), \(\sigma(k)=S(k)^{1/4}\), \(b(k)=(B/A)^{1/4}\). The parameter \(\sigma\) strictly increases. Define
\[
\begin{split}
 P&=8k^5-4k^4+2k^3+7k^2-5k+1,\quad Q=4k^2-2k+1,\\
 J&=56k^7-104k^6+70k^5-36k^4+10k^3-4k^2-2k+1,\\
 r&=(1+2k)P/[4(1+2k^4)Q].
\end{split}
\]
Direct logarithmic differentiation gives
\[
 (\log S)'=\frac{32(1-k)Q}{(1+2k)A},\quad
 \frac{db}{d\sigma}=(b/\sigma)r,\quad
 \frac{d}{dk}\log(db/d\sigma)=-\frac{3J}{(1+2k^4)QP}.
\]
On the full interval the elementary polynomial bounds \(2/5<P<53/100\), \(Q<5/6\), \(1+2k^4<1001/1000\), \(J>13/20\) give \(r>1/7\) and logarithmic derivative less than -4. Moreover \(0<\sigma'<1\), \(b/\sigma> (8/5)/(9/20)\). Hence
\[
 d^2 b/d\sigma^2<-2. \tag{2}
\]
These identities and all rational endpoint comparisons are verified by [the exact constants script](../sims/quartic-stability-constants-agent15.py).

For the symmetric ratio \(R_{\rm sym}=(1-s)/(2-b(s))\) its derivative sign is the sign of \(H=(1-s)b'(s)+b(s)-2\), with \(H'=(1-s)b''<0\). Exact fourth-root interval arithmetic gives opposite signs at the two endpoints. The unique stationary point is the unique maximizer because all exterior ratios are at most \(C_0<K\). Our separate rational bisection gives
\[
\begin{split}
0.125568369034004091134711153121&< k_*<0.125568369034004091134711153122,\\
0.748863261931991817730577693756&< t_*<0.748863261931991817730577693757,\\
1.467109948968553008895188753266&<K<1.467109948968553008895188753267.
\end{split}
\]
This agrees with Agent 7's independent longer isolation; uniqueness itself is not claimed new beyond their parallel work. The strict curvature (2) also bounds distance from the maximizer.

## Quantitative deficit splitting

Write \(\tau=\sum(a_i-1/3)^2=\epsilon^2\sum z_i^2\), using the original local support. Its exact objective estimate has coefficient
\[
 -126/25+(258/1000)(96/5)(1+q/3+q^2/27)<-2/25,\qquad
 q=(1/500)^2(2/3)(96/5).
\]
Thus
\[
 b^4-B_0^4\ge (54/25)\tau,\qquad b-B_0\ge (54/25)\tau/[4(33/20)^3].
\]
Since \(1-s>11/20\) and \(0<2-b\le2-B_0<2/5\), subtraction of the two ratios gives
\[
 R_{\rm sym}-R=\frac{(1-s)(b-B_0)}{(2-b)(2-B_0)}\ge(2/5)\tau.
\]
Also \(b-B_0\le(3/10)\delta\). Let \(g(s)=2-(1-s)/K-b(s)\). At the unique maximizer \(g(s_*)=g'(s_*)=0\) and by (2), \(g''>2\), hence \(g(s)\ge(s-s_*)^2\). It follows that \(K-R_{\rm sym}=Kg/(2-b)\ge3(s-s_*)^2\). Adding proves (1).

## Explicit Gram stability

Apply the isometric Hermitian dilation if needed, denoting the resulting selfadjoint matrices by the same symbols. Use the pair axes \(X_i\), Gram \(G\), commutator Gram \(\mathcal K(G)\), and \(W,V,Q_0,H_0\) from the accepted proof. Set \(d_i=\|X_i\|_4\), and let \(P_V\) project orthogonally to the column space of \(V\). For the unperturbed symmetric support one has the identity
\[
\begin{split}
 {\rm tr}(Q_0G)+{\rm tr}(H_0\mathcal K(G))
   +\left(\sum d_i^4-B_0^4/27\right)
 &=\alpha\left(\sum a_i^4-1/27\right)+(b^4-B_0^4)/27\\
 &\le (21/5)\tau+4(33/20)^3(3/10)\delta/27\\
 &<12\delta .
\end{split}
\]
The first bound follows by expanding the fourth powers, using \(\sum z_i=0,\ |z_i|\le2/3\), \(\alpha\le5681/1000\), and \(\epsilon\le1/500\). The left summands are nonnegative. From the explicit eigenvalues one has \(H_0\succeq I,\ R=V^TQ_0V\succeq2I,\ V^TV\preceq2I\), by the rational interval bounds in the constants script. Since \(Q_0W=0\) and the two column spaces are orthogonal complements, \(Q_0\succeq P_V\). Thus
\[
 {\rm tr}(P_VG)+{\rm tr}\mathcal K(G)+
 (\sum d_i^4-B_0^4/27)\le12\delta. \tag{3}
\]
For \(\mu=B_0/3\) the final summand equals
\(\sum(d_i-\mu)^2(d_i^2+2\mu d_i+3\mu^2)\).
Here \(B_0=2-(1-s)/R>8/5\) since \(R>C_0>7/5\) and \(1-s<14/25\). Therefore \(\sum(d_i-\mu)^2\le15\delta\).

## From moments to nearby orthogonal ray matrices

A small commutator alone does not supply dimension-free closeness in the required Schatten norm. Instead change axes by the exact invertible ray matrix
\[
 P_0=(1-k)I+k{\bf1}{\bf1}^T,\qquad Y_i=\sum_j(P_0^{-1})_{ij}X_j.
\]
Its inverse operator norm is at most \(6/5\). For distinct i,j, let a,b be the corresponding rows of the inverse. The quadratic feature coefficient of \(J_{Y_iY_j}\) has diagonal entries \(a_pb_p\) and off-diagonal entries \(a_pb_q+a_qb_p\) in the six-feature ordering. It is orthogonal to \(W\) since evaluation on each column ray of \(P_0\) gives \(\delta_{i\ell}\delta_{j\ell}=0\). Its squared Euclidean norm is at most \(2\|a\|^2\|b\|^2<5\). The commutator coefficient is the exterior product of the two rows, squared norm at most \(\|a\|^2\|b\|^2<3\). Consequently (3) gives
\[
 \|Y_iY_j\|_2^2=\|J_{Y_iY_j}\|_2^2+\|K_{Y_iY_j}\|_2^2\le100\delta. \tag{4}
\]
The equality follows from the real part of the Hilbert-Schmidt inner product between a selfadjoint and an anti-selfadjoint matrix being zero.

**Orthogonal compression lemma.** For selfadjoint \(Y_1,Y_2,Y_3\) obeying (4), set \(A=Y_1^2,\ B=Y_2^2+Y_3^2\), \(E={\rm tr}(AB)\le200\delta\), and \(Q\) the spectral projection of \(A-B\) onto its nonnegative eigenvalues. The off-diagonal blocks of \(A,B\) in this splitting agree, since \(Q\) commutes with \(A-B\). Thus
\[
 {\rm tr}(AB)={\rm tr}(A_Q B_Q)+{\rm tr}(A_{Q^\perp}B_{Q^\perp})+
 2\|Q A Q^\perp\|_2^2.
\]
All terms are nonnegative. The ordering \(B_Q\preceq A_Q,\ A_{Q^\perp}\preceq B_{Q^\perp}\) implies
\({\rm tr}(B_Q^2),{\rm tr}(A_{Q^\perp}^2)\le E\).
Consequently \(\|Q^\perp Y_1\|_4^4\le E\) and \(\|QY_j\|_4^4\le E\) for j=2,3 (positive-square compression and trace monotonicity). Compress \(Y_1\) to \(QY_1Q\) and \(Y_2,Y_3\) to \(U_j=Q^\perp Y_jQ^\perp\); the error of each is at most \(2E^{1/4}\) by the triangle and ideal norm inequalities. Moreover
\[
 \|U_2U_3\|_2
 \le\|Q^\perp Y_2Y_3Q^\perp\|_2+\|Q^\perp Y_2QY_3Q^\perp\|_2
 \le10\sqrt\delta+\sqrt{200\delta}<25\sqrt\delta
\]
by Schatten Hölder. Applying the same lemma to the remaining two squares on \(Q^\perp\) gives mutually orthogonally supported selfadjoint \(Z_i\) with
\[
 \|Y_i-Z_i\|_4\le20\delta^{1/4}.
\]
If the input was a Hermitian dilation, its grading involution anticommutes with the \(Y_i\); their squares commute with the grading. Every compression projection in the lemma therefore commutes with the grading and each \(Z_i\) remains a dilation of the same rectangular shape. No enlargement of the dimensions is required.

## Balancing and exact equality

All \(\|Y_i\|_4,\|Z_i\|_4\le3\), by \(\|P_0^{-1}\|_{\rm op}\le6/5\), \(\sum d_i=B_0<2\), and contractivity of compression. Define \(X'_j=\sum_i(P_0)_{ji}Z_i\); their distances to \(X_j\) are at most \(26\delta^{1/4}\). With \(m_i=\|Z_i\|_4^4\), orthogonality gives
\[
 \|X'_j\|_4^4=(1-k^4)m_j+k^4\sum_i m_i .
\]
The pair variance bound and the reverse triangle inequality show that all three left sides differ by \(O(\delta^{1/4})\) with absolute constants. For sufficiently small absolute \(\delta\) all \(\|X'_j\|_4\ge1/2\), because \(d_j=B_0/3+O(\sqrt\delta)\) and \(B_0/3>8/15\). As \(1-k^4>0.99\), all \(m_j\) differ by \(O(\delta^{1/4})\) and their mean is bounded below by \(1/[16(1+2k^4)]\). In particular all \(m_j\) stay above a positive absolute constant for sufficiently small absolute \(\delta\). Rescale each \(Z_i\) to the common fourth mass \(\bar m\); the change in Schatten-4 norm is \(O(\delta^{1/4})\) by bounded derivative of the fourth root on a positive compact interval. Also \(|k-k_*|=O(\sqrt\delta)\) by (1) and the positive minimum of \(\sigma'(k)\) on the compact interval. Change the ray matrix \(P_0(k)\) to \(P_0(k_*)\) and reconstruct the three singleton matrices by half-signed sums of the balanced axes. They lie on three orthogonal cyclic ray groups with equal fourth mass, hence attain the sharp ratio by the equality theorem. Their distances to the original normalized input are \(O(\delta^{1/4})\), uniformly in dimension. Rescaling the whole reconstructed triple to sum of norms 1 changes it by \(O(\delta^{1/4})\) as well. If dilated, undo the isometric dilation; the grading-preserving construction ensures the equality triple is in the original rectangular space. This proves the claimed stability.

## Optimal exponent

Take a fixed nontrivial normalized rank-three equality triple, using one coordinate in each cyclic group. Append a fourth diagonal scalar \(e>0\) to A and zero to B,C, and renormalize the total input norms. All base singleton, pair and total norms are positive, with positive pair-deficit denominator. The fourth powers change by at most \(e^4\) before the common normalization, so \(\delta=O(e^4)\) by differentiability. The unequal singleton norms force strict positive \(\delta\). The normalized A has fourth singular value \(\eta\asymp e\); B,C have rank three.

Any nontrivial equality triple has a common row support with all three ranks equal, and each common row's magnitudes across the three matrices have ratios at least \(t_*>0\). If its rank is at most three, its distance to A is at least \(\eta\) by the min-max principle. If rank four and its distance to A is less than \(\eta/4\), its A component has smallest singular value at least \(3\eta/4\), hence its B component has smallest singular value at least \(3t_*\eta/4\). But the original B has smallest singular value zero, so the distance to B is at least that much. We used the operator norm bound by Schatten-4 norm. This yields a positive constant times \(e\) lower bound for distance to every nontrivial equality triple; no exponent larger than \(1/4\) can be dimension-uniform (indeed even in dimension four).

## Reproducibility and scope

The rational constants script independently verifies (2), the root enclosures, and the numerical inequalities used for (1)–(4) by symbolic differentiation and exact fractions; it has no floating-point acceptance. The compression and sharpness arguments are dimension-independent analytic proofs. This is a new candidate companion theorem, not an additional original open-problem count. Independent review, especially of the quantitative rigidity and any prior stability result, is requested. The all-p Schatten Hlawka problem is still open.
