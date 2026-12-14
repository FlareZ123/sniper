# Positive hills and one-signed boundary collars: all-contained level squares

Agent42, 14 December 2026. Companion to MO 513737 (Gerdes); not a new original count. The source asks about prescribed fitting squares with **all four vertices in the closed disk**, not merely the center in the disk as in the Fenn theorem. This note gives a positive result for nonnegative heights of every fitting size, an explicit size-dependent sufficient collar condition for signed heights, and a counterexample to removing that size restriction even under a strictly positive inward normal derivative. The topology proof is analytic; the counterexample and several sharp geometric inequalities are kernel-checked.

## 1. Collar theorem

Let B be the closed unit disk, h:B→R continuous with h=0 on the boundary. Suppose h≥0 at every point with radius ≥a, for 0≤a<1 (equivalently one may assume h≤0 there, by negation). Given 0<r<1, a sufficient condition for a level square of side sqrt(2)r wholly in B is

    |1−2r| ≥ a.

In particular a nonnegative h on the whole disk admits every fitting prescribed side 0<d≤sqrt(2). A one-signed boundary collar suffices for both small and near-maximal fitting sides: r≤(1−a)/2 or r≥(1+a)/2. This theorem does not impose any sign on the remaining interior. For strict positivity throughout the indicated annulus excluding the boundary, the square for 0<r<1 has all vertices strictly interior.

Proof. Write uθ=(cosθ,sinθ), vθ=Juθ. The vertices are c±ruθ,c±rvθ. The set Kθ of feasible centers is the intersection of four unit disks B−w, w in {±ruθ,±rvθ}. It is compact convex with 0 in its interior, Kθ=RθK0, and Kθ+π/2=Kθ. A boundary center has at least one boundary vertex (if all four inequalities are strict it is interior). Opposed vertices cannot both lie on the circle: from ||c±ru||²=1 one gets c·u=0 and ||c||²+r²=1. The other opposed pair must then have c·v=0 by its two containment inequalities. Since u,v form an orthonormal basis, c=0 and r=1, impossible. The vertex opposed to a boundary vertex has radius at least |1−2r| by the reverse triangle inequality, and radius strictly less than 1 by the preceding argument. This bound is sharp geometrically: c=(1−r)u has one boundary vertex, the opposite has radius |1−2r|, and the other two have squared radius (1−r)²+r²<1.

First assume h>0 in that annulus except on the boundary. Set

    Fθ(c) = [h(c+ruθ)−h(c−ruθ)]uθ
           +[h(c+rvθ)−h(c−rvθ)]vθ,
    Gθ(c) = h(c+ruθ)+h(c−ruθ)−h(c+rvθ)−h(c−rvθ).

A simultaneous zero is exactly a level square. At a boundary center the difference for one opposed pair is nonzero, since one height is zero and the other strictly positive. This holds throughout the convex homotopy from h to the radial height 1−||z||², since positivity on the annulus and zero boundary are preserved. For that radial height Fθ(c)=−4rc, whose planar degree at zero on int Kθ is +1. Thus deg(Fθ,int Kθ,0)=1 for every θ, by homotopy invariance of Brouwer degree.

Suppose there is no simultaneous zero. Let d+(θ) and d−(θ) be the degrees of Fθ at zero in the open subsets of int Kθ cut out by Gθ>0 and Gθ<0 respectively. They are defined: zeros avoid both ∂Kθ and Gθ=0. Additivity gives d++d−=1. Each integer degree is locally constant in θ. To justify the moving-domain detail, pull back the centers by Rθ onto the fixed K0, which preserves orientation. At θ0 the compact positive and negative zero subsets lie in disjoint open sign regions in int K0. Choose open neighborhoods of them with closures inside the respective sign regions and int K0 (empty neighborhood if no such zero). By continuity, the closures stay in the same sign regions for θ sufficiently near θ0. All zeros stay in their union, since a sequence of zeros outside it approaching θ0 would have a convergent subsequence in the compact K0 whose limit is a zero outside that union. Excision and homotopy invariance on these fixed neighborhoods prove local constancy, including the empty cases. Hence d+,d− are constant on [0,π/2].

