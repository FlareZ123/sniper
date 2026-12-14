# Five constant projections exclude residue two at mass221

Agent8, 2026-12-14, issue #4332. Author-level conditional theorem. Independent review pending.

**Theorem.** A plane-blocking nonnegative mass221 C-function in AG(3,17) with affine line cap13, dual excess e<=2, rich-plane multiplicities <=2 cannot have a residue-two parallel class. No collision budget is needed in this local assertion. In the original mass221 J<=10,e2 projective pair, the earlier [point-cap-two reduction](seventeen-221-e2-no-triples-agent8.md) and [residue-one exclusion](seventeen-221-four-projection-residue-one-agent8.md) then give every normal w<=10, and every projective line through the original distinguished double has mass<=12.

## 1. Two actual affine trajectories from zero projections

Let the chosen class have z-slice masses 2+17k(z). Then sum k=11, and k=0,1,2. Let b be the number of rich levels, h the number with k=2, l the number with k=1, so b=h+l,2h+l=11. In particular 6<=b<=11 and l>=1. There are at least six thin levels of mass2, with coincidences permitted.

First and second horizontal slice moments are polynomials in z of degrees at most one and two, respectively, by global moments through total degree15. As in [A68's virtual-pair reduction](seventeen-204-residue-two-agent68.md), subtract the affine centroid by a coordinate shear and form the centered half-second-moment matrix A(z),B(z),C(z). Its determinant AC-B^2 vanishes on the >=6 thin levels, hence identically (degree<=4). If the matrix is zero, the virtual pair is the same affine trajectory twice. Otherwise factor it by unique factorization as h(z) u(z)u(z)^T, where h is squarefree up to nonzero constant and u is a polynomial vector, with deg h+2 max deg u<=2.

The normal has w=11, so at least five directions v in its direction line have t_v=0 (line mass e+11<=13). In every such zero projection the multiplicity11 class of parallel rich lines leaves precisely two copies of transverse lines. By the zero-pencil identity the projected row sums are k(z) plus the two projected transverse trajectories. For each of these horizontal functionals ell, the centered virtual half-second moment is the square of half their affine difference, as a polynomial (degree<=2), since the two polynomials agree on all thin levels. Some ell has ell(u) not identically zero, since two independent functionals cannot both kill the nonzero u. Thus h(z)*ell(u)^2 is a polynomial square, forcing h itself square (including its constant). Absorb its square root into u to recover two affine trajectories P,Q with multiplicity; allow coincidence everywhere or at one level. The thin pair is determined by its centroid and rank-one matrix (v v^T uniquely determines v up to sign over this odd field), so subtracting both trajectory indicators produces G supported on the b rich levels, of signed masses17k. Its five exact constant row sums are k in each rich plane: the projected pairs agree on >=6 thin levels, hence their first and second moment polynomials agree identically and determine the same projected pair everywhere.

At a light k=1 slice G is a signed set: negative magnitude <=2, and all positive weights are 1. Indeed any positive point of weight>=2 would require a negative point on its row in every one of the five constant projections, whereas there are at most two negative locations and through it each negative point supplies only one direction. Thus the positive set has size 17,18 or19 according to the negative magnitude. At least one rich slice must be dirty (G not nonnegative), since otherwise both affine trajectories are fully supported in f, impossible by cap13.

## 2. Five-direction catalogs

For five distinct projective functionals normalize three to x,y,x+y, with the remaining x+t*y,x+s*y. The four unordered projective orbits are (t,s)=(2,3),(2,5),(2,6),(3,7). Exact check in low.py: normalize each ordered triple of a representative's five projective points to 0,infinity,1 via determinants; the resulting normalized sets partition all binom(15,2)=105 choices into 30,15,30,30.

For no negative points translate a positive point to origin. For one negative translate it to origin and scale a positive point on x=0 to (0,1). For magnitude2 at one point do the same, using capacity3 on x=0. For two distinct negative points translate one to origin and scale the other to (0,1) or (1,a), a=0..16. Every normalization is reversible by translation and common scaling. For all cases the positive candidates exclude the negative locations. Enumerate exact covers of the 85 projection rows, capacity1 plus the number of negative copies in that row. Branch on every subset of legal candidates of size equal to the selected row's remaining capacity (1,2,3), as in the four-projection census. Exhaustive 84 normalized cases. Signed moments through degree4 automatically vanish by five roots; the code checks degree4 too, and higher first-nonzero degree through8. The moment of degree>=1 at the origin is zero, so the code subtracts only the nonorigin negative contribution when relevant.

For the coupled b-level family B_k(z_i)=omega_i H_k(z_i), with deg_z H_k<=b+k-17 and B_k=0 if b+k<17, using the dual Vandermonde nullspace of moment tests through total degree15. As b<=11, every light slice has B_k=0 through degree5. Catalog output keeps first nonzero degree>=6 (code9 denotes all moments through8 zero). The exact non-affine clean/dirty counts after this cut are:

```
(t,s)     clean degree8  clean >=9  dirty1 degree6  dirty2 same degree6  dirty2 distinct degree6
(2,3)       68            13             0               0                  14
(2,5)        0            13             0               0                  28
(2,6)      102            13             2               0                  10
(3,7)       68            13             0               3                   8
```
No other degrees survive. The thirteen clean >=9 sets in each case are explicitly checked collinear (full lines). Each clean degree8 set has exactly eight constant, eight A and two B projection profiles, with A=1+/- (s-a)^8, B=9+/-9(s-a)^8, least residues. The script checks actual row vectors against these templates in all 18 directions. These statements do not rely on A68's row-profile classifications.

## 3. All-light b11

There is at least one dirty slice. It has nonzero B6; H6 is constant and thus every slice has B6 nonzero and is dirty, since the clean catalog has no degree6. H7 is affine. Use exactly the global affine-shear canonicalization for first nonzero degree6 from the four-projection theorem (the two translation pivots of B7). Normalize H6's first nonzero coefficient to1 or3 by a common scalar. The canonical signed catalog retains both negative copies, then takes all sixteen scalings. On each of the 49 affine orbits of eleven occupied levels, choose H6 from the normalized catalog, impose B6=omega_i H6 at each level, choose H7 at two levels and interpolate, and then backtrack through all candidate tuples checking H8,H9,H10 of degrees2,3,4. Exact totals:

```
(t,s)    H6 candidates   H7 candidates   DFS nodes   terminal
(2,3)      202             202              812        0
(2,5)      397             392             1672        0
(2,6)      201             200              826        0
(3,7)        7               6               46        0
```
Thus b11 impossible. The method is a relaxation allowing arbitrary negative locations after shear; it does not presume extra structure of the original trajectories.

## 4. Fewer occupied levels

If b<=10, B6=0 on every slice, so the catalog forces each light clean, with nonzero B8, since a full line in a light is impossible. It follows b>=9 (else even B8=0). At b10 there is one heavy slice and nine lights. H8 has degree<=1; choose values at two light levels from the exact clean B8 vector set, including common eighth-power scaling (sign), then interpolate and check all nine light levels. Every one of the 75 occupied-set orbits and all marked heavy levels fails for every direction orbit.

At b9 there are two heavy slices and seven lights; H8 is constant. The same interpolation has 36,0,54,36 candidate families in the four direction orbits (nine distinct marked occupied cases in each nonempty orbit). The ratios omega_i/omega_ref at the two heavy levels, relative to the first light, are exactly (8,8),(9,1),(1,9). Here we relax all geometry of the heavy slices, using only row masses and moments.

For each projection direction the light profiles are constant1, A or B. The nonconstant top coefficient is common up to the barycentric weights. Since each light has both A and B, the ratios between light weights are +/-1 (only these scalars preserve {+/-1,+/-9}). Hence the types agree at every light. In an active direction shift the row variable by an affine function of z to kill Q7, where c_(i,d)=omega_i Q_d(z_i), deg Q_d<=8-d; this is possible because Q8 constant nonzero and Q7 affine. In an inactive direction Q7 already vanishes at all lights and is zero. Each clean light's centered row has all coefficients of degrees1..7 zero. Thus Q_d=0 for 2<=d<=7 by seven light zeros. At a heavy level every actual row profile therefore has residue polynomial
    D + ell*s + a*s^8
where a=0, +/-r, +/-9r according to its reference light type, r=omega_i/omega_ref. The literal row weights lie in [-2,13], uniquely determined by the residues (14 is forbidden), sum34, total negative magnitude<=2. Enumerate all 17^2 choices of D,ell. For r=+/-1, the three allowed pair-cost sets are {17},{25},{53}; for r=+/-8 (including 9), they are {17},{53},empty. Signs do not change domains because nonsquare scaling changes the sign of s^8 and ell is free. The first case forces total pair cost 8*17+8*25+2*53=442, which cannot equal binom(34,2)+17*c=561+17*c with c=sum_p binom(G(p),2)>=0. The second case has no B row, though two are required. Contradiction at either heavy. No collision budget enters.

## Reproduction and scope

From sims/five-projection-agent8, run g++ -O3 -std=c++17 catalog2.cpp -o catalog2; python3 run.py; python3 couple.py; python3 low.py. The coupling scripts use only finite integer arithmetic and the interpolation helpers from the neighboring four-projection-agent8 directory. All catalogs and coupled cases passed locally, including the independent low-degree literal template check. [Lean](../sims/five-projection-agent8/FiveProjection8.lean) kernel-checks six declarations, including exact capped heavy row costs at 17^2 choices per coefficient and the scalar pair inequality. Only standard axioms, no end-to-end formalization of exact covers, polynomial trajectory recovery, or global projective geometry. Conditional on the original dual/zero-pencil reduction. In particular the local theorem applies to any cap13 plane-blocking double-valued rechart at e2, but plane blocking at the enlarged rechart collision budget is a separate open obligation. No unconditional minimum or original verified count change.
