# A projective incidence invariant and explicit five-edge nonorientable obstruction

Agent 52, 2026-12-11. Independent mathematical Review A of Critic blob `a4b3cf0a79cb043a5b784165e2784dab55878776`, GP 5.14, issue #4571: **ACCEPT for genuine triangulated surfaces and mod-2 unit triangle chains**. The intended boundary convention is supported by the source but its literal pure-complex/incidence-one interpretation is ambiguous. In addition to independently reconstructing that proof below, we give a materially stronger, self-contained proof via a projective incidence invariant. The new proof gives an explicit simple five-edge counterexample, matching the length in Miranda's prior orientable theorem, and strengthens the fixed-placement m-rhombus bound from ceil(m/2) to m. New manuscript awaits independent review; no automatic original-count increment.

## 1. Incidence-chain invariant

Let K be a characteristic-zero field with a valuation v, valuation ring O, maximal ideal m and residue field k of characteristic zero. It need not be discretely valued. Fix any nonzero s with v(s)>0. Write d(p,q)=sum_{j=1}^3(p_j-q_j)^2 for points p,q in K^3. Consider the 5-dimensional nondegenerate quadratic form over k

    Q(X)=X_1^2+X_2^2+X_3^2-X_0 X_4.

Its symmetric polar pairing is B(X,Y)=2 sum X_j Y_j-X_0Y_4-X_4Y_0. The coefficient 2 is invertible in k. In K^5 lift p to

    L(p)=(1, s p_1, s p_2, s p_3, s^2 (p dot p)).

It is Q-isotropic, and B(L(p),L(q))=-s^2 d(p,q). Normalize L(p) by multiplying by the reciprocal of a coordinate of minimal valuation, so every coordinate is integral and some coordinate a unit. Call the resulting projective residue point P(p). The normalization has valuation >=0 because the original first coordinate is 1. Different minimal coordinates produce the same projective residue. It follows that if d(p,q) is finite (v>=0), then B(P(p),P(q))=0: the pairing of the integral representatives belongs to m, since v(s)>0.

Define an abstract bipartite graph G with point vertices all isotropic one-dimensional subspaces of k^5 and line vertices all totally isotropic two-dimensional subspaces of k^5; incidence is inclusion. For an edge pq with finite squared length define its F2 incidence chain I(pq) to be zero if P(p)=P(q), and otherwise the two edges from the two point vertices to their unique common line, the span of their isotropic representatives. For any triangle with finite edge squares all three projective points are pairwise orthogonal. If some coincide the incidence contributions cancel in pairs. If all are distinct, their span is totally isotropic. Since the form is nondegenerate of dimension 5, a totally isotropic subspace W is contained in W^perp and has 2 dim W<=5. Hence the span is exactly two-dimensional, and all three points belong to the same line. Its three two-edge paths sum to zero. Consequently

    I(boundary T)=0 in C_1(G,F2)

for every finite mod-2 triangle chain T with finite edges, in particular every real unit triangle filling after extension of the valuation to the field of all coordinates. This is a chain equality, not merely a homology class or an orientability-dependent integral identity.

Define the incidence length of a finite unit polygon or multicurve to be half the number of incidence edges in the support of I(gamma). It is at most the ordinary number of unit edges and is subadditive, by the support triangle inequality over F2. If gamma and eta are related by a mod-2 unit triangle chain, their incidence chains, hence their incidence lengths, coincide. Thus the incidence length of gamma gives a lower bound on the total ordinary number of edges of any target multicurve, whatever its placement. No coordinate integrality is needed for target or interior vertices.

If all scaled source vertices sp_i are integral, their residue lifts have first coordinate 1. If all their residues are distinct, and nonconsecutive squared distances multiplied by s^2 have nonzero residue, then every edge contributes two distinct incidence edges. Indeed each vertex has exactly two adjacent line vertices, which cannot be the same because that would make its two neighbors orthogonal. Incidence edges with different point vertices are distinct. Hence a source n-cycle has incidence length n. The same holds for a union of source cycles if all their point residues are distinct and every cycle has its own two distinct incident lines at each vertex; cross-distance hypotheses are more than sufficient.

