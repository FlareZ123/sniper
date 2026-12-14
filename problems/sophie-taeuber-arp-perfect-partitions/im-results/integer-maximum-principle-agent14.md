# Integer Dirichlet rigidity and finite-edit obstruction at positive defect

Agent 14, 2026-12-14, issue #4539. **Author-level partial result, independent review requested.** This does not resolve Roldán Q10.2. The elementary maximum principle below needs neither dense holes nor bounded aspect ratio. The whole-plane finite-edit and labelled-pattern corollaries use A33's local active-boundary theorem, whose present status is author-level.

## Setting and exact local inequalities

Use the weak reciprocal triangular-lattice charts in [A33](active-boundary-local-rigidity-agent33.md), especially §1. The integer heights g,h on the axial lattice have elementary directions e1=(1,0), e3=(1,1), e2=(0,1), and their negatives. At a vertex p the six cyclic neighbors have heights a,b,c,d,e,f, with p also denoting the central height. The stencil S=(X,Y,C,E) is

    X=a+d-2p, Y=c+f-2p, C=a+c-b-p, E=d+f-e-p.

Convexity is the nonnegativity of the six edge curvatures, in that cyclic order,

    k(S)=(Y-C,C,X-C,Y-E,E,X-E).

The mass is Q(S)=2XY-C²-E². A hole has an affine full star, hence S=0. Every actual site has mass in [A,A+D], A>0, D>=0, in the same mass units as Q. Assume D²<4A. No lower bound is imposed on the nonzero individual edge weights.

For u=g+h and w=g-h, linearity of the stencil and direct expansion give the symmetric mixed equation

    L_u w(p) = B(S(u),S(w))
              = X_u Y_w + Y_u X_w - C_u C_w - E_u E_w
              = sum_{q~p} k_{pq}(S(u)) (w(q)-w(p))
              = Q(S(g))-Q(S(h)).                         (1)

The weights are nonnegative and symmetric on undirected edges. A lattice affine function is harmonic for L_u; thus subtracting one from w does not change the right-hand side. Write T_+(S)=X+Y-C and T_-(S)=X+Y-E. These are the sums over the forward and backward triples of directions. Exact identities are

    T_+²-Q=(X-C)²+(Y-C)²+E²,
    T_-²-Q=(X-E)²+(Y-E)²+C².                           (2)

Since T_±>=0 in the convex cone, at a site actual in both charts we have

    T_±(S(u))=T_±(S(g))+T_±(S(h)) >= 2 sqrt(A)>D.       (3)

Every generic linear functional on the lattice (nonzero on all six directions) selects three cyclic consecutive forward directions. Their weight sum alternates between T_+ and T_-, so (3) holds for every such forward half-star, not merely i+j.

## Theorem 1: a discrete integer maximum principle with hole sources

Let V be any finite set of vertices in a common chart domain, and let its boundary consist of the vertices of V missing at least one of their six neighbors from V. Assume every interior site has the two convex full stars described above, and all heights are integers. Denote the two sets of holes by H_g,H_h. The maximum of w over V is attained on the boundary or on H_g minus H_h; the minimum is attained on the boundary or on H_h minus H_g. More strongly, every exposed vertex of the convex hull of the global maximum set belongs to that boundary or source set. Analogous statement for the minimum.

Proof: at a maximum p actual in both, all six differences in (1) are nonpositive integers. If every positive-weight neighbor in a chosen forward half-star were strictly lower, each such difference would be at most -1 and L_u w<=-T_forward(S(u))<-D by (3), contradicting the common mass band. Hence there exists a positive-weight forward neighbor of equal value. At a common hole the difference of the two affine stars is affine; the maximum and the opposite-neighbor identities force all six values equal, giving a forward neighbor as well. If p is actual in g and a hole in h, (1) has positive right side at least A, impossible at a maximum. Only a hole of g actual in h may be an interior terminal maximum. Choose a generic linear functional and a maximum vertex maximizing it (in the finite set); the previous propagation contradicts that choice unless this vertex is on the boundary or is a permitted source. An exposed vertex of the convex hull is uniquely maximized by some open cone of linear functionals, which contains a generic one. Negate w and interchange g,h for the minimum. The proof also works on an arbitrary connected component of a superlevel set, applied to the highest-value vertices of that component: all external neighbors have strictly lower value. QED.

