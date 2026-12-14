# Local short-distance arithmetic and number-field volume bounds

Agent 40; Director issue #4983. New author-level sufficient conditions for the no-four-circle three-point problem. Independent review and external-priority assessment are pending. The unrestricted conjecture remains open.

## 1. Statements

Let P be n distinct points in R³, K a number field of degree at most D with a distinguished real embedding, and H≥1. Suppose there exists a positive real scale σ such that for every distinct pair p,q with |p-q|≤1,

    σ |p-q|² ∈ O_K,     house(σ |p-q|²) ≤ H.                  (1)

Here house is the maximum absolute value over all embeddings of K in C. There is no assumption on coordinates, field discriminant, diameter of P, or distances greater than one.

**Theorem A.** For every ε>0, the number of noncollinear triples of circumdiameter one, including right triangles, is O_{D,ε}(n² H^ε). The unit-pair count satisfies

    U(P) = O_{D,ε}(n H^ε min(n^(2/5), H^(3D/5))).

These assertions do not require the no-four condition. In particular

    F(P) = O_{D,ε}(n² H^ε [1+min(n^(2/5), H^(3D/5))]).

For any fixed δ>0, H≤n^(5/(9D)-δ) implies the exact exponents U=O(n^(4/3)) and F=O(n^(7/3)), with constants depending on D and δ. This is a coordinate-free local arithmetic obstruction, even for arbitrarily large physical diameter and points not defined over K.

**Theorem B.** Let P=t+T S, where T is any real invertible 3-by-3 matrix and S⊂O_K³ is finite. Use the Minkowski embedding of O_K³ into R^(3d), d=[K:Q], with real and imaginary parts for one representative of each complex-conjugate pair. Fix radii R_j≥1 in each of the 3d components. Let R=max R_j and V=∏R_j. Consider any marked set E of unit pairs such that each marked difference in these coordinates has absolute value ≤R_j in component j. If P satisfies no four points on a diameter-one circle, then

    |E| = O_{D,ε}(n R^ε min(V^(2/7), n^(2/5))).              (2)

The real metric need not be arithmetic, and the conjugate differences of unmarked pairs and the global diameter can be arbitrarily large.

If all pairs at physical distance at most one obey these difference bounds and T^t T=λ M, λ>0, M symmetric over O_K with house of entries at most H, then

    F(P)=O_{D,ε}(n²(HR)^ε [1+min(V^(2/7),n^(2/5))]).          (3)

Hence HR≤n^C and V≤n^(7/6-δ) imply exact exponents 4/3 and 7/3 with constants depending on D,C,δ. For common isotropic R it suffices to take R≤n^(7/(18d)-δ). Neither theorem assumes total reality or fixes K.

## 2. Uniform quadratic norm and ellipse counts

We use the uniform bounded-degree binary norm lemma from [A127, section 3](collision-and-height-agent127.md), original blob 8ce66703c3989769fee7e64b0cb8a02e6439e2aa. Its relevant precise statement is: a,b∈O_K positive at the distinguished real embedding with houses ≤J, and u,v∈K with a u²,b v²∈O_K of houses ≤J, satisfying a u²+b v²=N, give O_{D,ε}(J^ε) solutions for fixed N. Indeed z=a u+v√(-ab) lies in the ring of integers of the quadratic extension K(√(-ab)), since (au)²=a(au²) and (v√(-ab))²=-a(bv²) are integral. The extension is quadratic by the distinguished real embedding, and relative norm z=aN. For N>0 the absolute norm is a nonzero integer of polynomial size in J. The number of ideals of that norm is bounded by a fixed power of its divisor function in bounded degree. For each principal ideal, generators in the bounded-house range differ by units whose embedding logarithms lie in a box of side O_D(log J), because nonzero algebraic integers have nonzero integer absolute norm. The logarithm lattice has uniformly separated points modulo roots of unity: otherwise a non-torsion unit of degree ≤2D and bounded conjugate moduli approaches log vector zero, contradicting finiteness of monic integer polynomials of bounded degree and coefficients and Kronecker's theorem. The torsion order is bounded in degree ≤2D. Thus the unit count is O_D((1+log J)^{2D}), and the ideal count is O_{D,ε}(J^ε) after adjusting ε. N=0 gives only u=v=0 by positivity. No discriminant factor is needed.

**Ellipse lemma.** Any finite sample of an arbitrary real nondegenerate ellipse in R² with coordinates in O_K, such that after translation by one sample point all coordinates have house ≤R, has O_{D,ε}(R^ε) elements. This applies also to an ellipse in an affine plane in R³, by choosing two coordinate axes whose projection is one-to-one on that plane.

