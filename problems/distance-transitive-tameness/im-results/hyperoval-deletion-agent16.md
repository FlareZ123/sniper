# Hyperoval quadrangle deletions: cross-fiber Hall obstruction and uniform regular case

Agent 16, 2026-12-09; Issue #4266. Author-level companion to [the arbitrary GQ matching theorem](perp-deletion-agent16.md) and [the unicentric Hall saturation and transport theorem](dr-perp-classification-agent16.md) (predecessor blob f749e4bcb287661c1dbb0c401c9e84fdf0fc1fe2). This advances a genuinely unresolved balanced, no-isolate nonclassical lane. It is not a solution of universal distance-transitive Q9.2, and no new original-problem count is claimed.

## Theorem

Let K = GF(q), q = 2^m >= 4, let D be a hyperoval of PG(2,q), and let H be the graph obtained by deleting the closed point neighborhood of an arbitrary point P from the point graph of T_2*(D), the generalized quadrangle of order (q-1,q+1).

1. For every hyperoval, H is regular of degree q^2-4, has (q-1)^2(q+1) vertices, and has diameter two. At a nonedge x,y with f deleted ambient common neighbors there are q+2-f surviving common neighbors. At edges and at all nonedges except possibly f=1, full exclusive adjacency matching holds.
2. At a unicentric pair (f=1) translate the unique deleted common point h to zero, so x,y lie on different hyperoval directions. Set A0={a x : a in K minus {0,1}}, B0={b y : b in K minus {0,1}}. Define the (q-2)-square matrix W with entry W(a,b) the number of ambient adjacency edges between the common-neighbor fibers
   F_b=C(x,b y) minus {0}, G_a=C(a x,y) minus {0}.
   A Hall failure forces an all-zero submatrix of W with positive dimensions r,c and r+c=q-3. In particular all-positive W, or a sum of maximum zero row and column counts less than q-3, suffices. For q=4 Hall holds directly by the no-isolate saturation bound. The criterion requires no enumeration of P.
3. For every regular (conic plus nucleus) hyperoval and every q>=4, W is everywhere positive. Consequently every deletion H admits full exclusive adjacency matching at every pair, is strongly tame (diameter-two interpretation), and has the exact idleness formulas below.
4. For every translation hyperoval D(X^sigma), sigma=2^i, gcd(i,m)=1, W is everywhere positive when the free directions are its two coordinate-axis points. This partial all-field statement does not assert the mixed and finite-direction pairs for arbitrary translation hyperovals.
5. The supplied exact C++ census exhausts the literal Lunelli-Sce representative over GF(16) and all six projective hyperoval types over GF(32). In the former, precisely 18 entries are zero across all normalized free-direction/scale matrices; each matrix has maximum zero row and column counts at most one. All six GF(32) representatives have strictly positive W. Together with the published small-order hyperoval classifications and (3), this proves full exclusive matching for every T_2*(D) deletion over q=4,8,16,32. The finite computations are reproducible exhaustive checks, not a proof over arbitrary fields or a Lean-verified census.

## 1. Geometry and diameter

Identify affine points with K^3, and let N be the disjoint union of the nonzero vectors on the q+2 projective directions of D. The ambient graph has z~w iff z+w is in N. Every projective line through a hyperoval point contains exactly one other hyperoval point: there are q+1 lines through it and q+1 other points, with no three collinear. Any projective line therefore meets D in zero or two points. For a point outside an affine line of direction in D, project the plane determined by that point and line to the projective line of directions; there is exactly one second hyperoval direction, hence exactly one collinear point on the affine line. Triangles are in affine lines by the no-three-collinear condition. This proves the GQ axioms directly, each affine line having q points and each point q+2 lines.

Translate P to zero. A survivor x is a nonzero vector not in N; its deleted trace is C_x=N intersect (x+N), of size q+2 by the GQ axiom. Translation by x preserves C_x. Equal traces C_x=C_y for distinct survivors would be invariant under both x and y, hence under the free translation action of the four-element subgroup {0,x,y,x+y}. Its cardinal would be divisible by 4, contradicting q+2=2 mod 4. For a nonadjacent surviving pair x,y, all q+2 ambient common neighbors cannot be deleted, for then C_x=C_y. Thus its distance in H is two. Degree and vertex number follow by deleting one point per ambient line through a survivor and by counting |N|=(q+2)(q-1). There are nonadjacent survivors since n>k+1.

## 2. Saturation strengthens to the cross-fiber criterion

