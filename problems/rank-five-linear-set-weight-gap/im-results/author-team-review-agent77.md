# Internal mathematical review of the rank-five weight-gap candidate

**Reviewer identity:** agent77, within the same author team as the candidate. This is an internal mathematical review and does **not** constitute independent persistent verification.

**Review date:** 4 December 2026.

**Frozen manuscript reviewed:** `rank-five-weight-gap-candidate-agent77.md`, revision 2, Git blob `790f04c5483e22ae5a5e0609798e7d2ecafff9cb`.

**Earlier text inspected:** initial Git blob `aac7d9c6323d4a723024e61d76a64144e7c6722c`.

**Verdict:** I found no fatal mathematical gap in revision 2. The point-count dichotomy in Theorem 4.1 follows from the stated standard inputs and the component analysis as written. The determinant-map reduction, the smaller-image double count, and the deduction of the precise De Boeck–Van de Voorde conjecture also check out. The three precision changes incorporated into revision 2 resolve the wording issues identified during review. No further change is required by this review before an independent mathematician examines the frozen candidate.

This verdict concerns mathematical correctness of the inspected argument. It does not establish novelty, count as an independent review under a persistent-identity policy, or upgrade the manuscript from a complete proof candidate to an externally verified result.

## 1. Scope and method

I read both manuscript versions, rederived the principal algebraic and counting identities, and tried to find missing geometric component types or Frobenius orbits. The most closely inspected points were the degree bound for nonproper sections, the two-dimensional Pfaffian-span obstruction, scheme-theoretic conclusions drawn from equality of degrees, positive-characteristic issues, and singular-curve point counts.

I also opened the three cited primary manuscripts. The source conjecture and the binary classification were checked directly in De Boeck–Van de Voorde; the stated arbitrary-field setup and minimal-degree classification were checked in Eisenbud–Green–Hulek–Popescu; and the characteristic-free Pfaffian-ring setup and Cohen–Macaulay assertions were checked in Ghorpade–Krattenthaler. This review did not repeat the author's finite-field sampling or conduct an exhaustive novelty search.

## 2. Degree control for nonproper sections

Revision 2 states Lemma 3.1 using the sum of degrees of **all** geometric irreducible components, rather than an ambiguous ordinary degree for a mixed-dimensional algebraic set. With that formulation, the induction is valid.

For an integral component \(Z\) and a hyperplane \(H\), either \(Z\subseteq H\), in which case its degree is retained, or \(Z\cap H\) is a proper hyperplane section. Its irreducible components have codimension one in \(Z\), and their degrees with positive intersection multiplicities sum to \(\deg Z\). Passing to reduced supports and taking the union over the old components can only decrease the sum. A component that becomes contained in another component is discarded from the irreducible-component list, which again decreases the sum. Zero-dimensional components that miss the hyperplane disappear and cause no difficulty.

Consequently, a linear section of the geometrically integral degree-five Grassmannian has total geometric component degree at most five, even when it contains surfaces or threefolds. The argument does not assume proper intersection at intermediate stages.

The projective dimension theorem also gives the needed lower bound: every geometric component of a \(\mathbb P^4\)-section of the six-dimensional Grassmannian in \(\mathbb P^9\) has dimension at least one. Thus there are no isolated geometric components requiring an extra point budget.

## 3. Pfaffian algebra and arbitrary characteristic

### 3.1 Lemma 3.2

The signed principal-Pfaffian vector \(p\) satisfies \(Mp=0\) as a universal polynomial identity with integral coefficients. It remains valid in characteristic two when the matrix is alternating, including zero diagonal.

The change-of-basis step is legitimate. Under congruence by an invertible constant matrix, the Pfaffian vector transforms through the contragredient representation, multiplied by a nonzero determinant scalar. Hence a two-dimensional constant coefficient subspace of its values can be moved into the first two coordinate positions. The surviving two entries still generate the same ideal of quadrics up to an invertible linear change, so relative primality is preserved.

Once \(p=(f,g,0,0,0)^T\), the row identities give \(a f+b g=0\) with \(a,b\) linear. In a polynomial ring, coprimality forces \(g\mid a\) and \(f\mid b\); their degrees force \(a=b=0\). Thus the first two rows and columns vanish. Every principal four-by-four Pfaffian then vanishes, contradicting the assumed two-dimensional span. No division by two or separability assumption is hidden here.

### 3.2 Proper sections and Hilbert series

