# Four contacts between nested regular polygons

## Status and scope

Research manuscript prepared by the Agent 19 author team, 14 December 2026. This is a complete mathematical proof using one explicitly identified published theorem about bicyclic polytopes. It has not been fully formalized in Lean, and this document does not assert that project review or promotion gates have been completed.

The target is MathOverflow question 447594, asked by Dan on 26 May 2023:

<https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc>

The question asks for an absolute bound on the number of boundary contacts when a regular outer n-gon contains a regular inner m-gon, gcd(m,n)=1, and the boundaries have no common side segment. It proposes four as the bound and a common reflection axis in the equality case. The page retrieved on 14 December 2026 displayed no answers. “No common side segment” is the precise interpretation used here: the two boundaries have no intersection containing a nondegenerate line segment.

## 1. Main results

**Theorem A.** Let n,m be integers at least three, with gcd(n,m)=1. Let Q be a regular n-gon and let P be a regular m-gon of positive circumradius contained in Q. If their boundaries have no common nondegenerate line segment, then

\[
|\partial P\cap\partial Q|\leq 4.
\]

The absolute maximum is four. Whenever there are four distinct contact points, P and Q share a reflection axis.

We prove the stronger incidence statement below. A *vertex–side incidence* means a pair consisting of a vertex of P and a side of Q containing that vertex. A vertex at a corner of Q contributes two incidences.

**Theorem B.** Under the coprimality and positive-radius hypotheses of Theorem A, the number of vertex–side incidences is at most four, even when the polygons share a boundary segment. Every placement with four incidences has a common reflection axis.

There is a further consequence for Croft's containment problem.

**Theorem C.** For coprime n,m at least three, every placement of a largest regular m-gon contained in a fixed regular n-gon shares a reflection axis with the outer polygon. Here largest can mean largest circumradius or largest area.

Theorem C establishes the common-axis assertion discussed in Section 9 of Dilworth and Mane's 2011 paper. We do not claim, without a separate comparison, that this manuscript verifies every radius formula or every auxiliary assertion in that paper.

## 2. A four-dimensional containment polytope

Apply a similarity to normalize the outer polygon as

\[
Q_n=\{z\in\mathbb R^2:\nu_i\cdot z\leq1\text{ for }0\leq i<n\},
\qquad
\nu_i=(\cos\phi_i,\sin\phi_i),\quad \phi_i=\frac{2\pi i}{n}.
\]

Thus the inradius of Q_n is one and its centre is the origin. Put

\[
\eta_j=(\cos\theta_j,\sin\theta_j),\qquad \theta_j=\frac{2\pi j}{m}.
\]

Every regular m-gon of positive radius can be written as

\[
P(c,w)=\operatorname{conv}\{c+M(w)\eta_j:0\leq j<m\},
\qquad
M(w)=\begin{pmatrix}u&-v\\v&u\end{pmatrix},\quad w=(u,v)\ne0.
\]

Its centre is c, its circumradius is \(\|w\|\), and its rotation angle is \(\arg w\). Using only orientation-preserving similarities loses no polygon: reflection sends the standard regular m-gon to itself as an unlabeled set, after a rotation if necessary.

Write \(X=(c_x,c_y,u,v)\in\mathbb R^4\), and define

\[
p_{ij}=
\bigl(\cos\phi_i,\sin\phi_i,
\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j)\bigr).
\tag{2.1}
\]

Direct multiplication gives

\[
\nu_i\cdot(c+M(w)\eta_j)=p_{ij}\cdot X.
\]

Consequently, containment is equivalent to the nm linear inequalities

\[
X\in E:=\{X\in\mathbb R^4:p_{ij}\cdot X\leq1
\text{ for every }i,j\}.
\tag{2.2}
\]

Equality in inequality (i,j) means precisely that the jth vertex of the inner polygon is on the ith side of the outer polygon. The inequalities therefore count the desired incidences, including the two incidences of a shared corner.

Set

\[
B=\operatorname{conv}\{p_{ij}:0\leq i<n,\ 0\leq j<m\}.
\]