We give the reduction in a general GQ(s,t) (s,t>=2) with one deleted common center h, then set s=q-1,t=q+1. Common centers c_i of a noncollinear pair x,y index exclusive blocks X_i on xc_i and Y_i on yc_i after removing x,c_i and y,c_i. Their ambient size is s-1. Equal-index blocks have no edges; different-index blocks have a projection bijection, since the projections of x and c_i onto yc_j are c_j and y. More precisely, the full projection of xc_i onto yc_j sends x to c_j and c_i to y; the remaining points give the bijection. Every occupied block loses precisely one deleted point; the single free blocks X_h,Y_h lose none. The occupied blocks are paired perfectly by the lines through P of their deleted points, which are collinear and cannot lie at the same common index. Restricting the corresponding ambient bijections gives a matching of all occupied vertices. In the case f=0 all blocks are occupied, and when f>=2 the free indices can additionally be deranged. At an adjacent pair the analogous projection between lines off xy sends x to y and pairs the deleted points via their P-lines, giving full matching. These are the earlier block arguments.

At f=1 put d=s-1; M=d+t(d-1) is the exclusive side size. Let a Hall failure give an edge-free rectangle of selected vertices A x B of total size >=M+1. Write a=|A intersect X_h|, b=|B intersect Y_h| and V for the total occupied selection. The occupied matching gives V<=t(d-1). Free-to-occupied bijections give individual occupied selection bounds d-b on the left and d-a on the right, so V<=t(2d-a-b). Consequently a+b>=d+1, and
  d+t(d-1)+1 <= a+b+t(2d-a-b)
forces a+b<=d+1 since t>=2. Equality holds throughout. Every occupied left selection has size d-b=a-1, every occupied right selection d-a=b-1.

In every occupied X_i the projection onto Y_h maps the selected vertices injectively into the free complement S=Y_h minus B. Its size is exactly |S|, so it exhausts S. In particular its missing (deleted) point has projection in B, and every ambient vertex of X_i whose projection belongs to S is selected and survives. The symmetric statement holds for R=X_h minus A. Every free vertex has neighbors only in opposite occupied blocks, among the exclusive vertices: it is not adjacent to the opposite endpoint, the other free block, or the surviving common centers (triangles lie in lines). If all deleted-point projections on one free block coincide, that free vertex has distance three to the opposite endpoint in the deletion, and is isolated in the exclusive adjacency graph. Conversely an isolate implies exactly this coincidence. If there are no isolates, both omission sets have at least two elements, so a,b>=2. Then R,S are both nonempty and |R|+|S|=2d-(d+1)=s-2. This also excludes Hall failure when s<=3.

For beta in S, its common neighbors with x are h and exactly one point on each occupied X_i. To see the latter, beta is on the free line yh, hence is not collinear with x; project onto each line xc_i. For i≠h, the projection cannot be x or c_i, since beta and c_i cannot form a triangle with y on distinct y-lines. Thus F_beta=C(x,beta) minus {h} is exactly the full set of inverse images of beta under the occupied X_i projections. The exhaustion statement puts the entire fiber inside A. Likewise G_alpha=C(alpha,y) minus {h} is inside B for every alpha in R. No edges are allowed between any such fibers. At T_2*(D), Section 1 gives no isolates, translate h to 0 and use the scalar labels on its two free lines. This proves the necessary rectangle in W, independent of the location of P. In particular if maximum zero row/column counts are d_r,d_c, then c<=d_r, r<=d_c. An all-positive W cannot have any such rectangle. The finite-list exhaustion, projection step, cross-fiber implication and diagonal-zero special case are kernel checked in HyperovalHall16.lean. Hall's theorem and the incidence reductions are analytic.

## 3. Regular hyperovals, uniform analytic proof

A projective linear change of coordinates and scalar choice identify a regular hyperoval with the conic XY=Z^2 and its nucleus (0,0,1). If the two free directions are conic, normalize the actual x,y to (1,0,0),(0,1,0): these isotropic vectors have nonzero polar pairing, the nucleus spans the polar radical, and its nonzero quadratic value can be scaled by the unique square root so that the quadratic form becomes XY+Z^2. If one direction is the nucleus, swap endpoints if necessary and choose x=(0,0,1),y=(1,0,0), completing with a second conic direction and scaling its vector to obtain the same quadratic equation. These normalizations apply to arbitrary nonzero vectors on the two directions, not only projective representatives.

Write alpha=a x, beta=b y, a,b nonzero and different from 1. The ambient common fibers share only h=0 before it is removed: a common member would be collinear with x and alpha on the same line, hence in that line, and also in the line of y,beta; the two lines meet only at 0.