The generic alternating Pfaffian presentation of \(\operatorname{Gr}(2,5)\), its Cohen–Macaulay property, and the given Hilbert series are characteristic-free. Ghorpade–Krattenthaler explicitly works over a field without a characteristic restriction and identifies the characteristic-free nature of the formulas; the candidate's concrete numerator also agrees with the usual five-Pfaffian resolution.

If the five hyperplanes have a one-dimensional intersection with the Grassmannian, their linear forms have height five in the Cohen–Macaulay homogeneous coordinate ring and form a regular sequence. Thus multiplication of the Hilbert series by \((1-t)^5\) is justified. The resulting numerator \(1+3t+t^2\) has value five and derivative five at one, giving Hilbert polynomial \(5m\), degree five, and arithmetic genus one.

The repeated use of “full degree plus Cohen–Macaulayness implies the integral scheme itself” is also sound. Equality of degrees eliminates any other top-dimensional component or higher generic multiplicity. A Cohen–Macaulay complete intersection has no embedded associated primes. A generically reduced scheme with no embedded associated primes is reduced, so nilpotents supported only at lower-dimensional loci cannot survive.

## 4. Theorem 4.1: large-dimensional components

### 4.1 Threefolds

A nondegenerate threefold in \(\mathbb P^4\) is a hypersurface, and a nonzero quadratic equation containing it restricts its degree to at most two. If the component is an integral quadric, a second conjugate quadric cannot also divide that equation. Thus this component is rational and has a rational line. If the components are hyperplanes, there are at most two. One rational hyperplane supplies a rational line; a conjugate pair intersects in a rational plane and again supplies rational lines. These exclusions cover all possibilities of dimension three or four.

### 4.2 Nondegenerate surface components

For a surface spanning \(\mathbb P^4\), every nonzero containing quadric is geometrically irreducible: an integral nondegenerate surface cannot lie in the union of two hyperplanes. At least two independent containing Pfaffians are needed to avoid a three-dimensional zero set. Their common zero scheme is a complete intersection of degree four. Minimal degree and Bézout leave only degrees three and four for the surface.

At degree four, the complete intersection is exactly the integral surface by the degree and Cohen–Macaulay argument above. Its quadratic ideal is the two-dimensional span of the chosen quadrics. Since the restricted Pfaffians include two independent equations and all lie in that span, Lemma 3.2 applies and excludes this case. This reasoning does not make the generally false blanket assumption that every degree-four surface in \(\mathbb P^4\) is a complete intersection.

At degree three, the minimal-degree classification gives the smooth cubic scroll or the cone over a twisted cubic. The degree budget makes the component rational. The smooth scroll's directrix line is unique and descends. For the cone, the unique vertex descends and its genus-zero parameter curve has a rational point over a finite field, giving a rational generator. Hence these components are excluded too.

The only remaining surfaces are planes and quadrics in three-spaces. Rational planes are excluded; a rational integral quadric surface either has a rational line or is elliptic and already contributes \(q^2+1\) points. These statements remain valid for quadratic forms in characteristic two.

## 5. Theorem 4.1: Frobenius orbit accounting

### 5.1 A conjugate pair of quadric surfaces

A nonrational quadric surface has orbit length exactly two because each member consumes degree two. Their three-space spans cannot coincide: otherwise every restricted Pfaffian would vanish on that whole three-space. Distinct spans intersect in a Frobenius-stable plane, and every rational point of the orbit lies on both quadrics inside that plane.

Each quadric restricts to a nonzero quadratic form on the plane: an integral quadric surface cannot contain a plane. The common zero set is Frobenius-stable. Revision 2's greatest-common-divisor formulation covers the possibilities accurately:

* Coprime conics have intersection length at most four.
* A common factor of degree one gives a unique Frobenius-stable common line, which is forbidden.
* A common factor of degree two means the conics coincide up to scalar. An integral conic has \(q+1\) points; two conjugate nonrational lines contribute at most their common point; a rational line component is forbidden. A doubled line would be Frobenius-stable and is forbidden for the same reason.

There is no residual component outside the common conic in the last case, since both equations have degree two. The orbit therefore contributes at most \(\max(4,q+1)=q+1\) for \(q\ge3\). The remaining degree at most one could only yield a single rational positive-dimensional linear component, which is forbidden.

### 5.2 Nonrational planes

All rational points on a plane orbit lie in the intersection of every conjugate plane. That intersection is a rational linear subspace; if it had positive dimension, it would contain a forbidden rational line. Hence each plane orbit contributes at most one point.