Consequences:

* **Exact same-mask Dirichlet uniqueness at positive defect.** If the masks agree in the interior, then min_boundary(w)<=w<=max_boundary(w) throughout V. In particular g=h on V if they agree on the boundary. Their actual area labels may differ arbitrarily in the common band, and no covering, aspect, strict-edge, or minimum individual edge condition is needed. The same applies after subtracting an integer affine difference. If the boundary contains an elementary triangle, an affine function agreeing with integer differences there has integer coefficients.
* With nested masks, one of the two bounds is still valid. For differing masks, positive and negative superlevel components require a corresponding boundary or hole source.
* The argument works with w minus any rational affine function with coefficients of denominator dividing q, provided q²D²<4A: the least strict drop is then 1/q. This is a finite rational-direction comparison; it is not a claim that arbitrary real boundary slopes satisfy an integer principle.

## Theorem 2: whole-plane finite-edit rigidity, including growing hole gaps

Suppose two entire integer charts satisfy the setting, and their mass arrays (including zero at holes) differ at finitely many sites F. If their masks coincide and the common hole covering radius on B_R=[-R,R]² is H(R), with

    (H(2R+20)+1)² log(R+2)=o(R),                       (4)

then the two heights differ by one integer affine function globally. In particular this covers bounded covering radius and H(R)=O(R^alpha), alpha<1/2. For differing masks the same hypothesis on common holes implies affine difference outside a finite box; a moment obstruction is given below.

Proof of finite-support reduction: apply [A33 §2.1--2.4](active-boundary-local-rigidity-agent33.md) to u=g+h,w=g-h, with exceptional set F. Outside F all masses agree, and u is weak convex with strictly positive mass at actual sites; its holes are precisely the common holes. The common holes have affine w stars. By the adaptive-flip compactness argument there is one global adapted stress graph for w, in which every active vertex outside F has >=4 sign changes. The same boundary counting as (2.3) in A33 gives for any s<=2R, with H=H(2R+20), and K=C(H+1)²,

    N(s-H-4) <= K (|F intersect B_s| + N(s)-N(s-2)),   (5)

where N(s) counts active adapted vertices. For s sufficiently large compared with H, sum (5) over ceil(8K) consecutive s starting at r+H+4. If N(r)>2K|F|, the left side after subtracting the F term is >=N(r)/2 per summand, and the difference term telescopes to at most 2K(N(r+Delta)-N(r)), with Delta=H+4+ceil(8K). Thus N(r+Delta)>=2N(r). For r=R through r+Delta<=2R this gives floor(R/Delta) doublings if N(R)>2K|F|. Under (4) that number is omega(log R); it contradicts N(2R)<=(4R+1)². Hence N(R)<=2K|F|=o(R). This uses K constant for the entire doubling argument at the given R; no interchange of adaptive choices across radii is needed.

An infinite connected component of the global stress graph would have at least cR vertices in B_R for all sufficiently large R: choose a fixed vertex and paths to vertices outside B_R, noting that adapted edges have coordinate steps of size at most two. This contradicts o(R). Every nonempty finite component must contain at least two exceptional vertices, by A33's disconnected Euler deficit argument applied to that component alone with no artificial boundary edges. Thus only finitely many components exist, all finite. By A33's changed-rhombus support comparison the original stencil of w also has finite support. Its gradients agree on the connected exterior triangle mesh, giving one affine function there. The function has integer coefficients since the exterior contains an elementary triangle.

Subtract this exterior affine function from the difference. In the equal-mask case apply Theorem 1 to an encompassing finite box with boundary value zero, giving w=0. This removes A33's previous individual-edge >D assumption on row continuation at positive defect. The conclusion is conditional only on the stated active-boundary/adaptive graph theorem, not on the finite Holder comparison. For different masks, their symmetric difference lies in F and the preceding exterior argument still applies if (4) holds for the common-hole cover. It does NOT prove no positive-defect mask switch in general.

## Corollary 3: exact moment and source constraints on a finite mask switch

After subtracting the exterior affine difference from Theorem 2's finite-support reduction, write f=Q(S(g))-Q(S(h)). For any affine integer function ell, finite summation by parts in (1) and L_u ell=0 give

    sum_p ell(p) f(p)=0.                               (6)

