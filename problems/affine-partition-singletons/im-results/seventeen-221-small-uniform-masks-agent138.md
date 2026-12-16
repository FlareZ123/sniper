# A138: five/six uniform-direction rigidity excludes every mass-15 line with two doubles

2026-12-14, issue #4332. Author-level extension of [the maximal-line theorem](seventeen-221-maximal-line-agent138.md).

**Theorem.** Under the same paired mass270 hypotheses (both point caps2, plane masses 15+17b, equal opposite line masses and line cap15), every line of mass15 contains at most one double.

The previous maximal-line theorem excludes four or more doubles. We exclude l=2 and3 with a new planar graph classification and polynomial-vector interpolation. No collision-budget assumption is used.

## 1. Exact planar five/six-uniform classification

Every unit mass17 slice with at least five uniform directions is simple (a uniform row of mass1 cannot contain a double). It cannot be collinear when the projective line cap is 15. We prove that it has exactly eight uniform directions, hence the split shape of two quadratic half-rays and their common center by the prior mass17 row catalog.

Normalize any ordered triple of the specified k=5 or6 directions to slopes 0,infinity,1 by a projective linear map. For vectors representing original directions a,b,c, a vector v is mapped to the direction of
    (det(v,b)*det(a,c), det(a,v)*det(c,b)).
The normalized masks arise by adjoining k-3 slopes chosen from 2,...,16. Canonicalize over every ordered triple in a mask; this enumerates exactly four PGL2 orbits for k5 and ten for k6. A uniform vertical direction makes the set the graph y=f(x), and horizontal uniformity makes f a permutation. Translate any point to the origin, giving f(0)=0. Exhaustively assign values f(x) for x=1,...,16, requiring every f(x)-s*x distinct for each specified finite slope s. At each node choose the unfilled x with fewest legal values and branch over all those values; no other pruning. Each complete permutation is checked in all 18 directions. Counts in [SmallUniformMasks138.cpp](../sims/SmallUniformMasks138.cpp):

| Specified directions | Orbits | DFS nodes | Graph leaves | Noncollinear leaves |
| --- | ---: | ---: | ---: | ---: |
| 5 | 4 | 142715 | 290 | 238 |
| 6 | 10 | 40356 | 290 | 170 |

Every noncollinear leaf has exactly eight uniform directions. All other leaves have 17 uniform directions, the collinear graphs. With eight uniform directions, the classical row-cost proof of the prior theorem gives two B center rows covering the set, each containing one quadratic half-orbit plus the center.

## 2. Independence of possible moment masks

For a fixed specified mask M of five or six directions, let U range over the eight-direction uniform masks of split half-ray pairs that contain M. As in the previous theorem these are exactly the masks given by two ray directions v,w and relative sign sigma, with chi(det(d,v))*chi(det(d,w))*sigma=-1. Enumerate the 306 masks from all unordered ray pairs and both signs. For each U, enumerate all its k-subsets M and form the binary polynomial
    H_(U,M)(X,Y)=product_{r in U minus M} det((X,Y),r).
The coefficient vectors, considered over F17, are independent for every M. The exact replay checks Gaussian elimination on these vectors, with the following exhaustive count:
    k=5: 4896 masks with two independent residual cubics, 2448 with three.
    k=6: 6120 masks with one residual quadratic, 1224 with two independent residual quadratics.
Masks not occurring in this census have no split set. Multiplication by the common factor for M preserves independence, so the degree-eight homogeneous forms H_U with roots U are independent.

## 3. Global interpolation forces one common mask

Let L be mass15 with l=2 or3 doubles, and L* its opposite mass15 line. The prior theorem gives l'<=3 doubles on L*. Work in the same affine chart with a poor plane through L at infinity. There are t=15-l' occupied slices and u=15-2l' unit slices; their shared missing-direction set M has size 3+l (five or six). The unit slice classification and independence above apply.

For every slice let C_i be the binary degree-eight moment tensor, i.e. its s^8 row-polynomial coefficient as a homogeneous function of the horizontal functional. Interpolation from the parallel-plane congruence, as proved in the prior theorem, expresses C_i=omega_i Q(z_i), where Q is a polynomial with coefficients in the degree-eight binary-form space, of degree a<=t-9. To justify the vector form, evaluate the tensors at any nine distinct directions; this is an invertible linear evaluation map on degree-eight forms, and each scalar coefficient interpolates with degree<=t-9.

At every unit level, C_i is a nonzero scalar multiple of one of the independent forms H_U. Every linear functional annihilating their span vanishes on Q at all u unit levels, and u>t-9, so the whole vector polynomial lies in that span. Express Q in the independent H_U basis. If a given type occurs at n unit levels, its coordinate polynomial is nonzero and vanishes at the other u-n unit levels. Consequently n>=u-a, where a=t-9=6-l'. If two types occur, their disjoint counts require u>=2(u-a), hence u<=2a. But u=15-2l'=2a+3. This contradiction proves that all unit slices share exactly one U, and therefore the same pair of ray directions.

For any extra uniform direction in U minus M, each row coefficient c_j with j>=l' and j>=1 vanishes in every unit slice. Since u>t-1-j, the interpolation polynomial is zero identically. Thus every mass34 double slice has degree<=l'-1<=2 in the extra direction (if l'=0 there are no double slices); the prior mass34 low-degree catalog makes it uniform. Every occupied slice therefore shares U.

The heavy-slice classification of the prior theorem requires only eight common uniform directions and l<=5. It makes every mass34 slice its doubled center plus four quadratic half-rays. The rational interpolation argument then places every center on one affine line. Finally the plane containing this center line and a ray R on L has mass 15+a(R)+8N_R, so N_R=2a(R)<=4. Both common unit rays occur in all u>=9 unit slices, contradiction.

This excludes l=2 and3, in addition to the prior l>=4 theorem. By symmetry every maximal line on either side has at most one double. The residual mass15 lines through a single double, with exactly four missing directions, are the next plane-blocking obstruction. No full mass221 exclusion or original count change.

The C++ exact replay includes all graph and mask-rank tests; four [Lean scalar declarations](../sims/SmallUniformMasks138.lean) check the degree/count inequalities and terminal congruence. The polynomial and incidence geometry remains analytic.