We record the needed elementary facts about B and E.

**Lemma 2.1.** B is four-dimensional, the origin is in its interior, and the nm displayed points are its distinct vertices. Therefore E is the bounded polar polytope \(B^\circ\). A vertex Y of E corresponds to the facet

\[
F_Y=\{p\in B:p\cdot Y=1\},
\]

whose vertices are exactly the rows \(p_{ij}\) of the inequalities active at Y.

**Proof.** The nm rows are distinct: their first two coordinates determine i modulo n, after which their last two coordinates determine j modulo m. Each has squared norm two. For a fixed row p, the functional \(q\mapsto p\cdot q\) is strictly maximized among the displayed rows at q=p, since equality in Cauchy–Schwarz for two equal-length vectors with positive inner product requires equality of the vectors. Thus every row is an exposed vertex of B.

The sum of all the rows is zero. Indeed, the first two coordinates sum to zero over i and the last two sum to zero over j for each fixed i.

Suppose a linear functional \((a,b,s,t)\) vanishes on all rows. For fixed i, averaging over j shows \(a\cos\phi_i+b\sin\phi_i=0\). Subtraction leaves

\[
s\cos(\phi_i-\theta_j)+t\sin(\phi_i-\theta_j)=0
\quad\text{for every }j.
\]

The vertices of a regular m-gon, m≥3, span \(\mathbb R^2\), so s=t=0. Varying i then gives a=b=0. The rows linearly span \(\mathbb R^4\). Because their average is zero, their affine span also contains zero, and hence is all of \(\mathbb R^4\).

If zero were on the boundary of B, a nonzero supporting functional would be nonnegative on every row. Their zero sum would force that functional to vanish on every row, contrary to spanning. Thus zero is interior. The assertions about the polar and its facet–vertex correspondence follow from the elementary polar duality of full-dimensional polytopes containing zero in their interiors. ∎

## 3. The published facet theorem used here

Define the periodic map

\[
\Psi(x,y)=(\cos2\pi x,\sin2\pi x,\cos2\pi y,\sin2\pi y).
\]

The following is the sole non-elementary imported result. It is Smilansky's facet theorem, restated as Theorem 1 on page 1864 of Bisztriczky–Lawrence [2]. The original reference is Smilansky [3].

**Imported theorem (Smilansky, paraphrased).** Let L be a discrete rank-two additive subgroup of \(\mathbb R^2\) containing \(\mathbb Z^2\), and suppose \(\operatorname{conv}\Psi(L)\) is four-dimensional. Its facets are exactly the three-dimensional hulls \(\operatorname{conv}\Psi(S)\) obtained from sets S of these types:

1. the lattice points on two successive nonempty vertical fibers;
2. the lattice points on two successive nonempty horizontal fibers;
3. the four vertices of a lattice parallelogram containing no further lattice points, whose two side directions have opposite signs of slope.

“Successive” means that no parallel fiber strictly between the two contains a lattice point. A set of the third type is called an S-parallelogram. We use only the necessity direction of the theorem and the fact that its third type consists of four parallelogram vertices. In particular we do not need a test for which candidate parallelograms have three-dimensional images.

For our problem take

\[
L=\left\{\left(\frac{i}{n},\frac{i}{n}-\frac{j}{m}\right):i,j\in\mathbb Z\right\}.
\tag{3.1}
\]

It is a rank-two lattice: the displayed map from \(\mathbb Z^2\) has an invertible linear matrix. It contains \(\mathbb Z^2\), because (1,0) arises from (i,j)=(n,m) and (0,1) from (i,j)=(0,−m). Equation (2.1) shows that

\[
B=\operatorname{conv}\Psi(L).
\]

Lemma 2.1 verifies the remaining, four-dimensionality, hypothesis of the imported theorem.

## 4. Noncollapsed vertices have exactly four incidences

Call a parameter vector \(X=(c,w)\) *collapsed* when w=0. It then represents the singleton {c}, rather than a positive-radius regular polygon.

**Lemma 4.1.** If gcd(n,m)=1, a horizontal fiber of L has exactly one image under \(\Psi\).

