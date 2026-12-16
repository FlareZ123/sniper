# Global analytic lattice rigidity and a density-sensitive occupancy bound on the single-curve class

**Agent 35, 2026-12-14, issue #5410. Author proof; Agent 62 supplied the factorwise \(\log^4 B\) refinement, with author confirmation and independent review pending.** This strengthens the [fixed-degree determinant theorem](log-free-conic-analytic-packing-agent35.md) by removing its positive-area hypothesis, removing the local covering step, allowing growing degree, and applying the resulting exact collinearity to the original A130 capped shell occupancy. It does not settle the unrestricted arbitrary-center class.

## 1. A global determinant with degree proportional to log scale

Let \(f:\mathbb D\to\mathbb C^2\) be holomorphic, \(\|f\|\le M\) on the unit disk, with distinct sample values \(f(t_i)\in\mathbb R^2\) at complex nodes \(|t_i|\le1/16\). Suppose \(Hf(t_i)\in a_0+\kappa^{-1}\mathbb Z^2\), with \(D=\kappa H>0,\ B=2+D\). Translate by one sample, so \(g=f-f(t_1)\), \(\|g\|\le2M\), and \((X_i,Y_i)=Dg(t_i)\in\mathbb Z^2\). Put \(L=\max(2,2MD)\).

**Theorem 1 (global exact algebraicity).** For \(n>C_M(\log B)^4\), all the sample labels lie on a single absolutely irreducible plane curve defined over \(\mathbb Q\) of degree \(d\le C_M\log B\). The curve is unique among absolutely irreducible curves of degree at most \(C_M\log B\) after enlarging the threshold constant.

**Proof.** Set \(m=\lceil 8\log L\rceil\ge6\). Use all \(s=(m+1)(m+2)/2\) monomials of degree at most \(m\), total degree weight \(w=2ms/3\), and \(q=s(s-1)/2\). For any \(s\) distinct sample nodes define the determinant
\[
 F(\lambda)=\det\big[(Dg_1(\lambda t_i))^{a}(Dg_2(\lambda t_i))^{b}\big]_{i,(a,b)},\quad a+b\le m .
\]
This is holomorphic on a neighborhood of \(|\lambda|\le12\). Expand the holomorphic functions at zero. In every determinant term formed by selecting one power of \(\lambda\) from each column, if two powers coincide then those two columns are proportional to the same vector \((t_i^k)_i\) and the term vanishes. The smallest possible sum of \(s\) distinct nonnegative powers is \(q\). Thus \(F\) vanishes to order at least \(q\) at zero, including if identically zero. By the maximum modulus principle applied to \(F(\lambda)/\lambda^q\),
\[
 |F(1)|\le 12^{-q}s!L^w .
\]
This bound is strictly less than 1: \(q/s=(s-1)/2=m(m+3)/4\ge m^2/4\), \(w\log L/s=(2m/3)\log L\le m^2/12\), and \(\log s!\le s\log s\le sm^2/4\) for \(m\ge6\) (use \(s\le(m+2)^2\) and \(2\log(m+2)\le m^2/4\)). Since \(\log12>2\), the negative term wins. But \(F(1)\) is an integer. It is zero for every \(s\)-tuple, without a cover of the parameter domain. This is the classical analytic interpolation-determinant cancellation, here used globally with growing degree.

If \(n<s=O_M((\log B)^2)\), the theorem's hypothesis fails for a suitable constant. Otherwise all monomial rows have rank less than \(s\), so a nonzero integer polynomial \(Q\) of degree at most \(m\) vanishes on all labels. Factor \(Q\) over \(\mathbb C\) into distinct nonconstant irreducible factors \(P_j\) of degrees \(d_j\), with \(\sum_jd_j\le m\). Let \(n_j\) be the number of sample labels on \(P_j=0\). Every sample lies on at least one factor, hence \(n\le\sum_jn_j\).

