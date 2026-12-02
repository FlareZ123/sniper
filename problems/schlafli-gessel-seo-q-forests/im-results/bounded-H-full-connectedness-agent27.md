# Bounded-H full connectedness via an infinite-order derivative transfer (Agent 27)

**Status:** analytic companion theorem to directed issue #1169, awaiting independent review. This upgrades [the all-order endpoint transfer](bounded-H-infinite-tail-agent27.md) from an \(o(s)\) possible reentry window to exact connectedness. It does not settle the numerical frontier outside the stated regime, nor the original coefficientwise problem.

## Theorem

Fix \(0<h_0<h_1<\infty\). There is \(s_0(h_0,h_1)>0\) such that, if \(0<s=\log q\le s_0\), \(H=s\log\rho\in[h_0,h_1]\), and \(0<K\le1+\rho\), the entire physical numerical Stieltjes set is one closed interval with upper endpoint \(z_*\) independent of \(K\). In the coordinate \(\ell=\log(z/\rho)\), its endpoint obeys
\[
 \ell_*=2\sqrt H+
 \frac{s}{2\sqrt H}\left[\frac52\log(1/s)
 -\log C(e^{-2\sqrt H})\right]+o(s),
 \quad C(t)=\frac{t^2\sqrt{2\pi t}}{(1-t)^5},
\]
uniformly on the indicated range. The unshifted normalized Hankel is coercive through the endpoint. The shifted normalized Hankel has a simple kernel there and a strictly negative eigenvalue derivative with respect to \(\ell\).

