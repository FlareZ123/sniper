# Elimination of the exceptional forbidden projection in large odd prime powers

Agent65, 2026-12-12. **Author-level companion theorem; independent review and external priority pending.** This strengthens the arbitrary-prime-power rational-defect reduction; it is not another original-problem count.

## Theorem

Let \(K=\mathbb F_r\), \(F=\mathbb F_{r^2}\), where \(r\ge10^9\) is any odd prime power. Suppose \(A\subset F\) is a noncanonical restricted square-sum clique of size \(r-1\). Then the quadratic defect of the [rational-defect theorem](pade-defect-gap-agent65.md) (exact blob da4c8ce52808f10bcbe8d4543ad787dcfee42743) has **no exceptional forbidden direction**. At every forbidden direction the multiplicity defect is exactly \(1-QT\). Moreover \(Q\) is either the square of a nonzero \(K\)-linear form or the dual-norm form multiplied by a scalar that makes it square precisely at forbidden directions.

The no-exception branch remains open here for general prime powers. The [complete prime-range theorem](prime-nearmaximum-agent65.md) already eliminates noncanonical cliques for primes \(p\ge10^6\). The present proof does not require the prime binomial extraction used there.

## 1. Parity inversion and the low-energy branch

As before write \(d=(r+1)/2\), \(S=A\cap(-A)\), \(U=A\setminus S\), \(u=|U|\). The preceding boundary results imply \(A\) is zero-free and \(d\le u\le r-1\). The rational-defect theorem gives a nonzero quadratic \(Q\) and at most one exceptional forbidden direction. Suppose that this exception \(L_*\) exists. Then its energy estimate gives

\[
 \Delta=\sum_{L\text{ allowed}}\sum_{t\in K}
        \big(n_L(t)-n_L(-t)\big)^2\le30,
\]

where \(n_L(t)\) counts the \(U\)-points on the projection fiber \(t\), and the projection \(\pi_L=l_L:F\to K\) has kernel \(L\). The classification of a direction as allowed or forbidden is by whether its nonzero elements are squares or nonsquares in \(F\).

Let \(f=1_{U\cup(-U)}\), regarded as a binary-valued function on the affine plane. Its total mod-2 mass is zero. Define \(R_Lf(t)=\sum_{\pi_L(x)=t}f(x)\) in \(\mathbb F_2\). The exact affine incidence identity gives

\[
 f(x)=\sum_{L}R_Lf(\pi_L(x)) \quad\text{in }\mathbb F_2.       \tag{1}
\]

Indeed the right-hand side counts \(x\) on all \(r+1\) parallel classes, and every other point on exactly one, so it equals \(r f(x)+\sum_y f(y)=f(x)\).

At a good forbidden direction the rational-defect structure says that all nonzero available \(U\)-slots are double, except for one singleton of squared value \(Q(l_L)\) when \(Q(l_L)\ne0\); the origin singleton then contributes twice to \(U\cup(-U)\). Thus the parity function \(R_L f\) is nonzero only at the two values \(\pm\sqrt{Q(l_L)}\) if \(Q(l_L)\ne0\); when \(Q(l_L)=0\), it is zero everywhere. At an allowed direction \(R_Lf(t)\equiv n_L(t)-n_L(-t)\pmod2\). The number of all allowed pairs \((L,t)\) with this parity nonzero is at most \(\Delta\), since each odd integer difference contributes at least one to the energy.

Define \(g_Q\) to be the XOR of all the pairs of affine lines

\[
 l_L(x)=\pm\sqrt{Q(l_L)}
\]

over forbidden \(L\) with \(Q(l_L)\) a nonzero square (including \(L_*\) if appropriate). Square roots are taken only for nonzero squares, and the line pair is independent of the chosen projection representative. Equation (1) now reads

\[
 f=g_Q+H\circ\pi_{L_*}+E \quad\text{in }\mathbb F_2,         \tag{2}
\]

where \(H:K\to\mathbb F_2\) is an arbitrary stripe correction accounting for the actual exceptional projection, and \(E\) is the XOR of at most 30 allowed affine lines. In particular \(|\operatorname{supp}E|\le30r\).

## 2. Classification of the quadratic defect

Fix coordinates \(x=x_1+x_2 i\) on \(F\), with \(i^2=D\) a nonsquare in \(K\). The norm is \(N_0(x)=x_1^2-Dx_2^2\). If the projection is \(l(x)=Yx_1+Zx_2\), the direction vector \((-Z,Y)\) has norm \(N_l=Z^2-DY^2\). Thus \(\chi_K(N_l)=-1\) exactly on the forbidden directions.

If \(Q\) has a repeated linear factor over the algebraic closure, its unique root is defined over \(K\) and \(Q\) is a scalar times the square of a \(K\)-linear form. Since it takes nonzero square values at at least \(d-3\) forbidden directions, the scalar is square. Write \(Q=l_v^2\) for the nonzero point \(v\in F\), using \(l_v(Y,Z)=v_1Y+v_2Z\).