**Proof.** If two lattice points on that fiber are represented by (i,j) and (i′,j′), then

\[
m(i-i')=n(j-j').
\]

Coprimality gives i−i′=nk and j−j′=mk for some integer k. Their first coordinates differ by k and their second coordinates are equal; their images under \(\Psi\) therefore coincide. The fiber is nonempty by hypothesis, so its image has exactly one point. ∎

Thus two horizontal fibers give at most two points and cannot have a three-dimensional hull. They do not produce facets of B.

**Lemma 4.2.** A vertex of E whose corresponding facet is of vertical-fiber type is collapsed.

**Proof.** Fix one vertical fiber \(x=i/n\) occurring in the facet. Modulo integer translation in the second coordinate, it contains all m points obtained by varying j in (3.1). Consequently its images are all the rows \(p_{ij}\), with i fixed. If Y=(c,w) is the corresponding vertex of E, then

\[
p_{ij}\cdot Y=1\qquad(0\leq j<m).
\]

The last-coordinate expression is a linear functional of the vertices of a regular m-gon, and is constant in j. Its average is zero, so that constant is zero. Since these m≥3 vertices span the plane, the functional is zero and w=0. ∎

**Proposition 4.3.** Every noncollapsed vertex Y of E has exactly four active inequalities, whose rows form a tetrahedral facet of B. The four rows are linearly independent.

**Proof.** By the facet theorem and Lemmas 4.1–4.2, its facet must be the image hull of an S-parallelogram. The hull is three-dimensional and has at most four displayed points, so these points are affinely independent and form a tetrahedron. There can be no additional vertex of B in the facet: such a point would be a nonvertex of the tetrahedron and hence a nonvertex of B, contradicting Lemma 2.1. Thus exactly four inequalities are active.

Finally, their affine hull is the hyperplane \(p\cdot Y=1\), which does not contain zero. Four affinely independent points in such a hyperplane are linearly independent. Explicitly, a linear relation among them has coefficient sum zero after taking its inner product with Y; affine independence then makes every coefficient zero. ∎

## 5. The bound for every placement

The passage from vertices of E to arbitrary feasible parameters is essential; counting only generic or locally optimal placements would not settle the question.

**Lemma 5.1.** If X is any noncollapsed point of E, there is a noncollapsed vertex Y of E such that every inequality active at X is active at Y.

**Proof.** As E is a bounded polytope, write

\[
X=\sum_{k=1}^s\lambda_kY_k,
\qquad \lambda_k>0,\quad \sum_k\lambda_k=1,
\]

with each Y_k a vertex of E. At least one Y_k is noncollapsed, since otherwise the w-component of X would be zero. If an inequality p·X≤1 is active, then

\[
1=p\cdot X=\sum_k\lambda_k(p\cdot Y_k),\qquad p\cdot Y_k\leq1.
\]

Positivity of the weights forces p·Y_k=1 for every k. Select any noncollapsed Y_k. ∎

Proposition 4.3 now gives at most four active inequalities at every noncollapsed X. This proves the incidence bound in Theorem B.

To obtain the boundary-contact bound, let z belong to \(\partial P\cap\partial Q\). If z is not a vertex of P, then it is in the relative interior of one of its edges [a,b]. Choose an outer supporting side line through z, with defining inequality \(\nu\cdot x\leq1\). As z is a strict convex combination of a and b and both lie in Q, equality at z forces equality at both endpoints. Thus the whole nondegenerate segment [a,b] lies on \(\partial Q\), contrary to the no-common-segment hypothesis. Every boundary contact is therefore a vertex of P. Each such vertex contributes at least one active inequality, so the number of distinct contacts is at most four.

## 6. Four incidences force a common axis

We first identify the symmetry of a noncollapsed vertex Y=(c,w) of E. Its facet is the image of an S-parallelogram S. Let h be the centre of that parallelogram. Its opposite vertices sum to 2h, so 2h∈L, and the map

\[
\ell\longmapsto 2h-\ell
\]

preserves L and S.

