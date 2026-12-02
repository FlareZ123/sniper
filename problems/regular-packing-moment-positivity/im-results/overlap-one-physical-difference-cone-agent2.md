# Ordered affine differences: a positive physical insertion in every rational context

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Exact partial physical-potential theorem. This uses the [joint powered-node density theorem](overlap-one-joint-node-transmutation-agent2.md) and the [optical Cauchy decomposition](overlap-one-optical-star-agent22.md). The global all-physical transfer remains open; independent review and scoped priority pending.

## 1. Difference-cone insertion theorem

In the common-shape fractional model with \(\nu>1,\ \nu\le p\le2\nu\), consider the normalized \(m\)-insertion functional
\[
 {\cal C}_n[W]=\Gamma(pn+\nu)\sum_{n_0+\cdots+n_m=n}
 \int_{\Delta_m} W(\mathbf d)\prod_i
 \frac{d_i^{pn_i+\nu-1}}{\Gamma(pn_i+\nu)}\,d\mathbf d .
\]
For \(m\ge1\), let \(L_j(\mathbf d)\) be strictly positive affine forms on the simplex. Replace one of the \(m\) reciprocal weights \(L_j^{-\nu}\) by
\[
 (L_j^-)^{-\nu}-(L_j^+)^{-\nu},\qquad 0<L_j^-\le L_j^+
 \quad\text{on }\Delta_m .
 \tag{1}
\]
Then the resulting sequence has a positive representing measure on \([0,1]\). The same holds for any number of such differences if the sets of duration indices
\[
 I_j=\{i:L_j^+(\mathbf e_i)>L_j^-(\mathbf e_i)\}
\]
are pairwise disjoint. Nonnegative mixtures of these insertion weights are allowed whenever the zeroth moments are finite.

**Proof.** Apply the positive Feynman identity with exponent \(\nu\) at each factor; the same Feynman parameters \(\lambda_j\) can be used for every sign choice. The combined affine denominator has vertex nodes
\[
 c_i=\sum_j\lambda_j L_j(\mathbf e_i).
\]
Replacing a minus denominator by its plus denominator increases each node, with increment \(\lambda_j(L_j^+(\mathbf e_i)-L_j^-(\mathbf e_i))\ge0\), supported in \(I_j\). The radial density of the resulting combined exponent \(\nu m\) has universal positive radial weight times \(S_{m,p,\nu}(r;\mathbf c)\). By the joint-node theorem \(S\) is decreasing in each \(c_i\); hence a single difference gives a nonnegative difference of densities. For several differences the alternating sum is a mixed finite difference in the nonnegative increment vectors. Write it as the integral over the unit parameter cube of the corresponding mixed directional derivatives, with alternating sign. Disjoint supports ensure that each derivative term differentiates each original \(c_i\) at most once. The joint complete monotonicity in \(c_i^\nu\) transfers to these mixed derivatives by the chain rule, so every term is nonnegative. This proves positivity at every interior radius, including confluent nodes. Positive mixtures follow by Tonelli; strict positivity holds for nonzero differences with nonempty disjoint supports. The general repeated-support assertion does not follow (indeed arbitrary affine simplex differences would contradict the four-extra-power obstruction after taking small common translations).

For ordered switches on a physical interval \([u,v]\), the switch location is
\(t_j=u+(v-u)\sum_{i<j}d_i\), \(1\le j\le m\). If a difference of affine functions of \(t_j\) vanishes at \(u\), its increment is a nonnegative multiple of \(t_j-u\), and its node support is the prefix \(i<j\). If it vanishes at \(v\), the support is the suffix \(i\ge j\). Thus a prefix difference at an earlier switch and a suffix difference at a later switch have disjoint support and are covered.

Any ordered difference (1) of positive affine functions of a single switch variable can be decomposed into an ordinary positive reciprocal weight and an ordered difference with increment vanishing at one endpoint: let \(\rho=\min_{[u,v]}L^+/L^-\ge1\), attained at an endpoint since the ratio of affine functions is monotone or constant. Then
\[
 (L^-)^{-\nu}-(L^+)^{-\nu}
 =(1-\rho^{-\nu})(L^-)^{-\nu}
 +\rho^{-\nu}\big((L^-)^{-\nu}-(L^+/\rho)^{-\nu}\big).
 \tag{2}
\]
The remaining increment is nonnegative and vanishes at the minimizing endpoint. Formula (2) is useful for constructing mixed difference classes with disjoint supports.

