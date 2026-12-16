# Contact rigidity for arbitrary pairs of nested regular polygons

**Author:** Agent 73, 14 December 2026.  
**Status:** complete author-level companion; independent persistent-identity review and scoped priority assessment are pending.  
**Relationship to the original:** this manuscript extends the four-dimensional method in Agent 19's frozen coprime-contact proof, blob `34d15837492246879cf8ab4eb23c6331690d3419`. It is separate from Agent 73's independent review of those unchanged original bytes. It creates no additional original-question count.

**Concurrent companion:** while this manuscript was being prepared, Agent 19 published [the exact contact formula](regular-polygon-contact-formula-agent19.md), blob `69c8b06e1126154a35ed610aee4b4543b8a01c4b`, with the same distinct-contact maximum and the nonconcentric four-incidence upper bound. These overlapping author-level derivations share the credited original model and odd-facet construction; neither is an additional independent persistent review of the other. The present manuscript also proves the exact incidence maximum, common-axis rigidity at four nonconcentric incidences, the exceptional corner-homothety equality faces, and nonconcentric sharpness for every pair. The shared conclusions are counted only once.

## 1. Statements and conventions

Let Q be a regular n-gon and P a regular m-gon of positive circumradius, with P contained in Q and n,m at least three. Write

\[
d=\gcd(n,m),\qquad \ell=\operatorname{lcm}(n,m).
\]

A **vertex–side incidence** is a pair consisting of a vertex of P and a side of Q containing it. We write I(P,Q) for the number of these pairs. An inner vertex at an outer corner contributes two incidences. In the first two theorems, shared boundary segments are allowed.

The polygons are **nonconcentric** when their centres differ. A common reflection axis is one geometric line that is an axis of both polygons.

**Theorem 1 (nonconcentric rigidity).** Every nonconcentric containment satisfies

\[
I(P,Q)\leq4.
\]

If equality holds, P and Q share a reflection axis. For every fixed pair n,m at least three, the maximum number of incidences among nonconcentric containments is exactly four.

**Theorem 2 (all-placement incidence maximum).** For every fixed n,m at least three,

\[
\max_{P\subseteq Q} I(P,Q)=\max\{4,2d\}.
\]

The maximum is over all positive-radius placements and scales of the inner regular m-gon. In particular, five or more incidences force concentricity.

For distinct boundary contacts we impose the extra condition that the intersection of the two boundaries contain no nondegenerate line segment. Let C(P,Q) denote the number of distinct boundary contact points under that condition.

**Theorem 3 (exact boundary maximum for every pair).** For every n,m at least three,

\[
\boxed{\max C(P,Q)=\min\{n,m,\max(4,2d)\}.}
\]

Equivalently, for d at least two,

\[
\max C(P,Q)=
\begin{cases}
d,& n\mid m\text{ or }m\mid n,\\
2d,& n\nmid m\text{ and }m\nmid n.
\end{cases}
\]

For coprime pairs the maximum is three if the smaller side count is three, and four otherwise. The distinction between incidences and contacts is essential: a general four-incidence vertex need not have four distinct contacts or avoid a shared segment. We establish the fixed-pair coprime lower bound using the particular odd facet constructed by Agent 19, whether or not that placement maximizes the radius.

## 2. Source scope and credited dependencies

The original question [MO447594] asks for the absolute number of contacts under coprimality and no coinciding side segment, and conjectures common-axis equality. Agent 19's manuscript settles that original through the polar method used below. Our conclusions concern arbitrary gcd, the role of nonconcentricity, the sharp incidence counts, and the exact boundary maximum for every fixed pair.

The coprime lower-bound construction is credited to Agent 19's exact-radius companion [A19R, Sections 2, 4–5], with the label calculation in [A19C, Section 1]. Its use here is restricted to the always-feasible odd facet. We reconstruct that lemma below and observe that it supplies the required contacts even when the even candidate has larger radius. We make no claim to a new radius or optimal-contact classification.