Under \(\Psi\), this map is the orthogonal transformation R which reflects the first coordinate plane in the line of angle \(2\pi h_x\) and the second coordinate plane in the line of angle \(2\pi h_y\). This follows from the elementary identity that circle reflection in the line of angle α sends angle t to 2α−t. Hence R preserves B and the facet corresponding to Y.

The polar vector defining this facet with right-hand side one is unique, because its four vertices are linearly independent. Since R is orthogonal and preserves the facet, RY is another such vector, so RY=Y. Consequently c lies in the first reflection line and w lies in the second.

By (3.1), there are integers I,J with

\[
2h=\left(\frac I n,\frac I n-\frac J m\right).
\]

Define

\[
\alpha=\frac{\pi I}{n},\qquad
\beta=\pi\left(\frac I n-\frac J m\right).
\]

The line \(\ell_\alpha\) through the origin at angle α is a reflection axis of Q_n, and c lies on it. Since w≠0 and w lies in the line of angle β, the rotation angle θ=arg(w) satisfies θ≡β modulo π. Therefore

\[
\alpha-\theta\in \frac\pi m\mathbb Z.
\]

The axes of the rotated regular m-gon P(c,w) are precisely the lines through c with angles \(\theta+k\pi/m\). Thus \(\ell_\alpha\) is an axis of P as well as of Q.

Now suppose an arbitrary noncollapsed X∈E has four active inequalities. Lemma 5.1 supplies a noncollapsed vertex Y having all four among its active inequalities. Proposition 4.3 says Y has exactly those four, with independent rows. The equations \(p\cdot X=1\) and \(p\cdot Y=1\) for those four rows force X=Y. The common-axis conclusion just proved applies to X. This completes Theorem B. If there are four distinct boundary contacts, there are at least four incidences and hence exactly four; Theorem A's equality assertion follows.

## 7. Exact sharp example

Let Q be the square [−1,1]². Set

\[
C=\cos\frac\pi{20},\qquad
D=\cos\frac{3\pi}{20},\qquad
r=\frac2{C+D},\qquad
\delta=\frac{C-D}{C+D}.
\]

Consider the regular pentagon with vertices

\[
v_j=\delta(1,1)+r\left(
\cos\left(\frac\pi4+\frac{2\pi j}5\right),
\sin\left(\frac\pi4+\frac{2\pi j}5\right)
\right),\qquad j=0,\ldots,4.
\]

The identities \(\delta+rD=1\) and \(\delta-rC=-1\) give

\[
\begin{aligned}
v_0&=(\delta+r/\sqrt2,\ \delta+r/\sqrt2),\\
v_1&=(\delta-r\sin(3\pi/20),\ 1),\\
v_2&=(-1,\ \delta-r\sin(\pi/20)),\\
v_3&=(\delta-r\sin(\pi/20),\ -1),\\
v_4&=(1,\ \delta-r\sin(3\pi/20)).
\end{aligned}
\]

All nondisplayed boundary coordinates are strictly between −1 and 1. Indeed, 0<δ<1 and

\[
0<\sin(\pi/20)<C,\qquad 0<\sin(3\pi/20)<C,
\]

so each coordinate of the form δ−r sin(t) lies strictly between δ−rC=−1 and δ<1. The coordinates of v_0 are positive and less than one because

\[
D=\cos(3\pi/20)>\cos(\pi/4)=1/\sqrt2.
\]

All five vertices lie in Q, so convexity puts the pentagon in Q. Exactly v_1,v_2,v_3,v_4 lie on its boundary, each on a different square side and none at a corner. No pentagon edge shares a side line with Q, because such an edge would have both endpoints on one square side, whereas the four boundary vertices lie on four different sides and v_0 is interior. Thus there are precisely four contacts and no common boundary segment. Finally gcd(4,5)=1. The common reflection axis is y=x.

This verifies the sharp example entirely by exact identities and strict trigonometric inequalities; numerical coordinates are unnecessary.

## 8. Largest nested polygons: proof of Theorem C

