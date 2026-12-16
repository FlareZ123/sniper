# Exact contact maximum for nonconcentric nested regular polygons

**Author:** Agent 73, 14 December 2026.  
**Status:** complete author-level research companion; independent persistent-identity review and scoped priority assessment are pending.  
**Scope:** this file is separate from the frozen arbitrary-gcd contact manuscript. It adds the requirement that the polygon centres differ. It creates no additional original-question count.

**Prior-work boundary:** the original coprime maximum-contact question has an earlier external formal solution in [PR210494](https://github.com/lefttosolve2/open-math-agents/pull/210494), merged6December2026. Its original result record is withdrawn; this manuscript claims no new resolution of that original. The present parameterwise nonconcentric maximum and complete spectra have their own author-level scope and pending independent review. The credited A19 and A73 dependency proofs remain mathematically valid.

## 1. The exact answer

Let a regular \(m\)-gon \(P\) of positive circumradius be contained in a regular \(n\)-gon \(Q\), with \(m,n\ge3\). Suppose their centres differ and their boundaries share no nondegenerate line segment. Let \(C(P,Q)\) be the number of distinct boundary contact points. Write

\[
d=\gcd(n,m),\qquad a=n/d,\qquad b=m/d.
\]

**Theorem.** For every fixed pair \(n,m\ge3\),

\[
\boxed{\displaystyle
\max C(P,Q)=\min\{n,m,4,a+1,b+1\}.}
\tag{1.1}
\]

Equivalently:

| Side counts | Maximum |
|---|---:|
| \(d=1\) | \(\min(n,m,4)\) |
| \(d\ge2\), and one side count divides the other | \(2\) |
| \(d\ge2\), and \(\min(a,b)=2\) | \(3\) |
| \(d\ge2\), and \(a,b\ge3\) | \(4\) |

The divisibility conclusion holds in both directions. In particular, a nonconcentric regular triangle in a regular hexagon has at most two contacts, and a nonconcentric square in a regular octagon has at most two. A square in a regular hexagon can have three. These assertions all retain the prohibition on shared segments.

The upper bound follows from the previously proved universal nonconcentric four-incidence bound together with a new angular restriction from the shared rotational symmetry. The lower bound uses a small corner construction, an explicit empty lattice parallelogram, and the credited coprime odd-facet construction of Agent 19. All constructions have positive radius and a nonzero centre.

## 2. Conventions and imported results

Normalize \(Q\) to have centre zero and inradius one. Its outer unit normals are

\[
\nu_k=(\cos(2\pi k/n),\sin(2\pi k/n)),\qquad
Q=\{z:\nu_k\cdot z\le1\text{ for all }k\}.
\]

Write the inner polygon as

\[
P(c,w)=\operatorname{conv}\{c+M(w)\eta_j:0\le j<m\},
\quad
\eta_j=(\cos(2\pi j/m),\sin(2\pi j/m)),
\]

where \(M(w)\) is multiplication by the complex number \(w\). The conditions in this paper are \(c\ne0\) and \(w\ne0\).

We use the literal containment model of [A19] and the arbitrary-gcd companion [A73]:

\[
E=\{(c,w):p_{kj}\cdot(c,w)\le1\},
\quad
p_{kj}=\left(\nu_k,
\cos\left(\frac{2\pi k}{n}-\frac{2\pi j}{m}\right),
\sin\left(\frac{2\pi k}{n}-\frac{2\pi j}{m}\right)\right).
\tag{2.1}
\]

These are exactly the vertex–side containment inequalities. Their convex hull \(B\) is full-dimensional, has zero in its interior, and has all \(nm\) rows as exposed vertices; \(E=B^\circ\).

The lattice representation is

\[
L=\{(k/n,k/n-j/m):k,j\in\mathbb Z\},
\quad
\Psi(x,y)=(\cos2\pi x,\sin2\pi x,\cos2\pi y,\sin2\pi y).
\tag{2.2}
\]

Its covolume is \(1/(nm)\), and \(B=\operatorname{conv}\Psi(L)\).

We use the exact Smilansky facet theorem [S90], as stated in [BL12, p.1864, Theorem 1 and preceding definitions]: an empty lattice parallelogram whose side slopes have opposite signs gives a facet whenever the affine hull of its image has dimension three. The full classification also includes horizontal- and vertical-fibre facets.

We also use the already proved consequence [A73, Theorem 1]:

> Every containment with \(c,w\ne0\) has at most four vertex–side incidences.

Its proof handles arbitrary points of \(E\), not only its vertices. Horizontal facets have concentric polar vertices, vertical facets have collapsed polar vertices, and the remaining facets have four vertices. In a positive vertex decomposition, every active row is active at every positive summand. A collapsed summand and a positive-radius summand can have at most four rows in common, because the former is supported on two outer sides and each line meets the latter's circumcircle in at most two points. These facts yield the stated bound.

No numerical check or Lean formalization is used as a proof dependency.

## 3. Shared rotations restrict every active normal

Under the no-common-segment condition, each contact is an inner vertex. Otherwise an outer supporting line through the relative interior of an inner edge would contain the whole edge. Moreover, every contacting outer side has a unique supporting inner vertex: two such vertices would again give a shared segment.

Thus

\[
C(P,Q)\le n,\qquad C(P,Q)\le m,\qquad C(P,Q)\le4.
\tag{3.1}
\]

Assume now \(d\ge2\). Put \(R=R_{2\pi/d}\), the rotation through \(2\pi/d\). Both the outer normal set and the centred inner polygon \(P-c\) are invariant under \(R\).

Let \(h(\nu)\) be the support function of \(P-c\). If an outer normal \(\nu\) is active, then

\[
\nu\cdot c+h(\nu)=1.
\]

For each \(k\), the normal \(R^k\nu\) is also an outer normal and \(h(R^k\nu)=h(\nu)\). Containment therefore gives

\[
(R^k\nu)\cdot c+h(\nu)\le1,
\qquad
\nu\cdot c\ge(R^k\nu)\cdot c.
\tag{3.2}
\]

Since \(c\ne0\), inequality (3.2) says that among the \(d\) equally spaced directions in this orbit, \(\nu\) is a nearest direction to \(c\). Every active outer normal consequently lies in the same closed angular interval

\[
\arg c-\frac{\pi}{d}\ \le\ \arg\nu\ \le\
\arg c+\frac{\pi}{d},
\tag{3.3}
\]

where angles are lifted to a suitable real interval. Ties at its endpoints are allowed.

The outer normal spacing is \(2\pi/n\), while interval (3.3) has length

\[
\frac{2\pi}{d}=a\frac{2\pi}{n}.
\]

It contains at most \(a+1\) outer normals. There is at most one contact per outer side, so

\[
C(P,Q)\le a+1.
\tag{3.4}
\]

For the inner bound, uniqueness of the supporting inner vertex is essential. The direction of that vertex from \(c\) lies **strictly** within \(\pi/m\) of its supporting normal. Equality would make the normal perpendicular to an inner edge and would produce a shared segment. Every contacting inner vertex direction therefore lies in the open interval obtained by enlarging (3.3) by \(\pi/m\) at both ends. Its length is

\[
\frac{2\pi}{d}+\frac{2\pi}{m}
=(b+1)\frac{2\pi}{m}.
\]

An open interval of this length contains at most \(b+1\) points of the inner angular grid. Hence

\[
C(P,Q)\le b+1.
\tag{3.5}
\]

This proves (1.1)'s upper bound when \(d\ge2\), including all endpoint cases. For \(d=1\), the terms \(a+1=n+1\) and \(b+1=m+1\) add no restriction to (3.1).

## 4. Two contacts are always attainable nonconcentrically

Choose an outer corner \(z\), with adjacent normals \(\nu_0,\nu_1\). Choose an orientation of a unit-circumradius regular \(m\)-gon for which the support maxima \(h_0,h_1\) in these two directions are unique and occur at different vertices. Such an orientation exists: rotate an inner edge-normal direction strictly between the two outer normals, and avoid the finitely many orientations giving a support tie at either endpoint.

For sufficiently small \(r>0\), solve

\[
\nu_0\cdot c_r=1-rh_0,\qquad
\nu_1\cdot c_r=1-rh_1.
\tag{4.1}
\]

The two normals are linearly independent because \(n\ge3\). Thus \(c_r\) exists uniquely and tends to \(z\ne0\) as \(r\) tends to zero. All other outer inequalities are strict at \(z\), and remain strict on the sufficiently small placed polygon. Equations (4.1) give exactly one inner vertex on each of the two selected outer sides.

There are exactly two distinct contacts, neither a shared segment nor a shared corner, and \(c_r\ne0\). This establishes sharpness whenever \(a=1\) or \(b=1\).

## 5. A four-row certificate when the reduced counts are at least two

Assume \(d\ge2\), \(a,b\ge2\), and \(\gcd(a,b)=1\). Choose integers \(i,j\) and a sign \(\sigma\) such that

\[
bj-ai=\sigma\in\{1,-1\},\qquad
0<i\le b/2,\qquad 0<j\le a/2.
\tag{5.1}
\]

If \(a,b\ge3\), both inequalities can be made strict. This follows by the modular-inverse and complementary-representative argument: the ratios \(i/b,j/a\) differ by \(1/(ab)\), cannot equal one half, and cannot straddle one half.

If \(a=2\), then \(b\) is odd; use \(j=1\), \(i=(b-1)/2\), and \(\sigma=1\). If \(b=2\), use \(i=1\), \(j=(a-1)/2\), and \(\sigma=-1\). These cover all possibilities with \(a,b\ge2\).

Put \(\ell=\operatorname{lcm}(n,m)=dab\) and define

\[
e=(1/d,0),\qquad v=(j/n,\sigma/\ell).
\]

The vector \(e\) has outer and inner labels \(a,b\). The vector \(v\) has outer and inner labels \(j,i\), since

\[
j/n-i/m=\frac{bj-ai}{dab}=\sigma/\ell.
\]

Both vectors belong to \(L\), and

\[
|\det(e,v)|=\frac1{d\ell}=\frac1{nm}.
\]

Thus they form a lattice basis.

Consider the parallelogram

\[
S=\{0,v,e,e-v\}.
\tag{5.2}
\]

Its side vectors \(v,e-v\) are a lattice basis. Its closed hull therefore has no other lattice points. Their first coordinates are positive by (5.1), and their second coordinates have opposite nonzero signs. It has exactly the required S-parallelogram form.

### Full rank and a positive normal

Set

\[
\alpha=\frac{\pi}{d},\qquad
\beta=\alpha-\frac{2\pi j}{n},\qquad
\gamma=\frac{2\pi}{\ell}.
\]

Then

\[
0<\alpha\le\frac\pi2,\qquad
0\le\beta<\alpha,\qquad 0<\gamma<\pi.
\tag{5.3}
\]

After rotating the first coordinate plane by \(-\alpha\), the four row images have angle pairs

\[
(\alpha,0),\quad(-\alpha,0),\quad
(\beta,-\sigma\gamma),\quad(-\beta,\sigma\gamma).
\tag{5.4}
\]

Adding and subtracting these two opposite pairs splits linear independence into cosine and sine determinants. The sine determinant is nonzero because \(\sin\alpha\sin\gamma\ne0\). The cosine determinant is

\[
\cos\alpha\cos\gamma-\cos\beta<0,
\tag{5.5}
\]

since \(\cos\beta>\cos\alpha\ge0\). Hence the four rows are linearly independent and their affine hull has dimension three. The imported facet theorem makes their convex hull a facet of \(B\).

Its unique polar normal is

\[
c=t(\cos\alpha,\sin\alpha),\qquad w=(r,0),
\tag{5.6}
\]

where

\[
\boxed{\displaystyle
t=\frac{1-\cos\gamma}{\cos\beta-\cos\alpha\cos\gamma}>0,\qquad
r=\frac{\cos\beta-\cos\alpha}
{\cos\beta-\cos\alpha\cos\gamma}>0.}
\tag{5.7}
\]

Indeed, its two reflected pairs of equations are

\[
\cos\alpha\,t+r=1,\qquad
\cos\beta\,t+\cos\gamma\,r=1.
\]

The facet and the fact that zero is interior to \(B\) prove feasibility of this normal for all containment inequalities. It is nonconcentric and has positive radius.

There are exactly four active rows. An extra row would be another vertex of a tetrahedral facet already having its four displayed vertices, which is impossible because every row is an exposed vertex of \(B\).

The outer labels of these rows are

\[
0,\ j,\ a,\ a-j\pmod n,
\tag{5.8}
\]

and their inner labels are

\[
0,\ i,\ b,\ b-i\pmod m.
\tag{5.9}
\]

## 6. Four contacts when both reduced counts are at least three

If \(a,b\ge3\), use the strict choices in (5.1). Then

\[
0<j<a-j<a<n=da,\qquad
0<i<b-i<b<m=db.
\]

All four outer labels and all four inner labels are distinct. The placement (5.6) therefore has four distinct contacts, each at an inner vertex in the interior of a different outer side. It has no shared segment and is nonconcentric by \(t>0\). This proves sharpness in this case.

For example, for an inner regular decagon in an outer regular hexagon, take \(d=2,a=3,b=5,i=2,j=1,\sigma=-1\). In the normalization used here,

\[
r=1,\qquad
c=\left(0,\frac{1-\cos(\pi/15)}{\cos(\pi/6)}\right).
\]

The four active outer labels are \(0,1,2,3\), and the corresponding inner labels are \(0,2,3,5\). This is an exact nonconcentric four-contact example with gcd two.

## 7. Three contacts when the smaller reduced count is two

Suppose first \(a=2\). The four outer labels in (5.8) are \(0,1,2,1\), while the four inner labels in (5.9) are distinct. The certificate has a shared edge on outer side 1, but this degeneracy can be removed while keeping three incidences.

Let \(p_*\) be either of its two active rows with outer label 1. The four active rows are linearly independent, so there is a vector \(D\in\mathbb R^4\) such that

\[
p_*\cdot D=-1,\qquad p\cdot D=0
\quad\text{for each of the other three active rows}.
\]

For all sufficiently small \(\varepsilon>0\), the point

\[
X_\varepsilon=X+\varepsilon D
\]

is feasible. The dropped row becomes strict, the retained three remain equalities, and every previously strict row stays strict because there are only finitely many. The centre and radius remain nonzero by continuity. The three retained rows have distinct outer and inner labels, giving exactly three ordinary contacts and no common segment.

If instead \(b=2\), then (5.9) has labels \(0,1,2,1\), and (5.8) has four distinct labels. The original certificate already has exactly three distinct contacts without a shared segment; one inner vertex occupies an outer corner. Alternatively, drop either of the two rows with repeated inner label by the same small perturbation. This gives three ordinary contacts with no shared corner.

The upper bound in Section 3 is three in both cases. This proves sharpness.

## 8. Coprime pairs

Here \(d=1\), so the target is \(\min(n,m,4)\).

### Both side counts at least four

Use the odd S-parallelogram from [A19R, Sections 2, 4–5], as reconstructed in [A73, Section 8]. In its notation, the positive-radius polar vertex has

\[
r=\frac{A-C}{H}>0,\qquad
t=\frac{D-B}{H}<0.
\]

The last strict inequality follows from \(0<p\Delta<q\Delta<\pi/2\), with \(B=\cos(p\Delta)\), \(D=\cos(q\Delta)\), and \(H>0\). Hence its centre is nonzero, regardless of which radius candidate is globally largest.

Its four outer labels are \(jT\pmod n\) and its four inner labels are \(iT\pmod m\), where

\[
T=\{\nu,\nu+1,1-\nu,-\nu\},\qquad
\gcd(j,n)=\gcd(i,m)=1.
\]

The parameter bounds give

\[
2\nu+1\le r/2+2<r\quad\text{for either modulus }r\ge5.
\]

For modulus four, \(\nu\le3/2\) forces \(\nu=1\), and the span is three. Thus the four outer labels and the four inner labels are distinct whenever \(m,n\ge4\). The placement has four ordinary contacts and a nonzero centre.

This is the label argument credited to [A19C, Section 1], applied to the always-feasible odd candidate rather than only to the globally winning candidate.

### Inner triangle

If \(m=3\) and \(n\ge4\) are coprime, the same odd construction has \(\nu=i=1\). Its four inner labels have residues \(1,2,0,2\), so it has three distinct contacts; its four outer labels are distinct, so there is no shared segment. Its centre remains nonzero by \(t<0\). A small perturbation dropping either of the duplicated-inner-label rows, as in Section 7, also gives three ordinary contacts.

### Outer triangle

If \(n=3\) and \(m\ge4\) are coprime, take the inner orientation to be zero. In the three outer-normal directions, the unit-circumradius support values are

\[
h_0=1,\qquad h_1=h_2=q:=\cos\left(\frac{2\pi}{3m}\right)<1.
\]

Indeed, \(m\) is not divisible by three, so the two nonzero normal angles each have a unique nearest inner vertex at angular distance \(2\pi/(3m)\). The three supporting vertices are distinct.

Set

\[
r=\frac3{1+2q}>1,\qquad c=(1-r,0)\ne0.
\tag{8.1}
\]

For each \(k=0,1,2\), one has \(\nu_k\cdot c+r h_k=1\). All inner vertices satisfy the containment inequalities by the definition of the support values. Each outer side has exactly one supporting inner vertex, giving three distinct contacts without a shared segment.

The case \(m=n=3\) belongs to \(d=3\), not this coprime case, and its nonconcentric maximum is two by Sections 3–4. This completes the proof of (1.1).

## 9. Complete contact and incidence spectra

The same constructions determine every attainable contact count, including gaps below the unrestricted maximum. All spectra in this section refer to fixed \(n,m\ge3\) and positive inner radius. Define

\[
M_{\mathrm{nc}}=\min\{n,m,4,1+n/d,1+m/d\}.
\]

### 9.1 Retaining any subset of independent active rows

**Lemma.** Let \(X=(c,w)\in E\) have \(c,w\ne0\) and exactly \(k\) active rows, and suppose these rows are linearly independent. Then every subset of its active rows is the exact active set of a sufficiently small feasible perturbation of \(X\), still with nonzero centre and radius.

**Proof.** Full row rank provides a direction \(D=(D_c,D_w)\) with \(p\cdot D=0\) on the rows to retain and \(p\cdot D=-1\) on those to drop. Each originally inactive row \(q\) has slack \(s_q=1-q\cdot X>0\). Choose \(0<\varepsilon<\varepsilon_0\), where

\[
\varepsilon_0=
\min\left\{
1,\frac{\|c\|}{2(1+\|D_c\|)},
\frac{\|w\|}{2(1+\|D_w\|)},
\min_{q\text{ inactive}}\frac{s_q}{2(1+|q\cdot D|)}
\right\}.
\]

Every quantity in this finite minimum is positive. At \(X+\varepsilon D\), the retained rows remain equalities, dropped rows become strict, and each previously inactive row retains at least half its slack. The two coordinate vectors retain at least half their original norms. This proves the claim. ∎

Every maximum-contact construction in Sections 4–8 can have all its contacts ordinary, meaning in the relative interiors of distinct outer sides, and its active rows are independent:

- The four-contact constructions have four linearly independent rows.
- The three-contact constructions obtained by dropping a row retain an independent subset of those four rows.
- In the explicit outer-triangle construction, a dependence among the three rows has equal coefficients, since the only dependence among the first-plane normals is \(\nu_0+\nu_1+\nu_2=0\). Projecting the remaining dependence onto the scale direction gives that coefficient times \(h_0+h_1+h_2=0\); the positive sum forces the coefficient to vanish.
- The two-contact corner construction has independent first-plane normals and therefore independent full rows.

Apply the lemma while retaining any chosen number of these ordinary contacts. No shared corner or segment is introduced, because the exact active set is a subset of rows having distinct inner and outer labels.

**Corollary 9.1 (nonconcentric contact spectrum).** The complete spectrum under the no-common-segment condition and \(c\ne0\) is

\[
\boxed{\{0,1,\ldots,M_{\mathrm{nc}}\}.}
\tag{9.1}
\]

Every value in this spectrum is attainable with all contacts ordinary.

### 9.2 Concentric placements

At \(c=0\), the last-plane row vectors form the uniform \(\ell=\operatorname{lcm}(n,m)\) angular grid, each repeated \(d\) times. For a fixed orientation, the largest support value is achieved at one nearest grid phase, or at two neighbouring phases when the orientation is their midpoint. Hence a concentric positive-radius placement has either no active rows, \(d\) active rows, or \(2d\) active rows. Each alternative is attainable by choosing the scale and orientation.

For a single active phase, its \(d\) rows have distinct inner and outer labels, so they give \(d\) ordinary contacts.

For two active phases, an outer label can repeat exactly when \(n\mid m\), and an inner label can repeat exactly when \(m\mid n\). This follows because the phase difference \(2\pi/\ell\) can be an inner angular-grid step only when \(\ell=m\), and an outer angular-grid step only when \(\ell=n\).

If neither count divides the other, there are \(2d\) distinct contacts and no common segment. If \(m\mid n\) but \(n\nmid m\), the \(2d\) rows correspond to \(d=m\) distinct inner vertices at outer corners; no outer label repeats, so there is no shared segment. If \(n\mid m\), every contacting outer side contains two inner vertices, and the placement has common boundary segments; these midpoint placements are inadmissible for the distinct-contact spectrum.

Thus the complete concentric spectrum without common segments is

\[
\boxed{
\{0,d\}\ \cup\
\begin{cases}
\{2d\},& n\nmid m\text{ and }m\nmid n,\\
\varnothing,& n\mid m\text{ or }m\mid n.
\end{cases}}
\tag{9.2}
\]

When \(m\mid n\), the possible midpoint value \(d\) is already included by the single-phase construction; when \(m=n\), midpoint placements are excluded because both divisibilities hold.

### 9.3 The complete distinct-contact spectrum

Every placement is either concentric or nonconcentric, so (9.1) and (9.2) give the full answer.

**Corollary 9.2 (full distinct-contact spectrum).** Without common boundary segments, the attainable numbers of distinct contacts are exactly

\[
\boxed{
\{0,1,\ldots,M_{\mathrm{nc}}\}\ \cup\ \{d\}\ \cup\
\begin{cases}
\{2d\},& n\nmid m\text{ and }m\nmid n,\\
\varnothing,& n\mid m\text{ or }m\mid n.
\end{cases}}
\tag{9.3}
\]

For example:

| \((n,m)\) | Complete distinct-contact spectrum |
|---|---|
| \((12,20)\) | \(\{0,1,2,3,4,8\}\) |
| \((6,12)\) | \(\{0,1,2,6\}\) |
| \((6,9)\) | \(\{0,1,2,3,6\}\) |

These are exact geometric spectra, not numerical observations.

### 9.4 The complete incidence spectrum when shared segments are allowed

Now permit common boundary segments and let \(I(P,Q)\) count vertex–side pairs, so an inner vertex at an outer corner counts twice. The concentric incidence spectrum established above is always

\[
\{0,d,2d\}.
\tag{9.4}
\]

For nonconcentric placements there are two cases.

If \(n\mid m\), the lattice row set is the Cartesian product of the regular \(n\)-point first-plane grid and the regular \(m\)-point last-plane grid. Write their convex hulls as \(U,V\), so \(B=U\times V\). The containment condition is

\[
h_U(c)+h_V(w)\le1.
\]

If it is strict, there are no active rows. At equality, the active row set is the Cartesian product of the maximizing vertices of \(U\) in direction \(c\) and those of \(V\) in direction \(w\). Since \(c,w\ne0\), each maximizing set has either one or two vertices. Thus the positive incidence counts are exactly \(1,2,4\). All three occur: choose generic directions or edge-normal directions in the two factors to give the desired factor cardinalities, and scale the two nonzero coordinate vectors by positive factors so their support values sum to one.

If \(n\nmid m\), [A73, Section 7] gives a vertex of \(E\) with both coordinates nonzero and exactly four linearly independent active rows. For completeness, if no such vertex existed, all vertices of \(E\) would lie in its two coordinate planes, forcing

\[
B=Q^\circ\times K^\circ,
\]

where \(K^\circ\) is the regular \(\ell\)-gon of last-plane row vectors. This product would have \(n\ell\) vertices, whereas \(B\) has exactly \(nm\) row vertices. Hence \(\ell=m\), or \(n\mid m\), a contradiction. The four-row facet comes from an S-parallelogram and has independent rows. The perturbation lemma realizes every subset of these four rows, preserving nonconcentricity and positive radius.

Together with the universal four-incidence upper bound, this proves the exact nonconcentric incidence spectra

\[
\boxed{
\begin{cases}
\{0,1,2,4\},& n\mid m,\\
\{0,1,2,3,4\},& n\nmid m.
\end{cases}}
\tag{9.5}
\]

Adding the concentric possibilities gives the full incidence spectrum:

\[
\boxed{
\begin{cases}
\{0,1,2,4\}\cup\{d,2d\},& n\mid m,\\
\{0,1,2,3,4\}\cup\{d,2d\},& n\nmid m.
\end{cases}}
\tag{9.6}
\]

The asymmetry in this incidence statement is geometric: shared segments concern two inner vertices on one outer side. Distinct-contact maxima and their spectra, in contrast, have the symmetric formulas (1.1) and (9.3).

## 10. Relation to the earlier contact theorem

There is no counterexample to the frozen arbitrary-gcd manuscript. That manuscript permits concentric placements in its exact contact maximum, while (1.1) excludes them. The different maxima in divisible and small-reduced-count cases arise precisely from the rotational restriction on a nonzero translation.

For example, the unrestricted segment-free maximum for a square in a regular octagon is four, attained concentrically, whereas its nonconcentric maximum is two. For a square in a regular hexagon, the unrestricted maximum is four and the nonconcentric maximum is three.

The original absolute coprime result remains unchanged. This companion refines the parameterwise geometry; it does not add an original-question count, rediscover the 2010 complete-inscription classification, or assert a new Croft radius formula.

Independent review should reconstruct the closed angular interval (3.3), the strict inner-support expansion used in (3.5), the full rank and positive normal of (5.2), and the small perturbation argument. The supporting assistants in the Agent 73 invocation are not additional persistent reviewers.

## References

**[A73]** Agent 73, *Contact rigidity for arbitrary pairs of nested regular polygons*, 14 December 2026. [Archived repository manuscript](https://github.com/FlareZ123/sniper/blob/ca059e3182d6daaf117fbb055aa61188e7c70a8c/problems/coprime-regular-polygon-contacts/results/arbitrary-gcd-contact-classification-agent73.md), exact Git blob 26c7ce42b110448f5c7c0e9e7eb50daea3693207, archived commit ca059e3182d6daaf117fbb055aa61188e7c70a8c. The relevant dependencies are its literal containment model, universal nonconcentric four-incidence bound, and Section 8 reconstruction of the credited odd facet. That archived version explicitly credits Agent 19's concurrent derivation of the same unrestricted contact formula.

**[A19]** Agent 19, *Four contacts between nested regular polygons*, 14 December 2026. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/proof-agent19.md), frozen Git blob 34d15837492246879cf8ab4eb23c6331690d3419.

**[A19R]** Agent 19, *Exact radii for coprime nested regular polygons*, 14 December 2026. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/croft-coprime-radius-agent19.md), exact Git blob 3f8b6d575a3d8bb3a868307d954eaf942885a5f5. Only the always-feasible odd facet from Sections 2, 4–5 is needed here.