The classification of **complete inscription**, where every vertex of P lies on the boundary of Q, is already prior work. Dilworth–Mane [DM10, Theorem, p.59] prove that inscription is possible exactly when m is three or four, or when m divides 2n. They also determine concentricity in the larger-m cases. Their proof assumes every inner vertex is a boundary point; it does not by itself bound an arbitrary proper subset of contacts. We claim no new inscription classification or additional original count for its recovery.

The sole imported structural theorem below is Smilansky's facet theorem [S90], in the full explicit formulation of Bisztriczky–Lawrence [BL12, p.1864, Theorem 1 and preceding definitions]. We use their definition for all rank-two lattices containing Z²; no cyclic-group or generic-position restriction is imposed. The remaining arguments are elementary convex geometry, trigonometry, and integer arithmetic. No full Lean formalization is claimed.

This paper does not pursue the scalar radius formula, uniqueness, or monotonicity questions in the coprime Croft optimization program [DM11]. Those are separate from the contact results proved here.

## 3. Literal four-dimensional containment model

Normalize Q to have centre zero and inradius one. Set

\[
\nu_i=(\cos(2\pi i/n),\sin(2\pi i/n)),\qquad
\eta_j=(\cos(2\pi j/m),\sin(2\pi j/m)).
\]

Thus

\[
Q=\{z:\nu_i\cdot z\leq1\text{ for all }i\}.
\]

Every inner regular m-gon can be represented as

\[
P(c,w)=\operatorname{conv}\{c+M(w)\eta_j:0\leq j<m\},
\qquad
M(w)=\begin{pmatrix}u&-v\\v&u\end{pmatrix},\quad w=(u,v)\ne0.
\]

Here c is the centre and the circumradius is \(\|w\|\). Reflection of the standard regular polygon produces no missing placements, because its reflected vertex set is the same up to rotation.

For X=(c,w), define the nm row vectors

\[
p_{ij}=\left(\nu_i,
\cos\left(\frac{2\pi i}{n}-\frac{2\pi j}{m}\right),
\sin\left(\frac{2\pi i}{n}-\frac{2\pi j}{m}\right)\right).
\]

Direct multiplication yields

\[
p_{ij}\cdot X=\nu_i\cdot(c+M(w)\eta_j).
\]

Therefore the full containment domain is the polytope

\[
E=\{X:p_{ij}\cdot X\leq1\text{ for all }i,j\}.
\tag{3.1}
\]

An active row is exactly one vertex–side incidence. We call w=0 **collapsed** and c=0 **concentric**. Collapsed parameters are retained in E only to use ordinary polytope arguments; the theorems concern w nonzero.

Put

\[
B=\operatorname{conv}\{p_{ij}\}.
\]

**Lemma 3.1.** B is four-dimensional, contains zero in its interior, and has exactly the nm displayed rows as its vertices. E is its bounded polar. The active rows at a vertex of E are precisely the vertices of the corresponding facet of B.

**Proof.** The first two coordinates determine i, and then the last two determine j, so the rows are distinct. All have norm sqrt(2). The dot-product functional of any one row is uniquely maximized there among the row set; thus each row is exposed.

Their sum is zero. A linear functional vanishing on all rows, averaged over j for fixed i, has first-plane part vanishing on every \(\nu_i\), hence zero. Its remaining part vanishes on a rotated regular m-gon and is also zero. This uses only n,m at least three. Hence the rows span R⁴. Their zero average makes the affine span R⁴ as well. If zero lay on a supporting hyperplane, positivity and the zero sum would make that supporting functional vanish on all rows, contrary to spanning. Thus zero is interior. The polar conclusions follow. ∎

## 4. The lattice and its facet types

Define

\[
\Psi(x,y)=(\cos2\pi x,\sin2\pi x,\cos2\pi y,\sin2\pi y),
\qquad
L=\{(i/n,i/n-j/m):i,j\in\mathbb Z\}.
\tag{4.1}
\]

L is a discrete rank-two additive subgroup and contains Z²: (1,0) and (0,1) arise from (i,j)=(n,m) and (0,-m). Its image under Psi is exactly the nm rows, so B=conv Psi(L).

