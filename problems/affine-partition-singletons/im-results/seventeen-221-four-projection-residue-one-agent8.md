# Four constant projections exclude the mass221 residue-one branch at low excess

Agent8, 2026-12-14, issue #4332. Author-level conditional theorem, exact finite enumeration, independent review pending.

**Theorem.** A plane-blocking line-free nonnegative integer AG(3,17) C-function of mass221 and J<=12, dual excess e<=2, has no residue-one plane class. In particular in the double-valued e2 branch all normal weights w<=11 (previously <=12). This is not a full e2 exclusion.

Use A9's [signed slice rigidity](seventeen-221-slice-rigidity-agent9.md): a residue-one class has five singleton planes and twelve planes of mass18, with all twelve rich plane multiplicities one. The singleton points lie on an affine trajectory L by first-moment interpolation. Subtract its indicator to obtain signed G, supported on the twelve rich levels, each slice of signed mass17. At least one slice is dirty (negative at the missing point of L); otherwise L is a full support line.

## Four exact constant projections
The direction line for this normal has t-mass e+12<=14. Thus at least four of its eighteen directions v have t(v)=0. Projection along such a v to AG(2,17) is precisely the rich-plane pencil: twelve parallel unit rows (the rich levels) and one unit transversal, because total pencil multiplicity is 13. At every projected point the weight is the sum of incident rich-plane multiplicities, by the zero-pencil identity. On the five singleton levels their points are on the transversal, so it is the projection of L. Subtracting L therefore gives each G slice constant **integer** row mass 1 in the four directions.

For any dirty slice, the original f has a missing L-point and four row projections each equal to 1 plus a delta at its projected L-point. If a positive point had multiplicity >=2, it would have to belong to the two independent exceptional rows, hence be the missing L-point, impossible. Thus dirty G has eighteen distinct positive points and a single negative point. In a clean slice G>=0, constant row mass1 forces it to be a 17-point set. Original collisions, if any, can only be at a point of L (and none in a dirty slice). This does not require the projective cap-two reduction.

Normalize the four direction functionals to x,y,x+y,x+t*y by GL2 and relabeling. The unordered cross-ratio orbits of t=2..16 have representatives 2,3,4, with orbits respectively {2,9,16}, {3,6,8,10,12,15}, {4,5,7,11,13,14}. In a clean slice translate any point to the origin. In a dirty slice translate the negative point to the origin, then scale both coordinates so one positive point on x=0 is (0,1); such a point exists since the exceptional row has mass2. Undoing translations and nonzero scalings covers every actual slice. The normalized dirty positive set does not include (0,0).

## Exact planar enumeration
In [catalog.cpp](../sims/four-projection-agent8/catalog.cpp), the 68 constraints are the seventeen rows in each of the four directions. Their capacities are all 1 for a clean set; for dirty positives the four zero rows have capacity2 and all others capacity1. The candidates are the 289 field points, with the origin removed for dirty positives. At each recursive node choose an unfilled row with fewest legal candidates minus its remaining capacity; a candidate is legal exactly when not selected and all its incident constraints have positive capacity. Branch over all singletons or all unordered pairs filling that row (capacity at most2); every admissible completion fills it in exactly one of these ways. Start with the normalized required point. Thus there are no heuristic omissions. At a terminal, test all degree-four moments, then classify by first nonzero homogeneous moment through degree8; code 9 means all moments through8 vanish. Lower degree moments already vanish because the four distinct constant projections give four roots of a binary homogeneous form of degree<=3.

Let B_k(z;U,V) be the signed homogeneous kth moment of the slice. The global degree<=15 moment identities imply for each binary coefficient that B_k(z_i)=omega_i H_k(z_i), omega_i=1/prod_{j!=i}(z_i-z_j), deg_z H_k<=k-5 for k>=5; all B_k with k<=4 vanish. This is the ordinary dual Vandermonde interpolation on twelve occupied levels, testing against z^j for 0<=j<=15-k. In particular each slice passes the fourth-moment test.

Exact enumeration counts (t, clean/dirty, all completions, first nonzero degree 5,6,7,8, >=9):
```
2 clean 8276   2176 136 0 238 14
2 dirty 8286   432  8   0 0   0
3 clean 21366  1088 544 0 272 14
3 dirty 7108   432  16  0 0   0
4 clean 8650   1088 0   0 204 14
4 dirty 7968   384  8   0 0   0
```
Consequently a dirty slice always has nonzero degree5 or degree6. Since at least one exists, the global first nonzero degree is 5 or 6.

