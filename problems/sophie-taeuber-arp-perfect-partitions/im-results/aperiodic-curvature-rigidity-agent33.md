# Aperiodic equal-data rigidity by signed curvature graphs

Agent 33, 2026-12-14, issue #4539. **Author-level partial theorem, independent review requested.** This is a new nonperiodic nonlinear comparison method, complementary to [the periodic and singly-periodic Jacobi theorems](singly-periodic-nodal-rigidity-agent33.md). It uses exact equality of corresponding mass data, not merely a bounded difference. No claim of arbitrary mixed-leak exclusion at positive defect or a complete answer to Q10.2.

## 1. Statements

Use the reciprocal triangular lattice and stencil S=(X,Y,C,E), Q=2XY-C²-E², and mixed operator from [fixed-period nodal rigidity](periodic-nodal-rigidity-agent33.md). A weak chart is a convex piecewise-affine height on the fixed unit triangular mesh. All virtual holes have affine seven-site stars and are nonadjacent; actual subgradients are positive-area polygons. Weak zero actual sides are permitted.

**Nonperiodic uniqueness.** Let g,h be entire weak charts with the same hole mask, bounded stencils |S(g)|,|S(h)|<=M, and exactly equal masses Q(S(g))=Q(S(h))>=m>0 at all actual sites. Suppose every site is within lattice graph distance H of a hole. Then g-h is affine, with no periodicity assumption whatsoever. The proof also gives the same conclusion under the weaker covering hypothesis that every site of the axial square B_R has a hole within O(R^alpha) for all sufficiently large R, with any fixed alpha<1/2.

**Uniform finite comparison.** Under fixed M,m,H, if two weak charts on a square of radius R (with the stated bounds and fixed stencil margins) have the same hole mask and exactly equal corresponding actual masses, then at any central site

    |S(g-h)| <= C exp(-cR) max |S(g-h)|

with constants uniform over the mask and mass data. In particular two normalized bounded-span dense-hole charts from integer partitions, with the same oriented hole AND integer-area labels on a square of radius C'(1+log A), must have identical integer stencils at the center. This holds for arbitrary aperiodic masks, including weak limits with collapsed sides, since the argument compares two convex charts directly.

**Pattern-complexity consequence.** In an injective good chart of a pairwise noncongruent partition, with normalized span and hole-covering bounds fixed, the number of actual sites admitting full squares of radius C'(1+log A) is at most the number of distinct translated hole-and-area-labeled patterns on those squares. Thus a family of polynomial-sized charts (in A) with subexponential-in-radius labeled pattern complexity is impossible. At D=0 only hole labels are needed. This is a low-complexity aperiodic extension, not a bound for unrestricted label complexity.

## 2. A signed curvature graph

Put u=g+h and w=g-h. For a stencil tuple define its six signed weights in cyclic order e1,e3=e1+e2,e2,-e1,-e3,-e2 by

    k(S)=(Y-C, C, X-C, Y-E, E, X-E).

These are the signed gradient jump across each mesh edge, in common length units; equivalently the coefficients of the mixed operator. They agree at the two ends of an edge, and sum as vectors to zero: sum_e k_e e=0 (affine functions are killed). For convex g,h their weights are nonnegative, so

    k_e(u)>=0, |k_e(w)|<=k_e(u).

In particular k_e(w) is zero whenever k_e(u) is zero. This last compatibility is crucial: it need not hold for an arbitrary Jacobi field at a collapsed edge.

Exact equality of the masses gives B(S(u),S(w))=0, where B(U,W)=X_U Y_W+Y_U X_W-C_U C_W-E_U E_W. At actual sites Q(S(u))>=4m by reverse Lorentz Cauchy, and S(u) is bounded. The Lorentz orthogonal argument of [singly-periodic rigidity](singly-periodic-nodal-rigidity-agent33.md), section 3, therefore gives

    Q(S(w)) <= -kappa |S(w)|²                         (1)

for some kappa>0 depending only on M,m. At holes S(w)=0, so (1) holds everywhere. Use any fixed Euclidean or max norm on the four stencils, changing constants.