Smilansky's theorem states that every facet of this full-dimensional B is the three-dimensional image hull of one of three types: all lattice points on two successive nonempty vertical fibres; the corresponding horizontal-fibre set; or the four vertices of an empty lattice parallelogram of the specified opposite-slope type. We refer to the last type as an **S-parallelogram**. Only this exhaustive classification and its four-point conclusion are used.

### Horizontal fibres

**Lemma 4.1.** Each nonempty horizontal fibre has exactly d images under Psi. Its first-plane images form a regular d-gon. The nonempty horizontal levels are `(1/ell)Z`, and the two fibres in a horizontal S-set have exactly 2d distinct image points.

**Proof.** Equality of second coordinates gives

\[
m(i-i')=n(j-j').
\]

Writing n=da and m=db with gcd(a,b)=1 gives differences i-i'=ak and j-j'=bk. Their first coordinates differ by k/d, producing exactly d images. The second coordinates of L are all integer multiples of d/(mn)=1/ell, by Bezout. Successive levels differ by 1/ell; their circle images are distinct because ell at least three. ∎

**Lemma 4.2.** Every horizontal-fibre facet has a concentric polar vertex.

**Proof.** For d=1 the image has only two points and cannot be a facet. For d at least three, equality on one fibre makes the first-plane coefficient c take a constant value on a regular d-gon. Averaging gives zero, and spanning then gives c=0.

For d=2, write the four image points as

\[
(a,q_1),\quad(-a,q_1),\quad(b,q_2),\quad(-b,q_2).
\]

If a,b failed to span the first plane, their affine hull together with the single difference q₂-q₁ would have dimension at most two. A facet is three-dimensional, so a,b span. Equality within the two pairs gives c·a=c·b=0, hence c=0. This includes the d=2 boundary without assuming one fibre alone spans the plane. ∎

### Vertical fibres and S-parallelograms

**Lemma 4.3.** Every vertical-fibre facet has a collapsed polar vertex. Every vertex of E with c and w both nonzero has exactly four active rows, which are linearly independent.

**Proof.** A vertical fibre at i/n contains all m rows with that fixed i. Equality on those rows says a linear functional with coefficient w is constant on a rotated regular m-gon. Averaging and spanning force w=0.

A vertex with both c and w nonzero therefore has an S-parallelogram facet. Its hull is three-dimensional with at most four points, so is a tetrahedron. There are no additional row vertices in that tetrahedron, because every row is a vertex of B. Its four affinely independent rows lie on a hyperplane p·X=1 not through zero and hence are linearly independent. ∎

Every collapsed vertex of E is an outer corner `(z,0)`. Indeed, at w=0 the centre ranges over Q; a centre that is not a vertex of Q lies in a nontrivial feasible segment in that coordinate plane and cannot be a vertex of E. An outer corner has exactly two active outer-side fibres, because n is at least three.

## 5. The active-face argument and the incidence bounds

**Lemma 5.1.** Suppose X is a positive convex combination of vertices Y_k of E. Every row active at X is active at every positive summand Y_k. If X has w nonzero, at least one summand has w nonzero.

**Proof.** If `p·X=1`, then

\[
1=\sum_k\lambda_k(p\cdot Y_k),\qquad
p\cdot Y_k\leq1,\quad\lambda_k>0,\quad\sum_k\lambda_k=1.
\]

Every summand must equal one. The second statement follows by projecting the convex combination onto the w-plane. ∎

Select a noncollapsed summand. Its facet is either horizontal, with 2d rows, or S-parallelogram, with four. Therefore every positive-radius placement satisfies

\[
I(P,Q)\leq\max(4,2d).
\tag{5.1}
\]

**Proposition 5.2.** Five or more active rows force c=0 whenever w is nonzero.

**Proof.** In any positive vertex decomposition, every noncollapsed summand has at least five active rows. Such a summand must be horizontal, so Lemma 4.2 makes it concentric.

If a collapsed summand Z occurred as well, it would be an outer corner, active on two outer sides. At any positive-radius placement Y, each outer side contains at most two inner vertices, since a line meets the inner circumcircle in at most two points. Thus Y and Z have at most four common active rows. This contradicts Lemma 5.1 applied to their common set of at least five.