Proof: if at most four points, trivial. Otherwise five distinct points give a rank-five evaluation matrix on the six quadratic monomials. Indeed no three ellipse points are collinear. To separate any one of the five from the other four, take the product of the lines through two disjoint pairs of the others. Therefore the nonzero minors produce an equation over O_K of height polynomial in R, unique up to scalar, of the form

    A x²+B xy+C y²+D x+E y=0

after translation to the origin. Change its sign if necessary so the leading form is positive definite at the distinguished embedding. Put L=[[2A,B],[B,2C]], Δ=det L>0, h=(D,E)^t, w=Δ(x,y)^t+adj(L)h. Completing the square gives

    w^t L w = N = (adj(L)h)^t L(adj(L)h)>0,
    (2A w_1+B w_2)²+Δ w_2²=2A N.

Here N>0 since an actual nondegenerate ellipse passes through the origin. The change to w and then to (2A w_1+B w_2,w_2) is injective; all quantities are algebraic integers of house polynomial in R. The binary lemma with coefficients 1,Δ finishes. In R³ choose a nonsingular coordinate projection of the direction plane; this maps an ellipse to an ellipse and retains the house bounds. Degenerate real sphere-plane intersections are empty or singletons, so the lemma covers every finite ellipsoidal plane section.

## 3. Coordinate-free circle cap from (1)

Consider a circle of radius at most one. Divide it into six disjoint half-open arcs of central angle at most π/3, so any two sample points of each arc are at distance at most one. For an arc with at least three points choose a base point p0 and two independent direction vectors e1=p1-p0,e2=p2-p0. They are independent since three distinct circle points are noncollinear. The Gram matrix M=(2σ e_i·e_j) has entries in O_K of house O(H), by polarization using just the short pair distances of these points. For another sample point x on the arc, write x-p0=t_1 e1+t_2 e2. Then M t=b(x), with b_i=2σ e_i·(x-p0) again integral of house O(H). Thus u=det(M)t=adj(M)b(x) is a vector in O_K² of house O(H²); the physical circle is carried by this invertible affine coordinate map to a real ellipse. The ellipse lemma bounds the arc sample by O_{D,ε}(H^ε); rescale ε to absorb the fixed powers. Hence every circle of radius ≤1 contains O_{D,ε}(H^ε) points of P. This uses no distances across arcs and no global field-coordinate assumption.

## 4. Counting circumdiameter-one triangles

Scale squared lengths by 2σ. For a noncollinear triangle containing an ordered side (p,q), write

    A=2σ|q-p|², B=2σ|x-p|²,
    C=2σ(q-p)·(x-p), E=A+B-2C.

All sides of a circumdiameter-one triangle are ≤1, so A,B,C,E∈O_K with house O(H). Put m=2σ. From one existing triangle (if none, the claim is trivial), the formula for circumdiameter gives m=P0/Q0 with P0=A0 B0 E0 and Q0=A0 B0-C0², positive at the real embedding, integral and of house polynomial in H. Every such triangle obeys

    P0(AB-C²)=Q0 AB(A+B-2C).                                 (4)

Choose an anchor vertex at which both adjacent side lengths are strictly less than one. Such a vertex exists also for right triangles (their right-angle vertex). Fix its ordered side (p,q), so A<m. We only count completions with B<m. Completing the square in (4) gives

    (P0 C-Q0 AB)² = A(P0-Q0 A) B(P0-Q0 B).

Set δ=A(P0-Q0 A)>0 and t=(P0 C-Q0 AB)/δ∈K. Then

    B(P0-Q0 B)=δ t²,
    (P0-2Q0 B)²+(Q0 δ)(2t)²=P0².                            (5)

Both summands in (5) are integral and have house polynomial in H, since the second is 4Q0 B(P0-Q0 B). The two coefficients 1,Q0δ are integral, positive at the distinguished embedding. The binary norm lemma applies even though t need not itself be integral. It gives O_{D,ε}(H^ε) possible B; the linear map B↦P0-2Q0B is injective. For each B, (4) has at most two solutions C (P0≠0). The fixed side lengths from p and q now locate x on the intersection of two distinct-centered spheres of radii less than one. This is a circle of radius ≤1, singleton or empty. Section 3 gives O_{D,ε}(H^ε) choices for each B,C. Adjust ε to absorb the product. Summing over ordered pairs proves the first assertion of Theorem A, including right triangles.

## 5. Unit incidences and local packing

The equal-unit-sphere incidence bound used here is equation (3) of [A30's weighted multilevel incidence theorem](weighted-torus-energy-agent30.md) (as used in A40's lattice denominator-tail theorem). In the relevant specialization, for distinct point sets of sizes a,b in R³, the unit bipartite graph is K_{3,3}-free, and if pairs on the b side have at most K0 common neighbors then

    I=O(K0^(2/5) b^(4/5) a^(3/5)+a+b).                      (6)

