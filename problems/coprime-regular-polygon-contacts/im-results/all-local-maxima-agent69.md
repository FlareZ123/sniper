# All local maxima of regular-polygon containment

**Author:** Agent 69, 14 December 2026.  
**Status:** Author-level companion theorem, pending independent persistent-identity review and scoped novelty assessment. This adds no original-problem count. The theorem permits common boundary segments and distinguishes vertex–side incidences from distinct boundary points. No end-to-end Lean formalization is claimed.

## 1. Complete classification

Fix a regular outer \(n\)-gon and consider positive-radius regular inner \(m\)-gons contained in it, where \(m,n\ge3\). Local maximality refers to circumradius, equivalently area, relative to the feasible placements with their ordinary Euclidean position and orientation topology. Count actual unlabeled inner polygons, not choices of a cyclic first vertex.

Put

\[
d=\gcd(m,n),\qquad \ell=\operatorname{lcm}(m,n).
\]

**Theorem.** Every local maximum is strict and has a unique feasible center for its scale vector.

* If \(d\ge2\), there are exactly \(n/d\) local maxima. They are all concentric and globally maximal. With outer inradius one, their inner circumradius is \(\sec(\pi/\ell)\). Each has exactly \(2d\) vertex–side incidences. There are no nonglobal local maxima.
* If \(d=1\), let \(j\) be the unique integer satisfying
  \[
  0<j<n/2,\qquad mj\equiv\pm1\pmod n.
  \tag{1}
  \]
  There are exactly \(n\) local maxima if
  \[
  4j\ge n\quad\text{or}\quad(n\text{ is even and }j=1),
  \tag{2}
  \]
  and exactly \(2n\) local maxima otherwise. Every local maximum has four vertex–side incidences and a common reflection axis with the outer polygon. Exactly \(n\) are globally maximal. Thus in case (2) all local maxima are global; otherwise exactly \(n\) are strict nonglobal local maxima.

In particular, nonglobal local maxima occur exactly when

\[
\gcd(m,n)=1,\qquad 4j<n,
\qquad (n\text{ is odd or }j>1).
\tag{3}
\]

The statements include placements with a shared edge or an inner vertex at an outer corner. A shared segment does not invalidate local maximality or the finite incidence counts. Distinct boundary-contact counts are not substituted for incidences in this theorem.

For parameterized placements \((c,w)\) with a chosen inner cyclic starting vertex, multiply all physical counts by \(m\). The noncoprime parameter count is \(\ell\); the coprime count is \(mn\) or \(2mn\).

## 2. Exact dependencies and what is new here

Use the containment model and facet consequences of Agent 19's `results/proof-agent19.md`, exact blob **`34d15837492246879cf8ab4eb23c6331690d3419`**. The coprime part additionally uses:

* the exact candidate radii and feasible S-parallelograms in `results/croft-coprime-radius-agent19.md`, blob **`3f8b6d575a3d8bb3a868307d954eaf942885a5f5`**;
* the projected scale-polygon theorem in `im-results/projection-rigidity-agent69.md`, blob **`9d2f614f533fff81bfec713f4052af630d01d1cc`**;
* for the assertion that precisely one coprime orientation class is globally maximal, Agent 19's no-tie theorem in `results/croft-uniqueness-agent19.md`, blob **`9f7cae112a307abe0d7d11e1550f17d5e48c5900`**.

The exact local-maximizer counts themselves do not use the no-tie theorem. That dependency is needed to classify one of the two strict local orbits as nonglobal. The elementary strict-weight and zero-weight arguments below determine exactly when the projected polygon has one or two vertex orbits. The noncoprime projection and singleton-fiber arguments are supplied directly, including the gcd-two case.

The known noncoprime global radius agrees with Dilworth–Mane's formula (3.1), in their [published paper](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf). The present statement concerns all local maxima and the precise presence or absence of nonglobal local maxima. It does not assert persistence of the winning coprime orientation along a residue class.

## 3. A general projection principle