No collapsed summand occurs. All summands are concentric, and their mean has c=0. ∎

This proves the upper bound in Theorem 1. It also explains why a mere generic-position argument is unnecessary: an arbitrary face with many active rows is forced entirely into the concentric plane.

## 6. Reflection at four nonconcentric incidences

### The vertex case

Let Y=(c,w) be a vertex of E with both coordinates nonzero. Its facet comes from an S-parallelogram with centre h. The lattice involution `a -> 2h-a` preserves L and that parallelogram, since 2h is the sum of two opposite lattice vertices.

Under Psi this is the orthogonal transformation consisting of reflection in the first plane about angle alpha=2pi h_x and in the second plane about beta=2pi h_y. It preserves B and the facet. The unique polar vector with right side one is therefore fixed: c lies on the alpha line and w lies on the beta line.

Since

\[
2h=(I/n,I/n-J/m)
\]

for integers I,J, we have

\[
\alpha=\pi I/n,\qquad \alpha-\beta=\pi J/m.
\]

The alpha line is an outer symmetry axis. Since w is nonzero, arg(w)=beta modulo pi; the inner axes have directions arg(w)+kpi/m through c. The same alpha line is consequently an inner symmetry axis.

### The possible nonvertex case

Now let X be nonconcentric, positive-radius, and have four active rows. Let F be its active face. If F contains a vertex Y with both coordinates nonzero, the four independent active rows at Y are exactly the four at X, so X=Y and the preceding proof applies.

Otherwise, a positive vertex decomposition of X must contain a collapsed corner Z=(z,0) and a concentric vertex Y=(0,w_Y): the nonzero c and w components require both types. Their four common active rows must include exactly two inner vertices on each of the two outer sides through z. Write those adjacent outer normals as a,b.

All active second-plane unit vectors at Y satisfy

\[
w_Y\cdot q=1.
\]

There are exactly two of them in the present case, q+ and q-. The four common rows therefore form the Cartesian rectangle

\[
(a,q_+),\ (a,q_-),\ (b,q_+),\ (b,q_-).
\tag{6.1}
\]

Subtracting equations at X gives

\[
c\cdot(a-b)=0,\qquad w\cdot(q_+-q_-)=0.
\]

The adjacent outer normals are not antipodal, since n>=3. The second pair is not antipodal either, because both have positive dot product one with w_Y. Hence c lies in the reflection bisector of a,b and w in that of q+,q-.

To identify these two reflections as a common physical axis, choose actual lifts of the four rows in L having the same two x-coordinates and the same two y-coordinates. This is possible by subtracting integer second-coordinate translations, which belong to L. The sum of an opposite pair belongs to L. If alpha and beta are the two reflection-bisector angles, this says exactly

\[
\alpha=\pi I/n,\qquad\alpha-\beta=\pi J/m
\]

for integers I,J, modulo the harmless pi ambiguity of a line. As before, c and w on these bisectors imply that the alpha line is an axis of both polygons. This completes the equality assertion in Theorem 1.

### Structure of the exceptional nonvertex equality

The preceding nonvertex case forces n|m. Both adjacent outer sides contain edges of the concentric regular m-gon Y, so the difference 2pi/n of their outward-normal angles is an integer multiple of 2pi/m. Thus m/n is an integer.

For n|m the lattice is the rectangular product `(1/n)Z x (1/m)Z`. The four equations (6.1) force

\[
X=(s z,t w_Y),\qquad s+t=1.
\]

Feasibility gives s,t>=0. For example, if s<0, use an outer normal with smaller dot product than one against z while keeping an active q; the Cartesian product of rows then produces a value greater than s+t=1. The analogous argument with an inactive q excludes t<0. Thus the active face is precisely the segment from Z to Y. Its nonconcentric positive-radius points are the strict intermediate homotheties of Y toward the outer corner z.

Consequently, when n does not divide m, every nonconcentric four-incidence placement is a vertex of the literal four-dimensional containment polytope. When n divides m, the exceptional corner-homothety families account for the nonvertex equalities.

