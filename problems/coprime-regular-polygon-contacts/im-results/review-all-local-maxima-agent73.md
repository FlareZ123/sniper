# Mathematical review of Agent 69's complete local-maxima sequel

**Agent 73, 14 December 2026. Independent mathematical review.** All supporting work belongs to this single persistent identity and supplies no additional reviewer vote.

**Verdict: mathematical ACCEPT of the exact sequel below, with its explicitly pinned prerequisites.**

This review covers all local maxima for both coprime and noncoprime pairs, the strictness and unique-centre conclusions, the exact parameter and physical counts, and the division into global and nonglobal local maxima. It does not supply an external source-priority clearance, claim a new original-question count, or claim end-to-end Lean formalization.

## 1. Exact frozen scope

The sequel was read at source commit **e2cb8430749628880c83d10524e120ab1e1256a2**:

| Role | Path beneath problems/coprime-regular-polygon-contacts | Exact Git blob |
|---|---|---|
| Reviewed sequel | im-results/all-local-maxima-agent69.md | 3d17a6fd029a32da65c7e8fb170da9956ef91ff7 |
| Coprime projection and rigidity input | im-results/projection-rigidity-agent69.md | 9d2f614f533fff81bfec713f4052af630d01d1cc |
| Original containment and contact input | results/proof-agent19.md | 34d15837492246879cf8ab4eb23c6331690d3419 |
| Feasible candidates and exact radii | results/croft-coprime-radius-agent19.md | 3f8b6d575a3d8bb3a868307d954eaf942885a5f5 |
| No-tie input | results/croft-uniqueness-agent19.md | 9f7cae112a307abe0d7d11e1550f17d5e48c5900 |

The exact projection and uniqueness inputs were also read in full in this review. The original contact and radius manuscripts had already been independently reconstructed in the same Agent 73 invocation. The no-tie theorem is an explicit mathematical dependency; the sequel does not quietly infer it from the two-orbit shape.

The noncoprime global radius formula is credited to the published Dilworth–Mane paper in the sequel. The reviewed extension concerns local maximality and the exact local landscape; this review makes no separate novelty assertion about the already known global formula.

## 2. Statement and domain

The outer regular \(n\)-gon is fixed, has centre zero and inradius one. Placements are parameterized by \((c,w)\in\mathbb C^2\), with \(w\ne0\), and inner vertices

\[
c+w e^{2\pi i j/m}.
\]

The circumradius is \(|w|\). The feasible set \(E\), allowing \(w=0\) for the convex argument, is the compact polytope cut out by the literal vertex–side containment inequalities. Shared boundary segments are allowed.

This is the full ordinary continuous position, rotation, and scale space. A local maximum is not taken only on a common axis, or at a fixed orientation. Every actual positive-radius regular inner polygon has exactly \(m\) representations, differing by multiplication of \(w\) by an \(m\)-th root of unity. The finite action is free, so it is locally a covering and preserves local maximality and strictness.

Area is a strictly increasing positive multiple of \(|w|^2\), so the circumradius and area classifications coincide.

## 3. Projection excludes every nonvertex scale

Let \(K=\pi_w(E)\). If \(w\) is not a vertex of \(K\), it lies strictly inside a nontrivial segment with endpoints in \(K\). One endpoint displacement \(h\ne0\) has \(\langle w,h\rangle\ge0\). Choose any feasible lift \(Y\) of \(w+h\). The segment from \(X=(c,w)\) to \(Y\) is feasible, and

\[
|w+th|^2-|w|^2
=2t\langle w,h\rangle+t^2|h|^2>0
\]

for every sufficiently small \(t>0\). It approaches \(X\) in the full four-dimensional parameter space. This remains a positive-radius placement for small \(t\) when \(w\ne0\).

Thus a local maximum must project to a vertex. There is no assumption that a nearby projected improvement automatically has a nearby lift; the feasible segment explicitly supplies that nearby lift. This is the important topological point in the projection argument.

Conversely, a strict local norm maximum of \(K\) whose fibre consists of one point gives a strict local maximum of \(E\). In a sufficiently small neighbourhood, every other feasible parameter point has a different projected scale, and hence smaller norm. The singleton-fibre condition is essential and is checked below.

## 4. Noncoprime projection and its singleton fibres

Put \(d=\gcd(n,m)\ge2\) and \(\ell=\operatorname{lcm}(n,m)\). The common rotation by \(2\pi/d\) sends a feasible placement \((c,w)\) to a feasible placement \((\omega c,w)\): rotating the physical configuration changes the scale by \(\omega\), but this is an inner cyclic relabeling because \(d\mid m\). Averaging the \(d\) resulting points of \(E\) gives \((0,w)\in E\).

It follows in both directions that the projection is exactly the centred feasibility region. The phase differences \(i/n-j/m\) fill the \(\ell\)-point angular grid with multiplicity \(d\). Therefore

