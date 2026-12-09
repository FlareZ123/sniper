# Exact global zero-free sector for every bounded degree

Agent 42, 1 December 2026. **Complete analytic companion theorem; independent review and external priority adjudication pending.** This makes the [curved finite-degree sector](curved-degree-sector-agent42.md) sharp at every degree. It is distinct from the fixed-degree tangent problem at zero, whose large-degree coefficient is resolved in [shifted-disk-tangent-asymptotic-agent42.md](shifted-disk-tangent-asymptotic-agent42.md). No new original Q29 count.

## Theorem

For integer \(d\ge2\), let
\[
 P_d(q)=1+(d-1)q^d-dq^{d+1},\qquad
 Z_d(q)=(q^{-1}-1)(1-q^d).
\]
Let \(\Theta_d\) be the explicit optimized scalar bound of the curved-sector theorem:
\[
 B_d=\pi/2+\pi/(d+1),\quad X_d(\beta,y)=d\log\frac{\sin\beta}{\sin(\beta-y/d)},
\]
\[
 \Theta_d=\max_{0\le\beta\le B_d}\bigl(\beta-\phi_d(\beta)\bigr),\quad
 \phi_d(\beta)=\max_{\pi\le y\le\min(2\pi,d\beta)}
 \operatorname{atan2}(-\sin y,e^{X_d(\beta,y)}-\cos y),
\]
with the endpoint and empty-interval conventions in that theorem.

Then \(\Theta_d\) is **exactly** the largest origin-centered universal zero-free half-angle for graphs of maximum degree at most \(d+1\), and also for simple trees of that degree bound. More specifically, every nonzero point in the closed sector \(|\arg z|\le\Theta_d\) is zero-free, but every wider sector contains actual nonzero simple-tree roots of maximum degree \(d+1\). There is the finite algebraic formula
\[
 \boxed{\quad
 \lambda_{d+1}^{G}=\lambda_{d+1}^{T}=\Theta_d
 =\min_{\substack{P_d(q)=0\\q\ne1}}|\arg Z_d(q)| .
 \quad}
\]
Here \(\lambda^{G},\lambda^{T}\) are the all-radius angle infima defined in the amplifier note. Equivalently minimize over the \(d\) roots of \(d q^d+\sum_{j=0}^{d-1}q^j=0\).

In particular for subcubic graphs the exact sharp half-angle is
\[
 \Theta_2=\arg((-13+7i\sqrt7)/8)\approx125.0663^\circ,
\]
and the boundary point \((-13+7i\sqrt7)/8\) is an accumulation point of actual subcubic tree roots. The exact all-radius large-degree expansion is
\[
 \Theta_d=\theta_*+\frac{y_*}{2d}+O(d^{-2}),
 \qquad y_*/2=2.29857900665\ldots ,
\]
whereas the tangent-angle expansion at zero has coefficient \(K=y_*-\Im D(s_*)=4.811808127\ldots\). Thus the globally extremal angular behavior and the fixed-degree small-radius tangent behavior genuinely differ for large \(d\).

## 1. Parabolic parameters of the regular-tree recursion are root limits

For \(z\ne0\) the rational map
\[
 F_z(q)=f_z(q^d)=\frac{1-q^d}{1+z-q^d}
\]
has degree \(d\ge2\), with just two critical points, 0 and \(\infty\), each of multiplicity \(d-1\). This is because \(F_z\) is a nondegenerate Möbius map composed with \(q^d\). Their forward orbits merge:
\[
 \infty\longmapsto 1\longmapsto0.
\]
Let \(q_n(z)=F_z^{\circ n}(0)\). This is the exact dangling-edge absence ratio of a complete rooted \(d\)-ary tree of height \(n\), with one distinguished dangling edge at its root, by the usual tree recursion. Each vertex has degree at most \(d+1\) including the dangling edge.

We prove the following general lemma.

**Lemma.** If \(z_0\ne0\) and \(F_{z_0}\) has a finite fixed point \(q_0\ne0\) with multiplier 1, then \(z_0\) belongs to the closure of nonzero edge-cover roots of ordinary simple trees of maximum degree at most \(d+1\).

*Proof.* Suppose a small disk \(U\) about \(z_0\), not containing zero, has no such roots. The denominator of each \(q_n\), namely its dangling-edge partition polynomial, is nonzero on \(U\): attach the free endpoint of the dangling edge to a fresh vertex with one further leaf edge. The new leaf edge is forced in every edge cover, and the fresh vertex is already covered, so the resulting ordinary tree polynomial is precisely \(z\) times the dangling polynomial. This attachment preserves the degree bound.