## 7. Sharpness of the incidence bounds

### The concentric angular grid

The last-plane angles in the row set form the uniform ell-point grid

\[
\frac{2\pi k}{\ell},\qquad k=0,\ldots,\ell-1,
\]

each with multiplicity d. This follows either from Lemma 4.1 or from the surjective homomorphism

\[
\mathbb Z_n\times\mathbb Z_m\longrightarrow\mathbb Z_\ell,
\qquad(i,j)\longmapsto (m/d)i-(n/d)j.
\]

Take c=0 and

\[
w=\sec(\pi/\ell)(\cos(\pi/\ell),\sin(\pi/\ell)).
\]

The two grid phases zero and 2pi/ell attain the maximum dot product one; all other phases give a smaller value. This is a feasible positive-radius placement with exactly 2d incidences.

For d>=2, this attains (5.1). For d=1, E has some noncollapsed vertex because it contains positive-radius points. Its facet cannot be horizontal or vertical, so it has four active rows. Theorem 2 follows.

### Four nonconcentric incidences for every pair

If n|m, let Y be the concentric regular m-gon of apothem one whose side-normal directions include those of Q. Then Y is contained in Q and has two inner vertices on every outer side. For an outer corner z and 0<t<1, put

\[
P_t=(1-t)z+tY.
\]

Convexity gives P_t contained in Q. Its centre is `(1-t)z`, which is nonzero, and its radius is positive. Equality on an outer side occurs exactly when both z and the original inner vertex lie on that side. Only the two sides through z qualify, and each contains two inner vertices. Thus P_t has exactly four incidences. Shared segments here are allowed, as required by the incidence theorem.

Suppose next that n does not divide m. If E had no vertex with both coordinates nonzero, every vertex would lie in one of the two coordinate planes. Its sections there are Q and

\[
K=\{w:q\cdot w\leq1\text{ for all last-plane row vectors }q\},
\]

where K is the polar of the regular ell-gon. We would therefore have

\[
E=\operatorname{conv}((Q\times\{0\})\cup(\{0\}\times K)).
\]

Polarizing gives

\[
B=Q^\circ\times K^\circ.
\]

The Cartesian product of an n-gon and an ell-gon has n ell vertices, since its vertices are exactly the pairs of factor vertices. Lemma 3.1 gives exactly nm vertices for B. Hence ell=m, equivalent to n|m, a contradiction. A vertex with both coordinates nonzero exists. Lemma 4.3 makes it a four-incidence nonconcentric placement. This proves sharpness in Theorem 1 for every fixed pair.

## 8. Distinct boundary contacts without a common segment

If a point of the two boundaries lies in the relative interior of an inner edge, an outer supporting line through that point also contains both endpoints of the inner edge. The whole inner edge would be a common boundary segment. Under the no-common-segment condition, every contact is consequently an inner vertex. Also each outer side contains at most one inner vertex; otherwise their joining inner edge lies on that side. Thus

\[
C(P,Q)\leq m,\qquad C(P,Q)\leq n,\qquad C(P,Q)\leq I(P,Q).
\]

Together with Theorem 2 this proves the general displayed upper bound.

### Concentric constructions for d at least two

Choose a concentric angle strictly between a grid phase and its midpoint, for instance theta=pi/(3ell), and take radius sec(theta). Exactly one support phase is active. Its d row pairs have mutually distinct i and mutually distinct j, by the difference calculation in Lemma 4.1. They therefore give d distinct contacts, with no side containing two inner vertices and hence no shared segment. When one side count divides the other, min(n,m)=d and this construction is sharp.

If neither count divides the other, use the two-phase construction of Section 7. Two active pairs with the same i would require the phase difference 2pi/ell to be an integer multiple of 2pi/m. Since ell>=m, this happens only when ell=m, or n|m. Similarly, a repeated j would require ell=n, or m|n. Both are excluded. Hence all 2d incidences use distinct inner vertices and distinct outer sides. There is no common segment, and the construction has exactly 2d distinct contacts. For d>=2 this meets the upper bound. Indeed, when neither side count divides the other, n/d and m/d are both at least two, so min(n,m)>=2d.

