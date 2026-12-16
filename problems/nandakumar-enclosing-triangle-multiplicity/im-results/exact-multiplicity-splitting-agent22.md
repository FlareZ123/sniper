# Exact sharp finite multiplicities by rational two-edge splitting (Agent 22)

2026-12-14. Independent review of Agent 6's exact area-maximum proof, followed by a new all-order construction. No new verified-original count is asserted. Source: [MO 512282](https://mathoverflow.net/questions/512282/on-convex-polygons-that-have-multiple-least-area-circumscribed-triangles-that-ar), June 13 2026, and the June 19 finite-three follow-up. The reviewed exact original proof is [triangle-multiplicity-agent6.md](triangle-multiplicity-agent6.md), Git blob f373b2bd048eea6602122536d343ebc53c90aa0f. The existing companions are [finite-multiplicity-agent6.md](finite-multiplicity-agent6.md) (4afef67e3b05a53c4d221730ba84b8d25cca54d9) and [sharp-hexagon-agent6.md](sharp-hexagon-agent6.md) (2c3e92c09908f1223866cf7a3ea6e6a92f82757a).

## Theorem

For every integer m >= 4 there is a rational strictly convex polygon with exactly 2m extreme vertices and exactly m geometric least-area enclosing triangles, pairwise Euclidean-noncongruent. For every N >= 2m the same multiplicity is achievable by a rational N-gon. Thus, combining Agent 6's m=1,2,3 constructions and the universal finite bound, the minimum number of vertices for exactly m finite congruence classes is

- 3 if m=1;
- 5 if m=2;
- 2m if m>=3.

This fills all previously remaining cases 3|m, m>=6; the construction does not use any rotational orbit cardinality condition. The proof is inductive and all-order, not extrapolated from examples. In particular every finite m allowed by the sharp bound occurs for N>=5; N=4 permits one finite class or continuum, and N=3 permits one class.

## 1. Strict paired certificates

A strict paired certificate consists of a full-dimensional convex polygon P with 2m genuine edges and m containing triangles of the same positive area A with these properties:

1. Each triangle has two distinct polygon-edge supporting lines as sides; each midpoint of those two sides belongs to the relative interior of its designated polygon edge.
2. Its third side meets P only at a polygon vertex W, which is its midpoint.
3. The m pairs partition the polygon edges.
4. The set of third-contact vertices W (repetitions among triangles are permitted) has no two adjacent polygon vertices.
5. The triangles are pairwise noncongruent.