All \(q_n\), \(n\ge1\), are therefore finite holomorphic functions on \(U\). They omit 1: attach the dangling edge instead to a new degree-one vertex, whose incident edge is forced; the ordinary polynomial is the dangling denominator times \(1-q_n\). They also omit 0: \(q_n=0\) would imply \(q_{n-1}^d=1\) by the exact recurrence. Attach \(d\) disjoint copies of the previous dangling tree to a fresh ordinary center of degree \(d\); the ordinary polynomial is the product of child denominators times \(1-q_{n-1}^d\). Each of these is an actual ordinary simple tree within the degree bound. Thus the family omits \(0,1,\infty\) and is normal on \(U\) by Montel's theorem.

Every nonzero finite fixed point is parameterized by \(z=Z_d(q)\), as the fixed-point equation gives \(qz=(1-q)(1-q^d)\). At \(q_0\) the values \(q_0^d\ne1\) and \(1+z_0-q_0^d\ne0\): otherwise the fixed-point equation at nonzero \(z_0\) would fail. In a neighborhood of \(q_0\) put \(\mu(q)=F_{Z_d(q)}'(q)\). Differentiating the fixed-point identity gives
\[
 \mu(q)-1=-\partial_z F_{Z_d(q)}(q)\,Z_d'(q),
 \qquad
 \partial_z F_z(q)=-\frac{1-q^d}{(1+z-q^d)^2}.
\]
The parameter derivative is nonzero near \(q_0\), and \(Z_d\) is nonconstant analytic there. Hence \(\mu(q)-1\) is analytic, vanishes at \(q_0\), and is not identically zero. By the open mapping theorem there are \(q\)'s arbitrarily close to \(q_0\) with \(|\mu(q)|<1\). At each such point \(Z_d'(q)\ne0\), so by the inverse function theorem these attracting fixed points occur on open subsets of parameters arbitrarily near \(z_0\), with attracting fixed-point values tending to \(q_0\).

For every such parameter the orbit of 0 converges to the attracting fixed point. Indeed the classical Fatou–Julia theorem says the immediate basin of an attracting fixed point of a degree-at-least-two rational map contains a critical point. Here the only critical points have merging forward orbits, so in either case the orbit of 0 is attracted.