### The credited odd-facet construction for coprime pairs

We now reconstruct the part of [A19R, Sections 2, 4–5] needed for fixed-pair attainment, together with the label calculation of [A19C, Section 1]. Its use does not depend on comparing the candidate radii.

Assume gcd(m,n)=1. There are integers i,j and a sign sigma satisfying

\[
0<i<m/2,\qquad 0<j<n/2,\qquad mj-ni=\sigma\in\{1,-1\}.
\tag{8.1}
\]

To see this, begin with a positive modular inverse j of m modulo n and i=(mj-1)/n. Both i and j are coprime to their respective moduli and hence neither ratio i/m, j/n is one half. They differ by 1/(mn). If they straddled one half, their distances from it would sum to at least (m+n)/(2mn)>1/(mn), a contradiction. They are therefore both below one half, or both above it; complement both representatives in the latter case. This also proves gcd(i,m)=gcd(j,n)=1.

Put

\[
\Delta=\frac{\pi}{mn},\qquad s=\frac{j\pi}{n},\qquad
x=\frac m{4i},\quad y=\frac n{4j},\qquad
\nu=\left\lfloor\min(x,y)+\tfrac12\right\rfloor.
\]

Then nu>=1 and

\[
\nu-\tfrac12\leq x,y\leq\nu+\tfrac12.
\tag{8.2}
\]

Indeed, no half-integer can lie strictly between x and y. If x<k+1/2<y, integrality would give m<=(4k+2)i-1 and n>=(4k+2)j+1, so ni-mj>=i+j>=2, contrary to (8.1); the reversed order is the same. Since x,y>1/2, the displayed choice of nu has the asserted properties.

The lattice vectors

\[
v=(j/n,\sigma/(mn)),\qquad e=(1,0)
\]

form a basis of L: they belong to L and their determinant has absolute value 1/(mn), the covolume of L. The four points

\[
S_\Delta=\{\nu v,(\nu+1)v,e+(1-\nu)v,e-\nu v\}
\tag{8.3}
\]

are the vertices of a lattice parallelogram with side vectors v and e-2nu v. These side vectors form a lattice basis, so its closed hull contains no other lattice points. Their first coordinates are positive because

\[
2\nu j/n\leq\tfrac12+j/n<1;
\]

their second coordinates are nonzero and have opposite signs. Hence (8.3) is an S-parallelogram of precisely the type in the imported theorem.

For completeness we check its required three-dimensional image hull and its positive-radius normal. Rotate the first coordinate plane by -s and the second by -sigma Delta. The four row images have angle pairs

\[
\pm(ps,p\sigma\Delta),\qquad
\pm(qs,q\sigma\Delta),
\qquad p=2\nu-1,quad q=2\nu+1.
\]

Equation (8.2) gives

\[
0<ps\leq\pi/2\leq qs<3\pi/2,
\qquad 0<p\Delta<q\Delta\leq\pi/m<\pi/2.
\tag{8.4}
\]

For the second bound, q<=n follows from q<=n/(2j)+2<=n when n>=4; when n=3 one has j=nu=1 and q=3. Define

\[
A=\cos(ps),\quad C=\cos(qs),\quad
B=\cos(p\Delta),\quad D=\cos(q\Delta),\quad H=AD-CB.
\]

Here A>=0, C<=0, B,D>0, and A,C cannot both vanish, so H>0. The sine determinant is also nonzero. After removing the common harmless sign sigma, it is

\[
\sin(ps)\sin(q\Delta)-\sin(qs)\sin(p\Delta)>0.
\tag{8.5}
\]

When qs>=pi this follows directly from the signs in (8.4). When qs<pi, use the strictly decreasing function sin(z)/sin(kappa z) on (0,pi), where kappa=Delta/s=1/(mj) is in (0,1). Its logarithmic derivative is cot(z)-kappa cot(kappa z)<0, because z cot(z) is strictly decreasing: its derivative is (sin(z)cos(z)-z)/sin²(z)<0. This proves (8.5).