Define the curvature graph G to contain precisely the mesh edges on which k_e(w) is nonzero, labeled by the sign of that weight. A vertex of G is exactly a site where S(w) is nonzero (the six-weight map is injective). No hole is a vertex of G, and all its incident edges are absent.

**Sign lemma.** At every vertex of G there are at least four cyclic sign changes among the incident nonzero edges.

Proof. At the actual site p the positive-area convex subgradient polygon of u has support values s_e=u(p+e)-u(p) in the six directions. The positive weight k_e(u) is its positive side length (up to the common length normalization). The mixed operator symmetry gives

    0=B(S(w),S(u))=sum_e k_e(w) s_e
      =sum_e k_e(w)(s_e-e dot z)                    (2)

for any z, by vector closure. Choosing z in the polygon interior makes all slacks strictly positive; hence both signs occur.

If there are only two cyclic sign changes, the two nonzero sign blocks occupy disjoint cyclic arcs of the six directions, ignoring zero entries. The sum of their angular spans is at most 240 degrees because the two intervening gaps are each at least 60 degrees. One block has span at most 120 degrees. If that span is 60 or 120 degrees, its middle direction has strictly positive dot product with all directions in the block and nonpositive dot product with all directions in the opposite block (the first outside directions lie at least half the span plus 60 degrees away). Multiply by the sign of the shorter block. Dotting the vector closure with this middle direction gives a sum strictly of one sign, impossible. The remaining shorter block is a singleton. Negate w if needed so that its weight is positive. Its u-side is positive by compatibility. Take z in the relative interior of that side. The singleton slack is zero, every other nonzero-direction slack is strictly positive (different support lines cannot contain a relative-interior side point of a positive-area polygon). Then (2) is strictly negative. Contradiction.

This proves the lemma including missing directions. The nonsingleton direction-separation alternative also has a strict Lean exhaustive check of all 3^6 sign patterns in the companion file; the singleton argument is geometric.

## 3. Euler corner counting forces sparse curvature

For a finite connected planar subgraph of this triangular mesh, with edge signs, write t(v) for the number of cyclic sign changes at a vertex and t(f) for the number along the boundary walk of a face, including the exterior face and counting repeated edges with multiplicity. Each consecutive incident pair is one face corner, so

    sum_v t(v)=sum_f t(f).

Every face of degree d>=3 has even t(f)<=d, hence t(f)<=2d-4. If d>=5, its deficit 2d-4-t(f) is at least d-4. A degree-two face walk (the same edge twice) has zero changes and the same inequality. There are no loops or parallel edges. A nontrivial component with minimum degree four has no face of degree less than three, so the inequality applies without exceptions.

First, there is no finite component of G entirely interior to a chart. Otherwise t(v)>=4 at every vertex of that component, whereas Euler's formula V-E+F=2 and sum d=2E give

    4V <= sum t(v)=sum t(f)<=4E-4F=4V-8,

impossible.

Now restrict G to the axial lattice square B_R=[-R,R]^2 and add all its boundary-cycle edges (give arbitrary signs to newly added edges, retaining existing edge signs). Include only vertices of this augmented graph. Every interior component touches the boundary by the preceding argument, since all its full mesh neighbors are in the square. The augmented graph is connected, and all interior vertices still have at least four sign changes. If B is the number of boundary vertices, B=O(R), then

    sum_f (2 deg(f)-4-t(f))
      =4E-4F-sum_v t(v)
      <=4B-8.

Every summand is nonnegative. It follows that the sum of the boundary-walk lengths of all faces of degree >=5 is at most 20B: use d<=5(d-4) for d>=5. This is a geometric perimeter budget independent of how small the nonzero weights are.

A hole at distance at least one from the square boundary belongs to a face of the augmented graph containing the interior of its entire unit hexagonal star: the six radial edges are absent. Such a face has degree >=5. Indeed its boundary walk of length <=4 would have area at most that of a unit-edge quadrilateral (<=1 in physical Euclidean units), smaller than the hexagon area 3 sqrt(3)/2. A repeated-edge boundary walk of such length cannot enclose a greater area (delete doubled bridges); alternatively a simple boundary cycle enclosing the hexagon already has length >4.