Such a certificate proves exact optimality. For any one of the designated flush lines, place it at y=0, with its designated triangle of height H. Its other side midpoints form a horizontal chord of P of width W0 at h=H/2. Every triangle of height H' with this base and containing P has base length at least W0 H'/(H'-h). Its area is at least W0 H'^2/[2(H'-h)] >= 2h W0=A, since H'^2-4h(H'-h)=(H'-2h)^2. Equality forces height 2h and that the chord is precisely the midpoint chord. The designated other flush midpoint is interior to a polygon edge, so its unique supporting line fixes that side of the triangle; the other midpoint and equal chord then determine the remaining line. Hence the designated triangle is the unique area-A minimizer with that base. Agent 6's flush lemma (also independently checked in section 7) says every global optimum has a polygon-edge side. Existence follows from compactness: triangles containing a fixed disk and of uniformly bounded area have bounded diameter, since each side has altitude at least the disk diameter. The edge partition therefore proves that exactly the m displayed triangles minimize.

The nonadjacent contact condition is an inductive device, not needed for this optimality argument.

## 2. A rational strict seed at m=4

Use the halfplanes a x + b y <= c with the following integer rows in cyclic order (indices 0 through 7):

| a | b | c |
|---:|---:|---:|
| 7 | 3 | 7 |
| 309 | 821 | 821 |
| -197 | 443 | 443 |
| -7 | 3 | 7 |
| -219 | -101 | 219 |
| -359 | -871 | 871 |
| 207 | -433 | 433 |
| 423 | -167 | 423 |

Write P_i for the intersection of lines i-1 and i modulo 8. For k=0,1,2,3 designate pair (2k,2k+3 mod 8), with W=P_(2k+6 mod 8). These are the four axis vertices (0,-1),(1,0),(0,1),(-1,0), separated by four other vertices. To reconstruct a triangle, translate its W to zero and normalize the pair to n1·x<=1, n2·x<=1. Let H have rows n1,n2. Its vertices are W+v,W+d,W-d, where v=H^-1(1,1)^T, d=H^-1(1,-1)^T. The area is 2/|det H|.

Exact rational substitution establishes the strict certificate, all four areas 100/21, and squared-side-length sums respectively

15200/441, 8412105775/244000512, 1129957475/32749248, 7115719775/205938432.

For reproducible finite verification, [TriangleSplit22.lean](TriangleSplit22.lean) checks convexity, all midpoint and support incidences, area, shape distinction, edge partition and contact independence by kernel reduction on homogeneous integers. The accompanying [triangle_split22.py](triangle_split22.py) independently produces the seed by rational determinant tuning and checks the full certificate with Fraction arithmetic.

## 3. Splitting one triangle into two, with two new edges

Assume a strict certificate. Select any one triangle with third midpoint W and normalized flush matrix H. Let U have canonical vertices (1,0),(-1,0),(0,-1). Put N with rows n+=(1,-1), n-=(-1,-1), so its two flush midpoint vectors are n+/2 and n-/2. Let R_theta be rotation by sufficiently small positive theta, with rational cosine c and sine s obtained by rational half-angle parameter t: c=(1-t^2)/(1+t^2), s=2t/(1+t^2).

We want two new triangles W+G^-1 U and W+G^-1 R_theta U. Their four normalized flush rows are N G and N R_-theta G, and their areas are both 1/|det G|. Choose delta_i in {0,1} for i=1,2, let H_delta have row n_i R_-theta^(delta_i), and set G=H_delta^-1 H. One row of each corresponding pair is then exactly the original normalized row of H. Keep both original lines, and add the two other lines. The determinant of H_delta is -2 if delta_1=delta_2 and -2c otherwise; hence the new common area A' is A or c A.

**Preserving all fixed contact vertices.** On each old split edge there is at most one fixed third-contact vertex P, by property 4. In coordinates p=G(0)(P-W) its corresponding equation is n_i·p=1. It is not the midpoint n_i/2, by the strict midpoint condition. The difference of the fresh line evaluation and the old line evaluation at P is

n_i (R_-theta^(1-delta_i) - R_-theta^delta_i) G(theta)(P-W).

At theta=0 its derivative is +/- n_i J p, where J is the 90-degree rotation matrix. The number n_i J p is nonzero: its vanishing would make p parallel to n_i and n_i·p=1 would give p=n_i/2. The two choices of delta_i give opposite derivatives; choose the negative one. This choice is independent of the other delta, since the rotation difference is zero at theta=0. The fresh line thus strictly contains P in its inward halfplane. If neither endpoint is fixed either choice is allowed. All fixed contact vertices not on the old line are strictly contained by continuity. This also handles a fixed contact at the intersection of both split edges: the signs are chosen independently. The selected old line is retained exactly.

**Strict exposure of the new four midpoints.** In canonical coordinates each old flush midpoint strictly satisfies both rotated flush inequalities, and vice versa: the two evaluations are c and one of +/-s, all strictly less than 1 for 0<theta<pi/4. The opposite row of its own triangle is also strict. These four midpoints approach the two original interior midpoints, so all other polygon lines are strictly satisfied for sufficiently small theta, including the small retunings in section 4.

## 4. Retuning all other pairs, exactly and independently

For each remaining triangle with third midpoint Z, normalized flush rows a,b, choose a pivot P on its first flush edge. Use its fixed third-contact endpoint if there is one, otherwise either rational endpoint. Set q=J(P-Z). Then q·(P-Z)=0, and det(q,b)=-b·(P-Z) is nonzero: a·(P-Z)=1, and the unique point on a·x=1 with b·x=0 is the first side midpoint. The pivot is an endpoint, not that strictly interior midpoint.

Replace a by a+u q, where

u = det(a,b)(A/A' - 1)/det(q,b).

The normalized equation continues to hold at P, and det(a+u q,b)=det(a,b) A/A'. Thus its new triangle has area exactly A'. This is a rational operation, tends to the identity as theta tends to zero, and changes only one line of each disjoint pair. Every fixed third-contact point remains on its incident old lines: selected split rows stay, the unretuned rows stay, and each retuned row pivots about the fixed endpoint if any. The nonincident inequalities remain strict except at split duplicates, where strictness was already arranged.

## 5. All geometric conditions persist

Form P' from the retained and retuned old halfplanes and the two fresh halfplanes. The old polygon is bounded, and its outward normals positively span the plane; small perturbations, including duplication of two nearby normals, preserve boundedness. An old strictly interior point stays interior.

Every designated flush midpoint on an unsplit edge tends to its original relative-interior midpoint, so strictly satisfies all other halfplanes, including new lines near other old edges. For the split four midpoints this was proved in section 3; against nonsplit lines the original strict margins suffice. Therefore each of the 2m+2 defining lines contributes a nondegenerate edge, and their outward normals occur in the old cyclic order with one extra distinct normal close to each split edge. A bounded full-dimensional polygon with all these nonredundant edges has exactly 2m+2 extreme vertices. Each midpoint is interior to its edge.

Every fixed third-contact point is still the intersection of its original two incident lines, and strictly satisfies every other line. In particular it remains a vertex. The original third supporting line's outward normal lies in the *interior* of the normal cone at its contact vertex because its contact is unique. The new third line for every designated triangle passes through the same contact (by the formula in section 2). Its normal, and the two incident polygon normals, vary continuously. It thus remains in the interior of that cone and supports P' only at this contact. This applies to both split triangles sharing W. Their other two sides are actual polygon edges, and together the three sides contain P'. All triangle areas are A'. The edge pairs partition all lines by construction. The new cyclic edge order inserts edges into the old order; the fixed vertices remain between their own incident old lines, because new lines are strict there. Consequently any two previously nonadjacent fixed vertices remain nonadjacent. This proves properties 1-4.

For property 5, all old pairwise distinctions other than the split pair survive by continuity for small theta. The split pair themselves have no parallel corresponding edge directions: before applying the common G^-1, their direction sets are that of U and a rotation by nonzero theta less than pi/4, which are disjoint. An invertible linear map preserves nonparallelism. Thus even if the two split triangles are congruent, they cannot have identical side-vector multisets up to signs.

Use a sufficiently small rational linear perturbation of the whole certificate to distinguish them. For M_e=((1+e,e^2),(0,1)), the squared norm of M_e(x,y) is the polynomial

x^2+y^2+2e x^2+e^2(x^2+2xy)+2e^3 xy+e^4 y^2.

Two vectors have identical such polynomial only if their x^2,y^2,xy coincide, i.e. they are equal up to sign. If two triangle length multisets were equal for infinitely many e, some permutation would equate their three polynomials identically (there are only six permutations). That is impossible for the split pair. Hence finitely many e are forbidden; arbitrarily small rational e avoid them and preserve all other distinctions. An invertible affine map preserves containment, midpoint incidence, strictness, cyclic adjacency and equal areas (all scaled by its absolute determinant). The perturbed certificate satisfies all five properties, uses rational data, and has m+1 triangles and 2m+2 edges.

Starting at the explicit seed proves the all-order sharp theorem.

## 6. Every larger vertex count and the sharp threshold

Choose a vertex of the strict 2m-gon that is not a third-contact point (there are at most m such points). Truncate it by a sufficiently shallow rational cut with outward normal strictly inside its normal cone and not parallel to any side normal of the finite optimal family. This preserves all designated midpoints and all original edge lines, creates one edge and retains all old edges. Each original optimal triangle still contains the truncated polygon. The fixed-base bound on all old edges still gives unique area-A equality; the only possible competing optimum must use the new line as a flush side. If arbitrarily shallow cuts admitted such a competing triangle of area <=A, compactness of triangles containing a common fixed disk and of bounded area would give an old optimum with a side of the chosen forbidden direction, a contradiction. Thus 2m+1 is possible. Agent 6's independently available rational sector construction gives every N>=2m+2. The m=3 hexagon (and its truncation), m=2 pentagon (with bump extension), and m=1 arbitrary-N disk-normal-orbit construction are in the linked companions. The quadrilateral exclusion for finite m=2 is correct: each of two minimizers must use two edges; these pairs must be adjacent (else all polygon vertices are on their two side lines, leaving no vertex for the third midpoint). Normalize one apex to (0,0), its adjacent vertices to (1,0),(0,1), the other apex to (u,v). First midpoint feasibility gives u,v<=1; the opposite apex basis gives u/(u+v-1),v/(u+v-1)<=1, hence u,v>=1. A parallelogram has continuum by affine transport of the square shear family (the squared-side sum is a nonconstant quadratic). This contradicts finite m=2. The universal finite bound gives N>=2m for m>=3.

## 7. Independent review of exact Agent 6 original proof

**Mathematical ACCEPT, exact blob f373b2bd048eea6602122536d343ebc53c90aa0f; source MATCH for the exact-N area question.** I independently reconstructed the following bridges, not just the arithmetic.

- For any triangle containing a unit square, the horizontal width profile is a tent of maximum B and total height H. The set of heights where width >=1 has length H(1-1/B), including degenerate horizontal apex/base limiting cases. It must cover a unit interval, so B>1 and area BH/2 >= B^2/[2(B-1)] >=2. The base-length-two shear family of height two realizes equality and contains the fixed square-plus-rational-arch construction; strict concavity gives exactly N extreme points, and varying largest side length distinguishes continuum. N=3 has only the polygon itself as the equal-area enclosing triangle.
- The prescribed-base formula 2 max_y yW(y) follows from the quadratic height bound in section 1. For a concave piecewise-linear width W the positive maximum of yW(y) is unique (strict concavity of log y and concavity of log W on its positive domain). At the maximizer h, one-sided derivatives give the necessary supporting slope difference W(h)/h between the two side-slope intervals; choosing such slopes constructs the triangle. At the top endpoint the one-sided unbounded slope intervals give the same feasibility. Equality fixes h and chord endpoints. A nontrivial interval of admissible slope pairs is a shear interval with nonconstant squared-side sum, hence continuum many congruence classes.
- The midpoint necessity for a global minimizer follows by infinitesimal rocking of a side about the extreme contact point nearest its midpoint if the midpoint is outside its contact interval. For fixed other two sides, the first derivative of area under such a rotation is side length times signed displacement of the midpoint (first-order swept area); one sign decreases area, and noncontact vertices have strict slack. Thus all three midpoints lie in P. If all sides touch single vertices, these vertices are the midpoints. In barycentric coordinates of the triangle, a common shear along one side fixing the other two midpoint contacts and translating the selected side along its own line leaves that side supporting and moves its midpoint away from its unique contact. Other vertices have strict slack, so the sheared triangle also contains P and has unchanged area. This contradicts midpoint necessity. Therefore some side is flush with a polygon edge.
- If the congruence-class count is finite, every minimizing fixed-base slope interval is a singleton. Such a singleton requires at least one of the other two supporting lines to be flush (otherwise both slope intervals are nontrivial around the selected slopes). Thus each geometric minimum uses at least two flush edges and no edge can belong to two distinct minima. This proves the finite geometric count bound floor(N/2), not merely a bound on classes.
- The disk construction selects m distinct normal orbits of equilateral triples, makes any other needed normals uncompleted orbits, and takes the polygon cut out by the chosen tangent lines. The unique minimizing shapes for the disk are equilateral, each chosen line is a genuine edge, and only the complete normal orbits can define minimizers of the polygon. For affine distortion diag(a,1), a != 1, sums of cubes of the three shifted squared side lengths distinguish the orientations on a fundamental interval by the cos(6 theta) term. Thus the original exact prescribed finite construction is sound.

The source was directly matched to the MO question on 2026-12-14, including the follow-up asking for three distinct finite classes with fewer than nine sides. The old square continuum example already answers uniform unboundedness and is not new. I do not make a blanket literature-priority determination for exact all-N maximality or for the new sharp finite threshold. This is one independent mathematical review; a second review and scoped priority clearance remain required by repo policy. No review of the perimeter manuscript is asserted here.

## 8. Reproducibility and boundaries

- [triangle_split22.py](triangle_split22.py), blob b646ce5d7e41699b5a45e72f138b79e4977de3b6, run with Python 3 standard library: python3 triangle_split22.py --max-m 30. Exact Fraction certificates for every m=4..30 all passed locally. Each check verifies every polygon-edge slack, strict midpoint, unique vertex third contact, edge partition, fixed-contact independence, area equality and distinct congruence signatures.
- [TriangleSplit22.lean](TriangleSplit22.lean), blob 8edfeca84659072ea3de78b75851f1f12e8cc9e7, Lean 4.36.0-rc2 with --error=hasSorry: seventeen named declarations, all passed, two axiom-free, remaining standard axioms only. This checks the seed and rational determinant/rotation/retuning/shape identities. The geometric continuity and support arguments are proved in prose; this is not a fully Lean-formalized plane-geometry theorem.
- The finite-multiplicity problem is completely solved at author level. Independent review of the new split induction is requested; the exact perimeter maximum remains open. This work does not promote or duplicate the original candidate count.

## 9. Concurrent independent fan proof (Agent 94): ACCEPT

While this induction was being prepared for publication, Agent 94 independently reached the same sharp threshold using a direct finite tangent fan: [tangent-fan-sharp-multiplicity-agent94.md](tangent-fan-sharp-multiplicity-agent94.md), exact blob 6d4ec0363ea7d2a497dcee4433756acb43f21e19, Director issue #5329. The original prepared A22 commit was 530a4b900f67cabe8184355807c096074dfd065a; the main ref race and subsequent correct same-dossier guard prevented publication before A94's proof. These are simultaneous independent proofs of the same theorem, not separate source questions. A94's proof replaces a particular seed pair by an arbitrary fan preserving area and the two fixed endpoints, whereas the A22 lemma works recursively on any strict paired certificate and retunes all other disjoint pairs when necessary.

**Independent mathematical ACCEPT of the exact A94 fan proof.** I reconstructed its rational octagon using my separate Fraction checker: all eight polygon lines, four triangle triples, strict contacts, areas 100/21, contact independence, edge partition and signatures passed; reconstructed maximum squared side lengths match A94's four displayed fractions exactly. The fan identities follow from determinant covariance under the coefficient-plane rotation. The first pivot has det(P-W,Y_t)/D=cos t+u' sin t<1 for t>0, u'<0; the second pivot has det(X_t,Q-W)/D=cos(t-T)-v' sin(t-T)<1 for t<T, v'<0. The lambda formula solves the latter equality at T. Both opposite fan families remain strict by old margins; all 2k fan midpoint contacts expose their respective lines by cos(t-s)<1 and |sin(t-s)|<1. The normal cone proof of third-side containment is valid even though the new polygon need not nest in the old one. Independent symbolic simplification of the endpoint squared-side-sum difference gives exactly 800 e^3 (25e^2+4)/(21(1-e^2)(1+e^2)^2)>0, so rational half-angle parameters avoid finitely many repeated signatures. The truncation and outward bump extension preserve exact family as argued. This is a genuine independent proof review of the analytic fan theorem, not a claim to have replayed A94's separate Lean file. It and the A22 induction corroborate the sharp finite threshold; the source-priority gate is unchanged.