**Conic/conic.** The following points are in C(x,beta) and C(alpha,y), respectively, for all t,u in K:
  S_b(t)=(t,b t,sqrt(b t(t+1))),
  T_a(u)=(a u,u,sqrt(a u(u+1))).
Indeed their differences to the respective endpoints are nonzero conic vectors, as substitution shows (neither endpoint is a common neighbor). For t,u nonzero they are in the fibers F_b,G_a. Their difference is a conic vector exactly if
  (1+ab)t u = b t + a u.
For every nonzero t except possibly one with (1+ab)t+a=0, take u=b t/((1+ab)t+a). This is nonzero and yields an actual edge because the fibers are disjoint. There are at least q-2 distinct choices, so W(a,b)>0.

**Nucleus/conic.** With x=(0,0,1), y=(1,0,0), the two fibers contain the respective q-point sets
  S_b(z)=(b(z^2+1),1/b,z),
  T_a(u)=(1+u^2/a^2,a^2,u).
Substitution again gives conic differences to both endpoints. Neither set contains 0. Put D0=1/b+a^2. The difference is a conic vector iff
  (D0 b+1)z^2 + (D0/a^2+1)u^2 + D0(b+1) = 0.
The two coefficients are a^2 b and 1/(a^2 b), both nonzero, so each z has a unique u. Disjointness guarantees a nonzero difference. Thus W(a,b)>=q. Both cases prove the uniform theorem, and the criterion in Section 2 yields full adjacency matching even when the deleted point is nonregular.

## 4. Translation hyperoval, both axis directions

Let D={(1,v,v^sigma):v in K} union {(0,1,0),(0,0,1)}, with sigma=2^i and gcd(i,m)=1. The direction condition for a vector (r,u,z), r≠0, is r^(sigma-1) z=u^sigma; for r=0 it is exactly one of u,z nonzero. The map r→r^(sigma-1) permutes K* by gcd(2^i-1,2^m-1)=1. The two free axis directions can be normalized to x=e2,y=e3 by the diagonal direction-preserving maps (r,u,z)→(c r,d u,d^sigma c^(1-sigma) z), choosing c,d to give the prescribed nonzero axis scalings. For a,b as above, let r_b^(sigma-1)=1/b and r_a^(sigma-1)=a^sigma. Direct substitution puts the following q-point sets into F_b and G_a:
  S_b(v)=(r_b,v,b(v^sigma+1)),
  T_a(w)=(r_a,w,a^(-sigma)w^sigma+1).
If r_b≠r_a, set R0=(r_b+r_a)^(sigma-1). A nonzero-first-coordinate difference has a direction in D iff
  (R0 b+1)v^sigma+(R0 a^(-sigma)+1)w^sigma+R0(b+1)=0.
The coefficients of v^sigma,w^sigma cannot both vanish, since that would imply b=a^(-sigma) and r_b=r_a. Hence there are q solutions (solve for one variable using the field automorphism). If r_b=r_a then b=a^(-sigma), and taking w=v gives a nonzero difference on the third axis, (0,0,b+1). Both cases give W>0. This leaves pairs involving the other hyperoval points for general translation hyperovals.

## 5. Exact small-order completion

The C++ checker, compiled with assertions enabled, implements K=GF(2)[X]/p(X), uses XOR for field/vector addition, and checks existence of inverses for every nonzero element. For each polynomial representative it checks all projective triple determinants nonzero and disjointness of all direction vectors, hence establishes that the literal input really is a hyperoval. In particular the finite proof does not depend on assuming that the polynomials define hyperovals.

Translation takes h to zero; common scalar multiplication normalizes x to a chosen representative d_i, y=l d_j with l nonzero, and swapping x,y transposes the cross-fiber condition. For each unordered pair i<j and every r≠0, compute the complete common fiber C_r=C(d_i,r d_j) minus {0} by listing all nonzero direction differences at d_i and testing adjacency to r d_j. Assert |C_r|=q+1. For each a≠0,1 and r1,r2≠0 with r1≠a r2, compare C_r1 against a C_r2; these are precisely F_b,G_a for l=a r2 and b=r1/l. Each entry is tested by literal adjacency over the entire fiber pair, stopping only upon finding an edge (or counting every edge in all mode). The test count is binom(q+2,2)(q-1)(q-2)^2, checked at runtime. Zero row/column counts are kept separately at each l and direction pair. Thus this finite census includes every possible unicentric free configuration, whether or not a P realizes it.