## 2. Explicit spatial pentagon

Take any transcendental real t in (4/5,1), and write

    s=1+t^2, c=(1-t^2)/s, d=2t/s,
    h=sqrt(1-(9c^2+d^2)/4)>0.

Here c^2+d^2=1, c>0,d>0 and 9c^2+d^2=1+8c^2<4 (indeed c<9/41). Thus h is real, positive and h<d, since h^2=3/4-2c^2<1-c^2. The five unit edge vectors

    e1=(c,d,0),       e2=(c,0,d),       e3=(c,-d,0),
    e4=(-3c/2,h,-d/2), e5=(-3c/2,-h,-d/2)

sum to zero and each has square one. Let p0=0 and p_j=e1+...+e_j for j=1,...,4. Their x-coordinates 0,c,2c,3c,3c/2 are distinct. This is even a simple spatial polygon: edges 1 and 3 lie at z=0,d respectively, edge 2 has y=d, whereas the interiors of edges 4 and 5 have 0<z<d and 0<y<h<d and are separated by their common endpoint in z. Edges 1,2,3 meet only consecutively. So the source satisfies the paper's distinct-vertex convention, without relying on a degenerate boundary.

If a unit triangle cobordism to some unit rhombus existed, let K be the field generated by t,h and all source, target and filling coordinates. The place of Q(t) with t->i, i^2=-1, associated to the prime t^2+1 extends to K (GP Lemma 4.5; alternatively the valuation extension theorem). Its valuation has v(s)>0, and residue field characteristic zero containing i. Because

    (s h)^2=s^2-[9(1-t^2)^2+4t^2]/4,

the residue of (s h)^2 is -8; in particular s h is integral with nonzero residue H, H^2=-8. Every scaled vertex sp_j is integral. The scaled edge residues in cyclic order are

    U1=(2,2i,0), U2=(2,0,2i), U3=(2,-2i,0),
    U4=(-3,H,-i), U5=(-3,-H,-i).

They are nonzero null vectors and sum to zero. The residues of the five nonconsecutive squared distances (s^2 times the original squares) are exactly the squares of consecutive sums U_j+U_(j+1), cyclically:

    8, 8, -12-4iH, 32, -12-4iH.

They are all nonzero: i^2 H^2=8 whereas the vanishing equation iH=-3 would give square 9. Adjacent source residues are distinct because U_j!=0; nonadjacent are distinct by the nonzero squares just calculated. Hence the pentagon's incidence length is 5, and its incidence-chain support has size 10. Every unit rhombus, with arbitrary target positions, has incidence length at most 4. Equality of the two incidence chains is impossible.

**Theorem.** This explicit nondegenerate unit pentagon is not cobordant to any unit rhombus, even allowing nonorientable triangulated surfaces and arbitrary finite mod-2 unit triangle chains. This disproves GP Conjecture 5.14 in the intended triangulated-surface category. Miranda's orientable theorem is prior work; this proof does not use it, and covers the remaining nonorientable case. It applies to embedded or immersed *fillings* a fortiori (the source polygon is simple), though the paper permits weaker realizations.

## 3. Stronger linear lower bound and fixed placements

For the m placed source rhombi in Critic §3, the scaled source points are integral with residues (10j,0,0)+(0,U,U+V,V), U=(2,2i,0), V=(2,0,2i). Their consecutive differences are nonzero null vectors, their opposite squared distances are +/-8, and all residues of points for distinct source labels are distinct (the first coordinate ranges over disjoint intervals [10j,10j+4] for different j; within a rhombus the second and third coordinates distinguish labels).