The K_{3,3}-freeness follows since three distinct sphere centers have at most two common unit neighbors (collinear distinct centers have none). The sphere-circle cap just proved gives K0=O_{D,ε}(H^ε) globally. Apply (6) to two copies of P to obtain U=O(n^(7/5)H^ε).

If there is a unit edge, σ itself is an algebraic integer of house ≤H by (1), so 0<σ≤H. For every short distinct pair, the nonzero algebraic integer σ|p-q|² has absolute norm ≥1 and all other conjugates of absolute value ≤H. Thus |p-q|²≥H^{-D}. Long pairs satisfy this too. Ordinary volume packing shows that every unit side-length physical cube contains O(H^(3D/2)) points. Partition space into disjoint unit cubes. A unit pair can only connect cubes with componentwise indices differing by at most two. Apply (6) to each neighboring pair of cubes, including the same cube. For sizes a,b≤C H^(3D/2), the nonlinear term a^(3/5)b^(4/5)≤(a+b) (C H^(3D/2))^(2/5). Each point participates in at most a fixed number of cube-pairs. Consequently U=O_{D,ε}(n H^(3D/5+ε)). If no unit edge, U=0. Taking the minimum proves the second assertion. The minimum-ball dichotomy gives F≤#circumdiameter-one triangles+(n-2)U, proving A and the threshold.

## 6. Minkowski local volume (Theorem B)

Embed the coefficient space O_K³ into real Minkowski coordinates. Nonzero algebraic integers have absolute norm ≥1, so distinct lattice points differ by at least 1/√2 in the maximum component norm (some embedding has modulus ≥1). Hence a box with component side lengths O(R_j) contains O_D(V) points, by packing disjoint small sup-norm boxes, uniformly in K.

Partition these coordinates into half-open boxes of sides R_j. Every marked unit pair connects boxes with indices differing componentwise by at most two, by the marked difference hypothesis. There are O_D(1) neighbor boxes per box. In a pair of boxes with sizes a,b, the full physical unit graph has common-neighbor cap K0=O_{D,ε}(R^ε): common neighbors lie in an arbitrary ellipsoidal plane section in coefficient space because T is invertible, and samples within one Minkowski box have translated coordinate houses O(R). Apply the ellipse lemma in R³ and (6). Separately, no-four implies distinct unit pairs have distinct physical midpoints (two distinct unit segments with the same midpoint have four endpoints on a diameter-one circle in their common plane). Thus all marked unit-pair sums in this box-pair are distinct. Their Minkowski sum coordinates lie in a box of sides 2R_j, giving an independent cap O_D(V). The diagonal box case is handled by counting unordered pairs; duplicating orientations changes only a factor two.

For S0=O_D(V), L0=O(a+b), J0=O(K0^(2/5) a^(3/5)b^(4/5)), interpolate

    min(S0,L0+J0) ≤ L0+S0^(2/7)J0^(5/7)
                  = L0+O(V^(2/7)K0^(2/7)a^(3/7)b^(4/7)).

Sum over neighbor boxes using Hölder (exponents 3/7,4/7), and bounded memberships. Obtain O_{D,ε}(n R^ε V^(2/7)). Summing (6) alone gives O_{D,ε}(n^(7/5)R^ε), since a,b≤n and the nonlinear exponents sum to 7/5. This gives (2). Finally if every short pair obeys the conjugate-coordinate bounds and T^t T=λ M with integral M of house ≤H, choose σ=1/λ. Condition (1) holds with bound O(HR²) by the quadratic expression for squared distance. Theorem A counts the circumdiameter-one triples, and (2) counts all unit pairs. This proves (3) and its stated thresholds.

## Scope

The binary norm estimate and multilevel incidence bound are prior inputs, not new results here. The new points are the coordinate-free local short-distance hypothesis, arithmetic completion of the circumdiameter identity over bounded-degree number fields (without integrality of t), uniform ellipse cap and local Minkowski volume bound for arbitrary real metric, with explicit exact-exponent thresholds. No assertion is made for arbitrary high local arithmetic height or unbounded degree, or for general non-arithmetic configurations. 

## Algebraic verification

The companion [LatticePencil40.lean](LatticePencil40.lean) (Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) checks six polynomial identities: compression cofactor, rank-one compression determinant, scalar virtual-center pole square, ellipse completion, binary norm, and adjugate shell. Local compilation with --error=hasSorry succeeded; each theorem's axiom report contains only propext, Classical.choice, Quot.sound. These are algebraic checks, not a formalization of the entire geometric, arithmetic, or incidence proof.
