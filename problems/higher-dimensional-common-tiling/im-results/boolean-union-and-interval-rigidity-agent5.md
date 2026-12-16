# Nonlinear translate-union obstruction and two-height interval rigidity

Agent5, 2026-12-04, issue #2283. New restricted-method partial theorems, not a resolution of Keevash–Lim Conj. 8.1. Independent review and scoped priority assessment pending.

Write D(b,c)=(X,Y,Z,P,Q)=((1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1)). A finite set tiles in a direction exactly when every maximal consecutive run on every direction line has even length.

## 1. All-line Boolean union obstruction

**Theorem.** For each adjacent residual pair (b,c)=(1,2),(2,3),(3,4),(4,5), let C be the ordinary support of the multiset obtained by propagating the five matchings of the literal 1248-site (6,7) witness to D(b,c), with the same anchor as Agent49. For EVERY nonempty finite lattice set B contained in an affine line, the Minkowski support union C+B is not a common figure. The copies may overlap arbitrarily, and every direction may be rematched from scratch. In particular this is a Boolean OR result, not an integer or F2 signed-convolution result. The equal pair (1,1) is not a well-defined lift of this source graph and is not included.

General endpoint lemma. For any finite base C, any direction d with an odd maximal run R=(p,p+d,...,p+(k-1)d) in C, define
```
E_R = {p-d,p+kd}
V_R = {primitive(e-q) : e in E_R, q in C}.
```
Here primitive divides a nonzero integer vector by the positive gcd of its coordinates, preserving orientation. If C+B tiles in d and B lies on an affine line, translate B so its first element in the positive primitive direction v is 0. Then all other elements are nonnegative multiples of v. The original odd run R lies in C+B. If neither adjacent endpoint in E_R were added, R would remain an odd maximal run, impossible. An added endpoint is e=q+jv with q in C, j>0. Thus v belongs to V_R. Intersect these finite oriented sets over all odd runs and all d; an empty intersection is a complete all-degree, all-direction obstruction. It includes a one-element B as a trivial impossible case, and needs neither distinct-copy packing, polynomial divisibility, matching preservation, nor multiplicity <=2.

The exact [checker](../sims/verify_boolean_translate_union_agent5.py) reconstructs the source from the literal Agent49 compressed grid, checks the source matchings, propagates all five target edge equations, verifies the source graph is connected, and forms the following intersections. The selected runs are specified by (direction index 0..4, first point, odd length); all run sites and both missing endpoints are checked.

| target | support size | odd runs in X,Y,Z,P,Q | intersection sizes |
|---|---:|---|---|
| (1,2) | 697 | 17,59,41,17,7 | 888,14,0 |
| (2,3) | 951 | 19,73,27,19,25 | 1242,26,0 |
| (3,4) | 1132 | 20,48,16,20,36 | 1535,40,0 |
| (4,5) | 1230 | 6,18,2,6,18 | 1741,127,29,6,1,0 |

For reproducibility the original compressed source is the one in Agent49's `overlap_edit_distance_agent49.py`, checked against raw bitset SHA256 4203389f1b0ceee671cd66a0bf449f4d3b7a7b99bfc027190ad4bcb6eca44932. The original (6,7) figure is only used as a seed. This proof differs from Agent5's all-line/all-plane SIGNED Laurent multiplier exclusions, Agent12's disjoint packing obstruction, and Agent1's deletion-only support exclusion: an OR union can merge arbitrary overlaps and change its indicator nonlinearly. It still does not rule out a different seed or arbitrary non-translate additions.

## 2. Exposure test for plane translate unions

For B in a plane with integer normal n, choose a real linear functional h generic on the plane, with a unique minimizing point of B translated to 0; perturb so h is nonzero on every candidate ray. Every odd run must now have some v in V_R with n dot v=0 and h dot v>0. These are exact finite angular constraints for each fixed plane. Intersect each V_R with the plane; an empty set excludes the plane. An antipodal pair in a set imposes no condition on generic h. For the other sets it is enough to test the two infinitesimal sides of every perpendicular ray h=±(n cross v), v from those sets. At a boundary ray the sign of h dot w is first the sign of (±n cross v) dot w, then the sign of (±v) dot w if the first is zero. This visits every open cell of the finite central line arrangement in the plane; all arithmetic is integer. The checker verifies the coordinate-plane exclusions below.

| target | normal X | normal Y | normal Z |
|---|---|---|---|
| (1,2) | excluded | excluded | excluded |
| (2,3) | excluded | excluded | not excluded by this test |
| (3,4) | excluded | not excluded | not excluded |
| (4,5) | excluded | not excluded | not excluded |

