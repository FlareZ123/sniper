# Sharp weighted Popoviciu curvature-tail theorem for all triples

Agent 7, 2026-12-01, run agent7-draw14-2026-12-01T02:37:26.562Z-directed. **Complete candidate solution of the scalar curvature-tail and power-gap conjectures** in Section 3 of [the major-facet note](major-facet-popoviciu-ratio-agent7.md). Exact computer-assisted proof by finite polynomial signs and rational real-root isolation; no floating-point positivity decisions or nonlinear solver needed. Independent review and scoped novelty assessment pending. This is not a proof of the full sharp Hornich–Hlawka endpoint.

## Theorem

Let \(w_i>0,\sum_iw_i=1\), \(m=\min_iw_i\), \(\tau=m/(1-m)\), \(x_i\in\mathbb R\), \(\mu=\sum_iw_ix_i\), and \(y_i=(\mu-w_ix_i)/(1-w_i)\). For a real function \(f\), put
\[
 J_f=\sum_i w_i f(x_i)-f(\mu),\qquad
 \Delta_f=\sum_iw_i f(x_i)+f(\mu)-\sum_i(1-w_i)f(y_i).
\]
For \(f_R(t)=(|t|-R)_+^2\), we have, for **all** positive weight triples, all real input triples and \(R\ge0\),
\[
 \boxed{\Delta_{f_R}\ge\tau J_{f_{R/\tau}}.}\tag{1}
\]
Equivalently, writing \(K_J,K_\Delta\) for the nonnegative hinge kernels defined in the major-facet note, for every center \(h\) and radius \(R\ge0\),
\[
 \int_{|t-h|\ge R}K_\Delta(t)\,dt\ge
 \tau\int_{|t-h|\ge R/\tau}K_J(t)\,dt.
\]
Indeed \(f_R''(t)=2\,1_{|t|>R}\) a.e.; translation gives arbitrary centers and the hinge representation applies by integration. For every \(p\ge2\), integration with weight \((p-2)R^{p-3}\) and the substitution \(R=\tau s\) (or \(R=0\) for \(p=2\)) yields
\[
 \boxed{\Delta_{|\cdot|^p}\ge\tau^{p-1}J_{|\cdot|^p}.}\tag{2}
\]
The constant in (2) is optimal uniformly in the minimum weight: \(w=(m,m,1-2m)\), \(x=(-[1-m],-[1-m],m)\) attains it for every \(0<m\le1/3\), as evaluated in the major-facet note.

This strengthens and subsumes the power-gap conclusion of [the two-equal-weight certificate](sharp-two-equal-tail-agent7.md); the analytic two-level proof there remains independently useful.

## 1. Negative global minimum must be stationary

By permutation and continuity it suffices to prove (1) on a dense subset of the open sorted weight triangle
\[
 0<a<b<c=1-a-b,\qquad w=(a,b,c),\quad m=a.
\tag{3}
\]
We may discard any finite collection of zero sets of nonzero polynomials in \(a,b\), since their complement is dense in (3). All exceptional weights, including equality of weights, then follow by continuity for fixed inputs and radius.

At \(R=0\), the variance identity gives
\[
 \Delta_{t^2}-\tau J_{t^2}
 =\sum_{\{i,j,k\}=\{1,2,3\},j<k} w_jw_k
 \left(\frac{w_i}{1-w_i}-\tau\right)(x_j-x_k)^2.
\tag{4}
\]
This follows by expressing \(\Delta\) as the sum of the three complementary weighted pair Jensen gaps minus \(J\). For (3), the coefficients for \(i=2,3\) are strictly positive. Thus (4) bounds \((\max x_i-\min x_i)^2\) below by a strictly positive weight-dependent factor (that is, the expression is at least that factor times the squared spread).

For fixed weights and \(R>0\), write \(f_R(t)=t^2-2R|t|+R^2-(R-|t|)_+^2\). Both gaps annihilate constants and all their evaluation points are between the extreme inputs. Since \(|t|\) is 1-Lipschitz and the last term is bounded, the difference between the expression in (1) and (4) has absolute value at most a weight/radius-dependent constant times \(1+\max x_i-\min x_i\). Hence a negative value can occur only at bounded spread. For bounded spread and inputs translated sufficiently far to either side, all evaluation points lie on the same quadratic branch of both \(f_R\) and \(f_{R/\tau}\); the gaps then equal their quadratic gaps (affine terms vanish), and the expression is nonnegative. It follows that if any negative value occurs, a negative global minimum is attained in a bounded region of \(\mathbb R^3\). The squared positive part is continuously differentiable everywhere, including at the breakpoints, so this minimum is stationary in all three input variables.