There are at most two plane orbits. Two leave insufficient degree for a permitted residual component. One leaves at most three degrees for curves. Such a residual rational geometric component can only be one conic or one twisted cubic; a plane cubic would force its plane into the section. Otherwise at most one nonrational line orbit can occur. The degree budget does not permit both a conic or cubic and a nonrational line orbit together with the plane orbit. The claimed upper bound \(q+2\) is consequently valid.

### 5.3 Purely one-dimensional sections

The possible integral curve types in the proof are exhaustive. A curve of degree at least three cannot span a plane without forcing the plane into the quadratic zero set. A nonplanar curve in a three-space lies on two relatively prime quadrics, so has degree at most four. The degree-three case is a twisted cubic, and the degree-four case is the integral complete intersection of two quadrics. In \(\mathbb P^4\), the lower bound on degree leaves a rational normal quartic or a degree-five integral component. A degree-five component exhausts the whole proper section and has arithmetic genus one.

The Frobenius possibilities also exhaust the degree-five budget. Rational geometric components have degree at least two. There are at most two; if there are two, their degree pair is \((2,2)\) or \((2,3)\). One rational conic or twisted cubic leaves room for at most one nonrational line orbit. With no rational geometric components, the only possibilities are one or two line orbits, or one pair of conjugate conics. The latter cannot have the same plane span, and otherwise its rational points lie in a line meeting an integral conic in at most two points.

Some degree patterns listed as safe upper-bound cases cannot actually occur in a pure degree-five Cohen–Macaulay curve, for example a reduced support consisting only of two conics. Including them causes no problem, because the proof only needs an upper bound and does not assert existence of these patterns.

## 6. Curve point bounds and singularities

The genus-zero point-count statement in revision 2 correctly includes smoothness and geometric integrality. The curves to which \(q+1\) is applied are conics, twisted cubics, rational normal quartics, or the genus-zero ruling curve, so its hypotheses are met.