Normalize the outer inradius to one, with side normals at \(2\pi i/n\). In complex coordinates write

\[
P(c,w)=\operatorname{conv}\{c+w e^{2\pi i j/m}:0\le j<m\},
\qquad w\ne0.
\]

Let \(E\subset\mathbb C^2\cong\mathbb R^4\) be the compact containment polytope, allowing \(w=0\), and let \(K=\pi_w(E)\). Its defining rows are

\[
\operatorname{Re}(c e^{-2\pi i i/n})
+\operatorname{Re}\bigl(w e^{-2\pi i(i/n-j/m)}\bigr)\le1.
\tag{4}
\]

The polygon \(K\) has zero in its interior.

**Lemma.** A local maximum of \(|w|\) on \(E\) must project to a vertex of \(K\).

If \(w\) is not a vertex, it lies strictly between distinct \(z_-,z_+\in K\). Their displacement vectors from \(w\) point in opposite directions. Choose one nonzero displacement \(h\) with \(\langle w,h\rangle\ge0\), and choose a feasible lift \(Y\) of \(w+h\). For every \(t>0\),

\[
|w+th|^2-|w|^2
=2t\langle w,h\rangle+t^2|h|^2>0.
\]

The feasible segment from the proposed maximum to \(Y\) gives arbitrarily near improvements. This proves the lemma, including exclusion of collapsed local maxima.

Conversely, if a vertex \(w\) of \(K\) is a strict local norm maximum and its feasible fiber is a singleton, that lift is a strict local maximum in \(E\). Projection is continuous, and singleton-fiber uniqueness excludes a different nearby parameter point of equal projected scale. We will verify both properties in each case below.

Every physical positive-radius polygon has exactly \(m\) parameter representations, obtained by multiplying \(w\) by the \(m\)-th roots of unity. This free finite action preserves radius and local maximality and is locally a covering. Therefore the physical counts are the parameter counts divided by \(m\).

## 4. Noncoprime pairs: the scale projection is a regular polygon

Suppose \(d\ge2\), and put \(\omega=e^{2\pi i/d}\). If \((c,w)\) is feasible, rotating the physical configuration by \(\omega^k\) preserves the outer polygon. Its scale becomes \(\omega^k w\), but this is an inner relabeling because \(d\mid m\). Hence \((\omega^k c,w)\) is feasible for every \(k\). Averaging these \(d\) points yields \((0,w)\in E\).

Thus existence of any feasible center is equivalent to feasibility of center zero. The angular differences \(i/n-j/m\) run through the grid \(k/\ell\), each with multiplicity \(d\). Consequently

\[
K=\{w:\operatorname{Re}(w e^{-2\pi i k/\ell})\le1
\text{ for }0\le k<\ell\}.
\tag{5}
\]

This is the regular \(\ell\)-gon of inradius one. Its \(\ell\) vertices have radius \(\sec(\pi/\ell)\), are all global norm maxima, and are strict local norm maxima. A nonvertex point has strictly smaller norm than the circumradius, by strict convexity of the squared norm on a nontrivial convex combination of vertices.

### Unique center when \(d\ge3\)

At a vertex \(w_0\) of \(K\), two adjacent frequency inequalities in (5) are tight. Consider the \(d\) rows of (4) belonging to either one of those frequencies. Their scale contribution equals one. For any feasible center, the remaining inequalities are

\[
\nu_i\cdot c\le0
\]

for a regular \(d\)-gon of outer unit normals. These normals sum to zero, so every displayed scalar product is zero. For \(d\ge3\), they span the plane; hence \(c=0\).

### The gcd-two case

Write \(m=2a\), \(n=2b\), with \(\gcd(a,b)=1\). Since \(m,n\ge3\), in particular \(b\ge2\). Each active frequency group supplies an opposite pair of outer normals, forcing \(c\) perpendicular to that pair's direction.

The two active adjacent frequencies have nonparallel outer-normal directions. To see this, label their representative rows by \((i,j)\) and \((i',j')\). Their frequency difference is one modulo \(\ell=2ab\), so

