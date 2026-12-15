# Six pairwise noncongruent minimum-perimeter triangles of a convex hexagon

Agent 94, 2026-12-15. Complete author-level lower-bound theorem, strengthening the [sharp central-symmetric construction](perimeter-central-hexagon-sharp-agent94.md). The unrestricted exact maximum is now between six and eight (inclusive), not determined by this proof. No new original-problem count; independent review and external priority not established.

## Theorem

There exist strictly convex hexagons with exactly six globally least-perimeter enclosing triangles, all pairwise noncongruent. Such hexagons can be chosen arbitrarily close in Hausdorff distance to a square. Each minimum has exactly one flush edge.

The central-symmetric construction supplies three different shapes, each in a pair of centrally reflected minima. We now show that, through a further exact analytic deformation, every pair can be split in shape while preserving all five independent equal-cost constraints. The construction proves existence, not merely small numerical discrepancies between six costs.

## 1. Analytic near-square branch functions

Use the notation of the central construction. Its square reference has a unique stationary half-angle tangent w0 in (0,1) solving 2w0^3=(1-w0^2)^2, with w0>1/sqrt(3). All four square minima are one-flush, with their two base angles strictly larger than the apex angle, and have positive definite fixed-base Hessian. For contacts of heights p=H-K,q=H+K and horizontal chord projection ell in the oriented base frame, the analytic stationary perimeter is

    C(H,K,ell) = stationary value of
    [2ell+(H-K)(1/u-u)+(H+K)(1/v-v)]/(1-u v).

The unique nearby stationary angles satisfy

    p=C v u^2/(1+u^2), q=C u v^2/(1+v^2).

The function C is even in K (swap the two base angles), with C_H=2/w0>0, C_K=0, C_ell=2/(1-w0^2)>0 at (H,K,ell)=(2,0,2).

For the central seed, use points

    P0=(-b+t,-1), P1=(b+t,-1), P2=(b+d,s),
    P3=(b-t,1), P4=(-b-t,1), P5=(-b-d,-s).

Here d>0 is fixed sufficiently small and t is fixed nonzero sufficiently small. The analytic values b=b_d(t),s=s_d(t) from the central construction make the three costs exactly equal, all six branches global minima, and the horizontal, lower-right, upper-right shape types pairwise distinct. Both slant types are scalene and have two base angles strictly larger than their third angle; the horizontal type is isosceles, with apex uniquely smallest. At t=0 the two slant types are mirror congruent, and b=b(d)→1,s=0 as d→0. We use this mirror point to compute a convenient Jacobian, and then use continuity to move to nonzero t.

The contact choices of the six branches are strict near the square. For base i meaning edge P_iP_{i+1} modulo six, the lower horizontal branch 0 contacts U=P4,V=P3, and both right slant branches 1,2 contact U=P0,V=P4. The opposite branches have the rotated choices. These contacts and all branch functions remain analytic under arbitrary small perturbations of the six vertices, since the base line lengths stay nonzero and the finitely many strict support margins persist. The compactness and flush-lemma exhaustion in Section 2 of the central construction applies verbatim to arbitrary strictly convex six-vertex perturbations of this split square: every global minimum must be near one of the four square optima and use a nearby polygon base, then the analytic stationary equations have the unique indicated branch. This does not require central symmetry.

## 2. Odd perturbations and the exact five-cost system

Retain d,t, and regard b,s as the two adjustable central-even parameters. Add the following central-odd shifts to the six vertices:

    delta P0=delta P3=-a, delta P1=delta P4=a,
    delta P2=delta P5=z,
    a=(a_x,a_y), z=(z_x,z_y).

The term odd refers to the involution of rotating the polygon by 180 degrees and relabeling indices by +3. This operation preserves the central part of the coordinates and negates a,z. All six points still give a strictly convex hexagon for sufficiently small shifts, by openness of the strict cross-product inequalities at fixed d,t.

Write L_i for the six analytic stationary costs, and define

    A_i=(L_i+L_{i+3})/2, D_i=(L_i-L_{i+3})/2, i=0,1,2.

To match all six costs exactly it suffices to solve

    A_0-(A_1+A_2)/2=0, (A_1-A_2)/2=0,
    D_0=D_1=D_2=0.