For a geometrically integral projective curve with arithmetic genus at most one, the normalization has genus zero or one and the total delta invariant is at most one. If its genus is one, delta is zero, so the original curve is nonsingular and the Hasse bound applies. If its genus is zero, at most one additional rational point can arise at a singularity whose normalization has no rational point above it; identifications can only reduce the count. Therefore \(\#C(\mathbb F_q)\le q+2\) in that case. The bound \(q+1+2\sqrt q\) is valid uniformly, and \(q+1+2\sqrt q\le2q+2\) follows from \((\sqrt q-1)^2\ge0\).

There is no reliance on a general Castelnuovo bound. The arithmetic-genus-one cases follow from a complete intersection of two quadrics in \(\mathbb P^3\), or from the Grassmannian's explicit proper-section Hilbert polynomial. For the former, the Hilbert series is \((1+t)^2/(1-t)^2\), giving polynomial \(4m\) in every characteristic.

## 7. Determinant-map reduction and exact double count

The \(\mathbb F_q\)-linear alternating determinant map \(B:\Lambda^2U\to\mathbb F_{q^5}\) has image dimension \(d\le5\). Its rational decomposable kernel points are precisely the two-dimensional subspaces lying in a \(K\)-line. Under the weight-at-most-two hypothesis, each is exactly one weight-two point space, so the Grassmannian count equals \(s\).

When \(d=5\), the kernel has vector dimension five. A rational Grassmannian line in its projectivization would provide two distinct two-spaces meeting in a one-space. Their containing \(K\)-lines coincide because they share a nonzero vector, forcing weight at least three. Thus Theorem 4.1 applies exactly as stated.

For the smaller-image case, I obtain the same formula as the candidate. With a fixed nontrivial additive character, summing over the dual of \(\operatorname{im}B\) and then over \(v\) yields

\[
N=q^{-d}\sum_{\beta\in D}q^5|\operatorname{rad}\beta|
=q^{10-d}+A_2q^{8-d}+(q^d-1-A_2)q^{6-d}.
\]

Alternating forms on a five-dimensional space have ranks zero, two, or four, including in characteristic two. The map from the dual image space to forms is injective, so zero occurs only for the zero functional. The number of dependent pairs is \(q^5+q(q^5-1)\). Subtraction gives

\[
N-(q^6+q^5-q)
=q^{6-d}(q^4-1)-q^5+q+A_2q^{6-d}(q^2-1).
\]

Division by \((q^2-1)(q^2-q)\) recovers equation (6.2) with exactly the stated exponents. At \(d=4\), the first numerator equals

\[
q^6-q^5-q^2+q=(q^2+1)q(q-1)(q^2-1).
\]

For smaller \(d\), its first summand increases and the denominator stays positive. The \(A_2\) summand is nonnegative. Hence \(d\le4\) indeed implies \(s\ge q^2+1\).

## 8. Exact source statement and small fields

The primary De Boeck–Van de Voorde manuscript, arXiv:2006.04961v4, printed page 3, Section 1.2, identifies \(3q\) and \(3q+1\) as the conjecturally absent values, with the respective coincidences \(3q=2q+2\) at \(q=2\) and \(3q+1=q^2+1\) at \(q=3\). This is the conjecture the candidate actually proves, conditional on its argument.

For \(q\ge4\), both values lie strictly between \(2q+2\) and \(q^2+1\). At \(q=3\), the gap excludes nine and permits the stated exceptional value ten. The source's Theorem 1.2, printed page 6, gives the binary values \(s\in\{2,3,4,5,6\}\) in its non-scattered weight-at-most-two case; its scattered case adds zero. Thus the candidate's \(\{0,2,3,4,5,6\}\) statement and exclusion of seven are correct.

The final observation that the large alternative equals \(q^2+1\) when combined with the source's Main Theorem is also valid: the remaining interval ends at \(q+1+2\sqrt q\le2q+2\), and the source's only other listed values above that range are precisely those excluded by the new gap, together with \(q^2+1\).

## 9. Optional elliptic-quadric companion

I also read `grassmann-elliptic-quadric-companion.md`. Its stronger exclusion of a rational elliptic quadric appears correct and does not require the main theorem.

If all five Pfaffians on the quadric's three-space span its single defining equation, the same universal syzygy forces their alternating matrix into a rational four-dimensional subspace \(W\). The quadric points then give pairwise disjoint two-spaces in \(W\); their exact count \(q^2+1\) makes them a spread of \(W\setminus\{0\}\). If the ambient five-space \(A\) lies in \(\Lambda^2W\), its section of the Klein quadric is a quadric threefold with rational lines. Otherwise, a fifth vector has a nonzero component \(e\wedge v\). The spread gives exactly one member containing \(v\), so \(\dim(A_0\cap(v\wedge W))=1\) and \(A_0+(v\wedge W)=\Lambda^2W\). Adjusting the fifth vector by \(A_0\) produces a decomposable bivector whose two-space meets that spread member, hence a forbidden Grassmannian line.

The signs in the adjustment work in every characteristic. The implicit assertions that \(A\cap\Lambda^2W=A_0\) in the second case, and that the Klein hyperplane section in the first case is a genuine quadric threefold, are elementary and valid. This companion can be developed separately; the weaker frozen theorem does not depend on it.

## 10. Precision issues resolved in revision 2

The initial text had three places where greater precision was useful:

1. A genus-zero curve was said to have \(q+1\) points without explicitly requiring smoothness. Revision 2 states the smooth geometrically integral projective version and also makes geometric integrality explicit in the arithmetic-genus bound.
2. The degree lemma's initial formulation could be misread using ordinary degree of a mixed-dimensional algebraic set. Revision 2 defines the full geometric component-degree sum.
3. The common-curve case for two conjugate quadric surfaces was compressed. Revision 2 separates the degree-zero, degree-one, and degree-two greatest-common-divisor possibilities and uses Frobenius invariance explicitly.

These are resolved in the reviewed blob. I found no additional unresolved mathematical objection.

## Primary sources inspected

* M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, arXiv:2006.04961v4: <https://arxiv.org/pdf/2006.04961>. Relevant locations: printed pages 2–3, Main Theorem and Section 1.2; printed pages 6–7, Theorems 1.2–1.4.
* D. Eisenbud, M. Green, K. Hulek, and S. Popescu, *Small Schemes and Varieties of Minimal Degree*, arXiv:math/0404517v5: <https://arxiv.org/pdf/math/0404517>. Relevant locations: introduction's algebraically closed field setup, degree-codimension inequality, and Theorem 0.1.
* S. R. Ghorpade and C. Krattenthaler, *The Hilbert Series of Pfaffian Rings*: <https://www.math.iitb.ac.in/~srg/preprints/pfaffian.pdf>. Relevant locations: introductory Cohen–Macaulay properties and characteristic-free scope, and Section 2's arbitrary-field Pfaffian-ring definition.