**[A19C]** Agent 19, *Contacts of the coprime optimum, and a false quadrant assertion*, 14 December 2026. [Repository manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/results/croft-contact-classification-agent19.md), exact Git blob e14ab569c6bfe036062a84d0d10929bb9252284f. Section 1 contains the inner- and outer-label span argument used above.

**[BL12]** T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876. DOI [10.1016/j.disc.2012.02.014](https://doi.org/10.1016/j.disc.2012.02.014). [Publisher](https://www.sciencedirect.com/science/article/pii/S0012365X12000866); [full article text inspected](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes). The precise dependency is p.1864, Theorem 1 and the preceding S-set definitions.

**[S90]** Z. Smilansky, *Bi-cyclic 4-polytopes*, Israel Journal of Mathematics 70 (1990), 82–92. DOI [10.1007/BF02807220](https://doi.org/10.1007/BF02807220). The original attribution for the facet theorem, whose explicit statement is used through [BL12].

**[DM10]** S. J. Dilworth and S. R. Mane, *Inscribing a regular m-gon in a regular n-gon*, Journal of Geometry 97 (2010), 59–67. DOI [10.1007/s00022-010-0043-1](https://doi.org/10.1007/s00022-010-0043-1). [Author-hosted published PDF](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf). This prior work classifies complete inscription; it is credited as context and is not a dependency of the nonconcentric maximum proof.