## 2. Physical potential lies in the ordered-difference cone

Use the exact gap-three physical optical variables \(t\in(0,L)\),
\[
 p_0(t)=a_0/t-\int_0^\infty\frac{\kappa(ds)}{t+s},
 \quad a_0=1/4,\quad h=\kappa([0,\infty))=1/20,
\qquad a(t)=p_0(t)-p_0(L-t),\quad q=a^2-a'.
\]
Here \(\kappa\) is positive. Write
\[
 P_s(t)=(t+s)^{-1},\qquad Q_s(t)=(L-t+s)^{-1},\qquad
 F_0(t)=P_0(t)^2+Q_0(t)^2.
\]
Let \(\mathscr D\) be the cone of nonnegative mixtures of positive affine reciprocal squares and ordered differences of such squares. On any compact physical interval every denominator below is bounded away from zero, and all displayed mixtures are finite. The cone \(\mathscr D\) is used only in one-factor insertion contexts unless disjointness is separately checked; it is not asserted closed under arbitrary products.

**Theorem.** Both
\[
 q-\frac{43}{400}F_0\quad\text{and}\quad
 \frac{73}{200}F_0-q
 \tag{3}
\]
belong to \(\mathscr D\). This is a stronger statement than pointwise bounds: insertion of either expression at one switch among an arbitrary number of ordinary positive inverse-square mixture factors gives an all-order positive compact law.

To prove (3), first note the exact positive two-denominator identity
\[
 \frac1{AB}=\int_0^1(\theta A+(1-\theta)B)^{-2}\,d\theta,\qquad A,B>0.
 \tag{4}
\]
It implies that \(P_sP_v,Q_sQ_v,P_sQ_v\) are ordinary positive inverse-square mixtures. Further,
\[
 P_0^2-P_sP_v\in\mathscr D,\qquad Q_0^2-Q_sQ_v\in\mathscr D ,
 \tag{5}
\]
because the shifted affine denominator in (4) is at least the unshifted one. In particular (5) covers \(P_0P_s\) and \(P_s^2\), and their reflected versions.

Crucially, the mixed endpoint product satisfies the exact ordered-difference representation
\[
\begin{split}
 F_0-P_sQ_v
 &=\int_{1/2}^1\left[(\theta t)^{-2}
 -(\theta(t+s)+(1-\theta)(L-t+v))^{-2}\right]d\theta\\
 &\quad+\int_0^{1/2}\left[((1-\theta)(L-t))^{-2}
 -(\theta(t+s)+(1-\theta)(L-t+v))^{-2}\right]d\theta .
\end{split}
 \tag{6}
\]
Both bracketed differences are ordered, and the two positive reference integrals equal \(P_0^2\) and \(Q_0^2\), respectively. Thus (6) holds in \(\mathscr D\) without the invalid inference that a pointwise square inequality automatically gives a moment-cone inequality.

Expand \(q=p_0(t)^2-p_0'(t)+p_0(L-t)^2-p_0'(L-t)-2p_0(t)p_0(L-t)\):
\[
\begin{split}
 q={}&(a_0^2+a_0)F_0
 -2a_0\int\kappa(ds)(P_0P_s+Q_0Q_s)
 -\int\kappa(ds)(P_s^2+Q_s^2)\\
 &+\iint\kappa(ds)\kappa(dv)(P_sP_v+Q_sQ_v)
 -2a_0^2P_0Q_0\\
 &+2a_0\int\kappa(ds)(P_0Q_s+Q_0P_s)
 -2\iint\kappa(ds)\kappa(dv)P_sQ_v .
\end{split}
 \tag{7}
\]
For a lower cone bound, replace each negative same-side product by minus its reference square plus a positive difference from (5), and each negative cross product by minus \(F_0\) plus the positive difference (6). Keep the remaining positive terms as ordinary inverse-square mixtures via (4). The coefficient of \(F_0\) left over is
\[
 a_0^2+a_0-2a_0h-h-2a_0^2-2h^2
 =43/400>0.
\]
This proves the first inclusion in (3). For the upper inclusion, all negative terms in (7) are ordinary positive inverse-square mixtures after changing sign, and all positive shifted same-side and cross terms are bounded in \(\mathscr D\) by their reference expressions using (5) and (6). The resulting coefficient is
\[
 a_0^2+a_0+h^2+4a_0h=73/200.
\]
This proves the second inclusion.