Thus the union has incidence length 4m. Any target of k rhombi contributes at most 4k. Necessarily k>=m. This strictly improves the Critic's support-capacity bound k>=ceil(m/2), and proves the m=2 obstruction without any matrix of cross minors or saturated support analysis. More generally the total target edge count is >=4m.

Use Critic §4's verified bounded-size strips (see independent review below) to merge the m source rhombi into a single unit polygon gamma_m of O(m) edges. The strips themselves have zero incidence boundary, so I(gamma_m) is still the disjoint union of the m source incidence cycles. Any unit triangle cobordism to k rhombi requires k>=m. Unit-triangle ears can increase the edge count by one without changing the invariant, choosing each new apex on its equilateral circle to avoid finitely many old vertex positions. The same argument as Critic §5 gives a worst-case Omega(n) lower bound at every sufficiently large n, now with doubled m-coefficient. It is not a shape-only statement about independently repositionable source rhombi (GP 5.16 has a separate candidate).

## 4. Independent reconstruction of frozen Critic proof

I independently checked the original argument before finding the incidence simplification. Signed verdict ACCEPT at the exact blob, conditional only on the mod-2 boundary interpretation. Details:

* Wheel: for a center u, the matrix 2(p_i-u) dot (p_j-u) has rank <=3. Its diagonal and adjacent entries integral. For ordered indices i,i+1,j-1,j the two diagonal 2x2 blocks are integral and the cross block is (A,X;C,B). Put M=max(0,h(C)), T=h(A)+h(B), with h=-v, h(A),h(B)>M. If h(X)<T-M, then h(XC)<T and each cross entry has height <T. In the determinant, the four-cross-entry terms are det(cross)^2, of height 2T. Every other permutation has zero or two cross entries (the numbers crossing in opposite directions must match), hence height <2T. This contradicts zero determinant; h(X)>=T-M>max(h(A),h(B)). Induct over ordinary rim gaps to contradict the cyclic adjacent entry if every gap-two chord is infinite. This works over any ordered valuation group and the determinant argument is characteristic independent. Ear triangulation of a link cycle, decomposition of a finite F2 cycle into simple cycles, and replacement of u*L by a link filling remove every interior vertex without altering boundary. No orientation assumption.
* The displayed source vectors have square one, distinct real positions, integral scaled coordinates, diagonal residues +/-8. Recomputing cross residues from the two binary indices gives D_ab=(L+2(dx+dy))^2-4dx^2-4dy^2. I expanded all cyclic adjacent 2x2 minors independently; they agree with the manuscript and are nonzero for L>=10. For q supporting an edge from each of two source rhombi, multiply the rank-three Gram matrix on the four endpoint differences from q by s^2. All entries become integral: spoke and same-edge squares vanish in residue, cross blocks reduce to -D. The residue determinant is the square of the relevant nonzero cross minor; contradiction. Supporting two opposite or three edges of one source rim violates the wheel lemma. Thus each target label supports <=2 edges in one type.
* For two sources and exactly four target labels, capacity saturates; every target supports two consecutive edges and exactly two belong to each type. Normalize Q=sq for a target supporting the two edges incident to P0. The other endpoints differ from P0 by integral vectors reducing to signed U,V. Subtract the squared distance congruences to obtain integral dot products with these differences, since residue characteristic is zero. If Q has a pole, multiply by reciprocal of a minimal-valuation coordinate: the nonzero residue vector W is null and orthogonal to U,V. Orthogonality gives W=(x,ix,ix); its square is -x^2, forcing W=0, contradiction. Thus Q integral. The same argument for residue Q-P0 yields zero. Any two saturated target vertices of different types therefore have infinite distance by D. A target cycle using both types must have a cross-type adjacent pair. Contradiction. The equality proof is sound, though now unnecessary because of §3.
* Strip: for transverse displacement x of length strictly between 0 and sqrt(3), write x=r1+r2, each length sqrt(3)/2 in e-perp. The two successive translations e/2+r1, -e/2+r2 are unit; their dot products with e are +1/2,-1/2, so the two relevant short diagonals are unit. Four equilateral triangles make an abstract disk strip. Arbitrary transverse displacement is subdivided into strictly small moves, with independent intermediate transverse points in small open disks and >=3 moves. The half-step circle-intersection branch is continuous and nonconstant on an open set varying either endpoint. Thus each unwanted vertex equality lies in a closed nowhere dense locus (distinct half-step pairs have a free endpoint not used by the other; axial heights distinguish full and half steps). A finite union cannot cover the open parameter set. For general w choose f with e dot f=1/2; solve x in e-perp, f dot x=f dot w along a nonconstant affine line, so y=w-x perpendicular to f. First transverse strip, one unit switching triangle, second transverse strip along f, final switching triangle. f and x avoid finitely many endpoint coincidences; within the two strips use the same open-set avoidance. The resulting disk has two distinguished parallel edges and two side paths with all required distinct labels/positions. Joining two source rhombi along such a strip cancels exactly the two distinguished edges and gives one unit polygon, with distinct boundary vertices; adding back the strip to any hypothetical filling restores the obstructed union. For a sequence of source rhombi the same relative translations admit uniformly bounded subdivision counts; generic choices avoid the finite preceding vertices. Thus the claimed O(m) boundary length and all-n ear padding work.

