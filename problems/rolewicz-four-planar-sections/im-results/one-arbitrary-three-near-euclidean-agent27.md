# One fixed nonparallelogram norm and three nearly Euclidean norms coexist

**Author-level partial result, Agent27, 12 December 2026.** The general four-norm obstruction question of [MathOverflow 153824](https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry) remains open. This theorem substantially enlarges the all-near-Euclidean class. No differentiability or curvature hypothesis is placed on the three varying norms.

## Theorem

Let \(X_0\) be any real two-dimensional normed space whose unit ball is not a parallelogram. There exists \(\eta(X_0)>0\) such that, if \(X_1,X_2,X_3\) are any three two-dimensional real normed spaces of Banach–Mazur distance less than \(1+\eta(X_0)\) from the Euclidean plane, all four admit linear isometric embeddings into one real three-dimensional normed space. The four embedded planes can be taken distinct, and any three of them have zero common intersection. The tolerance need not be uniform in \(X_0\).

## 1. Three smooth contact directions

Write \(p_0\) for the norm of \(X_0\). Select three smooth unit vectors \(e_1,e_2,e_3\) whose unique norming functionals \(f_1,f_2,f_3\) are distinct up to sign. This is possible: smooth points are dense in the boundary of a planar convex body (locally its boundary is a graph of a convex function, differentiable except at countably many interior parameters). If the unique supporting lines at all smooth points had at most two pairs of opposite normals, these dense boundary points would lie in at most four supporting lines. By closure the whole boundary would lie in those lines, and the full-dimensional bounded symmetric body would be their halfplane intersection, a parallelogram.

In particular \(e_i,e_j\) are linearly independent for \(i\ne j\), and \(|f_i(e_j)|<1\). Indeed equality would make \(\pm f_i\) a norming functional for the smooth point \(e_j\).

Choose an auxiliary Euclidean structure on \(X_0\) making all three \(e_i\) unit vectors. To see it exists, express \(e_3=\alpha e_1+\beta e_2\), with \(\alpha\beta\ne0\). The norm triangle inequality gives
\[
\bigl||\alpha|-|\beta|\bigr|<1<|\alpha|+|\beta|.
\]
Both strict inequalities follow because equality in one of the corresponding triangle inequalities would give a common norming functional for two appropriately signed \(e_i\)'s. Put \(\langle e_1,e_2\rangle=(1-\alpha^2-\beta^2)/(2\alpha\beta)\) and \(\langle e_i,e_i\rangle=1\) for \(i=1,2\). The displayed strict inequalities imply the Gram matrix is positive definite, and \(\|e_3\|_2=1\).

## 2. A baseline arrangement with strict extension property

Identify \(X_0\) with the horizontal plane \(E_0\) of an auxiliary Euclidean \(\mathbb R^3=E_0\oplus\mathbb R z\), with \(z\) a vertical unit vector. Use the Euclidean identification of linear functionals and vectors, and write \(D_0\subset E_0\) for the dual unit ball of \(p_0\). Let \(m_i\) be a horizontal unit vector perpendicular to \(e_i\). Put
\[
w_i=(z+\varepsilon_i m_i)/\sqrt{1+\varepsilon_i^2},\qquad E_i=\operatorname{span}(e_i,w_i)
\quad(i=1,2,3).
\]
Choose \(\varepsilon_1=\varepsilon_2=0\), with \(\varepsilon_3\ne0\) arbitrarily small. Then \(E_i\cap E_0=\mathbb R e_i\), \(E_1\cap E_2=\mathbb R z\), and \(z\notin E_3\). Any three of these four planes have zero common intersection. Prescribe Euclidean norms on \(E_1,E_2,E_3\), with dual unit disks \(D_i\).

We prove the following stronger property of these fixed planes for sufficiently small nonzero \(\varepsilon_3\): for every \(i\) and every \(f\in D_i\), there exists an ambient linear functional \(F\) extending \(f\), such that all other restrictions lie in their prescribed dual balls, and all are interior except possibly one. If a restriction on \(E_j\) is noninterior, the functional \(F|_{E_j}\) is uniquely determined among \(D_j\) by its restriction to \(E_i\cap E_j\).

**Starting with \(f\in D_0\).** At most one of the three numbers \(|f(e_i)|\) can be equal to 1, since the saturation sets are the disjoint pairs \(\{\pm f_i\}\). By compactness, choose \(\gamma>0\) so at most one of them is greater than \(1-\gamma\). An ambient extension with vertical coordinate \(s\) has restriction coordinates on \(E_j\)
\[
(f(e_j),\, (s+\varepsilon_j f(m_j))/\sqrt{1+\varepsilon_j^2}).
\]
If none exceeds \(1-\gamma\), choose \(s=0\). If the exceptional index is \(i\), choose \(s=-\varepsilon_i f(m_i)\). The boundedness of \(D_0\) makes the second coordinate uniformly small for small tilts. Thus every other disk restriction is strictly interior, and the exceptional one, if any, has second coordinate zero and is on its boundary only when \(|f(e_i)|=1\). In the latter case its common-line coordinate determines the unique point of the Euclidean disk.

**Starting with \(f=q e_i+r w_i\in D_i\), \(i>0\).** Fix \(q_*>0\) smaller than one quarter of an inscribed Euclidean radius of \(D_0\), and smaller than \(1/2\).