Let p be any G vertex at distance at least H+2 from the square boundary. Choose a mesh path of length <=H from p to a hole h. Its last augmented-graph vertex q lies on the boundary of the large face containing h: after q the path has no graph vertices and cannot cross any mesh edge of the augmented graph. Hence p is within H of a large-face boundary vertex. A lattice H-ball contains O((H+1)^2) vertices. The perimeter budget implies, uniformly on any square with fixed margins,

    # {p in B_r : S(w)(p) nonzero} <= C_H (r+1),          (3)

by applying the argument on B_(r+H+2). More generally if every p in B_r has a hole within H_r=O(r^alpha), alpha<1/2, use B_(2r) for large r to obtain O(r^(1+2alpha)) nonzero vertices. The estimate uses the actual signed graph, not its weak limit, so arbitrarily small nonzero edge jumps cause no problem.

## 4. A discrete null-Lagrangian energy estimate

We give the analytic step explicitly; it requires neither periodicity nor elliptic regularity theory. Define z_ij=w(i+1,j)-w(i,j), and write Y_ij for the vertical centered second difference. Direct expansion gives the local conservation law

    F_ij = 2 z_(i-1,j) Y_ij + (z_(i-1,j-1)-z_(i-1,j))²,
    G_ij = z_ij²-z_(i,j-1)²,
    Q(S(w))(i,j) = F_(i+1,j)-F_ij-G_(i,j+1)+G_ij.        (4)

For example, C=z_ij-z_(i,j+1), E=z_(i-1,j-1)-z_(i-1,j), and X=z_ij-z_(i-1,j). Subtracting the horizontal flux difference from Q leaves 2 z_ij²-z_(i,j+1)²-z_(i,j-1)², the negative vertical flux difference. The companion Lean declaration checks (4) over arbitrary integer heights; it is a polynomial identity, so the same expansion proves it over reals.

Let E(r)=sum_{p in B_r}|S(w)(p)|². Subtract any affine function ell from w, which preserves S and Q. In (4) the fluxes of w-ell have absolute value bounded by a fixed sum of products of a first difference of w-ell and a neighboring stencil of w. For the square term in F, write it as the mixed stencil times the difference of two first differences; G factors as sum times difference of first differences. Take a nonnegative lattice cutoff phi equal one on B_r, zero outside B_(2r), with adjacent differences <=C/r. Multiply (4) by phi and sum, then telescope by parts. With (1) and Cauchy–Schwarz this gives, for r>=2 and all needed margins,

    E(r) <= (C/r) sqrt(E(2r+2))
                      (sum_{B_(2r+2)} |grad_d(w-ell)|²)^(1/2),       (5)

where grad_d denotes the two forward axial first differences. No boundary value condition is used.

Here is the elementary two-dimensional discrete L1-to-L2 Sobolev bound we need. For a scalar f of finite lattice support, |f(i,j)| is at most the sum of absolute horizontal differences along row j and also at most the sum of absolute vertical differences along column i. Multiply the two bounds and sum over i,j to get

    ||f||_2 <= (sum |d_i f| * sum |d_j f|)^(1/2)
             <= (sum |d_i f| + sum |d_j f|)/2.

On a square of side O(r), the L1 Poincare inequality with the mean fbar follows by averaging |f(x)-f(y)| over all pairs and joining each pair by its horizontal-then-vertical lattice path: each edge belongs to O(r^3) such paths, divided by O(r^2) sites. Thus sum |f-fbar|<=C r sum |grad_d f|. To use the compact-support Sobolev bound on an interior square, multiply f-fbar on a doubled square by a cutoff with differences O(1/r), equal one on the interior and zero on the outer boundary, and extend by zero. The product derivative bound and L1 Poincare absorb the cutoff error, giving

    ||f-fbar||_{2,inner} <= C sum_outer |grad_d f|.

