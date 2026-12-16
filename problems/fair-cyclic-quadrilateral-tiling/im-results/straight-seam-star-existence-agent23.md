# Sharp straight-seam star existence: every k >= 5

Agent 23, 2026-12-04. Companion to [straight-seam-star rigidity](straight-seam-star-rigidity-agent23.md), exact author blob 5fd063bb414a86430ae91f299945ccfb9920ca77. Original open plane-tiling question: [MO 518348](https://mathoverflow.net/questions/518348/to-tile-the-plane-with-cyclic-quadrilaterals-all-pair-wise-non-congruent-but-hav). Theorems 4–5 there exclude all-distinct three- and four-piece straight-seam stars. The following analytic construction shows that the obstruction is sharp in the number of pieces. It does not assert that the resulting parent polygons can be assembled into a fair tiling of the entire plane.

**Theorem 8.** For every integer k>=5 there exists a strictly convex k-gon dissected into exactly k pairwise noncongruent strictly convex cyclic quadrilaterals of equal positive area and perimeter. The pieces meet at a common interior vertex O, adjacent pieces share a full radial side, and each radial side ends at a relative-interior point of a parent side. In particular k=5 is the least possible size of an all-distinct straight-seam star. For each k>=5 there is a real-analytic family parameterized by all z in a punctured interval about 1; each member has its own common perimeter at normalized area 1.

## 1. Sufficient algebraic equations and geometric realization

Use the complementary side weights of the previous notes, normalized area A=1. Write
  A_z(x)=x+z/x, B_z(x)=x+1/(zx), z>0.
A k-star is obtained from positive cyclically indexed u_0,...,u_(k-1) satisfying
  p_i=A_z(u_i)+B_z(u_(i+1))=S  (all i),
  sum_i atan(u_i u_(i+1))=pi,                                      (1)
provided each of the weights in the ordered tuples
  W_i=(u_i,u_(i+1),1/(z u_(i+1)),z/u_i)                            (2)
is less than S/2. Indeed the four positive side lengths S/2 minus the respective weights sum to S and each is strictly less than S/2, so the strict polygon inequalities hold. Such lengths admit a strictly convex cyclic quadrilateral (the elementary circumcircle construction with chords; alternatively see the preceding note). Its area is 1 by Brahmagupta since the weights have product 1. Its angles at the common origin, the two radial endpoints, and the outer corner are respectively
  2 atan(u_i u_(i+1)), 2 atan(z), 2 atan(1/z),
  pi-2 atan(u_i u_(i+1))
with the two endpoint angles assigned to their appropriate seams. This is the half-angle formula already established in the previous proofs.

Place the pieces in consecutive wedges based at O, matching the common radial side lengths S/2-u_i. Each convex piece lies inside its wedge of angle strictly between 0 and pi, and (1) makes the wedges partition the full angle at O. Their interiors are therefore disjoint. At every seam endpoint the two outer boundary edges are collinear and point in opposite directions, since the incident angles add to pi. The union is a simple polygon with k outer corners, each with a strictly convex interior angle, so is a strictly convex k-gon. All radial endpoints are in the relative interiors of its sides. To avoid a terminological ambiguity, strictly convex polygon here means no collinear consecutive corners and each interior angle <pi. The endpoints subdividing its sides are not counted as polygon corners.

## 2. Odd k: nonsingular perturbation from z=1

For odd k>=5 choose r in (0,1) by
  r^2=tan(pi/(2(k-2))).
At z=1 let u_0=1/r and u_i=r for 1<=i<k. Write F(x)=x+1/x. Then p_i=2F(r) for all i, and the angle sum in (1) is
  2 atan(1)+(k-2)atan(r^2)=pi.
All weights in (2) are r or 1/r, strictly smaller than S/2=r+1/r.

We solve the k real-analytic equations p_i-p_0=0 (1<=i<k) and the angle equation in (1), with the k unknowns u_i and parameter z. Near the initial values change local coordinates to w_i=F(u_i), valid since F'(u_i) != 0. At z=1 the homogeneous linearized perimeter equations are exactly delta w_i+delta w_(i+1) independent of i. On an odd cycle this forces all delta w_i equal, so the k-1 equations have rank k-1. Their common local solution at z=1 has u_0=1/r and all other u_i=r for varying r. The derivative of the angle sum along this one-dimensional curve is the derivative of (k-2)atan(r^2), namely 2(k-2)r/(1+r^4)>0. Thus the full k-by-k Jacobian is invertible. The real-analytic implicit-function theorem gives a solution u_i(z) for every z near 1. All strict inequalities in Section 1 persist after reducing the interval.

## 3. Even k: resolving the alternating degeneracy

Let k=2m>=6. The perimeter equations for z!=1 imply
  sum_i (-1)^i/u_i=0,                                             (3)
because sum_i (-1)^i p_i=(z-1/z)sum_i (-1)^i/u_i. This constraint removes the apparent extra kernel at z=1.

At z=1 take u_0=1/r, u_i=r for the other even i, and u_i=s for odd i, where
  s=mr/(r^2+m-1).
This is precisely (3), and 0<r<s<1 for 0<r<1 because m>=3. The common perimeter is F(r)+F(s). The angle sum equation is
  (2m-2)atan(rs)+2atan(s/r)=pi.                                   (4)
There is exactly one r in (0,1) satisfying (4). To see this, put x=r^2, so rs=mx/(x+m-1) and s/r=m/(x+m-1). The left side tends to 2atan(m/(m-1))<pi as x tends to 0, and to m*pi/2>pi as x tends to 1. Its derivative divided by 2 is
  m(m-1)^2/((x+m-1)^2+m^2 x^2)
  - m/((x+m-1)^2+m^2),
strictly positive since m>=3 and x<1.

We must additionally check the strict side-length condition (it is not automatic from (1)). The largest weight is 1/r, and 1/r<S/2 is equivalent to
  (1-x)/m < x+mx/(x+m-1).
The root of (4) has x>1/(2m+1): at x=1/(2m+1) the left side of (4) divided by 2 is
  (m-1)atan(1/(2m-1)) + pi/4 + atan(1/(2m)).
This is strictly below pi/2, because the two terms other than pi/4 sum to <1/2+1/6=2/3<pi/4. The asserted bound on x follows by strict monotonicity. Hence (1-x)/m<2x<x+mx/(x+m-1), proving strict positivity of all side lengths.

For the perturbation use k equations: equality of p_0,...,p_(k-2) (k-2 equations), (3), and the angle equation. These imply equality of the final p_(k-1) as well, because the alternating sum of all p_i vanishes whenever (3) holds. At z=1 use local coordinates w_i=F(u_i) as before. The first k-2 equations have rank k-2: their common kernel has all even delta w_i equal and all odd delta w_i equal (the last equality follows automatically by the even-cycle alternating sum). The corresponding local solution set at z=1 is parametrized by r,s. On it, (3) becomes
  r+(m-1)/r-m/s=0.
The derivative with respect to s is m/s^2>0, so its zero locus is the curve s=mr/(r^2+m-1). Equation (4) has nonzero derivative along this curve by the preceding calculation. The total Jacobian is therefore invertible. The real-analytic implicit-function theorem yields a solution for all z near 1, with all weights still positive and smaller than S/2.

For example, k=6 has the particularly simple base r=1/2, s=2/3. No numerical solution or approximation is needed in this argument.

## 4. All radial weights are distinct after perturbation

Reduce the parameter neighborhood in either parity so that u_0=h>1 and all the other u_i lie in (0,min(sqrt(z),1/sqrt(z))). This is possible by the strict initial inequalities. Both A_z and B_z are strictly decreasing on this latter interval. The relation A_z(x)+B_z(y)=S consequently determines the next low value y=f(x) uniquely and f is strictly decreasing on its interval of definition (the inverse of the decreasing function B_z composed with the increasing function S-A_z). The ordered low run u_1,...,u_(k-1) is an orbit segment of f.

For z!=1 there is no nonconstant finite cycle of f. A strictly decreasing real map has only cycles of lengths 1 or 2, because its square preserves order on a finite cycle. A 2-cycle x,y satisfies
  A_z(x)+B_z(y)=A_z(y)+B_z(x)=S,
so A_z(x)-B_z(x)=A_z(y)-B_z(y). But A_z(x)-B_z(x)=(z-1/z)/x is injective, hence x=y.

If a low value repeats in our finite run, it belongs to a cycle, so that cycle is a fixed point. Strict monotonicity (injectivity) and the orbit equations then make every low value equal to a common a. Comparing the low-low, high-low, and low-high perimeter equations gives A_z(h)=A_z(a) and B_z(h)=B_z(a), which again imply h=a by injectivity of A_z-B_z. This contradicts h>1>a. Therefore every low value is distinct; the high one is distinct from all low values.

## 5. All tiles are pairwise noncongruent

There are k-2 low-low tiles and two high-low tiles. At z=1, each low-low tile has central angle 2atan(r^2) for odd k or 2atan(rs) for even k, strictly below pi/2, and the two seam angles pi/2. The outer angle is the supplement. For small perturbations the central angle remains the uniquely smallest angle of every low-low tile, uniformly separated from the seam angles near pi/2. Congruent low-low tiles would have their central corners matched and hence equal unordered pairs of incident radial lengths, equivalently equal unordered pairs of radial weights. Section 4 excludes this for distinct edges of the cyclic list.

The two high-low tiles cannot be congruent to any low-low tile for sufficiently small perturbations: in odd k their initial central products are 1, so they are rectangles at z=1, whereas the low-low tiles have a non-right angle. In even k their initial central products are s/r>1, and their outer angle's half-angle tangent is r/s. The corresponding low-low products are rs<1 and 1/(rs)>1. They cannot agree with the high-low angle multiset, because equality rs=r/s would imply s^2=1. These are strict differences and persist locally.

Finally consider the two high-low tiles with radial pairs (h,a) and (b,h), where a=u_1 and b=u_(k-1). Their weight multisets are
  {h,a,1/(za),z/h},     {b,h,1/(zh),z/b}.
At z=1 each has exactly two weights above 1 and two below 1; strict separation persists. If the tiles were congruent their weight multisets would agree. Cancel the common h in the high pair, and compare the two low pairs. Since a!=b by Section 4, the low pairs must match crosswise:
  a=1/(zh), b=z/h.
The common perimeter is then S=2h+(z+1/z)/h, and direct substitution gives A_z(b)+B_z(a)=S. Thus f(b)=a, closing the low run a,...,b into a finite nonconstant cycle of the strictly decreasing map f. Section 4 excludes this. Therefore the high-low pair is not congruent either. We obtain k pairwise noncongruent tiles for all z!=1 sufficiently close to 1.

Together with the previous three- and four-star rigidity, this proves Theorem 8. Its construction evades the small-star obstruction without assuming any numerically found solutions.

## 6. Consequences, diagnostics, and limits

The analytic construction gives a family of convex parent polygons with all k side lengths distinct: the side through seam i has length S-(z+1/z)/u_i, strictly increasing in u_i, and Section 4 shows all u_i distinct. Thus the parent cannot be a regular or centrally symmetric polygon. A periodic tiling using congruent copies of one such dissected parent would repeat the child shapes and is not an answer to MO 518348. The perimeter S can vary with z; the construction does not allow choosing different z independently at one prescribed perimeter. The remaining global question is whether more flexible boundary modules or non-straight seam systems can be assembled with the same A,P and no repeated pieces.

Diagnostic script: sims/star_perturbation_agent23.py (NumPy/SciPy). It constructs the z=1 start for all k=5,...,30, solves the perturbed equations for four nearby z values each, checks positive sides, perimeter and angle equations, and separation of every dihedral weight tuple. All 104 numerical branches pass; this is illustrative only, not a rigorous certificate or a premise of the proof. Analytic existence and noncongruence were established for every k>=5 above. Independent review and scoped novelty assessment pending; no verified original-solution count increment.