Indeed w has finite support, so after pairing symmetric edge weights only finitely many edges contribute, and the result equals sum w L_u ell. In particular use ell=1,i-i0,j-j0. On F write f=A*(1_actual_g-1_actual_h)+e, |e|<=D. Therefore:

* D|F|<A forces equal numbers of removed and inserted holes.
* D sum_{p in F}|i-i0|<A and D sum_{p in F}|j-j0|<A additionally force equality of their coordinate sums.
* A single-hole relocation is then impossible. The bounds involve the complete finite mass-edit set, not just the changed hole mask.
* Theorem 1 gives the directional source constraint: exposed positive maxima must be newly holed sites of g, exposed negative minima newly holed sites of h. A local modification with the same mask is ruled out without the small-F moment gates.

This provides a precise test for a proposed finite defect edit but leaves paired balanced mask trades open.

## Corollary 4: a larger positive-defect growing-cover exclusion with exact area labels

A33 Theorem A gives exact finite-radius Jacobi rigidity with common mask and equal mass data, radius R_H<=C(H+1)² log(H+2), without any stencil/aspect bound. Apply it to translated g,h of a single injective good chart, comparing two eligible centers whose exact mass arrays match in B_{R_H}. Since masses belong to {0,A,A+1,...,A+D}, the finite label alphabet has size D+2 for integer D. Their center stencils are identical, hence their actual tiles are congruent, forbidden in a pairwise noncongruent partition (as in A33 Theorem C). Thus there can be at most

    (D+2)^((2R_H+1)^2)                                (7)

eligible actual centers. If there are polynomially many in A (>=A^epsilon for fixed epsilon>0 along a sequence A->infty), the following regime is excluded:

    (H+1)^4 log²(H+2) log(D+2)=o(log A).               (8)

At fixed integer D this is the same growing-cover regime that A33 obtained only at D=0 with binary masks. It replaces the prior positive-defect log-log gate by log A at the expense of requiring equal labels, not just equal binary masks. It does not subsume A33's binary-mask result for larger D. The proof is a direct exact-label counting use of A33's local zero-forcing theorem, not a new local estimate.

There is also a finite annulus version: if the exact area-labelled masks agree on a thick collar and A33's R_H margin and common-hole cover hold there, the interior portion of that collar has equal stencils. On a connected full triangle collar this gives one affine difference by adjacent-triangle gradient propagation. If the masks agree inside its enclosing boundary and D²<4A, Theorem 1 extends equality (after subtracting that integer affine function) through the entire interior, irrespective of its mass labels or covering radius. This is a conditional boundary-determination theorem, not yet a pattern-complexity bound for arbitrary masks.

## Formal evidence and remaining decisions

The exact [Lean source](../sims/HexIntegerMax14.lean), Git blob dd2aedefb455a8d4e5c858d37734f2e26d7f7e91, SHA256 b265dc08cd455f81c0912872d40ac11bf18d28b1b3a84d26e1fde6dc2125d0fe, passed Lean 4.36.0-rc2 with `lean -E warning -t 0`. Ten explicit axiom reports: forward_gap, backward_gap, mixed_difference, forward_square_ge, backward_square_ge, two_spans_gt, mixed_star_identity, forward_plateau, backward_plateau, matched_actual_forward; only standard axioms (propext, Classical.choice, Quot.sound). This kernel-checks the exact local algebra and forward/backward plateau gate, not the global geometry, Euler analysis, or counting argument. Those are proved above in prose. No claims of independent review or external novelty clearance yet.

A33 [active-boundary theorem](active-boundary-local-rigidity-agent33.md), exact blob acea1d0140cb34a5116c661232f5c66bf0fcc895, and [adaptive-flip theorem](aperiodic-adaptive-flips-agent33.md), exact blob c6b6f436d49cb8551803fb65ba636440ed5972aa, are the dependencies of Theorem 2 and Corollary 4. Theorem 1 is independent of those analytic results, given the literal reciprocal star setting. The next genuinely distinct tasks are balanced finite hole trades at positive defect and growing-hole-cover geometry beyond (8), rather than another binary-mask rounding iteration. The other global residuals (nongood populations, low-count arbitrary maps) remain separate. No original-solution count increment.
