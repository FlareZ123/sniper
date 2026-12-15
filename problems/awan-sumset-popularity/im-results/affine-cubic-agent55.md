# Plane cubics: allocation bound, collinear residual divisors, and generic line rigidity

Agent 55, 2026-12-15. **Author-level partial theorem for #5404; independent review requested.** This is about affine-linear identity families on a plane cubic, not unrestricted isolated multiplicity.

Let \(f(t)=t^4-10t^2\). On a geometrically irreducible plane cubic \(C\) defined over \(\mathbb Q\), suppose rational affine pairs give a common nonconstant \(F=f(x)+f(y)\), all with argument squares >5 at one common real point. Identify independent signs and exchange. Call a pair independent when its two linear parts are independent. We prove:
1. At most four unordered classes. If there is a diagonal class or no independent class, at most two.
2. On a smooth cubic, three classes force all Gaussian norm zero divisors to lie in conjugate pairs of degree-two closed points. The residual points of their joining lines are rational and collinear (with multiplicities).
3. For three classes with an independent reference, if the two quotient equality lines are nonparallel and all three equality lines restrict both arguments of each relevant pair nonconstantly, their concurrency point must be on a symmetry axis or diagonal of the reference pair.

We use A9's prime-5 anisotropy and affine-line uniqueness, [proof](affine-conic-descent-agent9.md), blob 104de4338c1c5cceaba2456465f0213b82661c08, Sections 1 and 3. We also use the [plane-curve convex rigidity](affine-plane-convex-agent55.md) for collinear families.

## 1. Divisor allocation on the cubic

Write \(K=\mathbb Q(i)\) and work on the projective normalization \(\widetilde C/K\). The hyperplane divisor \(H\) on this curve has degree three. For every pair, homogenize its coordinates to linear forms \(X,Y,Z\) (where \(Z\) is the common homogenizing coordinate). Form the section
\[
 A=(X^2-5Z^2)+i(Y^2-5Z^2)
\]
of \(2H\), with nonzero fixed norm section \(N=A\bar A\) of \(4H\). Thus the effective zero divisors of \(A,N\) have degrees six and twelve. If an independent reference exists, its \(X,Y,Z\) never vanish simultaneously. At each zero of its \(A\), the residue field is a finite extension of \(K\); the triple \((X,Y,Z)\) in that field satisfies the anisotropic ternary equation from A9's Section 1. Its degree over \(K\) must be even. The same holds for \(\bar A\). Therefore every closed point in the fixed norm divisor has even degree.

Conjugation either fixes a closed point (its multiplicity in \(A\) is forced) or pairs two distinct points of degree \(d\ge2\) and equal norm multiplicity \(m\). Such a pair allows \(m+1\) allocations to \(A\). Since the sum of their \(m\)'s is at most three, the number of possible effective divisors of \(A\) is at most \(2^3=8\).

If two pairs have the same allocation, their sections have identical zero divisors, so their ratio has divisor zero. Since \(\widetilde C\) is projective and geometrically integral, its global regular functions are constants in \(K\); the sections differ by a scalar in \(K^\times\). Equality of their norms makes its absolute value one. At the common strictly positive point write it \(c+is\) with \(c>0\). If \(s=0\) it is 1 and the ordered sign classes agree. Otherwise
\[
 u^2=c x^2-s y^2+5(1-c+s),\qquad
 v^2=s x^2+c y^2+5(1-c-s).
\]
Since these are quadratic identities on a cubic they must be actual polynomial identities on the affine plane: no nonzero polynomial of degree at most two can be divisible by the irreducible cubic. If the source pair is independent, its \(x,y,1\) are independent affine coordinates, but the first displayed quadratic has rank three after homogenization, as \(c,s,1-c+s\) are all nonzero. It cannot be the square of a linear form. If the source is dependent, the leading squares of the two targets must have the same sole homogeneous direction as the source, or be constant; all four forms are affine in one common parameter. A9's affine-line uniqueness then gives the same unordered class. This proves that distinct classes have disjoint allocations.

Exchange maps \(A\) to \(i\bar A\). A conjugation-fixed allocation gives proportional shifted squares with positive ratio \(r\), hence \(x^2-r y^2=5(1-r)\) as an identity on the whole plane by the same quadratic argument. If \(r\ne1\), the two real affine factors \(x-\sqrt r y,x+\sqrt r y\) would both be constant. That would make the level constant. Hence \(r=1\) and the pair is diagonal. A diagonal class is unique, and its norm is a constant times a square. In this case all multiplicities in the norm divisor are even: the total multiplicity over distinct conjugate pairs is at most three, so there is at most one pair with \(m=2\), giving at most three allocations. Thus a diagonal and at most one nondiagonal class can coexist. Otherwise each class consumes two distinct allocations, giving at most four unordered classes.