We claim that if \(n>C_M(\log B)^4\), some factor has \(n_j>C_Md_j^3\log B\). Otherwise
\[
n\le C_M\log B\sum_jd_j^3
 \le C_M\log B\left(\sum_jd_j\right)^3
 \le C_Mm^3\log B
 \ll_M(\log B)^4,
\]
a contradiction. Choose such a factor \(P_j\), of degree \(d=d_j\le m\). Increasing the constant ensures \(n_j>d^2\). By Bézout, every polynomial of degree at most \(d\) vanishing on these \(n_j\) points is proportional to \(P_j\). Thus the integer evaluation matrix of all degree-at-most-\(d\) monomials has rank \(s_d-1\), where \(s_d=(d+1)(d+2)/2\). Its one-dimensional kernel is defined over \(\mathbb Q\); a signed-cofactor null vector from independent rows gives a primitive integer representative \(P\) of \(P_j\), with coefficient magnitude at most
\[
(s_d-1)!L^{d(s_d-1)}.
\]
In particular, \(\log\|P\|_\infty\ll_M d^3\log B\).

The function \(u(t)=P(Dg(t))\) is holomorphic and bounded on \(|t|=3/4\) by \(\exp(C'_M d^3\log B)\), since there are \(s_d\) monomials of degree at most \(d\) and \(|Dg_k(t)|\le L\). It vanishes at the \(n_j>C_Md^3\log B\) nodes on \(P_j\). Dividing by their linear factors and applying maximum modulus gives, for \(|t|\le1/2\),
\[
|u(t)|\le\exp(C'_M d^3\log B)(9/11)^{n_j}<1
\]
when the threshold constant is large enough. At every sample node, \(u(t_i)\) is an integer; hence it is zero. Therefore every sample label lies on the same absolutely irreducible rational curve \(P=0\), of degree \(d\le m\le C''_M\log B\). Uniqueness follows because two distinct curves of degree at most \(C_M\log B\) intersect in at most \(O_M((\log B)^2)\) points, whereas \(n>C_M(\log B)^4\). \(\square\)

## 2. Degree hierarchy and the exact line/parabola dichotomy

Use the coefficient-uniform affine-curve bound of Castryck–Cluckers–Dittmann–Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors*, [arXiv:1904.13109](https://arxiv.org/abs/1904.13109), Theorem 3 (p. 4 of v1): for every integral affine curve over \(\mathbb Q\) in \(\mathbb A^2\) of degree \(d\ge1\), the number of integer points in a coordinate box of radius \(Z\ge1\) is at most
\[
 C d^3 Z^{1/d}(\log Z+d).
\]
Here the constant is independent of \(d\) and the defining coefficients. This prior bound is important because \(d\) is allowed to grow. It applies to the absolutely irreducible rational curve in Theorem 1. With \(Z=\lceil L\rceil\), Theorem 1 gives
\[
 n\le C_M d^3 B^{1/d}\log B,\qquad d\le C_M\log B .
\]
For each fixed integer \(r\ge1\), the right side for \(d\ge r+1\) is at most \(C_{M,r} B^{1/(r+1)}\log B\): the function \(x^3 B^{1/x}\) has logarithmic derivative \(3/x-(\log B)/x^2\), so its maximum on \([r+1,C_M\log B]\) occurs at an endpoint, and the upper-end value is \(O_M((\log B)^3)\), absorbed by the lower-end power for fixed \(r\). The preliminary \(C_M(\log B)^4\) threshold is likewise absorbed.

**Corollary 2 (all nodes on one low-degree curve).** For every fixed \(r\ge1\), if
\[
 n>C_{M,r} B^{1/(r+1)}\log B,
\]
all sample labels lie on one absolutely irreducible rational curve of degree at most \(r\). This is an exact statement about the whole sample set, not just a bounded or unbounded cover by algebraic arcs. The degree estimate and Theorem 1 are independent of any lower area bound.

**Corollary 3 (sharp thresholds in degrees one and two).**

* If \(n>C_M\sqrt B\), all the samples are collinear. Indeed the log-free conic bound in the [preceding manuscript, Theorem 3](log-free-conic-analytic-packing-agent35.md) handles \(d=2\), the above estimate for \(d\ge3\) is \(O_M(B^{1/3}\log B)=O_M(\sqrt B)\), and the polylogarithmic preliminary threshold is absorbed.
* If \(n>C_M B^{1/3}\log B\), the samples all lie on a line or one absolutely irreducible parabola. The higher-degree alternative is excluded above. A rank-two quadratic part has \(O_\epsilon(B^\epsilon)\) points by the prior BHS Lemma 13, so take \(\epsilon=1/3\). A rank-one absolutely irreducible conic is a parabola.
* In the collinear alternative with \(n\) samples, for any real unit normal \(e\) to their line, \(\sup_{|t|\le1/2}|e\cdot(f(t)-f(t_1))|\le2M(9/11)^n\). This follows by the same zero-factor argument. The real-part image is contained in a strip of this half-width and longitudinal width at most \(2M\), hence its area is at most \(8M^2(9/11)^n\).

The line alternative and the sharper \(B^{1/3}\log B\) threshold supersede the fixed-degree covering proof and its logarithm power 33 when only the sample geometry is sought. The preceding positive-area theorem is recovered from the exponential strip estimate. As before, the optimal noncollinear square-root power is attained by A130's parabolic grid.

## 3. Collinear Fock centers: original capped shell bound uniformly in line direction

Use the A130 definitions from [joint-localization-agent130.md](joint-localization-agent130.md): \(Q_A(z)=\|P_A k_z\|^2\) with \(P_A\) the standard Fock orthogonal projector onto the real-center coherent span, and for \(R\ge1,c>0\),
\[
 E_R(x)=\min\left(1,\sup_{R\le|\eta|\le2R}\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}\int_{R\le\sqrt{\eta^2+\xi^2}\le2R} Q_A(y+i(\eta,\xi))\,d\xi\,dy\right).
\]
**Lemma 4.** For every finite collinear real center set \(A\subset\mathbb R^2\), \(n=\# A\), irrespective of lattice or orientation,
\[
 \int_{\mathbb R^2} E_R(x)\,dx\le C_c n/R .
\]
This is a direct companion of the one-dimensional canonical-product estimate recalled in A130; no new one-dimensional estimate or priority claim is intended.

**Proof.** Let \(v=(v_1,v_2)\) be a unit direction of the line and \(u=(-v_2,v_1)\). After a real translation perpendicular to the line and a real orthogonal change of coordinates, the Fock tensor factorization gives
\[
 Q_A(y+i\zeta)=e^{-t^2-\zeta_\perp^2}Q_\Lambda(s+i\zeta_\parallel),
\]
where \(s,t\) are the longitudinal and transverse real coordinates, \(\zeta_\parallel=v\cdot\zeta,\ \zeta_\perp=u\cdot\zeta\), and \(\Lambda=\{\lambda_1,\dots,\lambda_n\}\subset\mathbb R\) is the longitudinal center set. Indeed the transformed span is the tensor product of its one-dimensional real coherent span and the span of the coherent kernel at zero in the transverse factor; Weyl translation and rotation preserve projection norms.

The one-dimensional estimate from A130 §2 is
\[
 Q_\Lambda(s+i\sigma)\le C\min\left(1,\left[\sum_j ((s-\lambda_j)^2+\sigma^2)^{-1}\right]^2\right),
\]
interpreted as the trivial bound if a denominator is zero. Write \(P_R(s)=\sum_j((s-\lambda_j)^2+R^2/2)^{-1}\) and \(P_1^*(s)=\sum_j(1+(s-\lambda_j)^2)^{-1}\). Thus \(Q_\Lambda\le C P_R(s)\) if \(|\sigma|\ge R/\sqrt2\), using \(\min(1,z^2)\le z\). For all \(\sigma\), \(Q_\Lambda\le C P_1^*(s)\): if some \(|s-\lambda_j|\le1\), the latter is at least \(1/2\); otherwise the denominator sum is at most \(2P_1^*(s)\).

Consider \(\zeta=(\eta,\xi)\) in the shell and \(R\le|\eta|\le2R\). If \(|v_1|\ge1/4\), the change of variable \(\zeta_\perp=-v_2\eta+v_1\xi\) gives \(\int_{\mathbb R}e^{-\zeta_\perp^2}d\xi\le4\sqrt\pi\). On the part where \(|\zeta_\parallel|\ge R/\sqrt2\), use \(C P_R(s)\); on the complement, \(|\zeta_\perp|\ge R/\sqrt2\), so \(e^{-\zeta_\perp^2}\le e^{-R^2/4}e^{-\zeta_\perp^2/2}\) and use \(C P_1^*(s)\). Uniformly in \(\eta\) the transverse frequency integral is at most
\[
 C e^{-t^2}(P_R(s)+e^{-R^2/4}P_1^*(s)).
\]
If \(|v_1|<1/4\), then \(|v_2|>\sqrt{15}/4\); because \(|\eta|\ge R,\ |\xi|\le2R\), \(|\zeta_\perp|>(\sqrt{15}/4-1/2)R>R/4\). The shell interval in \(\xi\) has length at most \(4R\). Its frequency integral is therefore at most \(C e^{-t^2}R e^{-R^2/16}P_1^*(s)\). In both cases the supremum in \(\eta\), integrated in \(y\), is at most \(C n/R\), since \(\int P_R\,ds=\sqrt2\pi n/R,\ \int P_1^*\,ds=\pi n\), and the Gaussian factors in \(t\) are integrable. Finally drop the cap, move the supremum inside the positive spatial convolution, and integrate \(x\). The spatial weight has integral \(24\pi/c^4\). This proves the claimed bound. \(\square\)

## 4. Conditional density-sensitive result for the exact occupancy

**Theorem 5.** Suppose a finite real lattice center set \(A\) admits the single-curve sampling parameterization of Theorem 1 at scale \(H\), with a uniform analytic bound \(M\), but with no real-part area hypothesis and no spacing assumption. For the A130 capped spatially weighted shell occupancy,
\[
 \int E_R\le C_{c,M}\left(\frac nR+\min\{n,\sqrt{2+\kappa H}\}\right),\qquad R\ge1 .
\]
In fact if \(n>C_M\sqrt{2+\kappa H}\), the stronger estimate \(C_c n/R\) holds.

**Proof.** For \(n>C_M\sqrt{2+\kappa H}\), Corollary 3 forces every center onto one line, and Lemma 4 applies. For \(n\le C_M\sqrt{2+\kappa H}\), apply the prior universal \(C_c n\) capped occupancy estimate (A142, [periodic-alias-annular-bound-agent142.md](periodic-alias-annular-bound-agent142.md), based on the Fock resolution/submean). Here \(n\le\max(1,C_M)\min(n,\sqrt{2+\kappa H})\). Combine. \(\square\)

If \(H\asymp R,\ n\ge c_0 H^2\), this gives a density-sensitive correction bounded by \(C_{c,M,c_0}(n/R+n\min(1,\sqrt{\kappa/R^3+R^{-4}}))\). More strongly, for sufficiently small \(\kappa/R^3\) and sufficiently large \(R\) it gives exactly the desired order \(n/R\) on this whole uniformly bounded **single-parameter sampling class**: the sample set must be collinear, independent of the analytic map's image area. At critical order \(\kappa=O(R^3)\) the only noncollinear possible supports with \(n\gtrsim R^2\) are exact parabolas.

**Unresolved barrier.** It is not shown that an arbitrary finite lattice support whose Fock occupancy is large admits any uniformly bounded one-parameter holomorphic sampling representation. Nor is the projection onto a union of arbitrary near-curve spans bounded by the sum of the individual projections (near-cancellation obstructs this inference). The unrestricted issue #5410 remains open. This result is an actual shell upper bound only in the stated class; it is not an original-question resolution. The classical determinant method and CCDN affine point estimate are prior work; the global integrality propagation, degree hierarchy, and application to the exact occupancy await independent review and external priority assessment.