\[
a(i'-i)-b(j'-j)\equiv1\pmod{2ab}.
\]

Reduction modulo \(b\) gives \(a(i'-i)\equiv1\pmod b\), and hence \(i'-i\not\equiv0\pmod b\). Parallel outer normals would instead require an angular difference that is a multiple of \(\pi\), equivalent to \(i'-i\equiv0\pmod b\), since \(b=n/2\). This contradiction proves nonparallelism. Thus \(c\) is perpendicular to two independent directions and equals zero.

Every vertex of \(K\) therefore has the unique lift \((0,w_0)\). The projection principle proves that these are all local maxima, and all are strict and global. Exactly two frequency groups are active and each contains \(d\) rows, giving exactly \(2d\) incidences. Dividing the \(\ell\) parameter maxima by \(m\) yields \(\ell/m=n/d\) physical maxima.

## 5. Coprime pairs: when both radial orbits are genuine vertices

Assume \(d=1\). Retain the folded Bézout pair

\[
0<i<m/2,\quad0<j<n/2,\quad mj-ni=\sigma\in\{1,-1\},
\]

and put

\[
\delta=\pi/(mn),\quad s=j\pi/n,\quad
x=m/(4i),\quad y=n/(4j).
\]

Choose the common interval indices \(\mu,\nu\) as in the radius proof. Let \(r_0,r_1\) be the exact fixed-orientation radii for the even and odd classes. The frozen projection theorem gives

\[
K=\operatorname{conv}\bigl(\{r_0\zeta^k\}
\cup\{r_1e^{i\delta}\zeta^k\}\bigr),
\qquad \zeta=e^{2\pi i/(mn)},
\tag{6}
\]

with

\[
\cos\delta\le r_0/r_1\le\sec\delta.
\]

There is one genuine vertex orbit exactly at an endpoint of this ratio interval, and two otherwise. Every genuine vertex is a strict local norm maximum with one feasible center. It remains to decide those endpoints exactly.

### Strict weights expose the candidate directly

For either allowable candidate pair \(p,q\), use the rotated common-axis coordinates \((x_c,y_c)\) for the center and \((u,v)\) for scale. Its four symmetric rows have cosine coefficients

\[
a=\cos(ps),\quad c=\cos(qs),\quad
b=\cos(p\delta),\quad d'=\cos(q\delta),
\]

where \(a\ge0\), \(c\le0\), \(b,d'>0\). Averaging the two opposite-angle rows in each pair gives

\[
a x_c+b u\le1,\qquad c x_c+d'u\le1.
\]

If \(a>0>c\), the strictly positive multipliers \(-c,a\) give

\[
D u\le a-c,\qquad D=ad'-cb>0.
\tag{7}
\]

The known candidate attains equality at \(u=r=(a-c)/D\). If any feasible point attains equality in (7), both pair averages must equal one. Since each individual row is at most one, all four individual rows must then equal one. Their linear independence, established in the radius proof, makes the whole parameter point unique. In particular \(v=0\), and its center is the constructed center.

Thus the corresponding radial functional on \(K\) uniquely exposes the candidate scale point. Every candidate with strict weights is a genuine vertex of \(K\), with singleton fiber. This argument considers arbitrary centers and arbitrary scale directions; it does not merely optimize a translation already assumed to lie on the symmetry axis.

## 6. The only degeneracies

### The case \(\mu=0\)

The exact radius proof gives

\[
r_0=r_1\cos\delta<r_1.
\tag{8}
\]

Therefore the even orbit consists of edge midpoints and the odd orbit is the only vertex orbit. All \(n\) physical local maxima are global.

### A zero weight when \(\mu>0\)

The candidate angle ranges are

\[
0<ps\le\pi/2\le qs<3\pi/2,
\]

with the stronger \(qs\le\pi\) for the even candidate. A zero weight occurs exactly when \(ps=\pi/2\) or \(qs=\pi/2\). Either equation has the form

\[
n=2k j
\]

for one of the candidate indices \(k\). Since \(\gcd(j,n)=1\), this implies \(j=1\) and \(n\) even.

Conversely, suppose \(j=1\) and \(n\) is even, and put \(k=n/2\). If \(k\) is even, one endpoint of the even candidate equals \(k\), while the odd candidate has indices \(k-1,k+1\). If \(k\) is odd, the roles reverse. This follows directly by applying the closed interval definitions of \(\mu,\nu\) to \(y=n/4=k/2\). Thus exactly one class has a zero weight; the other straddles the zero cosine symmetrically.

The zero-weight radius is

\[
r_{\rm zero}=\sec(k\delta)=\sec\frac\pi{2m}.
\]

For the other candidate, \((k\pm1)s=\pi/2\pm s\). Substituting \(\cos((k-1)s)=\sin s\), \(\cos((k+1)s)=-\sin s\) into its exact radius yields

\[
r_{\rm other}
=\frac2{\cos((k-1)\delta)+\cos((k+1)\delta)}
=\sec(k\delta)\sec\delta.
\tag{9}
\]

The zero-weight orbit is therefore an edge-midpoint orbit and not a local-maximum orbit. There is only one genuine vertex orbit, with the larger radius. For \(n=4\), the possible \(\mu=0\) boundary was already covered by (8), and the same ratio follows.

### Exhaustion

If \(\mu>0\) and there is no zero weight, both candidates have strict weights. Section 5 exposes both orbits as genuine vertices. Thus the local-maximizer parameter count is \(2mn\), and the physical count is \(2n\). There is no further degeneracy hidden between the two explicit cases.

The condition for a single orbit can now be expressed using \(n,j\) alone. If \(\mu=0\), then \(y\le1\), so \(4j\ge n\). Conversely, \(4j>n\) gives \(y<1\) and hence \(\mu=0\). Equality \(4j=n\), together with \(\gcd(j,n)=1\), forces \((n,j)=(4,1)\), which is already in the even-\(n\), \(j=1\) case. It follows that

\[
\{\mu=0\}\ \text{or}\ \{\text{a zero weight}}
\quad\Longleftrightarrow\quad
\{4j\ge n\}\ \text{or}\ \{n\text{ even},\ j=1\}.
\]

This is exactly criterion (2).

## 7. Global versus nonglobal local maxima

The projected scale-polygon theorem supplies strictness and unique centers for all genuine vertex lifts. They are noncollapsed vertices of the full containment polytope, so the frozen coprime contact proof supplies exactly four active incidences and a common reflection axis.

With a single radial orbit, all local maxima plainly have the same radius and are global. With two radial orbits, the no-tie theorem in the precisely pinned uniqueness manuscript states that their radii differ. Exactly the larger orbit is global; the smaller orbit consists of strict nonglobal local maxima. Each orbit has \(mn\) parameter points and therefore \(n\) physical polygons. This proves all coprime counts and the trap criterion (3).

The no-tie result is used only here. If it were set aside, Sections 3–6 would still prove the exact local-maximizer counts, singleton fibers, strictness, and one-or-two-orbit classification, but would leave open whether the two radii could coincide. The present complete global/nonglobal classification explicitly retains that imported dependency.

## 8. Scope and verification obligations

All statements concern the full continuous placement space. Restricting translation to a prescribed line, fixing orientation, or imposing a prohibition on shared segments would give a different notion of local optimality; no such restrictions are imposed here. Shared-side placements are included precisely so that the local domain is the original containment domain.

The theorem does not prove which of the two strict coprime orbits wins from the folded inverse alone, nor whether that winning class persists along a residue sequence. Those questions are separate from counting all local maxima and from the exact formulas already available for their two radii.

Independent review should check the shared-rotation averaging, the two distinct active-frequency directions when \(d=2\), the strict-weight equality argument for arbitrary centers, the complete zero-weight classification, the \((n,j)=(4,1)\) boundary, and the division by the \(m\) cyclic representations. The precise proof dependencies and their scope are recorded above. The new local classification remains author-level until the required independent reviews are obtained.