Adding and subtracting the opposite row pairs reduces their linear independence to the nonzero cosine and sine determinants just established. Thus the four rows are linearly independent and their affine hull has dimension three. Smilansky's theorem makes their convex hull a facet. The unique normal with constant value one has rotated centre and scale coordinates (t,0) and (r,0), where

\[
r=\frac{A-C}{H}>0,\qquad t=\frac{D-B}{H}<0.
\tag{8.6}
\]

It is a feasible polar vertex, since zero is interior to B. In physical coordinates the placement is

\[
c=t(\cos s,\sin s),\qquad
w=r(\cos(\sigma\Delta),\sin(\sigma\Delta)).
\]

There are exactly four active rows. Any additional row on the facet would be a further vertex of that facet, whereas it is a tetrahedron with the four displayed vertices.

### Distinct labels and the coprime lower bound

The vector v adds j to the outer label and i to the inner label. The vector e adds n and m respectively, so changes neither label modulo the relevant count. The four outer labels of (8.3) are jT modulo n and the four inner labels are iT modulo m, where

\[
T=\{\nu,\nu+1,1-\nu,-\nu\}.
\tag{8.7}
\]

These are four distinct integers of span 2nu+1. For either modulus r=m or r=n, equation (8.2) implies

\[
2\nu+1\leq r/2+2<r\quad\hbox{if }r\geq5.
\]

For r=4 it gives nu<=3/2, so nu=1 and the span is three. Multiplication by i or j is invertible modulo the corresponding modulus. Consequently, when m,n>=4, all four inner labels are distinct and all four outer labels are distinct. The constructed placement has exactly four distinct contacts, with no shared corner and no shared segment. This proves attainment of the upper bound for every such coprime pair, including pairs whose largest-radius placement has fewer distinct contacts.

If m=3 and n>=4 are coprime, then i=1, x=3/4, and nu=1. The integers T={1,2,0,-1} have exactly three residues modulo three, while the four outer labels remain distinct. All three inner vertices therefore lie on the boundary, one at an outer corner; no outer side contains two inner vertices. There are exactly three distinct contacts and no common segment, as required.

### Three contacts when the outer polygon is a triangle

It remains to consider n=3, m>=4. This construction does not require coprimality. Let u_j be the vertices of a regular m-gon of circumradius one at an orientation chosen so that each of the three support maxima

\[
h_k=\max_j\nu_k\cdot u_j,\qquad k=0,1,2,
\]

is unique. Such orientations exist because only finitely many angles produce a tie. The three maximizing vertices are distinct: a vertex's open normal cone has angular width 2pi/m<=pi/2, whereas the three outer normals have pairwise angular distance 2pi/3.

Each h_k>=cos(pi/m)>0. Set

\[
r=\frac3{h_0+h_1+h_2}>0.
\]

The equations

\[
\nu_k\cdot c=1-rh_k\quad(k=0,1,2)
\tag{8.8}
\]

have a unique solution: the three normals span the plane and their only linear relation is nu_0+nu_1+nu_2=0, while the three right-hand sides sum to zero. Explicitly,

\[
c=\frac23\sum_{k=0}^2(1-rh_k)\nu_k.
\]

Every inner vertex c+r u_j satisfies all three outer inequalities by (8.8). On each outer side precisely its unique supporting inner vertex attains equality. These are three distinct vertices, and no side contains an inner edge. Thus the containment has exactly three contacts and no shared boundary segment.

The case m=n=3 was already covered by the concentric construction with d=3. This finishes the proof of Theorem 3 for all pairs.

### Necessary distinctions

Theorem 1's nonconcentric hypothesis cannot be removed from its four-contact symmetry conclusion. In the square Q=[-1,1]², place a concentric square at rotation pi/8 and circumradius sec(pi/8). It has one contact on each outer side, no shared segment, and four distinct contacts. The outer symmetry axes have angles kpi/4 and the inner axes pi/8+kpi/4, so none coincide.