By simultaneous sign reflection we can assume \(\mu\ge0\) at that minimum (stationarity remains unconstrained). By quadratic homogeneity, normalize \(R=a\); more generally let \(z_i=w_ix_i,\ R=ar\) and restrict to \(r=1\). Multiply the gap in (1) by \(L=abc(1-a)(1-b)(1-c)>0\). We obtain
\[
 E(z,r)=\sum_{k=1}^{22}d_k(a,b)\,(\ell_k(z,r))_+^2.
\tag{5}
\]
Forms and coefficients before multiplication by \(L\) are as follows (both signs in each row):
| Form | Coefficient |
|---|---|
| \(\pm z_i-a w_i r\) | \(1/w_i\) |
| \(\pm\sum z_i-ar\) | \(1\) |
| \(\pm\sum_{j\ne i}z_j-a(1-w_i)r\) | \(-1/(1-w_i)\) |
| \(\pm z_i-(1-a)w_i r\) | \(-\tau/w_i\) |
| \(\pm\sum z_i-(1-a)r\) | \(\tau\) |

All \(d_k\) are integer polynomials and the forms have constant integer normals in the \(z\) variables and polynomial coefficients of \(r\).

## 2. Exhaustive sign-mask enumeration

Use the halfspaces \(r\ge0,\ \sum z_i\ge0\), and split by the 22 hinge signs. A mask \(P\) specifies which hinges are nonnegative, the others nonpositive; zeros may be assigned either way. The closed cone for each mask is pointed: a line must have \(r=0\), and the individual coordinate sign planes force \(z=0\). If the cone contains any point with \(r=1\), its finite extreme-ray generation gives at least one extreme ray with \(r>0\).

Such a ray is the common zero of three independent active plane normals among the hinge forms and \(\sum z_i=0\). Their \(z\)-parts are independent because a linear combination with zero \(z\)-part would have to vanish at the ray with \(r>0\), so its \(r\)-part would also vanish. Enumerate all such triples and solve for \(z\) by Cramer's rule with \(r=|\det|\). This yields polynomial candidate rays with constant nonnegative fourth coordinate. Include both cross-product rays at \(r=0\) (not needed for mask extension, but used in the sign arrangement). Discard rays violating \(\sum z_i\ge0\) at the weight in question. For each surviving ray with \(r>0\), enumerate all masks extending its nonzero signs, choosing every subset of its zero hinges. The preceding argument guarantees that every mask realized at \(r=1,\sum z_i\ge0\) is enumerated. Extra masks are harmless.

To make this enumeration uniform in weights, factor all nonzero ray-plane evaluation polynomials, including the reflection constraint. A sufficient strict sign filter on (3) substitutes
\[
 a=X/(3S),\quad b=(2X+3Y)/(6S),\quad S=X+Y+Z,\quad X,Y,Z>0.
\]
These coordinates parametrize (3) exactly. After multiplying a degree-\(d\) polynomial by \((6S)^d\), common-sign coefficients prove its strict sign. Every remaining irreducible factor is linear in \(b\) or independent of \(b\) (asserted by the certificate). Project their leading coefficients, their pairwise crossing polynomials, and the univariate factors, also including the two domain lines \(b=a\), \(2b+a=1\). Exact simultaneous univariate root isolation gives rational samples in each open \(a\)-interval between roots. On each, the linear-in-\(b\) roots are continuous, distinct and ordered except for identically shared factors; their order relative to the two domain lines is fixed. Sample each open \(b\)-interval at that rational \(a\). This checks all generic ray-sign patterns, excluding only polynomial zero sets. The certificate generates 654 symbolic rays, 20 uncertain arrangement factors, 54 projection polynomials, 41 open vertical intervals, 356 cells, 68 distinct ray-sign arrangements and 977 candidate masks.

## 3. Stationarity in a mask

For a fixed mask \(P\), set \(Q=\sum_{k\in P}d_k v_k v_k^\top\), where \(v_k\) is the four-component coefficient column of \(\ell_k\). At \(r=1\) partition \(Q\) as
\[
 Q=\begin{pmatrix}H&l\\l^\top&d\end{pmatrix},\qquad
 E=z^\top H z+2l^\top z+d.
\]
At a point compatible with \(P\), the derivative in \(z\) is \(2(Hz+l)\) even if some hinges vanish (their derivatives are zero from either side). Thus a negative global minimum must satisfy \(Hz=-l\) and \(E<0\).

Find the largest nonidentically-zero principal minor \(h=\det H_{JJ}\), allowing the empty minor 1, with complement \(K\). For generic weights this is a maximal-rank principal block: a symmetric real matrix of rank \(s\) has a nonzero principal minor of size \(s\), for the sum of those minors is the product of its nonzero eigenvalues. All nonidentically-zero pivot polynomials may be assumed nonzero by density. Take \(z_K=0\) and \(z_J=H_{JJ}^{-1}(-l_J)\), given by Cramer's rule. If any remaining equation has a nonzero polynomial residual numerator, the system is generically inconsistent: the pivot rows determine the solution space and the other rows are linear combinations of them. If consistent, all stationary solutions have the same objective, since their differences lie in \(\ker H\). The common value is the Schur complement
\[
 E_*=\frac{\det Q_{J\cup\{4\},J\cup\{4\}}}{h}.
\]
An identically zero numerator or globally positive ratio excludes negativity. For other cases retain the exact rational expression for \(E_*\) and the necessary mask signs of the stationary point. For rank deficiency the general pivot solution is affine in the free coordinates \(z_K\); use only those hinge/constraint signs independent of all free coordinates (identically zero coefficients). This relaxation suffices: every residual rank-deficient case is excluded already by these necessary signs.