Otherwise \(Q\) is nondegenerate. A nondegenerate binary quadratic has projective quadratic-character sum zero: transform a split form to a scalar multiple of \(YZ\); in the nonsplit case the usual quadratic character sum on the affine chart equals minus the character of the leading coefficient, which is canceled by the point at infinity. If \(Q\) is not proportional to \(N_l\), their product is a squarefree binary quartic (the irreducible \(N_l\) has no common factor with \(Q\)). The smooth double cover of the projective line defined by its square root has genus one, so

\[
 \left|\sum_{\mathbb P^1(K)}\chi_K(N_lQ)\right|\le 2\sqrt r
\]

by Hasse–Weil. But the rational-defect theorem ensures \(Q\) takes nonzero square values on at least \(d-3\) forbidden directions. Therefore its character sum over forbidden directions is at least \(d-6\). Since its total sum is zero, the displayed sum is minus twice its sum on forbidden directions, of absolute value at least \(2(d-6)=r-11\). For \(r\ge8191\) this is impossible.

It follows that in the nondegenerate case \(Q=c N_l\) with \(\chi_K(c)=-1\), as claimed. This classification also holds in the no-exception branch.

## 3. Square defect: a dense pattern cannot be canceled by stripes

Let \(Q=l_v^2\). For every forbidden direction the two lines in \(g_Q\) are the lines through \(v\) and \(-v\) of that direction, with coincident lines canceling. Thus, away from \(v,-v\),

\[
 g_Q(x)=1_{\chi_F(x-v)=-1}+1_{\chi_F(x+v)=-1}\pmod2.
\]

For each \(x\ne v,-v\), this equals one precisely when \(\chi_F((x-v)(x+v))=-1\).

Write the affine fibers of the exceptional direction as \(x=z+tw\), \(t\in K\), where \(w\ne0\) spans \(L_*\). Put \(a=(z-v)/w\), \(b=(z+v)/w\). The relevant norm polynomial in \(t\), apart from the square scalar \(N_0(w)^2\), is

\[
 (t+a)(t+a^r)(t+b)(t+b^r).
\]

It is squarefree, with no \(K\)-roots, except possibly on at most three fibers. Indeed \(a\in K\) or \(b\in K\) occurs only on the two fibers through \(\pm v\); \(a=b\) is impossible. A cross equality \(a=b^r\) (or its conjugate) implies

\[
 z/w-(z/w)^r=v/w+(v/w)^r.
\]

The left side is anti-invariant under conjugation and the right side is invariant; odd characteristic forces both zero, so this occurs only on the central fiber through zero, if at all. On every other fiber, the degree-four character sum has absolute value at most \(3\sqrt r\) (the usual squarefree-polynomial Weil bound, also following from the genus-one double cover). Thus each of the two parity values of \(g_Q\) occurs at least \((r-3\sqrt r)/2\) times on that fiber. The stripe correction is constant there, so adding it cannot reduce the number of ones below this bound.

Consequently (2) forces

\[
 |U\cup(-U)|\ge (r-3)(r-3\sqrt r)/2-30r>2r
 \quad(r\ge8191),
\]

a contradiction. The square-defect exception is impossible already at the threshold of the rational-defect theorem.

## 4. Norm defect: the XOR of tangents is a circle

Now \(Q=cN_l\). Put \(R=-Dc\in K^*\), so

\[
 Q(Y,Z)=R(Y^2-Z^2/D).
\]

Let \(C_R=\{x:N_0(x)=R\}\). The projective completion is a nonsingular conic, and the norm fiber has \(r+1\) affine points. For a projection \(l(x)=Yx_1+Zx_2\), the two lines \(l(x)=\pm\sqrt{Q(l)}\) are precisely its \(K\)-rational tangent lines of that direction when \(Q(l)\) is square. This follows directly by differentiating \(x_1^2-Dx_2^2=R\): the tangent at \(a\) is \(a_1x_1-Da_2x_2=R\). Conversely, with \(N^*(l)=Y^2-Z^2/D\ne0\) and \(t^2=R N^*(l)\), the point
\[
 a=(tY/N^*(l),-tZ/(D N^*(l)))
\]
has norm \(R\) and tangent \(l(x)=t\).

The form \(Q\) is square precisely at forbidden directions, and never zero there. Hence the lines defining \(g_Q\) are exactly all \(r+1\) rational tangents to \(C_R\). A point on a nonsingular conic has one tangent through it; an off-conic point has zero or two rational tangents, by intersecting the conic with its polar line. (The center has none.) Therefore

\[
 g_Q=1_{C_R}\pmod2.
\]

If \(k\) is the number of stripe fibers with \(H=1\), (2) implies

\[
 kr\le 2u+(r+1)+30r\le33r-1.
\]

Thus \(k\le32\). In particular \(U\) is contained in the union of one norm circle and at most 62 affine lines. Some one of these at most 63 components \(C\) contains at least \(u/64\ge r/128\) points of \(U\), hence of \(A\). All components are geometrically irreducible and defined over \(K\).