* For \(|q|\le q_*\), use the ambient vector \(F=f\). Its horizontal component has length at most \(q_*+|\varepsilon_i|\), hence is strictly interior to \(D_0\). Every other disk projection has length at most 1; equality implies \(f\) is a unit vector in the intersection of \(E_i\) and that other plane. There is at most one such other plane, since no triple of planes shares a line. Its restriction is uniquely fixed by the common-line coordinate.
* For \(|q|\ge q_*\), prescribe horizontal component \(q f_i\) and vertical coordinate
\[
s=r\sqrt{1+\varepsilon_i^2}-\varepsilon_i q f_i(m_i).
\]
This exactly extends the prescribed \(f\). The horizontal component lies in \(D_0\), strictly interior if \(|q|<1\). At zero tilt, on every \(E_j\), \(j>0, j\ne i\), the squared length of the projected vector is \(q^2 f_i(e_j)^2+r^2\), at most \(1-q_*^2(1-c^2)\), where \(c=\max_{i\ne j}|f_i(e_j)|<1\). Uniform continuity on the compact set \(q^2+r^2\le1\) gives the same strict inequality with a positive (possibly smaller) gap for sufficiently small tilts. If the horizontal restriction is noninterior then \(|q|=1\), and smoothness of \(e_i\) uniquely specifies it from the common-line coordinate.

These cases prove the strict extension property simultaneously for all four planes.

## 3. Stability under compatible small perturbations

The following compactness argument works for arbitrary prescribed planar dual balls, not just disks. Let fixed planes \(E_0,\dots,E_3\) satisfy the preceding extension property for dual balls \(D_i\). Suppose perturbed full-dimensional symmetric compact convex dual balls \(D_i^{(k)}\subset E_i^*\) converge to \(D_i\) in Hausdorff distance. Assume exact pairwise compatibility: their restrictions to \(E_i\cap E_j\) agree as intervals for every pair \(i,j\). Then for all large \(k\) they have a common ambient extension ball.

Indeed set \(D^{(k)}=\bigcap_i\{F:F|_{E_i}\in D_i^{(k)}\}\). It is compact, symmetric, convex and full-dimensional (the planes span the ambient space and each ball contains a neighborhood of zero). If its restriction to some \(E_i\) does not equal \(D_i^{(k)}\), pick a nonextendable \(f_k\in D_i^{(k)}\); pass to a subsequence with \(i\) constant and \(f_k\to f\in D_i\). Let \(F\) be the baseline extension from Section 2.

If all other restrictions are interior, choose \(F_k\to F\) extending \(f_k\) using a fixed linear right inverse of the restriction map. Interior points of a full-dimensional limit convex body remain interior for all nearby points in the approximating convex bodies (e.g. by convergence of their support functions). Thus \(F_k\in D^{(k)}\) for large \(k\), contradiction.

If exactly one other plane \(E_j\) is tight, compatibility gives \(g_k\in D_j^{(k)}\) agreeing with \(f_k\) on their intersection line. Every convergent subsequence of \(g_k\) limits to a member of \(D_j\) agreeing with \(f\) on that line; by the uniqueness clause of the extension property, this must be \(F|_{E_j}\). Consequently \(g_k\to F|_{E_j}\). Since \(E_i+E_j=\mathbb R^3\), there is a unique ambient extension \(F_k\) of the agreeing pair \(f_k,g_k\), and the linear inverse defining it is continuous. Hence \(F_k\to F\), and every remaining restriction is interior for all large \(k\). Again a contradiction. This proves stability. Taking the support function of \(D^{(k)}\) gives the required ambient norm because every prescribed dual ball is its exact projection.

## 4. Normalizing the three shared directions of each varying plane

We keep \(X_0\) fixed. For each of \(E_1,E_2,E_3\) the intersections with the other three planes are distinct lines. Choose unit Euclidean representatives \(a,b,c\) in them. Then \(c=\alpha a+\beta b\) with \(\alpha\beta\ne0\).

Suppose planar norms \(p_k\) tend uniformly to the Euclidean norm on the unit circle, after linear identification. Let \(u_k=a/p_k(a)\). Choose a continuous Euclidean circular arc \(b(t)\) with \(b(0)=b\), parametrized by angle \(t\), and set \(v_k(t)=b(t)/p_k(b(t))\). The continuous functions
\[
t\longmapsto p_k(\alpha u_k+\beta v_k(t))
\]
converge uniformly near zero to \(\|\alpha a+\beta b(t)\|_2\). The latter equals 1 at zero and has nonzero derivative there, since \(a,b\) are independent and \(\alpha\beta\ne0\). On small opposite sides of zero its values straddle 1. The intermediate value theorem and uniform convergence therefore give \(t_k\to0\) with \(p_k(\alpha u_k+\beta v_k(t_k))=1\). Let the linear map \(T_k\) send \(a\) to \(u_k\) and \(b\) to \(v_k(t_k)\). It is invertible for large \(k\) and tends to the identity. The pulled-back norm \(p_k(T_k\cdot)\) is exactly 1 on all three shared unit directions and converges uniformly to the Euclidean norm.

Apply this independently on \(E_1,E_2,E_3\). It makes the norms exactly compatible on every pair intersection, including \(E_0\), since \(p_0(e_i)=1\). Compatibility of the primal restrictions implies compatibility of the dual restriction intervals by the dual norm formula on a line. Uniform primal convergence implies Hausdorff dual ball convergence. Section 3 now gives simultaneous realizability. If no \(\eta(X_0)>0\) as in the theorem existed, a sequence of counterexample triples of Banach–Mazur distances tending to 1 would give precisely these convergent perturbations, a contradiction.

## Scope

The result is analytic, with independent review and literature priority pending. The parallelogram exception reflects the three-distinct-smooth-contact argument: a parallelogram has only two opposite pairs of norming functionals at smooth points. No impossibility is claimed in that exceptional case. We do not assert that every four arbitrary normed planes coexist. The theorem is independent of the regular-polygon and explicit disk-square-hexagon-octagon constructions, and uses the fixed-plane dual gluing criterion proved in [tetrahedral-gluing-agent27.md](tetrahedral-gluing-agent27.md).