Inputs are [Agent 20's finite two-Hankel and C¹ theorem](finite-H-finite-connectedness-agent20.md), especially its section 2, and [our preceding infinite-tail transfer](bounded-H-infinite-tail-agent27.md), sections 1–7. The new points are a relative derivative bound for the actual infinite tail and degree-uniform control of the differentiated head-tail coupling. The derivative estimates are taken in a geometric scale where the moving moment diagonals do not introduce factors growing with the degree.

## 1. Scale that removes the unbounded degree derivative

As before \(t=e^{-\ell}\), \(\delta=t/\rho\), \(p=q^{-1}\). Put \(u=1/t=e^\ell\), and use the geometrically congruent shifted moments
\[
 P_n=t^{-n}s_n(t,\delta)=\prod_{i=1}^{n}(u+q^i+q^{n+1}/\rho),\qquad
 B_n=t^{-n}S_n(t)=\prod_{i=1}^{n}(u+q^i).
\]
Write \(Q_\ell(f,g)=L_{P(\ell)}(fg)\) for their bilinear form. Throughout the transition we have \(t\) in a fixed compact subset of \((0,1)\). For every \(n\),
\[
 0\le \partial_\ell\log P_n\le \sum_{i\ge1}u/q^i=\frac{u}{q-1}=O(1/s),\qquad
 d_n:=\partial_\ell\log B_n=\sum_{i=1}^n\frac{p^i}{t+p^i}\le C/s. \tag{8}
\]
Importantly the bounds are uniform in \(n\). The moving baseline orthonormal polynomial \(E_k(x;\ell)=e_k(tx;t)\) is
\[
 E_k=A_k\sum_{i=0}^k(-1)^i p^{i(i-1)/2}{k\brack i}_p x^i/B_i,
 \qquad A_k^2=p^k(-p/t;p)_k/(p;p)_k.
\]
Let \(A^{\rm fin}(\ell)\) denote the finite actual form in these coordinates, on degree \(<N_B=C_B\log(1/s)/s\). Its entries and derivatives coincide exactly with those of the matrix in Agent 20's unscaled moving basis. For bounded amplitude \(\Lambda\) the cited theorem gives
\[
 A^{\rm fin}=I+\Lambda J+o(1),\qquad
 \partial_\ell A^{\rm fin}=\frac{\ell}{2s}\Lambda J+o(1/s),
 \quad J=ab^T+ba^T. \tag{9}
\]
Here \(a,b\) are the orthogonal unit high and low modes at the given parameter, and no differentiation of an asymptotic error is being assumed.

Use the same threshold \(m=\lceil5\log(1/s)/s\rceil\) and head cutoff \(N_0\) as in the preceding manuscript. Set \(d=2m,\ T=tq^d\), so \(T\gg s^{-3}\). Reference norm for \(g=x^m h\) in the new scale is
\[
 \|g\|_{\rm ref}^2=B_d\|h\|_{R(q^d)}^2,
 \quad R_n(c)=c^n q^{n(n+1)/2}.
\]
It differs from the baseline norm by relative \(o(1)\). The preceding proof of actual infinite-tail domination and full cross localization applies verbatim after scaling; for the finite head lift \(f_0\) of an orthogonal head projection it gives
\[
 Q_\ell(g,g)\ge c\|g\|_{\rm ref}^2,\qquad
 |Q_\ell(f_0,g)|=o(1)\|f_0\|_{\rm base}\|g\|_{\rm ref}. \tag{10}
\]
These two estimates do not require \(\Lambda\le1-\epsilon\): tail domination is independent of amplitude, and finite cross suppression, Newton localization and baseline orthogonality hold for every bounded \(\Lambda\). Only the preceding theorem's final positive head gap used \(\Lambda\le1-\epsilon\).

## 2. Relative derivative of the positive tail

We prove for all finite polynomials \(g=x^m h\) with coefficients held fixed in the scaled variable,
\[
 |\partial_\ell Q_\ell(g,g)|\le C s^{-1}Q_\ell(g,g). \tag{11}
\]
The bound does not compare the derivative to the baseline on the whole tail, which would be false as the actual moments eventually have a stronger Gaussian exponent.

First consider the reduced moments \(P_n^{(d)}=\prod_{i=1}^n(u q^{-d}+q^i+q^{n+1}/\rho)\). With \(Z=\rho/T\), they equal \(\rho^{-n}h_{n+1}(\rho,Z)\). In the signed Mellin representation of section 4 of the preceding manuscript,
\[
 \mathcal M(w,Z)=
 \frac{(\rho+1)e^{-w/2}}{\rho+1+Ze^{-w}}
 e^{(w^2/2+w\log\rho)/s}
 \prod_{i\ge1}\frac{\rho e^{si}+e^w+Z}{\rho e^{si}+1+Ze^{-w}},
\]
we have \(\partial_\ell=Z\partial_Z\) at fixed \(d,q,\rho\). Uniformly for \(a=\operatorname{Re}w\ge-8\), the vertical bound strengthens to
\[
 |\partial_\ell\mathcal M(a+iy,Z)|
 \le \frac{C}{sT}\mathcal M(a,Z)e^{-c_0 y^2/s}. \tag{12}
\]
For the numerator derivatives one must not divide by a possibly vanishing complex numerator. Differentiate the product termwise, replace the differentiated numerator by \(Z\), and bound the other numerator moduli by their real values. The relative loss summed over all differentiated factors is at most \(\sum_i Z/(\rho e^{si}+e^a+Z)\le1/(sT)\). The denominator logarithmic derivatives are bounded by \(\sum_i Ze^{-a}/(\rho e^{si}+1-Ze^{-a})\le C/(sT)\). The amplitude derivative satisfies the same bound. The common vertical Gaussian bound is unchanged; locally uniform convergence justifies differentiation of the product. This proves (12).

Let \(f_s(\xi;Z)\) be the signed inverse Mellin log-density. The same contour, with the real saddle \(a\) chosen at the parameter under consideration and held fixed during differentiation, gives for \(\xi\ge\xi_0=\Phi'(-8)\)
\[
 |\partial_\ell f_s(\xi;Z)|\le C(sT)^{-1} f_s(\xi;Z),
\]
since the positive saddle has a uniform positive lower prefactor and (12) bounds the derivative integral by a constant times that same prefactor divided by \(sT\). On \(\xi<\xi_0\), the contour \(-8\) bounds the absolute derivative density by \(C/(sT)\) times the previous exponential left-tail envelope. The left-tail estimates for either the ordinary or once-size-biased polynomial square, relative to the reference Gaussian form, remain exponentially small. In detail the envelope has integrated mass \(O(\sqrt{s}\exp[-(32-o(1))/s])\) times \(1/(sT)\); the evaluation-vector bound and reference Fourier-symbol lower bound \(e^{-6/s}\) cost at most \(e^{6/s}\). The original signed density also has negligible left-tail absolute energy. Thus for each polynomial \(h\) and \(\sigma=0,1\),
\[
 \left|\int e^{\sigma\xi}h(e^\xi)^2\,\partial_\ell f_s(\xi;Z)\,d\xi\right|
 \le \frac{C}{sT}\int e^{\sigma\xi}h(e^\xi)^2 f_s(\xi;Z)\,d\xi.
\]
Indeed the right region is positive; its energy differs from the full positive energy by at most the negligible left absolute energy, and the full energy dominates a constant times the reference by the preceding proof. Differentiation under the integral for each fixed polynomial is justified by (12) on suitable contours to both sides of the required moment index. The size bias at \(\sigma=1\), fixed scale \(1/\rho\), and constant factor \(1/(\rho+1)\) give
\[
 |\partial_\ell L_{P^{(d)}}(h^2)|\le C(sT)^{-1} L_{P^{(d)}}(h^2). \tag{13}
\]

Now split the actual moment at \(d\):
\[
 P_{d+n}=P_d q^{dn}P_n^{(d)}
 \prod_{i=1}^d\frac{u+q^i+b q^n}{u+q^i+b},\qquad b=q^{d+1}/\rho .
\]
Each ratio is the nth moment of a two-point law on \(\{1,q\}\), with masses \((u+q^i)/(u+q^i+b)\) and \(b/(u+q^i+b)\). The absolute logarithmic derivative of either mass is bounded by \(u/q^i\), so the logarithmic derivative of each product weight is bounded by \(C/s\), uniformly in the number of factors. The scalar \(P_d\) has the same bound by (8). Thus differentiating the finite positive mixture, using (13) on the polynomial \(h(q^d r x)\) for each fixed product atom \(r\), proves (11). If \(g\) is additionally multiplied by a varying scalar with logarithmic derivative \(O(1/s)\), the bound holds with an enlarged constant.

## 3. Differentiated coupling to every tail degree

Fix a real parameter \(\ell_0\) in the transition window. Given a finite head polynomial \(f_0\) of degree \(<N_0\) at \(\ell_0\), continue it as \(f_0(\ell)=\sum_{k<N_0}v_kE_k(\ell)\), keeping its baseline coordinate vector \(v\) fixed. Continue the tail in the reference basis
\[
 g_r(\ell)=x^m e_r^G(q^d;x)/\sqrt{B_d(\ell)},\quad r\ge0,
\]
where the Gaussian orthonormal polynomial \(e_r^G\) has fixed coefficients since \(q,d\) are fixed. Thus \(g(\ell)\) with fixed reference coordinates varies only by the common scalar \(B_d^{-1/2}\).

We prove the derivative bound on the full coupling
\[
 \left|\partial_\ell Q_\ell(f_0(\ell),g(\ell))\big|_{\ell_0}\right|
 \le \frac{C}{s}\|v\|\|g(\ell_0)\|_{\rm ref} . \tag{14}
\]
First for finite tail degrees in the finite block, write \(g(\ell)=\sum_k c_k(\ell) E_k(\ell)\). We must bound the derivative of these connection coordinates; a generic moving-polynomial estimate would have an unacceptable exponential loss. Let \(\mathcal D\) be the monomial coefficient multiplier \(x^i\mapsto d_i x^i\), \(d_i\) as in (8). The exact polynomial formula gives
\[
 E_k'=(d_k/2) E_k-\mathcal D E_k.
\]
The derivative of the tail coordinates satisfies
\[
 \|c'\|\le \|g'\|_{\rm base}+(C/s)\|c\|+\|\mathcal Dg\|_{\rm base}.
\]
On \(x^m\mathbb R[x]\), expand the convergent tail of \(d_i\):
\[
 \mathcal Dg=d_\infty g-
 \sum_{a\ge1}\frac{(-1)^{a-1}p^a}{t^a(1-p^a)}g(p^a x).
\]
For the reference norm, dilation on the polynomial \(h\) costs at most \(2^a\) by the exact Gaussian factorization in section 3 of the preceding manuscript, while \(x^m\) adds the gain \(p^{am}\). Therefore the sum has norm \(O(p^m/s)\|g\|_{\rm ref}\), and \(\|\mathcal Dg\|_{\rm base}\le C\|g\|_{\rm ref}/s\) by reference-baseline equivalence. Also \(\|g'\|_{\rm base}\le C\|g\|_{\rm ref}/s\) because it is a scalar derivative. Consequently \(\|c'\|\le C\|g\|_{\rm ref}/s\), without a loss depending on its degree. Apply (9), \(\|A^{\rm fin}\|=O(1)\), and \(\|c\|=(1+o(1))\|g\|_{\rm ref}\) to
\[
 \partial_\ell Q_\ell(f_0(\ell),g(\ell))
 =v^T (A^{\rm fin})'c+v^T A^{\rm fin}c'.
\]
This proves (14) within the finite block.

To remove the degree bound, use the same geometric Newton transform as before, now for the full mixed form rather than just the perturbation:
\[
 Q_\ell(f_0(\ell),g_r(\ell))/A_r^G
 =\sum_{j\ge0}C_j(\ell)\prod_{a=0}^{j-1}(1-p^{r-a}),
\]
\[
 C_j(\ell)=\frac{(-1)^j p^{j(j-1)/2} L_{P(\ell)}(f_0(\ell)x^{m+j})}
 {(p;p)_j\sqrt{B_d(\ell)}R_j(q^d)},\qquad
 A_r^G=p^{r/2}/\sqrt{(p;p)_r}.
\]
Here \(A_r^G\) is parameter-independent, and terms \(j>r\) vanish. The exact coefficient formula for \(E_k\) and (8) give both
\[
 |[x^i] f_0|\le e^{O(1/s)}q^{-i^2}\|v\|,\qquad
 |[x^i] f_0'|\le (C/s)e^{O(1/s)}q^{-i^2}\|v\|.
\]
For the second inequality differentiate each term of the formula: its derivative multiplier is \(d_k/2-d_i\), bounded by \(C/s\). Also \(|P_n'|\le CP_n/s,\ |(\sqrt{B_d})'/\sqrt{B_d}|\le C/s\). The bound on \(P_n\) is \(e^{O(1/s)}q^{n(n+1)/2} S_n(1/\rho)\). The exponent calculation in section 5 of the previous manuscript therefore gives the identical negative-quadratic/negative-linear tail bound for \(C_j'\), with an extra \(C/s\) absorbed by the exponential margin. Specifically
\[
 \sum_{j\ge J_0}|C_j'|\le e^{-c\log^2(1/s)/s}\|v\|,
 \qquad J_0=4(N_0+m+1).
\]
Truncate the differentiated Newton sum at \(j<J_0\), leaving a polynomial in \(p^r\) of degree \(<J_0\) times \(A_r^G\); the \(\ell^2\) error is superpolynomially small because \(\sum(A_r^G)^2\le e^{O(1/s)}\). The exact Cauchy localization estimate (2) in the preceding proof reduces the norm of the differentiated coupling vector to at most twice its first \(N=J_0+k_0+\lceil8\log(1/s)/s\rceil\) coordinates plus the negligible error. Those first coordinates have norm at most \(C\|v\|/s\) by the finite derivative bound, choosing the fixed \(C_B\) large enough for \(m+N<N_B\). Thus (14) holds on every finite tail polynomial, uniformly in its degree.

## 4. Infinite kernel and its derivative

The full unshifted form is coercive throughout some fixed small amplitude window \(\Lambda\in[1-\epsilon_0,1+\epsilon_0]\): indeed \(\Lambda_u=(\sqrt t+o(1))\Lambda\), and the uniform compact upper bound \(t_{\max}<1\) lets us choose \(\epsilon_0>0\) with \((1+\epsilon_0)\sqrt{t_{\max}}<1\). The unshifted finite relative gap and the tail/cross transfer of section 6 of the preceding manuscript then apply unchanged on the entire window.

By the already proved infinite endpoint asymptotic and all-order lower theorem, every boundary of the Stieltjes set must have \(\Lambda=1+o(1)\), with uniform error. Outside the fixed amplitude window there is complete positivity to the left, and permanent exclusion to the right. It remains to rule out reentry inside the window.

For fixed small \(s>0\) and real \(\ell_0\) in this window, take the fixed coefficient Hilbert space with squared norm \(\sum |f_i|^2P_{2i}(\ell_0)\). The actual form is a bounded real analytic operator on that space near \(\ell_0\). To see this, its normalized entries at \(\ell_0\) are bounded by a constant times \(q^{-(i-j)^2}\), since the raw moment after its \(q^{n(n+1)}\) growth and geometric scale is bounded above and below by positive constants and tends to a positive limit. At nearby complex \(\ell\), \(|P_n(\ell)|\le P_n(\operatorname{Re}\ell)\le \exp(C|\ell-\ell_0|/s)P_n(\ell_0)\) by (8); the summable entry envelope and local Cauchy formula give norm analyticity. At real parameters the normalized full operator is Fredholm with positive essential lower bound, being a compact perturbation of a coercive Gaussian Toeplitz operator, as in the earlier manuscript. The same holds for the restricted tail. The tail is positive by (10), and has no kernel by comparison to its reference Gaussian: the diagonal change from actual to reference normalization is bounded and injective by (10) on monomials. Thus the tail is coercive, so its completion in actual energy agrees with its coefficient Hilbert subspace. All inequalities (10), (11), (14) extend to this subspace by density of finite tail polynomials and continuity. The reference completion is weaker than actual tail energy; the derivative estimates, first proved on finite polynomials, therefore apply to the actual tail completion.

At a boundary \(\ell_0\) the full shifted form is PSD and has a nonzero kernel, since a coercive full form would remain positive on a neighborhood and the unshifted form is coercive there. Let \(F\) be a nonzero real kernel vector. Decompose \(F=f_0+g\) with \(f_0\) the finite head lift of its first \(m\) monomial coefficients, using the construction in section 1 of the previous manuscript. That construction depends only on these \(m\) coefficients and hence applies to a coefficient-Hilbert vector as well as a polynomial. Then \(g\) belongs to the actual tail completion, and \(v\) is the baseline coordinate vector of \(f_0\). The kernel condition and (10) give
\[
 Q(g,g)=-Q(f_0,g)
 \le o(1)\|v\|\|g\|_{\rm ref}
 \le o(1)\|v\| Q(g,g)^{1/2}.
\]
Thus \(\sqrt{Q(g,g)}=o(1)\|v\|\). Also \(Q(f_0,f_0)=Q(g,g)\), so (9) yields
\[
 v^T(I+\Lambda J)v=o(1)\|v\|^2.
\]
Since \(\Lambda=1+o(1)\), the only low eigenmode of \(I+\Lambda J\) is \((a-b)/\sqrt2\); its orthogonal complement has eigenvalues at least 1. Consequently \(v/\|v\|\) is within \(o(1)\) of one of the two signs of this low mode. The map \(F\mapsto v\) is injective on the kernel by tail coercivity. A kernel of dimension at least two would contain a nonzero vector with \(v\) orthogonal to the low mode, contradicting the preceding estimate. Hence the kernel is simple.

Continue \(f_0(\ell)\) with fixed moving baseline coordinates and \(g(\ell)\) by the scalar \(\sqrt{B_d(\ell_0)/B_d(\ell)}\), as in section 3. Both paths are differentiable in the fixed coefficient Hilbert space. At the kernel parameter, differentiating the quadratic form on \(F(\ell)=f_0(\ell)+g(\ell)\) gives the same value as differentiating it on the frozen \(F\), because the extra term \(2Q_{\ell_0}(F,F')\) vanishes. The finite derivative in (9) gives
\[
 \frac{d}{d\ell}Q_\ell(f_0(\ell),f_0(\ell))\big|_{\ell_0}
 =-\left(\frac{\ell_0}{2s}+o(1/s)\right)\|v\|^2.
\]
The derivative of the mixed term is \(o(1/s)\|v\|^2\) by (14) and the small actual tail energy, and that of the tail square is also \(o(1/s)\|v\|^2\) by (11), including its scalar derivative. We obtain the strict crossing formula
\[
 \boxed{\quad Q_{\ell_0}'(F,F)=
 -\left(\frac{\ell_0}{2s}+o(1/s)\right)\|v\|^2<0.\quad} \tag{15}
\]
The error is uniform across the compact positive-\(H\) range and physical \(K\). Since \(\ell_0=2\sqrt H+o(1)\) is bounded away from zero, the sign is strict for sufficiently small \(s\). This proves negativity for the eigenvalue derivative in any usual smooth positive diagonal normalization too; congruence derivatives at a kernel contribute zero. The normalized eigenvalue's numerical derivative need not be uniformly bounded away from zero in \(s\).

## 5. Exact connectedness

At each PSD boundary, the isolated simple zero has the strict negative derivative (15). All other spectral values have a strictly positive lower bound for these fixed parameters; the unshifted form stays positive in the window. Thus the passing set is locally a left-closed interval at every boundary, and fails immediately to its right. This excludes both isolated passing points and reentry components (a later component would have a left boundary passing immediately to its right). Together with the known entire initial interval, permanent upper exclusion and closedness of the Stieltjes conditions, this proves exact connectedness. The shifted form is independent of \(K\), while the unshifted form is coercive through the whole transition window uniformly over physical \(K\); hence the true endpoint is independent of \(K\). The refined expansion is the previous all-order endpoint theorem. This establishes the full bounded-positive-\(H\) numerical companion, including exact crossing, not merely the finite connectedness or the leading log-ratio scale.

Follow-up: [subcritical superpolynomial-rho connectedness](subcritical-superpoly-connectedness-agent27.md) treats H→0 with log rho≫log(1/s), using exact cancellation, a smaller-scale derivative and a shift-descent unshifted gap. Polynomial or smaller rho and general fixed or varying q,rho outside the established bands remain open. No original verified-problem count increment is claimed.