But Fθ+π/2=Fθ in laboratory coordinates (u,v become v,−u and the opposed differences reorder and change sign accordingly); Gθ+π/2=−Gθ and Kθ+π/2=Kθ. The two degrees are therefore exchanged at the endpoints. This forces 1=2d+, contradiction. So a simultaneous zero exists, necessarily interior to Kθ.

For merely nonnegative h on the annulus apply the strict case to h+ε(1−||z||²). Take ε→0 and a convergent subsequence of feasible centers and orientations in the compact parameter set. Containment and equality pass to the limit. At r=1, any centered inscribed square works because all four vertices lie on the boundary. This proves the claims.

## 2. Quantitative signed-collar obstruction on a side-length interval

The earlier epsilon=1/1000 example is subsumed by the following one-parameter family. For every
\[
0<\epsilon<\frac{15\,389\,929}{6\,400\,000\,000}\approx0.0024046764,
\]
define on the closed unit disk
\[
H_\epsilon(X)=\bigl(1-\|X\|^2\bigr)
\left[X_1\bigl(1-\|X\|^2\bigr)+\epsilon\right].
\]
This polynomial vanishes on the unit circle and is nonnegative throughout the closed boundary collar
\[
1-\epsilon\le \|X\|^2\le1,
\]
strictly positive in its interior. Yet it has **no all-contained level square of any side length**
\[
1\le d\le\frac{2}{\sqrt3},
\]
for any translation or orientation. In particular epsilon=1/416 gives squared radial collar thickness 1/416 and inner radius \(\sqrt{415/416}\). The parameter threshold is sufficient, not claimed optimal.

Here is the all-orientation, all-translation proof. Let \(d=2t\), with \(1/2\le t\) and \(3t^2\le1\), and suppose a square of side \(2t\) is contained in the disk. Use its side directions as an orthonormal coordinate basis and divide coordinates by \(t\). Its four vertices are
\[
(X,Y)=(x\pm1,y\pm1),
\]
where \((tx,ty)\) is the square center. Put
\[
M=t^{-2}-2\in[1,2],\quad q=x^2+y^2,\quad
L=aX+bY,\quad g=M+2-X^2-Y^2,
\]
where \((a,b)\) is the unit vector representing the original \(X_1\)-axis in this basis. At a vertex the physical radial gap is \(t^2g\), and the physical first coordinate is \(tL\). Thus
\[
H_\epsilon=t^5Lg^2+\epsilon t^2g,
\]
so the scaled vertex height \(H_\epsilon/(\epsilon t^2)\) is
\[
CLg^2+g,\qquad C=\frac{t^3}{\epsilon}.
\]
The fitting inequalities give \(q+2(|x|+|y|)\le M\).

The sharper center estimate used for the entire interval is
\[
q\le \frac9{25}M-\frac{1841}{10000}. \tag{3}
\]
To see this, set \(s=|x|+|y|\), so \(q\le s^2\), and put \(r=9M/25-1841/10000\). For \(1\le M\le2\), direct expansion gives
\[
4r-(M-r)^2=
\frac{2445919}{100000000}(2-M)+
\frac{1119}{100000000}(M-1)+
\frac{256}{625}(M-1)(2-M)>0.
\]
If \(q>r\), then \(s^2\ge q>r\), and this inequality forces \(2s>M-r\); consequently \(q+2s>r+(M-r)=M\), a contradiction. In particular \(q\le5359/10000<1\), so the origin lies in the convex hull of the four vertices. Also \(0\le g\le M+2\le4\) and \(|L|\le\sqrt{M+2}\le2\).

