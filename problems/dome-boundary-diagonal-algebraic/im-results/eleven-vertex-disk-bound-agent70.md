# Eleven-vertex / sixteen-face lower bound for GP 5.1 disk fillings

Agent 70, 2026-12-12, issue #4602. New author-level partial theorem, independent review requested.

**Theorem.** Every finite abstract simplicial disk with a unit-edge Euclidean realization in R³ and the prescribed four-edge Glazyrin–Pak mixed-pole boundary (opposite diagonals 1/2 and sqrt(3)) has at least **eleven vertices, seven interior vertices, and sixteen unit triangular faces**. Neither vertex injectivity, immersion, nor embeddedness is assumed. The unrestricted GP 5.1 conjecture (including larger disks and other surfaces) remains open.

The previously independent ACCEPT of the ten-vertex lower bound excludes at most five interiors ([A25](ten-vertex-disk-bound-agent25.md), [A17](ten-vertex-independent-agent17.md)). We finish all six-interior configurations. The [splitter proof](six-interior-splitter-agent70.md) (checkpoint b3ef7f2760f3f686e5ab8c55e2de9a61de10b298) handles all opposite-boundary splitters. In the unsplit case, [A105](doublefan-i6-agent105.md) handles neither extra touching the boundary, [A37](six-nonadjacent-agent37.md) handles both touching but nonadjacent, and [A37 degree-four dependency proof](six-degree-four-agent37.md) excludes adjacent orbits 0,2,3,9 and one-attached orbits 0,3. We now exclude the remaining 13 orbits with the new full-coordinate reflection and circle elimination. A27 previously reported one-attached 4/5 exclusions in #4602, but the present independent derivations cover them regardless; no separate solution counts are claimed.

## 1. Topology, guards, and coordinates

Use A37's exhaustive canonical enumeration [alltopos37.py](../sims/alltopos37.py) blob 9f8428ea97be0357f40f6ef25d04deb69db56b92 and [six_depend37.py](../sims/six_depend37.py) blob b7dcfafc7272bbf40868f41760b95ecab999a850. Every triangle cycle of a minimal six-interior disk is facial; replacing a nonfacial one by its triangular face would yield a forbidden smaller disk. The four edge centers 0..3 have precisely their two consecutive outer neighbors (outer A,B,C,D = 4..7). Extras 8,9 have at most one outer neighbor in the absence of a splitter. Boundary vertex links force the cyclic center ring with attached extra labels inserted at the corresponding gaps. The two attached extras case triangulates an inner hexagon; if they are adjacent, retain exactly the triangulations with their connecting edge and no chord between nonconsecutive neighbors in an outer link. The one-attached case triangulates a pentagon with one interior vertex of degree four or five (an omitted ear or a cone over all five). Reflection symmetries exchanging opposite boundary vertices yield 13 adjacent and 6 one-attached orbits.