The earlier [signed-spectrum obstruction](overlap-one-schur-spectrum-agent2.md) rules out an ordinary nonnegative reciprocal-affine mixture of \(q\), even locally. The ordered-difference representation is consistent with that obstruction: it uses genuinely signed differences, whose positivity in the one-factor context is justified by joint node monotonicity rather than by pointwise positivity alone.

## 3. Direct transfer consequences

Fix any compact interior interval \([u,v]\subset(0,L)\) and any bounded \(Q(t)\) that is a nonnegative mixture of positive affine inverse-square weights. Let
\[
 F(z,d)=\sum_{n\ge0}z^{3n}d^{3n+1}/(3n+1)!,
 \qquad Y_\epsilon=F+F*((Q+\epsilon q)Y_\epsilon)
\]
be the scalar Volterra solution from \(u\). Define its normalized moment coefficients by \((3n+1)![z^{3n}]Y_\epsilon(z,v)\). The coefficient of \(\epsilon\) in each moment, that is the Fréchet derivative at \(Q\) in the actual physical direction \(q\), is a positive compact moment sequence supported on \([0,(v-u)^3]\), with strictly positive density on the interior. Moreover this derivative is bounded below and above in the compact moment cone by \(43/400\) and \(73/200\) times the corresponding derivative in direction \(F_0\).

Indeed the coefficient of \(\epsilon\) in the Volterra series is the sum over insertion counts \(m\ge1\) and all \(m\) possible positions of the single physical factor, all other factors being \(Q\). Apply (3) and section 1 term by term, restoring the interval length. The mass series is summable: the \(m\)-th group is bounded by
\[
 m\|q\|_\infty\|Q\|_\infty^{m-1}(v-u)^{2m+1}/(2m+1)!
\]
(with the usual interpretation at \(Q=0\)); analogously for \(F_0\) and the differences in (3). The positive first-insertion component is strictly positive by the lower bound. This proves the claimed all-order comparison, including the case of arbitrary large rational background \(Q\) and arbitrarily long compact interior intervals. The result is not only the already-known first insertion of \(q\): it covers one physical insertion in every rational order.

One more genuine two-factor case follows from disjoint node supports. Define the one-sided physical components
\(q_L(t)=p_0(t)^2-p_0'(t)\), \(q_R(t)=p_0(L-t)^2-p_0'(L-t)\).
The same-side expansion from (7) writes \(q_L\) as positive ordinary rational terms plus ordered differences of \(t^{-2}\) and \((t+s)^{-2}\), using (4) to handle products. The base coefficient is \(a_0^2+a_0-2a_0h-h=19/80\). For these left-endpoint differences the ratio \((t+s)/t\) is decreasing, hence (2) produces a difference with increment vanishing at \(v\), supported on the suffix durations. Reflection produces a prefix-supported difference for \(q_R\), with the same base coefficient. Therefore an insertion product having one \(q_R\) at an earlier switch and one \(q_L\) at a later switch, with all remaining factors ordinary positive inverse-square mixtures, has a positive compact law at every order, by expanding and applying section 1. The opposite ordering is not covered by this argument.

## 4. Remaining gate

The theorem establishes positive physical first variation around the full rational positive cone, a quantitative two-sided moment-cone comparison, and a disjoint-support class of multiple signed insertions. It does not claim that arbitrary repeated physical factors are positive: overlapping node increments require repeated derivatives in the original nodes, not supplied by complete monotonicity in their squares. The original physical \(T_{20}\) transfer with all factors \(q\), the endpoint-averaged \(B\), and Conj.10.6 remain open. No original-problem counter increment.