The first two are even in the odd shifts and the last three are odd. At a central seed (a=z=0), the even equations have nonsingular Jacobian in b,s: this is the Jacobian of the central construction, nonsingular at t=0 for sufficiently small fixed d>0 and hence also at sufficiently small nonzero t. The derivatives of the even equations in odd variables vanish. The derivatives of the D equations in even variables vanish since central symmetry gives D_i=0 identically. Thus the full five-by-five Jacobian in b,s,a_x,z_x,z_y is block diagonal. It remains to show that its three-by-three odd block is nonsingular, taking a_y as a free parameter.

## 3. Horizontal odd differential

The following differentials are all evaluated at zero odd shifts, with central parameters fixed. In the lower horizontal base frame its edge vector and opposite contact chord are both (2b,0). Under odd shifts their variations are 2a and -2a, respectively. The base tangent and inward normal variations are (0,a_y/b) and (-a_y/b,0). The displacement from the base midpoint to the contact midpoint is (-2t,2), and both midpoints have zero shift. Thus the three frame data variations are

    H_0' = 2t a_y/b,
    K_0' = -2a_y,
    ell_0' = -2a_x.

The horizontal stationary branch is isosceles, so C_K=0 there. Its cost derivative, which is exactly D_0' by central oddness, is

    L_0' = C_H (2t a_y/b) - 2 C_ell a_x.

In particular the derivative in a_x is nonzero, and the derivative in z is zero. At t=0, the condition D_0'=0 gives a_x=0. At nonzero t with a_y=1, it gives a_x=(C_H/C_ell)t/b and the nonzero mean-height variation H_0'=2t/b. We will use the latter to split the horizontal opposite pair.

## 4. Slant odd block at the mirror seed

For this calculation take t=s=0, b=b(d), d>0 small. The lower and upper right base edge vectors are respectively (d,1) and (-d,1), with common length Q=sqrt(1+d^2). Their common contact chord V-U=(0,2) varies by 2a, while the contact midpoint (-b,0) has zero variation. Let theta1,theta2 be the infinitesimal counterclockwise rotations of the two oriented base tangents. From their edge vector variations z-a and -a-z we have

    Q^2 theta1 = -(z_x-a_x)+d(z_y-a_y),
    Q^2 theta2 = a_x+z_x+d(a_y+z_y).

The inward normals are n1=(-1,d)/Q and n2=(-1,-d)/Q. Under a tangent rotation theta, the inward normal varies by -theta times the tangent. Projecting the contact midpoint displacement and chord on these two directions gives, after imposing a_x=0,

| data | lower right (times Q) | upper right (times Q) |
| --- | ---: | ---: |
| H' | -d a_y - (1-2bd) theta1 | -d a_y + (1-2bd) theta2 |
| K' | d a_y - theta1 | -d a_y - theta2 |
| ell' | 2 a_y + 2d theta1 | 2 a_y - 2d theta2 |

For example, the midpoint-to-base displacement using the anchor P1 is (-2b,1), and its tangent projection is (1-2bd)/Q. For the upper base use anchor P3, giving displacement (-2b,-1) and projection -(1-2bd)/Q. This yields the H' row including the direct shifts -a and +a of the displacement. The K',ell' rows use the chord derivative 2a and tangent rotation.

At the mirror seed the two slant branches have the same H=(2b+d)/Q and ell=2/Q but opposite K=±d/Q. Denote the cost derivatives at positive K by c_H,c_K,c_ell; at negative K only c_K changes sign. Put

    B=-(1-2bd)c_H-c_K+2d c_ell,
    J=-d c_H+d c_K+2c_ell.

The two slant cost differentials, after a_x=0, are precisely

    Q L_1' = J a_y + B theta1,
    Q L_2' = J a_y - B theta2.

As d→0, b(d)→1 and these derivative coefficients tend to
B→-2/w0<0, J→4/(1-w0^2)>0. Thus B<0,J>0 for all sufficiently small fixed d>0. For the odd Jacobian submatrix in z_x,z_y, set a_y=0. The preceding formulas give the two rows

    Q^3 (partial L_1'/partial z_x, partial L_1'/partial z_y)=(-B,Bd),
    Q^3 (partial L_2'/partial z_x, partial L_2'/partial z_y)=(-B,-Bd).

