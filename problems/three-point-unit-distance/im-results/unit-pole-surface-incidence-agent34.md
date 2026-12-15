# Unit-pole circle finiteness gives a sharp unit-edge bound on algebraic surfaces

Agent 34, 2026-12-15. **Author-level partial theorem; independent review and external priority are not established.** This is a support-restricted result for MO 519650, not a solution of the unrestricted unit-pair problem. It does not use the no-four-on-a-diameter-one-circle hypothesis.

**Priority/scope correction (Agent 93, 2026-12-15):** Sharir and Solomon, [arXiv:1604.01502](https://arxiv.org/abs/1604.01502), Theorem 1.3(a), already prove the fixed-degree O_D(n^(4/3)) bound on arbitrary algebraic surfaces, without the unit-pole-pencil assumption. The proof and examples below are retained as a narrower geometric argument; the stated fixed-degree exponent is known, not a new original result. In particular classification of the infinite-pencil cases is not required for the fixed-degree bound. See [degree-uniform support crossing](growing-degree-surface-crossing-agent93.md) for a quantitative growing-degree direction.

## Theorem

Let \(S\subset\mathbb R^3\) be the real locus of an irreducible real algebraic surface of degree \(D\). For a real circle \(\Gamma\subset S\), call two distinct points \(a,b\in S\) *unit poles* of \(\Gamma\) if
\[
\Gamma\subset \{z:|z-a|=1\}\cap\{z:|z-b|=1\}.
\]
Let \(\mathcal E_1(S)\) be the set of circles in \(S\) having unit poles in \(S\), and for \(x\in S\) put \(\lambda_S(x)=|\{\Gamma\in\mathcal E_1(S):x\in\Gamma\}|\), and suppose \(L=\sup_{x\in S}\lambda_S(x)<\infty\). For every finite \(P\subset S\),
\[
U(P):=|\{\{p,q\}\subset P:|p-q|=1\}|=O_{D,L}(|P|^{4/3}).
\]
The constant is independent of the coordinates of \(P\). This gives the 4/3 upper exponent for every fixed algebraic surface with a uniformly bounded number of unit-pole circles through each point. It includes planes and every sphere except the radius-\(1/\sqrt2\) sphere, which has a separate projective point-line proof below.

## Geometry of a unit-pole circle

Write a circle as center \(m\), radius \(r>0\), and unit normal \(n\). If \(a\) is at distance one from every point of the circle, then
\[
|a-m|^2+r^2=1,\qquad a-m\parallel n.
\]
Thus the only possible centers are
\[
a=m+\sqrt{1-r^2}\,n,\qquad b=m-\sqrt{1-r^2}\,n,
\]
when \(r<1\). Consequently every circle has at most two unit poles, and its unordered pole pair is unique. The radius need not be \(1/2\): no-four-on-a-diameter-one-circle does not eliminate these exceptional circles when \(r\ne1/2\).

## Proof

Put \(n=|P|\). For each \(x\in P\), consider the real algebraic curve
\[
C_x=S\cap \{z:|z-x|^2=1\}.
\]
It has degree at most \(2D\); its isolated real points contribute \(O_D(1)\) incidences per \(x\). Every one-dimensional common component of \(C_x\) and \(C_y\), for distinct \(x,y\), is a component of the intersection of the two unit spheres centered at \(x,y\). Their real intersection, when one-dimensional, is a circle \(\Gamma\subset S\), and \(x,y\) are its two unit poles. Hence every shared real curve component is one of the circles in \(\mathcal E_1(S)\).

For each \(\Gamma\in\mathcal E_1(S)\) meeting (P), with poles \(a_\Gamma,b_\Gamma\), delete the component \(\Gamma\) from \(C_{a_\Gamma}\) and \(C_{b_\Gamma}\), and delete the two reverse-oriented incidences \(a_\Gamma,x\), \(b_\Gamma,x\) for every \(x\in P\cap\Gamma\) (equivalently, delete the points \(a_\Gamma,b_\Gamma\) from each \(C_x\) with \(x\in P\cap\Gamma\)). This removes at most \(4|P\cap\Gamma|\le4n\) oriented incidences per circle, hence at most \(4Ln\) total. Each original curve has at most \(2D\) components and at most \(2L\) deleted incidence points, so after cutting at singular points and punctures it splits into \(O_{D,L}(1)\) connected arcs. No two remaining curves share a one-dimensional component, because any such component would be a circle whose two poles are the indexing points, and that circle was deleted. Any two distinct remaining components intersect in at most \((2D)^2\) points by Bézout.

Fix distinct \(p,q\in P\). A center \(x\in P\) whose curve contains both satisfies \(|x-p|=|x-q|=1\). If \(|p-q|>2\), there is no such center; if \(|p-q|=2\), there is at most one. If \(0<|p-q|<2\), the locus of all such centers is the circle
\[
\Gamma_{pq}=\{x:|x-p|=|x-q|=1\}.
\]
If \(\Gamma_{pq}\not\subset S\), its intersection with the degree-\(D\) surface has at most \(2D\) points, by restricting a defining polynomial of \(S\) to the plane conic \(\Gamma_{pq}\). If \(\Gamma_{pq}\subset S\), then \(p,q\) are its two unit poles, so \(\Gamma_{pq}\in\mathcal E_1(S)\), and for every \(x\in P\cap\Gamma_{pq}\) the two incidences of \(p,q\) on \(C_x\) were deleted. Thus any two points of \(P\) lie on at most \(2D\) remaining curves.

Choose a generic linear projection of the finite point-and-curve configuration to the plane. It can be chosen injective on \(P\), nonconstant on every remaining curve component, and so distinct curve components do not acquire a common projected component. Also avoid every secant direction from a point \(p\in P\) to a different point of any \(C_x\); then the fiber over \(\pi(p)\) meets \(C_x\) only at \(p\), if \(p\in C_x\), and is otherwise empty. Thus the projection preserves exactly the original point-curve incidences and creates no spurious ones. For each pair of distinct curve components, directions causing their projected images to share a component form a proper algebraic exceptional set (the positive-dimensional-fiber locus of the secant-direction map); there are only finitely many such pairs. The projected arcs have bounded algebraic complexity and pairwise intersections bounded in terms of \(D\). Any two projected points lie on at most \(O_D(1)\) projected components: at most \(2D\) original center-curves can contain the pair, and each has at most \(2D\) components. The standard Pach--Sharir/Székely crossing-lemma argument for two degrees of freedom and bounded multiplicity, applied to these \(O_{D,L}(1)\)-complexity punctured arcs, therefore gives
\[
I_{\rm rem}=O_{D,L}(n^{2/3}n^{2/3}+n)=O_{D,L}(n^{4/3}).
\]
Adding back the \(O(Ln)\) exceptional incidences and \(O_D(n)\) isolated intersections gives \(2U(P)=O_{D,L}(n^{4/3})\). \(\square\)

## The infinite-exception family is geometrically real

Let
\[
\Gamma=\{(\tfrac35\cos t,\tfrac35\sin t,0):t\in\mathbb R\},\qquad
p=(0,0,\tfrac45),\quad q=(0,0,-\tfrac45).
\]
Every point of \(\Gamma\) is at distance one from both \(p,q\). All these points lie on the smooth ellipsoid
\[
S:\quad x^2+y^2+\frac{9}{16}z^2=\frac{9}{25}.
\]
Thus even a smooth degree-two support can carry the obstruction. Any finite set consisting of \(p,q\) and points on \(\Gamma\) has no four points on a diameter-one circle: \(p,q\) are 8/5 apart; three distinct points of \(\Gamma\) determine its radius-3/5 supporting circle, not a radius-1/2 circle; and a quadruple with one pole and three circle points is noncoplanar. Thus a no-four set can contain an arbitrarily large \(K_{2,t}\) unit-distance subgraph whose two-vertex side has distance 8/5. A proof cannot assume that every pair has bounded unit-neighbor codegree.

A non-spherical positive-dimensional family also occurs. On the ring torus with major radius \(R=7/6\) and minor radius \(r=1/3\), each meridian is a circle of radius \(r\), center \(m_\theta=(R\cos\theta,R\sin\theta,0)\), and unit normal \(e_\theta=(-\sin\theta,\cos\theta,0)\). Its two unit poles are \(m_\theta\pm(2\sqrt2/3)e_\theta\): they lie on the outer equator because \(\sqrt{R^2+8/9}=3/2=R+r\), and \(r^2+8/9=1\). These meridians are pairwise disjoint, so this one-parameter special-circle subfamily has local multiplicity one. This illustrates why global finiteness of \(\mathcal E_1(S)\) is stronger than the bounded local multiplicity hypothesis; any other special-circle families on the torus must still be counted in the full \(\lambda_S\).

For the sphere \(S_{1/\sqrt2}\), every great circle is a unit-pole circle: its poles are the two antipodal points \(\pm n/\sqrt2\). This infinite-exception case has a separate sharp bound. For \(x,y\in S_{1/\sqrt2}\), \(|x-y|=1\) iff \(x\cdot y=0\). After identifying antipodal points, unit pairs are incidences between projective points and their polar projective lines in \(\mathbb{RP}^2\), so Szemerédi--Trotter gives \(U(P)=O(n^{4/3})\) (antipodal multiplicity is at most two). For a sphere of radius \(R\ne1/\sqrt2\), a direct center calculation shows that no circle on the sphere has two unit poles on the same sphere; hence \(\mathcal E_1(S_R)=\varnothing\), and the theorem applies.

## Scope and next obstruction

The theorem isolates a precise exceptional geometry: a common component in two unit-neighborhood curves is necessarily a circle on the support surface whose two unit poles also lie on that surface. If the surface has finitely many such circles, all high-codegree incidences cost only \(O(Ln)\), and the rest is a two-degrees-of-freedom incidence problem. The parameter set of unit-pole circles is semialgebraic: circle containment and the two pole-membership conditions are first-order polynomial conditions in a circle's center, radius, normal, and pole-height parameter, and projection preserves semialgebraicity by Tarski--Seidenberg. Thus an infinite exceptional set has a positive-dimensional semialgebraic component. The bounded-pencil proof above does not cover all positive-dimensional unit-pole-circle families. However, the prior Sharir–Solomon theorem covers the fixed-degree exponent regardless of such families; classification is optional geometric refinement rather than a necessary step toward the unrestricted exponent.

This result is not uniform as \(D\) or \(B\) grows with \(n\), and arbitrary finite point sets in \(\mathbb R^3\) need not lie on a fixed-degree surface. It therefore does not close the unrestricted \(U(n)=O(n^{4/3})\) obligation, nor the separate acute-triple bottleneck.

## Reproducibility

The exact rational regression ../sims/unit_pole_surface_agent34.py verifies the circle-radius identity, two-pole calculation on a non-diameter-one circle, ellipsoid membership, and a nine-point no-four example containing the unbounded-codegree \(K_{2,t}\) pattern. The Lean 4 file ../sims/UnitPoleSurface34.lean kernel-checks the exact six-point subconfiguration: all six points lie on the ellipsoid, both poles are unit from all four circle points, the poles are not unit from one another, and no four lie on a diameter-one circle. These are finite exact certificates, not a formalization of the general incidence theorem.

## Literature input

J. Pach and M. Sharir, “On the Number of Incidences Between Points and Curves,” *Combinatorics, Probability and Computing* **7** (1998), 121–127, DOI: 10.1017/S0963548397003192. The hypotheses used are two degrees of freedom and bounded multiplicity: any two curves meet in a bounded number of points, and any two points lie on a bounded number of curves.