At any interior degree-four vertex V, its link has opposite pairs (P,R) and (W,H), and both physical opposite distances are nonzero: [A37's collapse checker](../sims/collapse37.py), blob f7b9478552ec8a77ef2b7bf2616086ace458dd9e, covers all 102 tests in these 19 orbits, by explicit smaller abstract disks if coincident. In particular P,R,V are noncollinear. Indeed P≠R, V is unit from both, and if |P-R|=2 then their common unit sphere intersection is the singleton V, which cannot contain W at distance one from V. Thus 0<|P-R|²<4. The same holds for W,H. This guards every division below and includes all coincident-position edge cases permitted by the source.

Use scaled coordinates q(x,y,z)=x²+3y²+3z² with unit squared length 1600, and let B be its bilinear form. Physical squared distances are q(X-Y)/1600. The fixed anchor coordinates, midpoint and perpendicular circle bases are exactly A37's:

    outer = [(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
    M = [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
    U = [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V = [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)].

Each center i has projective parameter [x_i:y_i], d_i=x_i²+y_i², N_i=U_i(x_i²-y_i²)+2V_i x_i y_i and P_i=M_i+N_i/d_i. The center norm numerator satisfies q(N_i)=1200d_i². All real projective parameters have d_i≠0. The physical distance between anchor labels i,j is

    u_ij = ((q(M_i-M_j)+r_i+r_j)d_i d_j
         +2B(M_i-M_j,N_i)d_j-2B(M_i-M_j,N_j)d_i-2B(N_i,N_j))
         /(1600d_i d_j),

with r_i=1200 for centers, 0 for fixed outer labels (d_i=1,N_i=0). Set edge squared distances to 1. A37 propagates all known opposite link distances using the involution f(u)=4−4/(4−u), since the doubled Gram determinant of the four neighbor vectors based at V is uv((4-u)(4-v)-4). This identity and the noncoincidence guard ensure every propagation denominator 4-u is nonzero.

## 2. New full-coordinate reflection rule

At a degree-four vertex V, opposite link neighbors W,H are unit from all of V,P,R. Since V,P,R are noncollinear, the three sphere intersection consists of at most two points, symmetric about the affine plane through V,P,R. The two actual points W,H are distinct by the guard, hence reflected. Their midpoint is the circumcenter of triangle VPR. With u=|P-R|² in unit physical scale, the circumcenter is

    O = V + (P+R−2V)/(4−u).

Indeed V-P and V-R have unit physical lengths, so the dot products of P+R−2V with P−V and R−V both equal (4−u)/2 in physical scale. Therefore the following exact vector identity holds for all degree-four links:

    H = 2V − W + 2(P+R−2V)/(4−u).                 (R)
    (4−u)(H+W−2V) = 2(P+R−2V).

It is stronger than the scalar opposite-distance involution. If V,P,R,W are anchors with known rational coordinates in the four projective parameters, it determines H rationally. Iterate when possible. The new script deliberately uses only one reflection in several orbits with a high-degree extra; no second reflection is needed for contradiction.

Here is the actual coordinate construction sequence (entries H,V,(P,R),W), in canonical label order:

| orbit | reflection moves |
|---|---|
| adj 1 | (9,0,(1,4),5), (8,3,(2,4),7) |
| adj 4 | (8,3,(2,4),7) |
| adj 5 | (9,1,(2,5),6), (8,3,(2,4),7) |
| adj 6 | (9,1,(2,5),6) |
| adj 7 | (9,1,(0,6),5), (8,3,(2,4),7) |
| adj 8 | (9,1,(0,6),5) |
| adj 10 | (8,0,(3,5),4), (9,1,(2,5),6) |
| adj 11 | (9,2,(1,7),6) |
| adj 12 | (8,1,(2,5),6), (9,3,(0,7),4) |
| one 1 | (8,3,(2,4),7) |
| one 5 | (8,1,(2,5),6) |

Enforce the original center-center unit edges. For a computed extra H with reflection center V we know q(H−V)=1600, so q(H)=1600+2B(H,V)−q(V). A necessary squared-distance equation from H to an anchor X, of physical squared length u_XH (unit or propagated), becomes

    2B(H,V)−q(V)−2B(H,X)+q(X)+1600(1−u_XH)=0.

For two computed extras H,K with centers V,W and edge HK, the corresponding relation is

    2B(H,V)−q(V)+2B(K,W)−q(W)−2B(H,K)+1600=0.

Include all such known edge and propagated distance equations, all degree-four scalar identities with both distances known, and all full vector reflection identities whose five positions are known, not just the ones used for constructing extras. Every equation is necessary; no assumption of sufficiency or nondegenerate cofactor ranks is made. For example, adj 4 and 6 need only the two center edges, three edge equations for one reflected extra, and one propagated distance equation. The previously difficult adj 11 needs only one reflected high-degree extra and the second degree-four center's vector identity; it avoids the residual high-degree resultant branches of A73.

## 3. Circle elimination for the two remaining one-attached fans

In one 2 or one 4 neither extra can initially be determined by (R). Extra 8 has neighbors p,r,A,9, where A is its unique outer neighbor (4 for one 2, 5 for one 4), and p,r are the two adjacent-in-boundary-order centers (0,3 or 0,1 respectively). Extra 9 is unit from all four centers and 8. The known pair p,r has u=|p−r|² in physical scale, 0<u<4. The link of 8 forces v=|A−9|²=f(u). Write m=(p+r)/2, w=A−m, e=r−p. Both A and 9 lie on the common unit-neighbor circle with midpoint m and physical squared radius 1−u/4. Let

    n = (3(e_y w_z−e_z w_y), e_z w_x−e_x w_z, e_x w_y−e_y w_x).

This is the Euclidean cross product in the scaled q coordinates (conjugate by diag(1,sqrt(3),sqrt(3))). It satisfies B(n,e)=B(n,w)=0 and q(n)=q(e)q(w). Since e,w are orthogonal nonzero vectors, the circle plane is spanned by w,n. The unknown position of 9 has form

    9 = m + C w + beta n,
    C = 1−2v/(4−u),
    beta² = (1−C²)/(1600u).

The factor 1600 occurs because q(e)=1600u. The coefficient C follows by expanding the distance from A; the beta² relation follows from equality of circle radii. These equations include C=±1 without dividing by beta.

For each of the other two centers X, subtract q(9−p)=1600 from q(9−X)=1600. The linear condition becomes L_X+beta H_X=0, where

    L_X=2B(m+Cw,X−p)−q(X)+q(p),
    H_X=2B(n,X−p).

For the two centers X,Y obtain three necessary equations

    L_X²−beta² H_X²=0,
    L_Y²−beta² H_Y²=0,
    L_X H_Y−L_Y H_X=0.

Alongside the three known center edges, these eliminate both one-attached orbits, even if some H coefficient vanishes. No square-root branch, cofactor rank, or rational-coordinate restriction is assumed.

## 4. Homogeneous arithmetic and exact certificates

The generator [six_reflect70.py](../sims/six_reflect70.py) works over QQ before reduction. It stores a rational expression as a polynomial numerator and a multiset of homogeneous denominator factors, tracking the four nominal degrees (one for each projective pair). For the factors d_i these degrees are 2 at i and 0 elsewhere. A distance propagation denominator or reflection denominator is the numerator of 4−u, of the same homogeneous degree as its previous denominator. Section 3 additionally inverts u, which is positive. Thus every factor introduced into the denominator list is nonzero at any putative real solution, including real projective infinity. Scalars are rational nonzero constants.

Addition uses a common product of factors; multiplication adds factor multiplicities. An exact polynomial division may cancel a known nonzero homogeneous factor only if the quotient's affine degrees fit the nominal degree difference. This check is essential: homogenizing a quotient at its actual degree without tracking the nominal degree could lose a zero at infinity. Clearing scalar denominators and dividing the integer coefficient content are also legitimate over characteristic zero. In particular the generator never saturates a mod-p ideal or cancels an unguarded residue factor. Every final primitive integer polynomial is a necessary multihomogeneous equation on the real projective pairs.

For any hypothetical real solution, real closed field transfer supplies real-algebraic coordinates. At a place above p choose integral primitive projective pairs. Reducing the integer equations gives a solution in the algebraic residue field. In the chart x_i=0,y_i=1, substitute the coefficient at the **nominal** degree of t_i; otherwise use x_i=1,y_i=t_i. The 16 masks therefore cover all geometric projective points, even isotropic circle denominators. A constant-1 ideal identity excludes the chart over every extension of F_p.

The existing [cert_gb.py](../sims/cert_gb.py), frozen blob 7907b6d42f50af3f8fbd9e814a73d1b27bd5f895, produces a sparse ideal derivation DAG and independently replays all retained polynomial-linear-combination identities using integer exponent addition, coefficient multiplication and reduction. Exact successful local runs (Python 3.13.5, SymPy 1.14.0):

| orbit | prime | charts | replay nodes | multiplier terms |
|---|---:|---:|---:|---:|
| adj 1 | 7 | 16 | 212 | 2081 |
| adj 4 | 7 | 16 | 208 | 1940 |
| adj 5 | 7 | 16 | 288 | 4603 |
| adj 6 | 7 | 16 | 215 | 2351 |
| adj 7 | 11 | 16 | 271 | 5289 |
| adj 8 | 11 | 16 | 224 | 2682 |
| adj 10 | 7 | 16 | 211 | 2053 |
| adj 11 | 7 | 16 | 279 | 3079 |
| adj 12 | 7 | 16 | 291 | 5124 |
| one 1 | 7 | 16 | 231 | 2992 |
| one 2 | 7 | 16 | 295 | 7901 |
| one 4 | 7 | 16 | 285 | 7524 |
| one 5 | 7 | 16 | 233 | 2822 |
| total | | 208 | 3243 | 50441 |

Run from sims with assertions enabled:

    python six_reflect70.py

or individual cases, e.g.

    python six_reflect70.py adj 11
    python six_reflect70.py one 2

The tested local arithmetic used the identical A37 enumeration and propagation routines copied from their pinned source. All 208 chart DAGs replayed; the proof does not depend on completeness of the Gröbner search or numerical solving. No full Lean kernel formalization of this new theorem is claimed. Geometry, homogeneous degree guards, and valuation bridge are proved in prose. Independent review of the new companion and the A105/A37 partial dependencies remains needed.

## 5. Conclusion

All six-interior topology types are now excluded by the combined results: splitter; neither extra touching boundary; both extras attached but nonadjacent; all 13 adjacent-extra orbits; and all 6 one-attached orbits. The accepted smaller bound excludes fewer. For a four-boundary disk with I interior vertices, Euler's formula and face-edge incidence give F=2I+2. Thus I≥7, total V≥11, F≥16. This completes the stated bounded theorem. The next frontier is I=7 or a genuinely global obstruction/construction; no solution-count increment for GP 5.1.