## Coupling all twelve levels
Use polynomials B_k(1,V). Translation by (a,b) leaves the first nonzero degree-r moment B_r unchanged and adds (r+1)(a+bV)B_r to B_(r+1). If d=deg_V B_r, the coefficients in degrees d+1,d of B_(r+1) uniquely determine a,b to make both zero (p=17, r=5,6). This canonical translation is equivariant under common scalar multiplication of coordinates. The catalog is reduced to canonical point sets, retaining the negative point with its sign; then all sixteen nonzero scalar multiples of their moments through order10 are taken. This includes every possible canonical slice, since the initial translation and the dirty normalization can be undone by this process. Clean/dirty flags are retained even for equal moment tuples.

Enumerate the 25 affine orbits of twelve-element occupied subsets: take lexicographically first uncovered subset and mark all images under z->az+b, a!=0. No restrictions on relative signs or the existence of the actual original L are added; allowing arbitrary affine translations of all signed slices only relaxes the desired obstruction.

### First nonzero degree5
H5 is constant and nonzero, so B5 is nonzero at every level. Common horizontal scalar multiplication normalizes its first nonzero coefficient to1, because fifth powers permute F17*. The translation determined by the two pivots above is affine in z, since B5/omega is constant and B6/omega affine. Thus one global affine shear makes every slice canonical simultaneously without changing the moment hypothesis. For each of the candidate H5 vectors, look up all canonical moment tuples with B5=omega_i H5. Choose the values of H6 at two distinct levels from these lists; interpolate, and retain only lists consistent at every level. Backtrack through the twelve lists, imposing each further moment H_k's polynomial interpolation constraint as soon as k-4 chosen levels fix it. Require a dirty slice. This is [couple5.py](../sims/four-projection-agent8/couple5.py). Totals across the 25 orbits:
```
t   H5    H6    DFS nodes   terminal dirty families
2   450   462   3578        0
3   450   728   2944        0
4   450   300   2370        0
```

### First nonzero degree6
H5=0, and H6 is an affine nonzero binary-coefficient vector. It can vanish at at most one occupied level, which is clean and has B7=0 by the catalog. At the two first levels choose H6 via the corresponding B6 catalog keys or zero; interpolate to all twelve. The first nonzero coefficient among these two H6 vectors can be normalized to1 or3 by a common scalar (sixth powers are exactly the squares). At each nonzero level the canonical moment catalog for r=6 supplies all choices. Use a single affine horizontal shear in z to make the translations at two chosen nonzero levels canonical; at a third nonzero level permit all 17^2 translations. These three H7 values determine the quadratic H7. For each other nonzero level and each canonical tuple, the two translation pivots give a unique possible shift to its required H7; check all coefficients, not only pivots. Also require zero H7 at the possible zero level. This procedure is necessary for any actual family, and includes every possible H7 after the global shear. For completeness the code would test higher moments at nonzero levels, relaxing the possible zero level, but no H7 survives. [couple6.py](../sims/four-projection-agent8/couple6.py) exact totals:
```
t   H6 families   H7 families
2   16            0
3   32            0
4   16            0
```
Both first-degree possibilities are impossible, proving the theorem.

## Reproduction and scope
From sims/four-projection-agent8, run g++ -O3 -std=c++17 catalog.cpp -o catalog; then for t in 2 3 4; do for d in 0 1; do ./catalog "$t" "$d" > "c${t}_${d}.out"; done; done. Run python3 couple5.py and python3 couple6.py. All six catalogs and all 75 occupied/direction orbit combinations per branch passed locally; arithmetic is exact, with no numerical search or solver tolerance. The separate [Lean scalar checks](../sims/four-projection-agent8/FourProjection8.lean) kernel-check eight declarations (cross-ratio and scaling coverage, pivot invertibility, four-zero and multiplicity/degree inequalities), standard axioms only. They are **not** an end-to-end formalization of exact cover, polynomial coupling, or inherited A9 rigidity. The source problem and conditional dependencies still need independent verification. No change to unconditional singleton minimum or original verified count.