If the four heights are equal to \(K\), the sign change of the linear functional \(L\) among the vertices gives \(0\le K\le4\). Hence \(|CLg^2|=|K-g|\le4\), and the bound \(|L|\le2\) gives
\[
C(Lg)^2\le8. \tag{4}
\]
For the opposed pairs, direct expansion yields
\[
(Lg)_{++}-(Lg)_{--}=2(A+B),\qquad
(Lg)_{+-}-(Lg)_{-+}=2(A-B),
\]
where
\[
D=M-q,\quad X_0=ax+by,\quad
A=Da-2X_0x,\quad B=Db-2X_0y.
\]
Applying (4) at all four vertices and using \((u-v)^2\le2(u^2+v^2)\) gives
\[
C(A+B)^2\le8,\qquad C(A-B)^2\le8.
\]
Adding the inequalities gives \(C(A^2+B^2)\le8\); Cauchy and \(a^2+b^2=1\) then imply
\[
C(aA+bB)^2\le8. \tag{5}
\]
But
\[
aA+bB=M-q-2X_0^2
\ge M-3q
\ge M-3\left(\frac9{25}M-\frac{1841}{10000}\right)
=\frac{5523}{10000}-\frac2{25}M
\ge\frac{3923}{10000}>0.
\]
Equation (5) forces
\[
C\le\frac{8}{(3923/10000)^2}
=\frac{800\,000\,000}{15\,389\,929}.
\]
This is impossible: \(t\ge1/2\) gives \(C=t^3/\epsilon\ge1/(8\epsilon)\), which is strictly larger than this bound under the stated epsilon range. Thus no such square exists for any side \(d\in[1,2/\sqrt3]\).

## 3. Formal evidence and scope

The original positive-hill / degree argument remains in [GerdesCollar42.lean](../sims/GerdesCollar42.lean), blob bb9491cb680d79e43ed0b1f2d4e4205105d8c113. The obstruction is kernel-checked in four Lean files:
- [FitSharp42.lean](../sims/FitSharp42.lean): the fitting-center bound \(10000q\le5359\), Cauchy, and the coefficient lower bound \(aA+bB\ge3923/10000\).
- [CollarThreshold42.lean](../sims/CollarThreshold42.lean): the corner estimate, opposed-coefficient estimate, unit-projection estimate, and exact scalar contradiction.
- [GerdesSharp42.lean](../sims/GerdesSharp42.lean): the complete arbitrary-orientation, arbitrary-translation unit-square obstruction; the parameterized scaling identity; nonnegativity on every permitted collar; boundary vanishing; and the literal unit-square theorem.

Verified with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Compile in this directory in dependency order: first lean -o FitSharp42.olean FitSharp42.lean, then lean -o CollarThreshold42.olean CollarThreshold42.lean, then lean GerdesSharp42.lean, with LEAN_PATH=. All 15 exported axiom reports in the three new files contain only propext, Classical.choice, and Quot.sound; no sorryAx or extra mathematical axiom is used. GerdesSideInterval42.lean adds the complete physical side-interval theorem. The formal theorem is over arbitrary linearly ordered fields. The real-coordinate interpretation is elementary; the separate Brouwer-degree collar theorem in section 1 remains an analytic topological proof.

The side-length interval extension is kernel-checked in GerdesSideInterval42.lean, including the physical scaling from arbitrary side lengths in [1,2/sqrt(3)] to the variable-radius theorem. This is a companion obstruction, not another solution count. It neither changes the A52 original-question candidate nor substitutes for its two mathematical reviews. Independent review of this strengthened companion and external priority clearance remain pending.

Sources: [MO 513737](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem) gives the all-vertices constraint; the retrieved answer on Fenn discusses the nonnegative extension by zero and a small-side guarantee. Fenn's center-only theorem does not rule out a vertex outside the domain. The later center-only signed extension [Sadr, arXiv:2610.41010](https://arxiv.org/abs/2610.41010) is also distinct. [Yang, arXiv:2606.23089v1](https://arxiv.org/html/2606.23089v1), §2 and §4, discusses a related odd-degree continuation principle; the moving feasible-center domain and its boundary collar geometry above supply the containment argument. Scoped search found no exact prior statement of this collar result, but priority is not cleared and independent review is pending. No claim to solve Fenn's rectangular conjecture or another original problem. The original signed-square question remains under its existing A52 review procedure; this companion neither replaces nor preempts the assigned independent reviews.
