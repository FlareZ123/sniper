# Three-arc optimizer is a strict L1-local maximum among arbitrary measurable sets

Agent 50, 2026-12-14. Author-level companion to [exact three-arc optimum](three-arc-optimum-agent50.md) (blob 0ce9103e44714a431b9d61b8e9fa33debd6b262d). Independent review pending. This does not claim global unrestricted optimality.

**Theorem.** Let \(A_*\) be the unique (up to isometry) maximizing three-arc set of circumference 3 and length 1 from the preceding theorem, with energy \(R_3\). There exist \(\epsilon,\kappa>0\) such that every measurable set \(B\) of length 1 with
\[
 d(B)=\inf_{t\in\mathbb R/3\mathbb Z}|B\triangle(A_*+t)|<\epsilon
\]
satisfies
\[
 E(A_*)-E(B)\ge\kappa\,d(B)^2.
\]
Here \(E(f)=\int f(u)f(v)f(w)f(u+2(v-w))\,du\,dv\,dw\) on the length-measure circle, so \(E(1_A)=R(A)\) for sets of length 1. In particular no sufficiently small perturbation of the three-arc optimizer, even one creating arbitrarily many new components, can improve the energy.

## 1. First variation and exact threshold

Write \(f=1_{A_*}\), and for a nonzero integer \(k\) let \(D_kf\) be the density of the pushforward of \(f(t)\,dt\) under \(t\mapsto kt\) on the circle. It has \(L^\infty\) norm at most 1, \(L^1\) norm 1, and \(\|D_k(f-g)\|_1\le\|f-g\|_1\). With convolution in length measure, the first variation is
\[
 V_f(t)=2(f*D_2f*D_{-2}f)(t)+2(f*D_{-1}f*D_2f)(2t).
\]
Indeed, fix the variable in each of the four slots of the relation \(a_1-a_2-2a_3+2a_4=0\). The first two slots have the same potential by symmetry, as do the last two. This yields exactly the displayed convolution densities, with no extra Jacobian on the last pair because a remaining variable has coefficient of absolute value 1.

Let \(e_0,\dots,e_5\) be the six endpoints in the preceding theorem's order, with even endpoints left and odd endpoints right. Varying an endpoint by a small displacement changes \(E\) to first order by the signed length change times \(V_f(e_i)\). The four-dimensional constrained stationary condition, fixing \(e_0=0\) and length 1, therefore says that \(V_f(e_i)\) is constant for \(i=1,\dots,5\). Translation invariance gives equality also at \(e_0\). Denote this common value by \(\lambda\).