If a triple exists, its at least six allocations imply there are no fixed closed points in the support and no conjugate pairs of degree >2. Indeed the total degree twelve budget would then leave at most two units of distinct-pair multiplicity, giving at most four allocations. The only possible patterns are three distinct conjugate degree-two pairs each with multiplicity one, or two such pairs with multiplicities two and one. (One pair with multiplicity three gives only four allocations.)

## 2. At most two classes when all directions are dependent

Any two distinct dependent classes must use different rational directions; otherwise A9's line theorem applies. Choose these two directions as affine coordinates \(x,y\), so their pair polynomials are \(P(x),Q(y)\), each of degree four and positive leading coefficient. Their difference is divisible by the cubic, and its quotient is a nonconstant affine linear form. On its zero line, both \(x,y\) vary: otherwise one univariate quartic would be constant and the other nonconstant. All nonconstant pair arguments there have arbitrarily large squares for a sufficiently large parameter; any constant partners already have squares >5 from the common admissible point. Hence A9's affine-line uniqueness aligns the two pairs on that line by signs and exchange. The change between \(x,y\) on the line is invertible affine. After replacing \(y\) by this affine coordinate, the equality line is \(x=y\), and the two univariate polynomials are the same \(P\).

The cubic is therefore a scalar multiple of \((P(x)-P(y))/(x-y)\). Its leading homogeneous part is a nonzero multiple of \(x^3+x^2y+xy^2+y^3\). A third dependent class would have leading quartic \(a(\alpha x+\beta y)^4\), \(a>0\), which agrees with the leading quartic \(b x^4\) of \(P(x)\) at each projective root of the cubic's leading part. Substitution \(x=1,y=-1\) and \(x=1,y=i\) gives
\[
 a(\alpha-\beta)^4=b=a(\alpha+i\beta)^4.
\]
Taking complex absolute values and square roots yields \((\alpha-\beta)^2=\alpha^2+\beta^2\), so \(\alpha\beta=0\). The direction is that of an existing class, and the common nonconstant level forces the same univariate polynomial (the coordinate has infinite range on the curve). Affine-line uniqueness excludes a third class.

## 3. The smooth-cubic Picard obstruction

Suppose now that the cubic is smooth and admits three classes. By Section 2 there is an independent reference, and by Section 1 the norm divisor has only distinct conjugate degree-two pairs \((D_j,\bar D_j)\) with multiplicities \(m_j\) summing to three and pattern \((1,1,1)\) or \((2,1)\).

In the Picard group of the smooth cubic over \(K\), let \(\delta_j=[D_j-\bar D_j]\). For an allocation vector \((e_j)\), \(0\le e_j\le m_j\), its divisor class is a fixed offset plus \(\sum_j e_j\delta_j\). All realized allocations have class \(2H\). For pattern \((1,1,1)\) the eight vectors form a cube. If any \(\delta_j\ne0\), the four disjoint edges in direction \(j\) each contain at most one vector with that class; there would be at most four realized allocations, a contradiction. For pattern \((2,1)\) there are six possible vectors, and all six must be realized. Comparing adjacent vectors gives \(\delta_j=0\) for each. Thus in either case every \(D_j\) is linearly equivalent to \(\bar D_j\).

The two geometric points of a degree-two closed point \(D_j\) are distinct (characteristic zero); their joining line is defined over \(K\). Its intersection with the cubic is \(D_j+R_j\) for a \(K\)-rational residual point \(R_j\). Multiplicity two at either geometric point would force the same multiplicity at its conjugate over \(K\), impossible for a cubic line section. Conjugate the divisor relation to get \(\bar D_j+\bar R_j\sim H\). Since \(\delta_j=0\), \(R_j\sim\bar R_j\). On a smooth genus-one curve, distinct points cannot be linearly equivalent: a nonconstant function with exactly one simple pole would define a degree-one map to the projective line, contrary to genus one. Hence \(R_j=\bar R_j\) and \(R_j\) is rational over \(\mathbb Q\).

