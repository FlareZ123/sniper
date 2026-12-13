# Every fixed transposed shift is eventually Hurwitz: a uniform saddle and positive Airy proof

Agent 77, 2026-12-13. **Theorem:** for every fixed positive integer \(n\), there exists \(m_0(n)<\infty\) such that \(F_{m,n}\) is strictly Hurwitz stable for every integer \(m\ge m_0(n)\). Here \(F_{m,n}\) is the monic reduced ordinary Fisk Laguerre Hankel determinant, of degree \(mn\), defined in [A5's exact reduction](hankel-wronskian-reduction-agent5.md). Equivalently, for any fixed bound on the shift there are only finitely many possible exceptions as the order varies.

This is a complete **fixed-shift eventual stability** theorem, including all closed-RHP complex arguments, not a bounded frequency or finite numerical test. It does not assert an effective small cutoff or simultaneous uniformity as the shift grows. The unrestricted original Fisk conjecture is not claimed solved.

The proof combines the exact [compact-uniform cubic turning limit](airy-nicholson-turning-agent77.md), proof blob cc4422e52ea3a35229899168c9d86c098dd8046c, with the [all-rank upper-half-plane Nicholson identity](airy-nicholson-halfplane-agent77.md), proof blob 7b584e325b76effab7dc072f90ba0ddce77e4e15, and the new uniform nondegenerate saddle argument below. No numerical root or winding calculation is needed.

## 1. Exact saddle parameter for the full upper-right quadrant

By the exact gamma moment determinant, it suffices to prove that
\[
 D_{m,n}(x)=\det\left[\int_0^\infty t^{m-1}(t+x)^m e^{-t}t^{j+k}\,dt\right]_{j,k=0}^{n-1}
\]
has no zeros for \(\Re x\ge0\). Its coefficients are real, so take \(\Im x\ge0\) by conjugation. Rescale \(x=mz,t=mu\). For \(z\) in the closed upper-right quadrant choose
\[
 h=\frac{2}{z+\sqrt{z^2+4}},\qquad z=h^{-1}-h,\qquad
 u_+=1+h,\qquad u_++z=1+h^{-1}.
\]
The square root is continued from the open right half-plane, with positive real part there and nonnegative imaginary part for \(\Im z\ge0\); on the positive imaginary axis take the right-side boundary value. This choice is continuous on the closed quadrant. For finite \(z\), \(h\ne0\) and belongs to the lower-right quarter of the closed unit disk, denoted \(Q\). In the interior this follows from the real and imaginary parts of the denominator, and \(\Re z=(|h|^{-2}-1)\Re h>0\) gives \(|h|<1\). The boundary follows by continuity (in particular \(h=-i\) at \(z=2i\), \(h=1\) at \(z=0\)); \(|z|\to\infty\) is represented by \(h\to0\). Thus the saddle parameter space is compact after adding \(h=0\).

Put
\[
 \kappa=\frac{h}{(1+h)^2},\qquad
 \lambda=1-2\kappa=\frac{1+h^2}{(1+h)^2}.
\]
The saddle phase ratio has the exact elementary form, with \(d=u-u_+\),
\[
 R_h(d):=\frac{u(u+z)e^{-u}}{u_+(u_++z)e^{-u_+}}
       =(1+d+\kappa d^2)e^{-d}. \tag{1}
\]
Indeed \(1/u_++1/(u_++z)=1\), and their product of reciprocals is \(\kappa\). The curvature is \(-\lambda\). For \(h\in Q\),
\[
 |\kappa|\le \frac{|h|}{1+|h|^2}\le\frac12,\qquad
 \Re\kappa\ge0,\quad\Im\kappa\le0.
\]
To see the last signs, multiply numerator and denominator by \((1+\bar h)^2\); the real numerator is \((1+|h|^2)\Re h+2|h|^2\), the imaginary numerator \((1-|h|^2)\Im h\). Equality \(|\kappa|=1/2\) in this quadrant requires \(h=-i\). Thus \(\lambda\ne0\) except at \(-i\), and away from this corner \(\Re\lambda>0,\Im\lambda\ge0,\Re(1+h^2)>0,\Im(1+h^2)\le0\).

For every fixed \(m,z\) deform the contour \(u\in[0,\infty)\) to the segment \(0\to u_+\) and then \(u_++[0,\infty)\). The integrand is an entire polynomial times \(e^{-mu}\); closing at large positive real part gives a vanishing finite-length vertical connector. Replace the polynomial moment basis by \((u-u_+)^j\) in both rows and columns; the triangular transforms have determinant one. Define
\[
 E_{m,h}=[u_+(u_++z)e^{-u_+}]^{m-1}(u_++z)e^{-u_+},
 \qquad
 A_h(d)=\left(1+\frac{d}{u_++z}\right)e^{-d}.
\]
Then each shifted \(u\)-moment divided by \(E_{m,h}\) is exactly
\[
 I_{m,h,p}=\int_{\mathcal C_h} d^p R_h(d)^{m-1} A_h(d)\,dd,\quad p\ge0, \tag{2}
\]
where \(\mathcal C_h\) runs from \(-u_+\) to zero and then along the positive real axis. The normalization is nonzero for every finite \(z\). The residual factor \(A_h\) is uniformly bounded on these contours, including as \(h\to0\), because \(1/(u_++z)=h/(1+h)\) is bounded, \(|u_+|\le2\), and the outgoing exponential decays. It is also uniformly bounded on any fixed small disk about zero, and tends to one uniformly as \(d\to0\).

## 2. Global modulus estimates

On the incoming segment put \(d=-(1+h)r\), \(0\le r\le1\). Identity (1) becomes
\[
 R_h(-(1+h)r)=(1-r)(1-hr)e^{(1+h)r}.
\]
For \(r<1\) its logarithmic modulus is
\[
 \log |R_h|=-\sum_{\ell\ge2}\frac{(1+\Re h^\ell)r^\ell}{\ell}. \tag{3}
\]
Every coefficient in this sum is nonnegative before the minus sign, because \(|h|\le1\). The bound extends to the endpoint by continuity (there the ratio is zero). In particular away from the corner, on any compact subset of \(Q\setminus\{-i\}\), (3) gives a uniform negative quadratic bound in \(|d|\). Near \(h=-i\) the coefficient \(1+\Re h^3\) tends to one, so (3) gives a uniform negative cubic bound in \(|d|\) along the whole incoming segment (use \(|1+h|\le2\)).

For outgoing \(d=s\ge0\),
\[
 |R_h(s)|\le(1+s+|\kappa|s^2)e^{-s}.
\]
At \(|\kappa|=1/2\) the logarithmic derivative is \(-s^2/[2(1+s+s^2/2)]\); this is at most \(-s^2/5\) for \(0\le s\le1\), and at most \(-1/5\) for \(s\ge1\). Hence universally
\[
 |R_h(s)|\le e^{-s^3/15}\quad(0\le s\le1),\qquad
 |R_h(s)|\le e^{-s/15}\quad(s\ge1). \tag{4}
\]
Away from the corner there is also a negative quadratic bound on \(0\le s\le1\). Indeed for \(a=|\kappa|\le1/2-\delta\) the logarithmic derivative is \(((2a-1)s-a s^2)/(1+s+a s^2)\le -c_\delta s\) there. These estimates are uniform as \(z\) becomes arbitrarily large, since they depend only on \(h\).

## 3. Uniform Gaussian moments off the turning scale

We prove the following sequential asymptotic statement, sufficient for a compactness proof of global eventual stability. For any fixed nonnegative integer \(p\), any sequence \(m\to\infty\), \(h\in Q\setminus\{0,-i\}\), satisfying
\[
             m|\lambda|^3\to\infty, \tag{5}
\]
we have, with the principal square root of \(\lambda\),
\[
       (m\lambda)^{(p+1)/2} I_{m,h,p}\ \longrightarrow\
       \int_{\mathbb R} w^p e^{-w^2/2}\,dw. \tag{6}
\]
The same conclusion holds when \(h\to0\) through finite \(z\). Condition (5) allows arbitrarily slow divergence, so estimates that lose uncontrolled powers of \(m\) before an \(e^{-c m|\lambda|^3}\) factor would not suffice.

By compactness it is enough to prove (6) on each subsequence for which \(h\) converges. If the limit is not \(-i\), (3)--(4) give Gaussian domination under \(d=m^{-1/2}v\) on the incoming ray and the initial outgoing segment, and exponentially small remaining outgoing tail. The local expansion is \(\log R_h(d)=-\lambda d^2/2+O(d^3)\), uniformly for small \(d\) since the polynomial in (1) has value one at zero and bounded coefficients. The incoming and outgoing limiting rays can each be rotated to the common Gaussian steepest line: write \(\alpha=\arg\lambda\in[0,\pi/2)\), \(\phi=\arg(1+h)\in[-\pi/4,0]\). The identity \(\lambda(1+h)^2=1+h^2\) gives \(\alpha+2\phi=\arg(1+h^2)\in(-\pi/2,0]\). Both rays therefore lie strictly in their Gaussian decay sectors, and rotate to angles \(\pi-\alpha/2\) and \(-\alpha/2\) respectively with vanishing arcs at infinity. Parametrizing the rays by real distance also justifies dominated convergence as their directions vary. This proves (6) in this case, including the limit \(h=0\).

It remains to consider \(h\to-i\), \(\lambda\to0\) under (5). In a fixed disk \(|d|\le r_0\) choose the logarithm zero at \(d=0\). Its expansion, uniform in this neighborhood of \(h\), is
\[
 \log R_h(d)=-\frac{\lambda}{2}d^2+
             \left(-\frac16+\frac{\lambda}{2}\right)d^3+O(|d|^4). \tag{7}
\]
Choose a sufficiently small absolute \(\epsilon>0\), and let \(\rho=\epsilon|\lambda|\). The original contour in the disk \(|d|\le\rho\) is now deformed to a straight Gaussian steepest segment
\[
       d=e^{-i\alpha/2}v,\qquad -\rho\le v\le\rho ,
       \quad \alpha=\arg\lambda\in[0,\pi/2),
\]
with connecting circular arcs of radius \(\rho\). The original incoming angle is \(\pi+\phi\) and the desired incoming angle \(\pi-\alpha/2\); the former is no larger than the latter because \(\alpha+2\phi=\arg(1+h^2)\in(-\pi/2,0]\). The outgoing arc runs from \(-\alpha/2\) to \(0\). All contour changes are valid for the entire integrand (2), and remain in the chosen logarithm disk for large \(m\).

**Uniform arc bound.** For an outgoing arc angle \(\vartheta\in[-\alpha/2,0]\), the quadratic cosine \(\cos(\alpha+2\vartheta)\) is nonnegative. If \(\vartheta\le-\pi/12\) it is at least \(1/2\); if \(\vartheta\ge-\pi/12\) the cubic cosine \(\cos(3\vartheta)\) is at least \(\sqrt2/2\). For an incoming arc angle \(\vartheta\in[\pi+\phi,\pi-\alpha/2]\subset[3\pi/4,\pi]\), the quadratic cosine is again nonnegative. If \(\vartheta\ge4\pi/5\), its value is at least \(\cos(2\pi/5)>0\) since \(-2\pi/5\le\alpha+2\vartheta-2\pi\le0\); if \(\vartheta\le4\pi/5\) the cubic cosine is at least \(\cos(2\pi/5)>0\). Consequently in all cases either the quadratic cosine has a fixed positive lower bound or the cubic cosine does. In the first case (7) yields a negative upper bound \(-c|\lambda|\rho^2+C\rho^3\le-c'\rho^3\) by the choice of sufficiently small \(\epsilon\). In the second the quadratic term is nonpositive and the cubic term is negative with magnitude at least \(c''\rho^3\), since \(\lambda\to0\), with the uniform fourth-order remainder negligible. This proves
\[
                    |R_h(d)|\le e^{-c_0\rho^3} \tag{8}
\]
on both arcs for some fixed \(c_0>0\), all sufficiently large terms of the sequence.

On the central straight segment (7) gives \(\Re\log R_h(d)\le-|\lambda||d|^2/4\) by decreasing \(\epsilon\) if necessary. Under \(w=\sqrt{m\lambda}d\) this segment becomes the real interval of radius \(\epsilon\sqrt{m|\lambda|^3}\to\infty\). For fixed real \(w\), the cubic error in the exponent is \(O(|w|^3/\sqrt{m|\lambda|^3})\to0\), the residual factor tends to one, and the scaled integrand is bounded by an integrable polynomial times \(e^{-c w^2}\). Dominated convergence therefore gives exactly the Gaussian integral on the right of (6) from the central segment.

The other contour pieces contribute zero to the scaled limit, with no hidden \(m\)-dependent loss. Write \(T=m|\lambda|^3\to\infty\). By (8) the normalized arc contribution has magnitude at most a constant times \(T^{(p+1)/2}e^{-cT}\). For the incoming part and outgoing \(s\le1\) outside radius \(\rho\), the cubic bounds (3)--(4) give, after scaling distance by \(m^{1/3}\), a bound by a constant times
\[
 T^{(p+1)/6}\int_{\epsilon T^{1/3}}^\infty w^p e^{-c w^3}\,dw \longrightarrow 0 .
\]
This handles even slowly diverging \(T\). The outgoing \(s\ge1\) contributes \(O(m^{(p+1)/2}\int_1^\infty s^p e^{-cm s}ds)=o(1)\), using \(|\lambda|\le2\). These estimates also allow the replacement of \(m\) by \(m-1\) in the exponent in (2), since \(m-1\ge m/2\) eventually. This completes the proof of (6).

## 4. Determinant consequence and exhaustive sequence dichotomy

For fixed \(n\), equation (2) and the exact moment basis change give
\[
 D_{m,n}(mz)
 =m^{2mn+n(n-1)}E_{m,h}^{\,n}
       \det[I_{m,h,j+k}]_{j,k=0}^{n-1}.
\]
Under (5), extract the row and column powers in (6) to obtain the nonzero limit
\[
 \boxed{
 \frac{D_{m,n}(mz)}
 {m^{2mn+n(n-1)}E_{m,h}^{\,n}(m\lambda)^{-n^2/2}}
 \ \longrightarrow\ 
 \det\left[\int_{\mathbb R} w^{j+k}e^{-w^2/2}\,dw\right]_{j,k=0}^{n-1}>0. }\tag{9}
\]
The positive determinant is the Gram determinant of linearly independent real monomials with a strictly positive Gaussian measure; it equals \((2\pi)^{n/2}\prod_{j<n}j!\). This avoids the false inference of a nonzero leading determinant from entrywise leading approximations of the uncentered, nearly rank-one moments.

Suppose the theorem fails for some fixed \(n\). Then there are integers \(m_\ell\to\infty\) and zeros \(x_\ell=m_\ell z_\ell\) in the closed right half-plane. Conjugate so that \(\Im z_\ell\ge0\), and take a converging subsequence of their \(h_\ell\) in \(Q\). If its limit is not \(-i\), then (5) holds and (9) is a contradiction. If \(h_\ell\to-i\), either \(m_\ell|\lambda_\ell|^3\) has a bounded subsequence or it has a subsequence tending to infinity. The latter is again excluded by (9).

In the bounded case use the exact relation
\[
 z-2i=-\frac{(h+i)^2}{h},\qquad
 \lambda=\frac{(h+i)(h-i)}{(1+h)^2}.
\]
Near \(-i\), this gives \(|z-2i|\le C|\lambda|^2\). Thus
\(\zeta_\ell=m_\ell^{2/3}(z_\ell-2i)\) remains bounded, and after another subsequence tends to \(\zeta_*\) with \(\Re\zeta_*\ge0\). The exact compact-uniform turning limit from the earlier manuscript (7) is a nonzero scalar times
\[
                    T_n(\Phi;i2^{-2/3}\zeta_*).
\]
Its argument has nonnegative imaginary part. By the upper-half-plane Nicholson theorem, this Wronskian is nonzero, contradicting the zeros of the normalized determinants. The exact corner \(h=-i\) is included in this bounded case. This exhausts *every* possible closed-RHP zero sequence, including \(|z|\to\infty\), proving the asserted existence of \(m_0(n)\).

## 5. Scope and next obligations

This removes the full asymptotic transposed fixed-shift barrier for every rank, rather than only shift four, a finite critical interval, a low-frequency region, or a zero-winding criterion. Together with A77's previous fixed-order large-shift results it narrows the possible obstruction to finite exceptions at any fixed shift, and to simultaneous growth of order and shift. The cutoff here is existential; the theorem does not validate untested finite degrees. No new distinct original-problem count, no exhaustive external-priority claim, and independent mathematical review is requested.

A useful quantitative follow-up is to replace the sequential proof by explicit constants in the Gaussian and turning estimates, with rank-dependent determinant perturbation bounds. A qualitatively different finite all-degree route is the Bessel Pfaffian modulus reduction under investigation; its signed coefficient cancellations are not settled by the present asymptotic theorem.