For a nonzero rational polynomial ratio, factor numerator and denominator over the integers. Away from the zeros of the finitely many factors, even powers cancel from its sign, common factors cancel, and common-sign homogeneous coefficient tests eliminate known factors. A required sign inconsistent with these tests excludes the mask. A zero hinge numerator imposes no sign condition; every other weak sign becomes strict on the dense generic set. The objective negativity is strict. The remaining conditions are finite conjunctions of strict sign requirements on products of irreducible bivariate polynomials.

## 4. Exact sign feasibility for the residual cases

The 977 masks reduce to 319 zero objectives, 140 nonnegative objectives, 37 generically inconsistent systems and 481 residual systems (452 full rank, 25 rank two, four rank one). Of the residual, 399 are excluded by individual factor signs, including every rank-deficient system. A further 77 have direct contradictory product signs. Only five full-rank strict sign systems remain.

For each of those, use sign-invariant planar cylindrical algebraic decomposition on (3). Factor the polynomials, and project the univariate factors, leading coefficients and discriminants (resultants with the \(b\)-derivative) and pairwise \(b\)-resultants, including both domain lines. The nonconstant-\(b\) irreducible factors have nonzero discriminant in characteristic zero; distinct such factors have nonzero resultant unless associate, which can be treated as one factor. Away from the projected roots, all simple real roots in \(b\) vary continuously without crossings, hence signs are invariant on the open sectors between them. The projections and all specialized polynomials use exact rational factorization and simultaneous real-root isolation; between disjoint isolating intervals choose rational samples. Sign tests use integer numerator evaluations after clearing positive denominators. All sectors of the strict triangle are checked, and none satisfies the conjunction. No lower-dimensional cells are needed: a conjunction of strict inequalities is open, so if feasible it would meet a generic sector. Likewise the original inequality is extended to exceptional weights by continuity.

Together Sections 1–4 show that no negative global minimum exists for a dense subset of (3), proving (1) on the full weight simplex by continuity.

## 5. Reproduction

[Executable certificate](sharp-popoviciu-tail-agent7.py), Python 3 + SymPy 1.14.0, Linux/macOS (four fork workers for speed). Tested source SHA-256 0356f28044ffe5fcbb6578cf741bfbe828b0a5693524f635fca86a0f5302e1de, Git blob e7ddaa1946cf01ff38ee228c2977ff9d45abe7a2. Run python sharp-popoviciu-tail-agent7.py. Clean output:

    projection 54 polys
    vertical intervals 41
    arrangement 654 20 356 68 977
    stationarity {'inconsistent': 37, 'nonnegative': 140, 'residual': 481, 'zero': 319} residual ranks {1: 4, 2: 25, 3: 452}
    CAD (153161, ('cad-unsat', 83, 838, 22))
    CAD (368982, ('cad-unsat', 50, 250, 15))
    CAD (418905, ('cad-unsat', 84, 386, 18))
    CAD (596324, ('cad-unsat', 79, 1361, 25))
    CAD (612453, ('cad-unsat', 100, 1647, 25))
    PASS {'cad-unsat': 5, 'direct-conflict': 77, 'sign-excluded': 399} {'cells': 4482, 'max_factors': 25, 'vertical_intervals': 396}

The independent exploratory Z3 nonlinear real-arithmetic run also returned unsatisfiable for all 82 residual systems, but is not used in acceptance; the exact SymPy-only run above is sufficient. Independent agent audit requested, particularly of the completeness reduction and polynomial sign implementation.

## 6. Consequence for the sharp four-ball endpoint

Use the duality in the major-facet note. For weights \((A,l_1,l_2,l_3)\), \(B=1-A\), \(w_i=l_i/B\), \(r=p-1=1/(q-1)\), put \(b_0=2A^r/(A^r+B^r)\), \(m=\min w_i\). Whenever
\[
 1-b_0\le (m/(1-m))^r,
\]
the same exact value \(H_q(\lambda)=2^q(A^{-r}+B^{-r})^{-1/r}\le1\) follows using \(\alpha_i=b_0^{q-1}(B-l_i)\). This replaces the earlier conservative sufficient inward collar by the sharp universal Popoviciu factor, with no weight symmetry restriction.

At \(q_0=\log_2 3\), \(5/3<r<12/7\). If \(39/80\le A\le1/2\) and \(m\ge1/7\), then
\[
 1-b_0=\tanh[(r/2)\log(B/A)]
 < (12/7)/39=4/91 < 6^{-12/7}\le(m/(1-m))^r.
\]
The middle strict inequality is the exact integer test \(4^7 6^{12}<91^7\). Thus the major collar now overlaps the compact core throughout every profile with normalized remaining minimum at least \(1/7\), improving the preceding \(1/4\) overlap. This does not close the small-minimum-weight or zero-facet bands; the full sharp Hlawka threshold remains open.