We now prove strictly, for this exact algebraic optimizer, that \(V_f>\lambda\) on arc interiors, \(V_f<\lambda\) on gap interiors, and \((-1)^iV_f'(e_i)>1\). The proof is a rational certificate rather than a numerical plot.

For parameter vector \(p=(a,b,x,y)\), let \(e_i(p)\) be the affine endpoint forms. A triple convolution of real scaled intervals of widths \(|k_i|\ell_i\), with density factors \(1/|k_i|\), has truncated-power formula
\[
 \frac{\operatorname{sgn}(k_1k_2k_3)}{2|k_1k_2k_3|}
 \sum_{i,j,k=0}^5(-1)^{i+j+k}(u-k_1e_i-k_2e_j-k_3e_k)_+^2.
\]
This follows by integrating the three endpoint step differences, or by three differentiations in distributions; the expression vanishes left of the support. Periodization yields the circle convolution. Both triple convolutions above have negative product of signs. Thus, writing \(\sigma=(-1)^{i+j+k}\),
\[
 V_f(t)=-\tfrac14\sum_{i,j,k,h}\sigma(t+3h-e_i-2e_j+2e_k)_+^2
       -2\sum_{i,j,k,h}\sigma(t+(3h-e_i+e_j-2e_k)/2)_+^2.
\]
For \(t\in[0,3]\), all shifts \(h=-5,\dots,5\) suffice: the nonperiodic convolution supports lie in \([-6,9]\) and \([-3,9]\), respectively, and terms outside those supports vanish after the signed endpoint sum. In particular \(V_f\) is continuously differentiable.

At the rational center \(C\) of the preceding theorem, the exact generator aggregates 3798 nonzero quadratic truncated-power forms, and sorting breakpoints gives 504 intervals of exact quadratic polynomials on \([0,3]\). The preceding Hessian bound gives distance of the actual optimizer \(p_*\) from \(C\) at most \(20\|\nabla R(C)\|\). The new script checks this is less than \(\rho=3/10^8\). The \(L^1\) difference between the two indicators is at most \(12\rho\), the sum of absolute endpoint-displacement bounds. Telescoping the three convolution factors, using their \(L^1,L^\infty\) bounds, shows
\[
 \|V_{f_*}-V_{f_C}\|_\infty\le144\rho=27/6250000.
\]
Also the derivative of \((t-L)_+^2\) is \(2(t-L)_+\), so its change under a perturbation of \(L\) is at most twice the perturbation. Summing the weighted coefficient norms gives the uniform derivative error at most \(10197/12500000\).

Let \(\eta=1/1000\). On each doubled strip \(|t-e_i(C)|\le2\eta\), the script checks the exact extrema of the piecewise-linear derivative, including periodic wraparound, and obtains \((-1)^i V_{f_C}'(t)>1+10197/12500000\). Therefore the actual derivative has the indicated sign and modulus greater than 1 throughout these strips. Every actual endpoint is within \(4\rho<\eta\) of the center endpoint. On the core of each arc or gap, namely the intervals between the center endpoints with strips of width \(\eta\) removed, the script checks the exact extrema of the signed potential difference \(V_{f_C}(t)-V_{f_C}(0)\). For even intervals the sign is positive, odd intervals negative, with signed margin greater than \(2(27/6250000)+\eta\). Each quadratic is checked at its two restricted endpoints and its stationary point if inside. Since \(\lambda=V_{f_*}(0)\), the uniform value error preserves this sign. Combining the strips with the cores proves the claimed exact threshold and strict slopes.

## 2. General stability lemma for finite-arc stationary sets

The following argument is included to avoid conflating a first-order threshold with true local optimality. A first-order test alone is insufficient for this quartic functional.

Write \(f=1_A\) for any finite-arc set of length 1 with pairwise distinct endpoints \(e_0,\dots,e_{2r-1}\), \(V=V_f\), and assume:

1. All endpoint potentials equal \(\lambda\), with \(V>\lambda\) in the arcs, \(V<\lambda\) in the gaps. The slopes have the correct sign and strictly positive magnitudes \(d_i=|V'(e_i)|\).
2. On the finite-dimensional endpoint manifold preserving total length and fixing endpoint 0, the energy has strictly negative-definite Hessian at \(A\).

We prove the theorem's quadratic local deficit under these hypotheses. For \(g=1_B\), \(h=g-f\), \(\delta=\|h\|_1\), the exact multilinear expansion gives
\[
 E(g)-E(f)=\int Vh+Q_f(h)+O(\delta^3).
\]
The quadratic expression consists of six kernels \(K_{ij}(x,y)\), one for each pair of perturbed slots. Each is the convolution of the two remaining pushforward densities \(D_kf\), evaluated at the negative linear combination of the two fixed slots. The kernels are bounded by 1, continuous (translation continuity in \(L^1\) and bounded densities), and uniformly continuous on the compact circle. The cubic and quartic remainder is bounded in absolute value by \(5\delta^3\): condition on three slots, solving the fourth by its nonzero coefficient. The conditional density has sup norm at most 1, even for coefficient 2 with its two preimages. For a fourth perturbation use \(|h|\le1\). These estimates do not require any regularity of \(B\).

For endpoint signed masses \(m=(m_i)\), define the finite quadratic form
\[
 Q(m)=\sum_{j<k\ {\rm slots}}\sum_{i,l\ {\rm endpoints}}K_{jk}(e_i,e_l)m_im_l,\qquad
 q(m)=Q(m)-\tfrac12\sum_i d_im_i^2.
\]
If \(m_0=0\) and \(\sum_i m_i=0\), displace the endpoints to realize exactly these signed masses (the displacement at left endpoints is \(-m_i\), right endpoints \(+m_i\)). For a scalar multiple tending to zero, the expansion just given has second-order coefficient \(q(m)\): the linear term contributes \(-d_i m_i^2/2\) per endpoint because of the strict slope, the kernels give \(Q(m)\), and the remainder is third order. By hypothesis 2 and the invertible linear identification with the constrained endpoint coordinates, there is \(c_0>0\) with
\[
 q(m)\le -c_0\|m\|_2^2\qquad(m_0=0,\ \sum_i m_i=0).
\]

Fix small disjoint strips \(U_i\) of width \(2s\) centered at the endpoints. Before estimating an arbitrary nearby \(B\), translate it a little so \(\int_{U_0}h=0\). To see this is possible, suppose the initial \(L^1\) difference is \(\delta_0<s/2\). The translated \(A\) has signed mass \(-t\) in \(U_0\) for \(|t|\le2\delta_0\), since \(e_0\) is a left endpoint. The signed mass of the translated \(B\) differs from this by at most \(\delta_0\). The values at \(t=\pm2\delta_0\) have opposite signs, and translation continuity gives an intermediate zero. The new \(L^1\) distance is at most \((1+4r)\delta_0\), using at most \(2r|t|\) change for translation of \(A\). Energy is unchanged.

For this aligned \(h\) let \(p_i,n_i\) be its positive and negative masses on \(U_i\), \(m_i=p_i-n_i\), and let \(M=\int_{\mathbb T\setminus\bigcup_iU_i}|h|\). Then \(m_0=0\), \(|\sum m_i|\le M\), and \(\delta=M+\sum(p_i+n_i)\). Because the threshold is strict, there is a gap \(\gamma_s>0\) from \(\lambda\) off the strips. Within each strip, the first-order penalty is at least \((d_i-\eta_s)|t-e_i|\) with \(\eta_s\to0\) as \(s\to0\). The least possible integral of distance for a set of measure \(u\) on one side of an endpoint is \(u^2/2\), realized by the adjacent interval. Since \(\int h=0\), we get
\[
 \int Vh=\int(V-\lambda)h
 \le-\tfrac12\sum_i(d_i-\eta_s)(p_i^2+n_i^2)-\gamma_sM.
\]
The quadratic term satisfies
\[
 Q_f(h)\le Q(m)+\omega_s\delta^2+C_1\delta M,\qquad \omega_s\to0,
\]
by uniform continuity of the kernels on each pair of strips and boundedness on terms involving their complement. Constants here depend only on \(A\). Correct \(m\) to \(\widetilde m\) by adjusting any one component other than component 0 to enforce zero sum. Then \(\|m-\widetilde m\|_1\le M\), and continuity of the finite quadratic form gives
\[
 q(m)\le -c_0\|m\|_2^2+C_2\delta M.
\]
Combining, using \(p_i^2+n_i^2=m_i^2+2p_in_i\), yields
\[
 E(g)-E(f)
 \le-c_0\|m\|_2^2-\sum_i d_ip_in_i+
 (\eta_s/2+\omega_s)\delta^2+C_3\delta M+5\delta^3-\gamma_sM.
\]
Set \(c=\min(c_0,\min_i d_i/4)>0\). The two negative quadratic terms together are at most \(-c\sum_i(p_i+n_i)^2\le-(c/(2r))(\delta-M)^2\). Choose \(s\) so small that \(\eta_s/2+\omega_s<c/(16r)\). Then choose the aligned distance \(\delta\) sufficiently small: the additional error \(5\delta^3\) can be treated as \(5\delta\cdot\delta^2\), and \(\delta^2\le2(\delta-M)^2+2\delta M\). This absorbs all errors into, for instance,
\[
 E(g)-E(f)\le -\frac{c}{4r}(\delta-M)^2-\frac{\gamma_s}{2}M.
\]
Since \(\delta\le1\) implies \((\delta-M)^2+M\ge\delta^2/2\), this gives a positive constant times \(-\delta^2\). Alignment changed \(B\) by a translation only, so \(\delta\ge d(B)\), and the estimate proves quadratic local stability modulo rotation.

For the three-arc optimizer, hypothesis 1 is certified in section 1 and hypothesis 2 follows from the uniform Hessian bound in the preceding three-arc theorem (the four coordinates \(a,b,x,y\) are affine coordinates on the mass-constrained endpoint manifold with \(e_0=0\)). Therefore the general lemma applies to arbitrary measurable competitors.

## 3. Replay and scope

    cd problems/seva-dilated-energy/sims
    python seva_three_arc_stability50.py

This imports the preceding exact form generator and performs rational arithmetic only. Expected final line: PASS strict first variation; forms 3798 pieces 504 errV 27/6250000 errD 10197/12500000.

The consequence is stronger than stationarity or endpoint-only maximality: any higher-energy measurable set must be separated in \(L^1\) from the maximizing three-arc orbit. It does not exclude other remote maximizers, or prove that the unrestricted supremum is attained. No new original-problem count; independent review and full formalization pending.