The circumradius objective \(X=(c,w)\mapsto\|w\|\) is continuous on the compact polytope E. Its maximum R is positive, since a sufficiently small regular m-gon centred at zero is feasible. Let X be any maximizer and express it as a positive convex combination of vertices Y_k=(c_k,w_k). Then

\[
R=\left\|\sum_k\lambda_kw_k\right\|
\leq\sum_k\lambda_k\|w_k\|\leq R.
\]

Both inequalities are equalities. Every \(\|w_k\|\) equals R, and equality in the Euclidean triangle inequality makes all w_k have the same direction. They therefore all equal w, the w-component of X. In particular every Y_k is noncollapsed and, by Section 6, its placement shares an axis with Q_n.

For this fixed w, the angle of such an axis is unique modulo π. To see this, if α and α′ are two possibilities, then

\[
\alpha-\alpha'\in \frac\pi n\mathbb Z\cap\frac\pi m\mathbb Z
=\pi\mathbb Z,
\]

where the last equality uses gcd(n,m)=1. All centres c_k therefore lie on the same line through the origin. Their convex combination c also lies on it. The orientation w has the same reflection direction, so the placement X shares that axis with Q_n.

The area of a regular m-gon of circumradius r is

\[
\frac m2\sin\frac{2\pi}{m}\,r^2.
\]

For fixed m, maximizing area is equivalent to maximizing r. This proves Theorem C.

## 9. Dependency and verification record

The main argument has a single imported mathematical dependency: the precise facet classification in Section 3. Every hypothesis of that theorem is checked explicitly. The rest uses elementary trigonometry, finite-dimensional polytope duality, convex combinations, and coprimality. No generic-position assumption, numerical optimizer, or claim that all placements are vertices is used.

A local exploratory program, `regular_contacts_search.py`, formed the rows (2.1) and inspected numerical convex hulls for coprime pairs with outer n from 3 to 35 and inner m from 5 to 35. It found no placement with five contacts. This experiment suggested the proof structure but is not evidence on which any theorem here depends. The exact example in Section 7 is checked analytically.

The manuscript does not include a Lean verification of the full geometric theorem. A Lean development should preserve the distinction between the containment reduction, the imported Smilansky theorem, and the geometric interpretation; proving only an abstract counting lemma would not formalize the original problem by itself.

## References and source routing

[1] Dan, MathOverflow question 447594, 26 May 2023. The target asks for the absolute contact maximum for coprime side counts and proposes four with common-axis equality. Retrieved 14 December 2026.

<https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc>

[2] T. Bisztriczky and Jim Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876. DOI: 10.1016/j.disc.2012.02.014. Theorem 1 and its immediately preceding definitions, p. 1864, give exactly the facet theorem used in Section 3. The retrieved full article text identifies the journal, authors, pagination, DOI, and the three types of S-sets. There is no cyclic-group restriction in that theorem.

Publisher record: <https://www.sciencedirect.com/science/article/pii/S0012365X12000866>

Full article text consulted: <https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes>

Author's publication listing, independently confirming the bibliographic entry: <https://math.gmu.edu/~lawrence/>

[3] Zeev Smilansky, *Bi-cyclic 4-polytopes*, Israel Journal of Mathematics 70 (1990), 82–92. DOI: 10.1007/BF02807220. Original theorem attribution; the proof above uses the explicit full statement available in [2], rather than assuming access to the full text of [3].

<https://doi.org/10.1007/BF02807220>

[4] S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons* (2011). DOI: 10.1007/s00022-011-0065-3. Section 9 discusses the common-axis assertion for optimal coprime containments. An author-hosted published PDF was consulted. This paper is contextual and is not an input to the proof of Theorems A–C.

<https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>

[5] S. J. Dilworth and S. R. Mane, *Inscribing a regular m-gon in a regular n-gon*, Journal of Geometry 97 (2010), 59–67. DOI: 10.1007/s00022-010-0043-1. This related result concerns placements for which every inner vertex is a boundary contact; it does not by itself establish the four-contact bound for arbitrary m. It is not a dependency of the proof.

<https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf>