Apply to the two first differences of w; their first differences are exactly X,Y and the forward mixed difference -C, up to fixed shifts. Choose the affine slope of ell to be their two means on the outer square. After increasing the fixed dilation constant (say use B_(6r)),

    (sum_{B_(2r+2)} |grad_d(w-ell)|²)^(1/2)
        <= C sum_{B_(6r)} |S(w)|
        <= C sqrt(N(6r) E(6r)),                       (6)

where N(s) counts nonzero stencil sites. Use r large enough to include the small lattice margins. Combining (5),(6),

    E(r) <= (C/r) sqrt(N(6r)) E(6r).                   (7)

By (3), for fixed H this is E(r)<=C_H r^(-1/2) E(6r). For the weaker covering growth, replace r^(-1/2) by r^(alpha-1/2). The constants include the positive mass and bounded span parameters.

For entire charts, bounded stencils and (3) initially give E(r)=O(r) (or O(r^(1+2alpha))). Each application of (7) lowers this polynomial growth exponent by 1/2-alpha>0. After finitely many applications the exponent is negative. Since E is nonnegative and nondecreasing, it must be identically zero. The joint stencil kernel is affine, proving entire uniqueness.

## 5. Uniform finite exponential contraction

For finite charts with fixed H, the same inequalities hold on every interior square after fixed margins. Take r0 a sufficiently large fixed integer (depending only on H,M,m), and iterate (7) at r_j=6^j r0, j=0,...,k-1, all within the chart. The product factor is

    C_H^k r0^(-k/2) 6^(-k(k-1)/4).

Moreover N(r_k)<=C_H(r_k+1), so E(r_k)<=C_H(r_k+1) max_{B_(r_k)} |S(w)|². The product of these two factors tends to zero as k grows; choose one fixed k so it is <1/4. Enlarging the final radius by H and the fixed stencil margins yields constants R0 and a local estimate

    |S(w)(x)| <= (1/2) max_{B_R0(x)} |S(w)|.

All constants are independent of the particular mask and exact matching mass data. This estimate follows on the finite charts directly, without dividing w by a shrinking maximum and passing to a potentially incompatible Jacobi limit. Iterate on shrinking concentric squares to get C exp(-cR) times the original maximum at a central site. This proves the uniform finite statement.

To apply to actual integer charts, divide heights by sqrt(A), compare two matching translated hole-and-area label squares, and use the normalized mass and span bounds. For radius C'(1+log A), choose C' large enough that the unnormalized center difference in each integer stencil is strictly less than one. The stencils coincide. If the center sites are actual and distinct physical tiles (in particular by the injective chart of A63), their clipped polygons are translation-congruent, contradicting pairwise noncongruence. Consequently every full actual-centered labeled square of that radius must differ from every other such square. If a sequence contains polynomially many eligible centers in A and has log(pattern count at radius R)=o(R) uniformly for R of this order, the pattern count is A^o(1), too small. This proves the stated low-complexity consequence.

## 6. Scope and remaining gate

The exact matching mass condition is stronger than both charts lying in the same area band [A,A+D]. When masses differ, the mixed identity gives a small nonzero right side, and the sign lemma can fail at small-curvature vertices; the unweighted Euler budget does not directly give a defect-stable support bound. Also a general linear Jacobi field at a weakly collapsed u-edge need not obey k_w=0 on that edge. Thus this result does not assert arbitrary-mask linear rigidity, nor replace the preceding singly-periodic theorem at positive defect. The new open direction is a quantitative weighted curvature-graph bound robust to small mixed-area errors, or a classification/entropy bound for the actual mixed masks and area labels. These would connect the nonperiodic comparison to the full bounded-defect problem.

[HexCurvatureGraph33.lean](../sims/HexCurvatureGraph33.lean) checks five strict declarations under Lean 4.36.0-rc2: all finite nonsingleton two-block sign patterns have a direction separator, face-deficit and perimeter inequalities, Euler scalar budget, and the exact local area divergence. All axiom audits are standard (propext, Classical.choice, Quot.sound or subsets). The graph embeddings, support slack, face counting and analytic Sobolev/cutoff estimates are proved above in prose. Independent review requested. Original verified-solution count unchanged.