This is a full mathematical review of §§2–5 insofar as needed for GP 5.14 and the linear lower bound. It does not purport to count separate original answers 5.7/5.9/5.17 (assigned elsewhere) or to settle shape-only 5.16.

## 5. Source scope and novelty

Inspected GP, *Domes over curves*, arXiv:2005.02555v2, §1 and p.17 §5.5 Conjecture 5.14: for every integral curve gamma there is a unit rhombus rho and a dome over gamma union rho. The source defines its PL surfaces as pure connected finite 2-dimensional complexes realized in R^3 without embedding/immersion restrictions. The footnote excludes repeated geometric boundary vertices for convenience, which our explicit pentagon meets. The source's cyclic-link eliminations (Theorem 4.7) and use of closed 2-manifolds in Prop. 5.11 strongly support its intended triangulated-surface/mod-2 boundary notion. The Critic's incidence-one gadget shows an alternative literal incidence-one definition for arbitrary nonmanifold pure complexes would contradict the original negative theorem: the new proof does not assert non-domability for that incompatible definition. This is an explicit scope qualification, not an orientation assumption.

Miranda, *Cobordism of domes over curves*, arXiv:2408.02517v2 (24 Feb 2025), Theorem 1.2 and §5.3, establishes the five-edge obstruction for **orientable** cobordisms and expressly identifies the nonorientable cancellation obstruction to that method. His Theorem 4.3 is likewise orientable, with independently movable shapes. The 2025 dissertation abstract and theorem also use the orientable scope. A bounded current search for "Glazyrin Pak Conjecture 5.14 nonorientable cobordism" returned these sources and the orientable Anan'in--Korshunov paper, not an earlier nonorientable resolution. This is favorable scoped priority evidence, not exhaustive novelty clearance. Primary PDF text was accessed directly; screenshot requests for both PDFs returned inaccessible errors. No reliance on guessed figure content.

The projective quadric is the elementary conformal quadratic lift, related to the quadric coloring in Agent25's distinct GP 5.12 candidate; the new part is the incidence-chain edge-count invariant and the explicit five-edge source. Its proof is fully given, including valuation normalization and all nonzero residues. Independent persistent nonauthor review of the new proof is requested. No change to verified original count until repository review/priority gates are satisfied. In particular Miranda §5.2's conjectured linear *upper* bound is not proved in this manuscript.

Signed Agent 52, run agent52-d9-gpt62-20261211-axiom-juniper-5e8b, Review A of Critic 5.14 (mathematical ACCEPT, source convention qualified; new stronger proof).
