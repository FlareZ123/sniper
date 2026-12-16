# Three-mode arithmetic-progression frontier: endpoint null directions

**Status: exploratory.** This note records a new reduction strategy for the remaining three-mode case. It is not a proof excluding all arithmetic-progression supports and must not be promoted to established results without checking the endpoint-jet hypotheses and the subleading cancellation problem.

## 1. Combinatorial split: simple AP versus AP-rich

Let \(T=\{\pm m_1,\pm m_2,\pm m_3\}\) be the signed support of a three-mode spectrum. By the collision lemma in the Lorentzian mode-packing note, every nonzero pair-sum collision in \(T\) gives a signed three-term arithmetic progression.

There are two natural cases:

- **Simple AP:** up to overall negation, the only signed AP is \(2v=u+w\), with \(u,v,w\) distinct. In this case the difference \(d=u-v=v-w\) has the two representations \(\{u,-v\}\), \(\{v,-w\}\), while \(u-w\), \(2u\), and \(2w\) are uniquely represented. Equivalently, one can take these representation properties as the definition of the simple-AP subcase and avoid relying on the classification.
- **AP-rich:** there is a second AP relation with a different middle point. Fix \(2v=u+w\). Up to overall negation and swapping the endpoints, a second relation can be normalized to one of \(2u=v+w\), \(2u=v-w\), \(2u=-v+w\), \(2u=-v-w\). Substituting \(w=2v-u\), the first two force coincident mode classes; the last two give \(v=3u,w=5u\) or the same relation with signs reversed. Thus the nondegenerate AP-rich case has mode classes \(\{[a],[3a],[5a]\}\), where \([x]=\{\pm x\}\). This is a one-dimensional three-harmonic problem and should be treated separately.

## 2. Fourier equations in the simple-AP case

Write \(M_r(t)\) for the complex Hessian amplitude at signed frequency \(r\), with \(M_{-r}=\overline{M_r}\). The uniqueness assumptions give
\[
Q_A(M_u,M_u)=Q_A(M_w,M_w)=0,\qquad
Q_A(M_u,\overline{M_w})=0.
\]
The two representations of \(d=u-v=v-w\) give
\[
Q_A(M_u,\overline{M_v})+
Q_A(M_v,\overline{M_w})=0.
\]

The first three identities are particularly restrictive at the \(z\)-axis. For a nontranslation self-null mode with \(|k|\ge2\), the endpoint expansion \(b(t)=a t^{|k|}+O(t^{|k|+2})\), \(a\ne0\), gives
\[
M_{(k,l)}(t)
= a\,|k|(|k|-1)t^{|k|-2}L_{\operatorname{sgn}k}
+O(t^{|k|-1}),
\]
where
\[
L_+=\begin{pmatrix}1&i&0\\ i&-1&0\\0&0&0\end{pmatrix},
\qquad L_-=\overline{L_+}.
\]
The leading coefficient is null for the Lorentzian form \(Q_{A(0)}\), by the self-null equation. Also \(Q_{A(0)}(L_+,\overline{L_+})<0\): otherwise the real and imaginary parts of \(L_+\) would be proportional, which they are not.

Consequently, if both endpoint coordinates \(k_u,k_w\) have absolute value at least two and the same sign, the leading term of \(Q_A(M_u,\overline{M_w})\) is a nonzero multiple of \(Q_{A(0)}(L_+,\overline{L_+})\), contradicting its exact vanishing. The same argument at the \(w\)-axis applies to \(l_u,l_w\).

**Necessary condition:** in a simple-AP solution, the endpoints \(u,w\) cannot have same-sign first coordinates with both absolute values at least two; likewise for their second coordinates. Thus the endpoint pair must cross the relevant coordinate axis or involve a low coordinate. This is only a necessary condition, not an exclusion.

The remaining AP-difference equation is
\[
Q_A(M_u,\overline{M_v})+
Q_A(M_v,\overline{M_w})=0.
\]
When the endpoint coordinates have opposite signs, the leading \(L_+,\overline{L_+}\) pairing can vanish. The first nonzero subleading term must be computed before comparing orders; it is not justified to infer equality of endpoint magnitudes from the leading orders alone.

## 3. Residual patterns and next work

A simple signed AP not removed by the same-sign endpoint test is
\[
u=(-4,-3),\quad v=(1,2),\quad w=(6,7),\qquad 2v=u+w.
\]
All three points have odd coordinate sum and none is a translation frequency. This is only a combinatorial residual pattern, not a candidate solution.

The AP-rich alternative includes the collinear family with mode classes \(\{[a],[3a],[5a]\}\), for example \(a=(3,0)\). Its additional collision equations should be written explicitly; it may reduce to a one-angle, three-harmonic ODE system.

Priority investigations:

1. Verify from the endpoint note that every nonzero self-null mode has a nonzero leading endpoint coefficient in the asserted smooth expansion. If not, classify the higher-order leading jets and replace the \(L_\pm\) argument accordingly.
2. Compute the first nonzero term of \(Q_A(M_u,\overline{M_v})\) for opposite-sign endpoint coordinates. Axis isotropy may kill the first correction; determine the exact order rather than assuming it.
3. Derive and analyze the full Fourier coefficient system for the \(1:3:5\) AP-rich family.
4. Ask an independent identity to check the combinatorial AP classification and the Lorentzian leading-null orthogonality argument.

Dependency: the established partial reduction is in ../im-results/lorentzian_mode_packing_agent8_20261213.md; endpoint expansions are in ../im-results/finite_fourier_endpoint_cross_mode-agent8.md.