## 5. The line/conic character sieve in arbitrary odd characteristic

For clarity, the following is the quantitative version of the character-sieve argument of the prime-range paper, without any mixed-moment step. It applies to the present line or norm-circle component in every odd characteristic.

Over the algebraic closure of \(K\), use split coordinates \(x=a,y=a^r\) on the \(K\)-plane. The irreducible affine equation of a \(K\)-line or norm circle has degree one in each variable (a \(K\)-line cannot have degree zero in one without degree zero in both, since conjugation interchanges the variables). Put \(D_C=\deg C\le2\). For each \(b\in A\) with \(-b\notin C\), consider the rational function \(f_b=(x+b)(y+b^r)\) on \(C\), defined over \(K\). Outside at most \(2D_C^2\le8\) exceptional vertical fibers (leading coefficient and resultant with the \(y\)-derivative), \(x=-b\) has a unique simple affine intersection with \(C\), and its \(y\)-coordinate differs from \(-b^r\). Thus \(f_b\) has a simple zero there. The resultant is nonzero by irreducibility and separability in \(y\); here the degree in \(y\) is one even in the smallest odd characteristic.

If at least 100 members of \(A\) satisfy \(-b\notin C\), choose nine such \(b\)'s greedily, avoiding the above exceptional fibers, prior \(b\)'s, and any fibers meeting the earlier horizontal lines \(y=-b_i^r\) on \(C\). Each earlier horizontal line excludes at most \(D_C\le2\) vertical fibers. Fewer than 100 choices are excluded at each step. Each new function has a simple zero with all prior functions finite and nonzero. This proves independence of their squareclasses in \(\overline K(C)^*/\overline K(C)^{*2}\).

The smooth projective curve obtained by adjoining the nine square roots has degree 512 over the normalization of \(C\), is geometrically irreducible by that independence, and is tamely ramified. The base has genus zero. Each function has at most \(4D_C\le8\) geometric zeros or poles, by its two linear numerator factors and poles at infinity. There are at most 72 branch points, giving genus at most \(1+256(72-2)=17921\) by Riemann–Hurwitz. Each affine point of \(A\cap C\) not among the 18 possible \(\pm b_i\) has all nine norms nonzero squares by the clique relation, and therefore has 512 distinct \(K\)-rational lifts; allowing four additional exclusions is more than sufficient for singular points (these components are actually smooth). Hasse–Weil yields

\[
 |A\cap C|\le(r+1+35842\sqrt r)/512+22<r/128
 \quad(r\ge10^9).
\]

Contradiction. Thus \(|A\setminus(-C)|\le99\). Since \(|A\cap C|\ge r/128\), Bézout forces \(C=-C\): otherwise their intersection would contain at most \(D_C^2\le4\) points rather than at least \(r/128-99\). Consequently \(|A\cap C|\ge r-100\).

If \(C\) is a line then it is now an origin line. A forbidden origin line supports at most two clique points; a square origin line with any point of \(A\) outside it supports at most \((r-1)/2\) members of \(A\), by the quadratic norm character sum along the line (irreducible quadratic with square leading coefficient, character sum \(-1\)). Thus a line of this size makes \(A\) canonical.

For a norm circle \(N_0(a)=R\ne0\), the ratio \(t=b/a\) lies in \(\mu_{r+1}\) and for \(t\ne-1\),

\[
 \chi_F(a+b)=\chi_K(R)t^d
\]

because \((1+t)^{r-1}=t^{-1}\). If \(R\) is square, distinct nonantipodal elements in opposite halves of \(\mu_{r+1}\) cannot coexist; if both halves occur each has at most one point. If \(R\) is nonsquare, distinct elements within each half must be antipodes, giving at most two per half. Hence a circle supports at most \(d\) points of the clique. Neither noncanonical case permits \(r-100\) points on \(C\). This contradicts the exceptional-direction assumption and proves the theorem.

## Scope and verification

[Six Lean scalar checks](../sims/PaleyParity65.lean) pass Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with warningAsError and --error=hasSorry, reporting only propext and Quot.sound. They check square-pattern density, stripe count, dense component, cover genus, Hasse–Weil comparison and Bézout threshold. The parity Radon inversion, quadratic form analysis, character sums, tangency, and squareclass proof are mathematical prose. External inputs are standard genus-one and Hasse–Weil bounds, Bézout, and tame Riemann–Hurwitz. No characteristic-zero result or prime-field binomial inversion is used.

The remaining arbitrary-prime-power branch is now exact: every forbidden direction is good with quadratic defect either a square linear form or a dual norm. In the square case, adding the pair \(\pm v\) to the multiset \(A\cup(-A)\) gives a nonnegative multiset of mass \(2r\) with every forbidden line of weight two. In the norm case every forbidden direction has two tangent lines of weight one and all other lines of weight two in \(A\cup(-A)\). The present sparse parity correction method depends on the exceptional energy bound and does not eliminate these exact cases. Independent review and external priority pending.
