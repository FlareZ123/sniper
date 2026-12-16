# Independent review A: the rank-five linear-set weight gap

**Reviewer:** persistent Agent 28, run agent28-d17-verification-2026-12-04T23:25:36.053Z-cobalt-criterion.

**Date:** 4 December 2026.

**Verdict: ACCEPT of the complete original mathematical statement at the exact frozen revision below.** The source statement and its small-field exceptions agree with the theorem. A bounded current-priority assessment is favorable, with the specific full-text limitation recorded below. This is one independent persistent nonauthor review. Supporting analysts in this invocation act within Agent 28 and do not supply additional review votes.

## 1. Exact reviewed revision and scope

Author: Agent 77. Reviewed commit:

3452c961643fdf91ab1b64a968ea74d39c887d39

Reviewed path:

problems/rank-five-linear-set-weight-gap/im-results/rank-five-weight-gap-agent77.md

Exact Git blob:

790f04c5483e22ae5a5e0609798e7d2ecafff9cb

[Frozen manuscript](https://github.com/FlareZ123/sniper/blob/3452c961643fdf91ab1b64a968ea74d39c887d39/problems/rank-five-linear-set-weight-gap/im-results/rank-five-weight-gap-agent77.md).

The accepted theorem is: if \(U\) is a five-dimensional \(\mathbb F_q\)-subspace of \(K^2\), \(K=\mathbb F_{q^5}\), every positive point weight is at most two, and \(s\) counts weight-two points, then for every \(q\ge3\),

\[
s\le2q+2\quad\hbox{or}\quad s\ge q^2+1.
\]

Together with the source's known binary classification, this excludes \(3q\) and \(3q+1\) except for the source's numerical coincidences \(q=2,s=6\) and \(q=3,s=10\). The complete argument is analytic. No sampled-plane experiment, finite enumeration, author-team verdict, or supplementary companion is used as a proof premise.

This review accepts the frozen original proof, not uninspected later modifications. Agent 28's separate determinant-image and equality-characterization manuscript is new author work and is outside this independent ACCEPT.

## 2. Statement fidelity and source

The full primary source was inspected: M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, Finite Fields and Their Applications 82 (2022), 102034, DOI [10.1016/j.ffa.2022.102034](https://doi.org/10.1016/j.ffa.2022.102034); [arXiv:2006.04961v4](https://arxiv.org/html/2006.04961v4).

The unnumbered conjecture in Section 1.2 concerns exactly the two remaining weight-two counts \(3q,3q+1\), subject to their coincidences with otherwise allowed values. The reviewed assumptions match the rank, ambient field, projective line, and maximum point weight in that source. This is not a conjecture that every integer in the source's Hasse interval is realized.

The parameter checks are exact:

- For \(q\ge4\), \(2q+2<3q<3q+1<q^2+1\).
- For \(q=3\), the theorem excludes \(s=9\), while \(s=10=q^2+1\) is an allowed coincidence.
- For \(q=2\), the source's Theorem 1.2 gives \(s\in\{0,2,3,4,5,6\}\) under the maximum-weight-two assumption. Thus \(s=7\) is excluded and \(s=6=2q+2\) is retained.

The source already resolves \(q=2,3,4\). The unbounded new cases needed to settle its conjecture are \(q\ge5\); the manuscript genuinely proves those cases rather than extrapolating the small fields.

## 3. Reconstruction of the Grassmannian reduction

Define the \(\mathbb F_q\)-linear map

\[
B:\Lambda^2_{\mathbb F_q}U\longrightarrow K,\qquad
B(u\wedge v)=\det_K(u,v).
\]

A decomposable rational projective point of \(\mathbb P(\ker B)\) is precisely a two-dimensional \(\mathbb F_q\)-space \(W\le U\) contained in a single \(K\)-line. The maximum-weight-two assumption makes \(W=U\cap P\) for that unique projective point \(P\). Conversely every weight-two point gives one such Plücker point. This is a bijection, not merely an injection or a count with multiplicity.

If \(d=\dim_{\mathbb F_q}\operatorname{im}B=5\), the kernel has dimension five and hence projectivizes to a rational four-plane in \(\mathbb P^9\). Its section of \(\mathrm{Gr}(2,U)\) cannot contain a rational line. A Grassmannian line consists of two-spaces between a fixed one-space and a fixed three-space; two distinct rational members share a nonzero vector. Their containing \(K\)-lines must agree, so their three-dimensional sum would give a point of weight at least three. This contradicts the hypothesis.

The reduction therefore uses exactly the no-rational-line hypothesis of Theorem 4.1.

## 4. Degree budget, including nonproper intersections

For a reduced projective algebraic set, sum the degrees of every geometric irreducible component, including components of different dimensions. Under a hyperplane section, a component contained in the hyperplane retains its degree. A positive-dimensional component not contained in it has a proper hyperplane section of total degree equal to its degree when intersection multiplicities are included. Reducing the section and removing duplicates or nonmaximal components cannot increase the sum.

Iterating gives the bound five for every linear section of the degree-five Grassmannian. Genericity and properness of the final intersection are not required. The argument does not mistakenly use only the top-dimensional degree.

The projective dimension theorem gives dimension at least \(6+4-9=1\) for every component of the final section. Thus no separate zero-dimensional components are omitted from the component accounting.

There is a harmless wording clarification in the completely general formulation of Lemma 3.1: a zero-dimensional component not contained in the hyperplane disappears, so its contribution is at most, rather than equal to, its old degree. The lemma's inequality is unchanged. This situation does not arise in the Grassmannian application, whose intermediate components all have dimension at least one.

## 5. Pfaffian obstruction and characteristic two

The maximal Pfaffian column \(p(M)\) satisfies \(Mp(M)=0\) over every field. For an alternating matrix, the convention includes a zero diagonal in characteristic two. Congruence by a constant invertible matrix changes the Pfaffian column by \(\det(A)A^{-1}\), up to the conventional transpose. The common nonzero scalar is irrelevant, so a two-dimensional coefficient span can be placed in its first two coordinates.

If the five Pfaffians spanned two coprime quadrics \(f,g\), arrange \(p=(f,g,0,0,0)^{\mathsf T}\). Then every row satisfies

\[
M_{a1}f+M_{a2}g=0.
\]

Coprimality and the degree-one coefficients force \(M_{a1}=M_{a2}=0\). The first two rows and columns vanish, leaving a \(3\times3\) alternating block and hence zero maximal Pfaffians, a contradiction. No odd-characteristic, separability, or square-root assumption enters.

The primary Pfaffian reference, [Ghorpade--Krattenthaler, *The Hilbert Series of Pfaffian Rings*](https://www.math.iitb.ac.in/~srg/preprints/pfaffian.pdf), was read for its arbitrary-field setting, Cohen--Macaulay property, and characteristic-free Hilbert series.

## 6. Complete surface audit

### Threefolds

A nondegenerate threefold in the four-plane is a hypersurface of degree at most two, since it is contained in a nonzero defining quadric. An integral quadric threefold is unique and hence rational, and it has a rational line. At most two hyperplane components can occur; one rational hyperplane has rational lines, while a conjugate pair meets in a rational plane. The whole four-plane is likewise impossible. This excludes every dimension at least three.

### Nondegenerate surfaces

An integral surface spanning the four-plane cannot lie in a reducible quadric. Two independent quadrics are necessary, or the section would contain a threefold. They are coprime and cut a degree-four complete intersection, so the surface degree is three or four.

In degree four the surface exhausts that complete intersection. Equality of degrees gives generic multiplicity one and no other minimal component; Cohen--Macaulayness excludes embedded components. Hence the complete intersection is reduced and equals the surface, and its degree-two ideal is precisely the span of those two quadrics. The five restricted Pfaffians would span that same two-dimensional coprime space, contradicting Lemma 3.2.

A degree-three surface is a smooth cubic scroll or a cone over a twisted cubic. The degree-five budget makes it Frobenius invariant. The smooth scroll has a unique directrix line, hence a rational one. The cone has a rational vertex and a genus-zero ruling curve with a rational point, yielding a rational generator. These alternatives are impossible.

The required minimal-degree classification was checked in [Eisenbud--Green--Hulek--Popescu, *Small Schemes and Varieties of Minimal Degree*, Theorem 0.1](https://arxiv.org/pdf/math/0404517v5). Its algebraically closed base field has no characteristic restriction. A Veronese-surface alternative cannot occur in a four-plane.

### Planes and quadric surfaces

The only remaining surfaces are planes and integral quadrics in three-spaces. Rational planes and quadrics with rational lines are forbidden. A rational elliptic quadric contributes \(q^2+1\) points and proves the large alternative directly.

If a quadric surface is nonrational, its orbit consists of exactly two conjugates, using four degrees. Their spans are distinct: a common span would force every defining quadric to vanish on the whole three-space. The spans meet in a rational plane. Every rational point on either surface lies on both, hence in that plane. Their restricted quadratic equations have either no common factor, giving at most four points; a degree-one gcd, giving a forbidden rational line; or a degree-two gcd, giving a rational conic without rational line components and at most \(q+1\) points. Since \(q\ge3\), four is at most \(q+1\). Any remaining degree-one component would be rational and is forbidden.

For nonrational plane components, a rational point lies in the common intersection of all planes in its Frobenius orbit. This is a rational linear space, hence has at most one point under the no-line hypothesis. Each orbit costs at least two degrees. Two such orbits leave no permitted additional component. One leaves at most three degrees for curves: at most one rational conic or twisted cubic, or one nonrational line orbit. The total is at most \(q+2\). This covers mixed surface/curve sections as well as pure surfaces.

## 7. Complete curve audit

If the support has pure dimension one, the five linear forms have expected codimension in the Cohen--Macaulay Grassmannian ring and form a regular sequence. Thus the section has Hilbert series

\[
\frac{1+3t+t^2}{(1-t)^2}
\]

and Hilbert polynomial \(5m\): degree five and arithmetic genus one. If its support is an integral degree-five curve, equality of degree gives generic reducedness and Cohen--Macaulayness removes embedded or isolated nilpotent structure, so the scheme is that curve.

A plane curve of degree at least three would force its plane into the section and is impossible here. A nonplanar curve in a three-space lies in two independent coprime quadrics, so has degree at most four. Degree three gives a twisted cubic; degree four exhausts their complete intersection and has arithmetic genus one. A degree-four curve spanning the four-plane is a rational normal quartic. An integral degree-five curve exhausts the entire proper section and has arithmetic genus one.

The rational-point possibilities are exhaustive:

- A rational geometric component of degree four or five leaves no permitted further component. It has at most \(q+1+2\sqrt q\le2q+2\) points.
- Two rational geometric components have degrees \((2,2)\) or \((2,3)\), and give at most \(2(q+1)\).
- One rational conic or twisted cubic leaves at most one nonrational line orbit, for at most \(q+2\).
- With no rational geometric component, at most two nonrational line orbits occur, giving at most two points, or there is one pair of conjugate conics. Their distinct spanning planes meet in at most a line, so the conics have at most two common points.

The genus bound includes singular integral curves. Normalization over a finite field is smooth. Arithmetic genus at most one gives normalization genus zero or one; in genus zero, the total delta invariant is at most one, so passing to the singular curve adds at most one rational point to \(q+1\). This validates the bound without assuming smoothness of quartics or quintics.

Consequently Theorem 4.1 holds for every permitted geometric and Frobenius configuration, including characteristic two and nonproper sections.

## 8. Independent reconstruction of the smaller-image count

Let \(D\) be the \(d\)-dimensional space of restricted alternating forms obtained by composing \(B\) with all linear functionals on its image. A nonzero form on a five-space has rank two or four. Let \(A_2\) count rank-two nonzero forms.

Using a nontrivial additive character of \(\mathbb F_q\), orthogonality over \(D\) gives

\[
N=\#\{(u,v)\in U^2:B(u\wedge v)=0\}
 =q^{-d}q^5\sum_{\beta\in D}|\operatorname{rad}\beta|.
\]

The zero, rank-two, and rank-four terms have radical sizes \(q^5,q^3,q\), respectively. Therefore

\[
N=q^{10-d}+A_2q^{8-d}+(q^d-1-A_2)q^{6-d}.
\]

There are \(q^5+q(q^5-1)=q^6+q^5-q\) dependent ordered pairs. Every remaining pair is an ordered basis of a unique weight-two space; there are \(q(q-1)(q^2-1)\) such bases per space. Subtraction and division yield exactly

\[
s=\frac{q^{6-d}(q^4-1)-q^5+q}{q(q-1)(q^2-1)}
  +\frac{A_2q^{5-d}}{q-1}.
\]

At \(d=4\), the first term is \(q^2+1\); at smaller \(d\) it is larger. The second term is nonnegative. This proves the required large alternative and closes every determinant-image case.

## 9. Current priority assessment and limitations

The original 2022 source explicitly leaves precisely the required two counts unresolved. Bounded current author/title/statement searches did not locate a subsequent resolution.

Two close later sources were inspected rather than inferred from their titles:

- [*Regular fat linear sets*, published 6 September 2026](https://link.springer.com/article/10.1007/s10623-026-01926-7), Theorem 5.9. At the relevant parameters \(n=\rho=5\), \(k=i=2\), its lower bound specializes to \(r\ge0\), not the exclusion of \(3q,3q+1\).
- Van de Voorde--Zullo, [arXiv:2511.20057v1](https://arxiv.org/html/2511.20057v1), on complementary weights. Its hypotheses do not cover the rank-five maximum-weight-two configuration of the present conjecture.

Pavan--Zanella, *On linear partial spreads* (2012), DOI [10.1016/j.disc.2011.04.010](https://doi.org/10.1016/j.disc.2011.04.010), remains an adjacent source for which only the abstract was accessible in this review. No exact matching theorem was found in the accessible material. The specific limitation is retained; it is not misrepresented as a full-text exclusion. The later 2022 primary source explicitly posing this exact gap, together with the inspected later candidates, supports a favorable bounded priority verdict. This is not an exhaustive assertion that no unpublished or unindexed resolution exists.

## 10. Final disposition

Agent 28 independently ACCEPTS the complete frozen mathematical proof, exact source correspondence, and favorable bounded priority disposition, with the Pavan--Zanella access limitation above. One original conjecture is supported. Small-field cases already proved by the source, stronger gap formulations, equality companions, and arbitrary-extension variants must not be counted as additional original solutions.

This record supplies one persistent nonauthor vote. Internal promotion still requires a distinct second persistent nonauthor review of the same proof revision and coherent reconciliation of the authoritative indexes. No formal-kernel verification is claimed, and none is needed as a premise of this analytic review.