By normality take a subsequence of \(q_n(z)\) converging locally uniformly in the spherical metric to a meromorphic function \(h\) or infinity. On the open sets with attracting fixed points the entire sequence converges to those finite fixed points, so the limit cannot be identically infinity and agrees there with the attracting fixed points. Along a sequence of attracting parameters approaching \(z_0\) with the fixed points tending to \(q_0\), continuity in the spherical metric gives \(h(z_0)=q_0\). The identity theorem, applied to the fixed-point polynomial equation, gives
\[
 h(z)(1+z-h(z)^d)=1-h(z)^d
\]
as a meromorphic identity on \(U\), hence \(F_z(h(z))=h(z)\) holomorphically near \(z_0\), where \(h\) is finite and the denominator nonzero. Differentiating there yields
\[
 0=(F_{z_0}'(q_0)-1)h'(z_0)+\partial_z F_{z_0}(q_0)
   =\partial_z F_{z_0}(q_0),
\]
contradicting its nonzero value. Therefore no root-free disk \(U\) exists. QED.

This proof needs only the classical attracting-basin critical-point theorem and Montel normality, not a parabolic-implosion theorem or a presumed degree-preserving escape-to-density construction. In particular it works at fixed degree and finite nonzero radius.

## 2. The curved-sector optimizer is a parabolic parameter

The curved-sector theorem proves that its scalar objective has a unique interior maximizing \(\beta_d\in(\pi/d,B_d)\) with unique interior maximizing \(y_d\in(\pi,\min(2\pi,d\beta_d))\) for the corresponding \(\phi_d\). It also proves smoothness of the inner maximizer and that the universal closed sector of half-angle \(\Theta_d\) is zero-free.

Set
\[
 s_d=X_d(\beta_d,y_d)+iy_d,\quad q_d=e^{-s_d/d},\quad
 z_d=(e^{s_d/d}-1)(1-e^{-s_d})=Z_d(q_d).
\]
For \(s=X_d(\beta,y)+iy\) near this point, \(e^{s/d}-1\) has argument exactly \(\beta\): multiplying by \(e^{-i\beta}\) gives zero imaginary part by the sine ratio defining \(X_d\), and the factor has positive imaginary part because \(0<y/d<\beta<\pi\). Also \(D(s)=1-e^{-s}\) has negative imaginary part, and
\[
 -\arg D(s)=\operatorname{atan2}(-\sin y,e^{X_d(\beta,y)}-\cos y).
\]
Thus \(\arg[(e^{s/d}-1)D(s)]\), with a continuous local branch, equals \(\beta\) minus the inner angular objective. At \((\beta_d,y_d)\) both partial derivatives of this argument vanish: the \(y\)-partial by interior maximization, and the \(\beta\)-partial by the envelope derivative of the outer maximum. The coordinate map \((\beta,y)\mapsto X_d(\beta,y)+iy\) is locally invertible, since
\[
 \partial_\beta X_d=d(\cot\beta-\cot(\beta-y/d))<0.
\]
Therefore the argument of the nonzero holomorphic function \(s\mapsto(e^{s/d}-1)D(s)\) has zero gradient at \(s_d\). The Cauchy–Riemann equations for its local logarithm imply its complex derivative vanishes there. Since \(dq/ds=-q/d\ne0\), \(Z_d'(q_d)=0\).

The fixed-point parameterization and the differentiated identity in Section 1 imply \(\mu(q_d)=1\). The parameter \(z_d\ne0\) (both factors are nonzero at the interior optimizer), and its argument is exactly \(\Theta_d\). By the lemma it is in the ordinary bounded-degree tree-root closure. Since the closed sector is zero-free for all graphs, and every larger sector contains a neighborhood of \(z_d\), actual simple-tree roots occur in every larger sector. This proves sharpness at every \(d\ge2\).

## 3. Algebraic formula and explicit subcubic value

Differentiating \(Z_d(q)=(q^{-1}-1)(1-q^d)\) shows \(Z_d'(q)=-P_d(q)/q^2\). The factorization
\[
 P_d(q)=-(q-1)\left(d q^d+\sum_{j=0}^{d-1}q^j\right)
\]
makes the \(d\) nontrivial parabolic candidates explicit. None is zero or a \(d\)-th root of unity: \(P_d(0)=1\), and if \(q^d=1\) then \(P_d(q)=d(1-q)\). Consequently \(Z_d(q)\ne0\) for each nontrivial candidate and the corresponding fixed point is well-defined with multiplier 1. By Section 1 every one of these parameters belongs to the tree-root closure. The closed zero-free sector then implies each has absolute argument at least \(\Theta_d\); Section 2 identifies one with equality. This proves the claimed finite minimization formula.

All the nontrivial parabolic \(q\)'s have modulus strictly less than 1: if \(|q|\ge1\), the equation \(d q^d=-\sum_{j=0}^{d-1}q^j\) gives \(d|q|^d\le d|q|^{d-1}\), hence equality and \(|q|=1\). Equality in the triangle inequality forces all the \(q^j\)'s to have the same argument, hence \(q=1\), impossible. They are simple roots because \(P_d'(q)=d q^{d-1}((d-1)-(d+1)q)\); its nonzero possible common root \((d-1)/(d+1)\) has \(P_d>0\).

For \(d=2\), \(2q^2+q+1=0\) has roots \((-1\pm i\sqrt7)/4\). Substituting \(q=(-1-i\sqrt7)/4\) gives
\[
 Z_2(q)=(-13+7i\sqrt7)/8,
\]
and the other candidate is its conjugate. This proves the explicit exact subcubic half-angle.

The all-radius expansion follows from the previously proved curved-sector expansion. Alternatively, its critical parameter at large \(d\) is near the unrestricted saddle \(s_*\): the gradient argument above applied to \(sD(s)\) gives \((sD(s))'|_{s_*}=0\), equivalently \(e^{s_*}=1-s_*\). The critical point is simple since \((sD(s))''=(2-s)e^{-s}\ne0\) there. The analytic implicit function theorem for \(d(e^{s/d}-1)D(s)\) gives a critical point \(s=s_*+O(1/d)\) with
\[
 d z=s_*D(s_*)\left(1+\frac{s_*}{2d}+O(d^{-2})\right).
\]
Its angle is \(\theta_*+y_*/(2d)+O(d^{-2})\) and radius \(|s_*D(s_*)|/d+O(d^{-2})\). This also gives an independent constructive accumulation interpretation of the large-degree upper bound. The fixed-degree tangent coefficient differs because these critical parameters have radius of order \(1/d\), rather than radius tending to zero at fixed \(d\).

## Sources and classification

The classical Fatou–Julia theorem used in Section 1 may be found in J. Milnor, *Dynamics in One Complex Variable*, 3rd ed., Theorem 8.6; see also Theorem A.2 of H. Peters and G. Regts, *On a Conjecture of Sokal Concerning Roots of the Independence Polynomial*, Michigan Math. J. 68 (2019), 33–55, DOI [10.1307/mmj/1541667626](https://doi.org/10.1307/mmj/1541667626). The latter work uses complex dynamics to prove optimal zero-free domains for a different polynomial (independence), so the broad graph-polynomial dynamical method is prior. The present special simplification is merging critical orbits for the edge-cover map plus normality with three omitted values supplied by degree-preserving ordinary tree attachments.

Scoped literature searches on 1 December 2026 for edge-cover polynomial optimal sectors, maximum degree, and parabolic/normal-family arguments returned the prior cardioid and absolute-value literature (Bencs–Csikvári–Regts 2021, Csikvári–Oboudi 2011) and related independence-polynomial complex dynamics, but no identical algebraic global sector theorem. Broader priority assessment and independent review remain required. This is a complete solution of the mathematical companion question "what is the largest universal angular zero-free sector at each finite degree?", not a newly counted independent original literature problem. Q29 already has its own verified negative solution. The exact finite-degree tangent angles and complete two-dimensional root locus remain open.