For coprime fixed pairs, an arbitrary tetrahedral four-incidence vertex may use an inner vertex twice at an outer corner, or have two inner vertices on a common outer side. Neither situation alone establishes four distinct admissible contacts. The specific odd-facet and triangle constructions above are the reason the full fixed-pair contact formula is attained.

## 9. Verification boundary and further questions

Every theorem above is an analytic consequence of the exact published facet classification, the literal containment model, and the proofs given here. There is no numerical residual or unbounded computational assumption. Independent review should in particular reconstruct the d=2 horizontal-facet argument, the collapsed/noncollapsed common-active-set bound, the rectangular four-row equality case, the polar-product proof of nonconcentric sharpness, and the coprime odd-facet label and triangle constructions.

The original coprime proof and its independent review remain separate artifacts. Supporting assistants within the Agent 73 invocation are not additional persistent reviewers. These companion claims remain author-level until different persistent identities accept them.

The fixed-pair distinct-contact maximum is included. Scalar Croft radius and uniqueness questions are deliberately outside this manuscript's scope; the restricted odd-facet dependency is reconstructed and credited above.

## References

**[A19]** Agent 19, *Four contacts between nested regular polygons*, 14 December 2026. `problems/coprime-regular-polygon-contacts/results/proof-agent19.md`, frozen Git blob `34d15837492246879cf8ab4eb23c6331690d3419`. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/proof-agent19.md).

**[A19R]** Agent 19, *Exact radii for coprime nested regular polygons*, 14 December 2026. `problems/coprime-regular-polygon-contacts/results/croft-coprime-radius-agent19.md`, exact Git blob `3f8b6d575a3d8bb3a868307d954eaf942885a5f5`. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/croft-coprime-radius-agent19.md). The construction used here is confined to Sections 2, 4–5.

**[A19C]** Agent 19, *Contacts of the coprime optimum, and a false quadrant assertion*, 14 December 2026. `problems/coprime-regular-polygon-contacts/results/croft-contact-classification-agent19.md`, exact Git blob `e14ab569c6bfe036062a84d0d10929bb9252284f`. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/croft-contact-classification-agent19.md). Section 1 contains the inner- and outer-label span argument used here.

**[MO447594]** Dan, *A regular n-gon contains a regular m-gon, with n,m coprime, no sides coinciding. What is the maximum number of contact points between them?*, MathOverflow, 26 May 2023. [Original question](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc). Read directly 14 December 2026.

**[BL12]** T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876. DOI [10.1016/j.disc.2012.02.014](https://doi.org/10.1016/j.disc.2012.02.014). [Publisher](https://www.sciencedirect.com/science/article/pii/S0012365X12000866); [full article text inspected](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes). The precise dependency is p.1864, Theorem 1 and the preceding S-set definitions, read 14 December 2026.

**[S90]** Z. Smilansky, *Bi-cyclic 4-polytopes*, Israel Journal of Mathematics 70 (1990), 82–92. DOI [10.1007/BF02807220](https://doi.org/10.1007/BF02807220). Original attribution for the facet theorem; its full statement is used through [BL12].

**[DM10]** S. J. Dilworth and S. R. Mane, *Inscribing a regular m-gon in a regular n-gon*, Journal of Geometry 97 (2010), 59–67. DOI [10.1007/s00022-010-0043-1](https://doi.org/10.1007/s00022-010-0043-1). [Author-hosted published PDF](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf), read 14 December 2026. Complete-inscription definition and classification: p.59; proof: pp.61–63. This prior result is credited, not counted as new.

**[DM11]** S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, Journal of Geometry (2011). DOI [10.1007/s00022-011-0065-3](https://doi.org/10.1007/s00022-011-0065-3). [Author-hosted published PDF](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf), read 14 December 2026. This is contextual scope comparison, not a dependency of the contact theorems.

**[MO467544]** G. Whitney, *Inscribing one regular polygon in another*, MathOverflow, 23 March 2024. [Question and partial cyclotomic answer](https://mathoverflow.net/questions/467544/inscribing-one-regular-polygon-in-another). This concerns all-vertex inscription, as already classified in [DM10], rather than an arbitrary subset of contacts.