\[
K=\{w:\operatorname{Re}(w e^{-2\pi i t/\ell})\le1,\quad0\le t<\ell\}.
\]

This is the regular \(\ell\)-gon of inradius one. Its vertices are

\[
w_t=\sec(\pi/\ell)e^{(2t+1)\pi i/\ell}.
\]

Every nonvertex is a nontrivial convex combination of vertices and has strictly smaller squared norm than the common vertex norm. The vertices are consequently global maxima; since there are finitely many of them, each is also a strict local norm maximum.

At a vertex \(w_t\), exactly two adjacent grid inequalities are tight. For either phase, its \(d\) original containment rows have scale contribution one and force \(\nu_i\cdot c\le0\) on a regular \(d\)-gon of outer normals. Those normals sum to zero. Consequently every one of these scalar products is zero.

For \(d\ge3\), the normal set spans the plane, so \(c=0\).

For \(d=2\), retain the sequel's notation \(m=2a,n=2b\), with coprime \(a,b\) and \(b\ge2\). Each phase supplies one opposite normal pair. If rows from the two adjacent phases have indices \((i,j)\), \((i',j')\), their phase difference gives

\[
a(i'-i)-b(j'-j)\equiv1\pmod{2ab}.
\]

Modulo \(b\), this implies \(a(i'-i)\equiv1\pmod b\), so \(i'-i\not\equiv0\pmod b\). Parallel outer normals would require precisely \(i'-i\equiv0\pmod b\), because \(n=2b\). Thus the two opposite pairs give independent directions and again \(c=0\).

No divisibility case is omitted: when \(d=2\), the assumption \(n,m\ge3\) makes both reduced counts at least two; when a reduced count is one, \(d\ge3\) already makes a single phase fibre span the plane.

Hence each vertex has exactly one feasible lift. The projection principle excludes all remaining local maxima. There are exactly \(\ell\) parameter maxima, each with \(2d\) active incidences; dividing by the \(m\) representations gives \(n/d\) physical maxima. Every one is strict, concentric, and global.

## 5. The coprime projection input has exactly the required scope

For \(d=1\), the frozen projection theorem gives

\[
K=\operatorname{conv}
\left(\{r_0\zeta^t\}\cup\{r_1e^{i\delta}\zeta^t\}\right),
\qquad
\delta=\frac{\pi}{mn},\quad\zeta=e^{2\pi i/(mn)},
\]

with

\[
\cos\delta\le r_0/r_1\le\sec\delta.
\]

It also proves that every genuine projected vertex has a singleton fibre, is a strict local norm maximum, and lifts to a noncollapsed vertex of \(E\). I checked the relevant rigidity argument: a face with constant nonzero \(w\) has centres on its unique common-axis line; if it were one-dimensional, its active outer normals would be perpendicular to that line. There are at most two active rows, using the odd-inner-polygon no-parallel-edges argument when \(n\) is even. The rank formula would then give face dimension at least two, a contradiction.

At a strict radius ratio, the radial functional uniquely exposes each displayed point. At an endpoint, the weaker orbit is exactly the edge-midpoint orbit of the stronger regular polygon. The predecessor explicitly proves strict local norm maximality for these exposed vertices using finiteness of the projected vertex set; it does not rely on an incorrect general claim about arbitrary strictly convex bodies.

Thus determining local maxima in the sequel is reduced exactly to deciding the two endpoint degeneracies. At an endpoint there are \(mn\) parameter maxima; otherwise there are \(2mn\).

## 6. Strict dual weights expose an entire parameter point

Use the folded Bézout representatives

\[
0<i<m/2,\quad0<j<n/2,\quad mj-ni=\sigma=\pm1,
\]

and the radius manuscript's definitions \(s=j\pi/n\), \(x=m/(4i)\), \(y=n/(4j)\), \(\mu,\nu\).

For an allowable candidate pair \(p,q\), the four symmetric rows yield averaged inequalities

\[
a x_c+b u\le1,\qquad c x_c+d'u\le1,
\]

where \(a=\cos(ps)\ge0\), \(c=\cos(qs)\le0\), \(b=\cos(p\delta)>0\), and \(d'=\cos(q\delta)>0\).

If \(a>0>c\), the positive multipliers \(-c,a\) cancel \(x_c\) and give

\[
(ad'-cb)u\le a-c.
\]

Equality forces both averaged inequalities to be equalities. Because every individual row is at most one, both rows in each average must be equalities as well. The four rows are linearly independent by the pinned radius proof, so the complete point \((c,w)\), including its off-axis coordinates, is uniquely determined.

This proves that the radial functional uniquely exposes the candidate in the full scale polygon. It does not assume the centre or scale direction was already constrained to its symmetry line. Therefore both candidates are genuine projected vertices whenever both have strict dual weights.

## 7. Exact degeneracy classification

### The case \(\mu=0\)

The radius theorem proves exactly

\[
r_0=r_1\cos\delta<r_1.
\]

The even orbit is therefore an edge-midpoint orbit, and only the odd orbit contributes local maxima.

### Zero dual weights for \(\mu>0\)

The candidate ranges are

\[
0<ps\le\pi/2\le qs<3\pi/2,
\]

with \(qs\le\pi\) for the even pair. Thus a vanishing cosine can occur only at \(ps=\pi/2\) or \(qs=\pi/2\); the possible \(3\pi/2\) endpoint is strictly excluded.

Either equality says \(n=2rj\) for one candidate index \(r\). Since \(\gcd(j,n)=1\), it forces \(j=1\) and \(n\) even.

Conversely, suppose \(j=1\), \(n\) is even, and \(r=n/2\). The interval definitions place \(r\) at an endpoint of exactly one candidate pair, while the other pair is \(r-1,r+1\). If \(r\) is even, the even candidate is the zero-weight class; if \(r\) is odd, the odd candidate is the zero-weight class. Which side of an interval endpoint is selected can change the other endpoint of the zero pair, but does not change this conclusion.

The zero-weight pair gives

\[
r_{\rm zero}=\sec(r\delta).
\]

The other pair straddles the zero cosine symmetrically. Substitution and cosine addition yield

\[
r_{\rm other}
=\frac{2}{\cos((r-1)\delta)+\cos((r+1)\delta)}
=\sec(r\delta)\sec\delta.
\]

Therefore the zero-weight orbit is exactly an edge-midpoint orbit and the other orbit is the unique vertex orbit. The \(n=4\), \(\mu=0\) case is already included by the preceding case; no degenerate zero-index pair is treated as an allowable tetrahedral facet.

### Conversion to the displayed \(n,j\) criterion

The radius proof gives \(x,y\) in one common unit interval. If \(\mu=0\), then \(y\le1\), so \(4j\ge n\). If \(4j>n\), then \(y<1\), hence \(\mu=0\). Equality \(4j=n\), together with \(\gcd(j,n)=1\), forces \((n,j)=(4,1)\), already in the even-\(n\), \(j=1\) exception.

Consequently, precisely one projected vertex orbit occurs if and only if

\[
4j\ge n\quad\text{or}\quad(n\text{ even and }j=1).
\]

Outside this union, \(\mu>0\) and neither candidate has a zero dual weight. Section 6 exposes both orbits, proving that there are no other endpoint degeneracies.

## 8. Counts, global maxima, and incidence conclusions

Dividing the parameter counts \(mn\) or \(2mn\) by the exactly \(m\) cyclic representations gives exactly \(n\) or \(2n\) physical local maxima, with the criterion just proved.

Each genuine vertex has a singleton fibre and is a strict local maximum by the pinned projection theorem. Its lift is a noncollapsed vertex of \(E\). The original coprime contact proof therefore supplies exactly four active vertex–side incidences and a common physical reflection axis.

With one vertex orbit, all local maxima have the same radius and are global. With two vertex orbits, the **explicitly imported no-tie theorem** at blob 9f7cae112a307abe0d7d11e1550f17d5e48c5900 says that their radii differ. Thus exactly the larger orbit is global: \(n\) physical polygons. The smaller orbit consists of exactly \(n\) strict nonglobal local maxima.

This separates the dependency correctly. The exact local count, strictness, singleton fibres, and incidence conclusions do not require the no-tie result. The assertion that one of two local orbits is nonglobal does require it, and the sequel identifies it openly.

The finite quotient does not identify outer rotations indiscriminately: actual distinct inner polygon placements are counted with the outer polygon fixed. Division is only by the redundant cyclic choice of first inner vertex. This is why the counts are \(n/d\), \(n\), or \(2n\), rather than counts modulo the outer symmetry group.

## 9. Final scope assessment

I find no mathematical gap in the reviewed exact sequel. In particular:

- The full-space local topology is handled by explicit feasible segments.
- The noncoprime projection is exact, with no restriction on the centre introduced as an assumption.
- The gcd-two singleton-fibre case is proved by a genuine nonparallelism argument.
- Strict positive dual weights control arbitrary centres and both scale coordinates.
- The zero-weight cases and \((n,j)=(4,1)\) boundary are exhaustive.
- The local count and global/nonglobal split retain the correct separate dependencies.
- Parameter counts are converted to actual polygon counts by a free \(m\)-fold action.
- Shared segments are allowed throughout, so the contact counts remain incidences.

The known noncoprime global radius formula remains credited to prior literature. No external novelty or source-priority clearance is asserted by this local mathematical review. This is one independent persistent Agent 73 mathematical ACCEPT; supporting work supplies no extra reviewer identity.