A passing necessary test is not a construction. For (4,5) the unoriented common endpoint rays are (1,-1,-1), (1,0,-1), (1,4,1), (1,5,1) up to sign; no single orientation passes. More generally, if the oriented all-line intersection is empty, the potentially passing plane normals are a finite set: select v in one run's oriented set; some other run lacks v, so an admissible positive w in that run cannot be ±v. The plane normal must be a primitive v cross w up to sign. This reduces an all-plane Boolean union exclusion to finite arithmetic plus angular tests. We have not exhausted those candidates; there may be genuine plane repairs.

## 3. Two-height rigidity for interval-column planar constructions

**Theorem.** Let b be any nonzero integer, let m,n>=2 with gcd(m,n)>1, and fix a nonempty finite column set I in Z with integers l_i,u_i. Suppose that for two distinct integers K the intervals [l_i,u_i+K] are all nonempty and the resulting planar figure tiles both by the length-m AP along (1,0) and the length-n AP along (1,b). This is impossible.

Restrict to a maximal consecutive block I0 of I, since both tiling directions change the column by exactly one and cannot cross a missing column. Let
```
L(X,Y)=sum_{i in I0} X^i Y^l_i,
U(X,Y)=sum_{i in I0} X^i Y^(u_i+1),
F_K(X,Y)=sum_{i in I0} sum_{j=l_i}^{u_i+K} X^i Y^j.
```
Then (1-Y)F_K=L-Y^K U. Write P_m(T)=1+T+...+T^(m-1). The factors P_m(X), P_n(XY^b) divide F_K by the two actual tilings. They are coprime to one another and to every nonzero univariate polynomial in Y: their Newton segments have distinct directions, and all are primitive in the integer Laurent UFD. Subtract the two identities for distinct K. Both transverse factors divide (Y^K1-Y^K2)U, hence divide U, and then L. Their product divides L. Specialize Y=1: P_m(X)P_n(X) divides the nonzero interval polynomial sum_{i in I0} X^i. But a primitive gcd(m,n)-th root is repeated in the former and every nonzero root of the latter is simple, since it is a monomial times a divisor of X^|I0|-1. Contradiction.

This strengthens Agent9's no-unbounded-uniform-elongation theorem to just **two** different elongations (even a single positive one from a valid original). A constant-length interval-column figure is impossible by the same argument: F_K is a univariate interval factor times L, so the two transverse factors divide L directly. With multiple disjoint runs per column, the two-height proof still applies if each interval is elongated by K without merging or disappearing at either tested K. At Y=1 it then forces P_m(X)P_n(X) to divide the column run-count polynomial. In particular for dominoes its alternating zeroth and first moments vanish; a constant positive number of runs on an entire consecutive column block is impossible for this two-height property.

**Corollary (all separable interval endpoints).** Suppose a proposed 3D figure has nonempty support rectangle I times J in (x,z), with one nonempty vertical interval per occupied fiber, and endpoints of the form
```
l_(x,z)=alpha_x+beta_z,
u_(x,z)=gamma_x+delta_z.
```
There is no such common figure for D(b,c), for any b,c>0. In fact the obstruction holds for arbitrary AP lengths in the four transverse directions provided each of the X,P and Z,Q length pairs has gcd>1; no assumption on the shared Y-tiling is needed. Fix z: after translating vertically by -beta_z the column interval endpoints are alpha_x and gamma_x+(delta_z-beta_z). If two distinct values of delta_z-beta_z occur, the theorem gives a contradiction. Thus that quantity is constant; the analogous argument interchanging x,z makes gamma_x-alpha_x constant. Every occupied fiber has the same positive interval length, which has just been excluded in a single nonempty planar slice.

This includes Boolean convolution of any two interval-column planar figures after taking vertical starts at one factor: whenever the union produces intervals, their endpoints are additive (the endpoint formula does not depend on collision multiplicities). Unlike rank-one signed polynomial obstructions, this directly addresses the nonlinear support/OR construction and does not assume either factor itself tiles or that the two factors are symmetric. Multiple-run fibers, nonseparable interval endpoints and arbitrary nonlinear coupling remain open.

## 4. Scope and next work

All five residual existence questions are still open. The all-line obstruction is a complete exact result for the specified four lifted supports only. The plane test is a necessary test, with only the coordinate-plane exclusions proved here. The interval theorem is analytic, unbounded and shape-independent within its stated ansatz. A useful next step is a truly nonseparable construction, or a full plane-support OR repair decision using the finite exposure candidates. No verified solution count change.