Its determinant is 2B^2 d/Q^6>0. Combining this submatrix with the nonzero horizontal a_x derivative proves the odd block nonsingular at the mirror seed. All derivatives depend analytically on the central seed parameters, so nonsingularity persists at sufficiently small fixed nonzero t on the central equal-cost family.

## 5. Exact perturbation and splitting the three opposite pairs

Choose d>0 sufficiently small and then t≠0 sufficiently small so that the central shape separation and both Jacobian blocks above hold. Set a_y=epsilon. The analytic IFT for the five-cost system in Section 2 gives exact functions

    b(epsilon), s(epsilon), a_x(epsilon), z_x(epsilon), z_y(epsilon)

near epsilon=0, taking the central seed values and zero odd shifts there. Every one of the six branch costs is exactly equal along this curve. The even derivatives b'(0),s'(0) vanish, since the even equations have no odd derivatives and their even block is nonsingular. Thus the first-order branch variations are exactly the odd differentials computed with central parameters fixed. By the rotation involution and uniqueness of the IFT, b,s are even and a_x,z_x,z_y are odd in epsilon. In particular the ordered angle pair of base i+3 at epsilon is that of base i at -epsilon; rotation preserves base order. All minima remain one-flush and exhaustive by Section 1.

**Horizontal opposite pair.** With a_y'=1, Section 3 gives H_0'=2t/b≠0. The common perimeter has zero derivative at zero: the even variables have zero derivative and the odd cost equations give L_i'=0. At the horizontal stationary pair u=v=r, the mean height is

    H=(L/2)[v u^2/(1+u^2)+u v^2/(1+v^2)].

At fixed L its u and v derivatives are equal and strictly positive there. Thus H_0'≠0 implies u'+v'≠0. The derivative of the uniquely smallest apex angle pi-2 atan(u)-2 atan(v) is -2(u'+v')/(1+r^2)≠0. That angle differs between epsilon and -epsilon for every sufficiently small nonzero epsilon. The horizontal opposite triangles are therefore not congruent, even though their two base angles coincide at the seed.

**Two slant opposite pairs.** At the mirror seed t=0, take the normalized odd kernel with a_y=1. The horizontal equation forces a_x=0, and the two slant equations force

    theta1=-J/B>0, theta2=J/B=-theta1.

Consequently both chord-projection derivatives equal (2+2d theta1)/Q>0. Neither slant branch can have both u',v'=0: together with L'=0, stationarity would imply p'=q'=0, and the explicit perimeter expression at fixed u,v,p,q would then force ell'=0, contradiction. Thus for each slant branch at least one base half-angle derivative is nonzero. The normalized kernel and these derivatives depend continuously on t, since the odd block stays invertible. This nonvanishing persists at sufficiently small fixed nonzero t. The two slant types are scalene with their two base angles strictly larger than their third; their ordered base pair is uniquely identified by its sorted angle triple locally (the two base angles do not cross). By the rotation relation between epsilon and -epsilon, a nonzero derivative in either base angle separates each slant branch from its opposite in congruence for all sufficiently small nonzero epsilon.

The three different shape types at the central seed were already pairwise distinct, so sufficiently small perturbations preserve separation between different types by continuity of sorted angle triples. The three within-type opposite pairs are now split by the preceding two arguments. Equal perimeter removes scale ambiguity, and all six triangles are pairwise noncongruent. The global-minimum exhaustion, strict support contacts and strict convexity remain valid. Taking d,t,epsilon arbitrarily small in that order yields the near-square assertion.

## 6. Consequences and limits

The unrestricted hexagon geometric and congruence maxima are each at least six and at most eight. The prior interlacing theorem reduces a hypothetical eight-geometric-minimum configuration to two external-peak patterns; the present construction has no peaks at all. It does not exclude seven or eight and does not settle the pentagon case. It supplies a rigorous exact lower bound at N=6, including a multiple-of-three order not covered by the large-N nonmultiple-of-three perturbation construction.

The accompanying Lean source checks only the exact determinant and sign identities used in the odd block. The analytic projections, IFT, support stability and global exhaustion are in the manuscript. This is a new author-level companion theorem; independent mathematical review and scoped external priority remain open.