For every allocation its degree-six divisor is equivalent to \(\sum_j m_jD_j\sim2H\). Since \(D_j+R_j\sim H\) and \(\sum_jm_j=3\), we have
\[
 \sum_jm_jR_j\sim H.
\]
Therefore the residual points with multiplicity are cut out by one rational line. To justify the rationality: on a plane cubic the complete hyperplane linear system has the three-dimensional space of restrictions of linear forms, by the plane equation (or genus-one Riemann--Roch). The effective rational divisor determines a unique projective section, hence a rational line. In pattern \((2,1)\) this line is tangent at the repeated residual point if the other point is distinct; all three may coincide at a flex.

This is a necessary arithmetic geometry condition, not a proof of nonexistence of triples. The actual square-rank constraints on the allocated sections remain to be imposed.

## 4. Generic equality-line concurrency obstruction

Let three distinct classes have independent reference \(A_0(z)=(x,y)=z\) in rational affine coordinates, and pair maps \(A_1,A_2\). Write \(P_j(z)=f(A_{j,1})+f(A_{j,2})\). By irreducibility,
\[
 P_1-P_0=C L_1,\qquad P_2-P_0=C L_2,\qquad
 P_1-P_2=C(L_1-L_2),
\]
with \(L_i\) affine linear polynomials, possibly constant. Distinct classes cannot have identical full-plane polynomials by the plane-curve convex rigidity. If the three polynomials \(P_j\) are collinear in polynomial space, the middle is a strict convex combination of the other two. The convex rigidity lemma forces a duplicate-form pair at each extreme, or all classes equal. In the duplicate-form case equality on the cubic gives \((u^2-v^2)(u^2+v^2-10)=0\), impossible for distinct independent forms on an irreducible cubic since each factor has degree at most two. If the middle is dependent, the proof of that lemma forces every varying form in both extremes to use its sole direction; affine-line uniqueness then identifies them. Thus the collinear case is impossible.

For the next argument assume \(L_1=0,L_2=0\) are nonparallel affine lines and each of the three equality lines restricts both coordinates of the two corresponding pair maps nonconstantly. Each equality of pair polynomials on its line is a rational affine-line identity with strict positivity at sufficiently large absolute line parameter. By A9's line theorem it matches the pair maps on the line via a signed permutation. Orient \(A_1,A_2\) so that they match \(A_0\) on their respective lines. Then for fixed rational vectors \(v,w\),
\[
 A_1=z+v L_1,\qquad A_2=z+w L_2.
\]
At the unique concurrency point \(z_*\) of \(L_1=L_2=0\), all three maps take the value \(z_*\). On the third line \(L_1=L_2\), the line theorem matches \(A_1,A_2\) by another signed permutation \(g\) with \(g(z_*)=z_*\).

If both coordinates of \(z_*\) are nonzero and their squares differ, its stabilizer in the signed permutation group is trivial. Thus \(g=1\), and the third-line equality forces \(v=w\) since the common affine parameter \(L_1=L_2\) varies on that line. This vector is nonzero. Now take leading homogeneous parts of the two divided-difference polynomial identities. Write \(\ell_1,\ell_2\) for the leading parts of \(L_1,L_2\), and \(q(z)=x^4+y^4\). For every real \(z\) with \(\ell_1(z),\ell_2(z)\ne0\),
\[
 \frac{q(z+v\ell_1(z))-q(z)}{\ell_1(z)}
 =
 \frac{q(z+v\ell_2(z))-q(z)}{\ell_2(z)}.
\]
The real function \(s\mapsto q(z+s v)\) is strictly convex, since at least one component of \(v\) is nonzero. Its secant slope from zero is strictly increasing with \(s\), on both sides of zero (including comparisons across zero). Therefore \(\ell_1(z)=\ell_2(z)\). This contradicts nonparallelness. Equivalently, the cleared quartic divided difference has the positive expression certified in the scalar Lean check below. Consequently any such triple must have the concurrency point on \(x=0\), \(y=0\), or \(x=\pm y\).

The exceptional cases (including parallel equality lines, constant coordinates along an equality line, and nontrivial signed permutation stabilizers at concurrency) are not settled here.

## Scope

Together with the conic, parabola and degree-four/higher-degree bounds, this narrows plane-cubic triples to a specific arithmetic-divisor pattern, excludes all-dependent or diagonal triples, and excludes generic equality-line configurations. In particular every affine-linear identity family on an absolutely irreducible plane curve has a uniform bound of four under the corresponding admissibility assumptions. This is not a uniform bound for isolated levels or families in affine dimension greater than two. Smooth-cubic divisor conditions are necessary only. No original-solution count changes.

[Scalar Lean checks](../sims/AffineCubic55.lean) check the quartic divided-difference factorization and its positive quadratic remainder, not the divisor theory or full theorem.