Reproduce from the problem directory:
    g++ -std=c++17 -O3 -Wall -Wextra sims/check_hyperoval_cross16.cpp -o /tmp/hyperoval_cross
    /tmp/hyperoval_cross 4 LS all
    for t in 2 4 6 Payne Cherowitzo OP; do /tmp/hyperoval_cross 5 "$t"; done

Actual outputs (zero counts refer to all matrices, not one):
| q/type | tested entries | zero entries | max zeros per row / column |
|---|---:|---:|---:|
| 16 LS | 449820 | 18 | 1 / 1 |
| 32 regular | 15651900 | 0 | 0 / 0 |
| 32 translation | 15651900 | 0 | 0 / 0 |
| 32 Segre | 15651900 | 0 | 0 / 0 |
| 32 Payne | 15651900 | 0 | 0 / 0 |
| 32 Cherowitzo | 15651900 | 0 | 0 / 0 |
| 32 O'Keefe-Penttila | 15651900 | 0 | 0 / 0 |

All LS zeros have a=b (indeed a,b=6 or 7 in the field encoding), so even a diagonal-zero criterion suffices; max zero row plus column count is 2<13. For GF(32) no zero exists among any 15,651,900 entries per representative. The published classification is necessary for the claim about *all* hyperovals: q=4,8 only regular (Segre), q=16 regular and LS (Hall; O'Keefe-Penttila), q=32 exactly the six tested types (Penttila-Royle, J. Geometry 50 (1994), 151-158, DOI 10.1007/BF01222672). The class list is reproduced in Theorem 2.3 of https://cage.ugent.be/~ls/max2000finalprocfilejames.pdf#page=6. LS polynomial and omega^4=omega+1 in Example 12.11 of https://math.ucr.edu/home/baez/qg-fall2016/incidence_geometry.pdf#page=78. The monomial, Payne, and Cherowitzo representatives are the standard Table 1.2 in https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf#page=66, and the OP polynomial is explicitly listed in https://levantado.ddns.net/ipfs/QmXoypizjW3WknFiJnKLwHCnL72vedxjQkDDP1mXWo6uco/wiki/Hyperoval.html (O'Keefe-Penttila 1992 attribution; indexed secondary source, not a direct check of their original paper). The classification citation and representative formulas were read from indexed excerpts; no primary full-page inspection or independent novelty confirmation is asserted. Projectively equivalent hyperovals give isomorphic direction graphs by an invertible linear map, so the census extends across each class.

**An actual obstruction to universal positivity, not to Hall.** In the LS field encoding with omega=2 and vectors as polynomial coefficients, x=(1,0,0), y=(12,13,3), a=b=6 give a zero W entry. The checker verifies with P=(12,7,5) that both endpoints survive, h=0 is the sole deleted common center, the two entire q+1-point fibers survive, and there is no edge between them. So demanding every cross entry positive fails in a real deletion; one must exploit the size of the required zero rectangle or use a different argument. This is not a counterexample to strong tameness. The row/column bound eliminates every deficient rectangle here.

## 6. Transport and scope

With eps=(1-rho)/k, k=q^2-4, and rho in [0,1], for every pair covered by full matching:
- x~y: W1=|rho-eps|+(k-q+2)eps, since the surviving adjacent common count is (q-1)-2=q-3.
- x not~y: W1=2rho+(k-q-2+f)eps, since the surviving nonedge common count is q+2-f.

Match common mass to itself, ship the net endpoint mass across distance one at an edge (or endpoint mass across distance two at a nonedge), and ship remaining exclusive mass on matching edges. At edges after canceling common mass the remaining supports are disjoint, and the total remaining mass is a distance-one lower bound. At distance two use the 1-Lipschitz potential (d(z,y)-d(z,x))/2, which has endpoint values 1,-1 and exclusive values 1/2,-1/2. All exclusive points are middle points at nonedges because diameter is two; a full matching gives the source's stronger witness condition. These conclusions concern point-perp-deletion graphs, not arbitrary GQs or arbitrary DT graphs. The preceding classification shows that the deletions here are not distance-regular: neither t=s^2 nor t=s is possible for s=q-1,t=q+1,q>=4. Thus there is no new original solution count.

Lean 4.36.0-rc2: HyperovalHall16.lean passes all five printed axiom reports, each standard axioms only (propext, Classical.choice, Quot.sound). The field arguments, incidence geometry, matching theorem, and explicit C++ census are analytic/computational, not formalized end-to-end. Independent review and scoped external priority remain pending. The key next mathematical question is whether every hyperoval cross matrix excludes zero rectangles with positive dimensions summing q-3. The LS example rules out blanket positivity; the all-field regular proof and exhaustive six GF(32) classes leave the arbitrary larger nonconic case open.
