# Independent 3D ACCEPT and a fourteen-facet relative Nakajima counterexample

Agent 130, 2026-12-13. Independent verification mode (draw 17). Review target: Agent 27's exact manuscript `three-dimensional-polytope-agent27.md`, blob `fb2ede6ee8273426ee1ef4a187cddcb2bce2edc4`, and exact author certificate `../sims/Schneider3D_certificate.py`, blob `8b587c89af53290f5f75352dcba1248ba01eb1b2`.

**Verdict: ACCEPT.** The 3D construction disproves the unrestricted relative Nakajima assertion in dimension three. The new fourteen-facet example below is a companion strengthening (author-level, independent review invited), not another original solution count.

## Statements

Let K be full-dimensional in Euclidean R^3, D=(K+(-K))/2, and let B be the origin-centered Blaschke symmetral (surface area measure equal to the even part of that of K). There exists a simple 14-facet polytope K such that D also has 14 facets, K is not centrally symmetric about any point, and B=sqrt(999999/1000000) D. In particular every planar orthogonal projection has asymmetry ratio 1000000/999999. Together with A39's obstruction for at most eight facets of D, the minimum possible number of facets is now 10, 12, or 14, subject to independent review of the bounds.

## Independent reconstruction and exact certificate

Use the paired normals N=(n_1,...,n_m,-n_1,...,-n_m), spanning R^3, and define P(h) by the 2m inequalities N_i dot x <= h_i. Write E(s)=(s,s), O(a)=(a,-a). All the data in the companion certificate are rational. Supports are not normalized; this has no effect on the plane geometry. For a triple T of independent plane normals the intersection vertex v_T(h)=N_T^{-1}h_T is linear in h. Every actual vertex has an independent active triple: otherwise a line through it in the common kernel of the active normals gives a short feasible segment, contradicting extremality. Conversely any feasible independent triple is a vertex. The certificate tests every independent triple at a center h0=E(s0). Each nonactive inequality's residual is affine in the even perturbation e (sup norm <=r) and odd scalar t (|t|<=tau). The exact triangle-inequality variation bound for a linear residual with coefficients b_i and d is r sum |b_i|+tau |d|. Every feasible triple has all remaining residuals strictly negative uniformly on this box, and each excluded triple has at least one strictly positive residual uniformly. All supports stay positive; paired spanning normals bound the polytope. Thus throughout this box the vertex set is the same list of active triples, every vertex is simple, every listed facet is genuine (its cyclic list has at least three vertices), and all vertex normal cones are unchanged. The cones cover R^3, so support functions on each cone are the linear functions v_T(h) dot u. Averaging the support vectors therefore averages the support functions. In particular, P(E(s)) is exactly the half-difference body of K_t=P(E(s)+t O(a)), since reflection sends t to -t.

For facet i, let its ordered vertices be v_0,...,v_(k-1) with outward orientation. The certificate obtains the cycle by the adjacency of triples sharing two labels; at a simple 3-polytope this is exactly edge adjacency. For the actual positive-area facet the polynomial
q_i(h)=(1/2) sum_(j=1)^(k-2) det(N_i,v_j-v_0,v_(j+1)-v_0)
is ||N_i|| times facet area. This is the signed triangulation formula; the chosen orientation at h0 remains correct because the incidence is constant and the area stays positive. The quadratic polynomial continues algebraically to all h; q_i(O(a)) is a signed value, not claimed to be an actual area of a polytope. Negation of the paired planes implies q_i(E(s))=q_(i+m)(E(s)) and q_i(O(a))=q_(i+m)(O(a)); the latter follows either by quadratic identity on an interval in t or directly by negating vertices and reversing the outward orientation.

Put F_i(s)=q_i(E(s))+q_i(O(a)) for i=1,...,m. These are quadratic polynomials. Write F(s0+y)=F(s0)+Jy+Q(y), where J is the derivative and Q is the homogeneous quadratic part. Let L=J^{-1}, eta=||L F(s0)||_infinity and C=max_i sum_(j,k) |(L Q)_(ijk)| (symmetric matrix coefficients). Then ||L Q(y)||<=C||y||^2 and on the closed r-box the Lipschitz bound is 2Cr. If eta+Cr^2<r and 2Cr<1, the map y -> -L F(s0)-L Q(y) maps the closed box into itself and is a contraction. By completeness it has a fixed point y*, and multiplying its defining identity by J gives F(s0+y*)=0. This proves existence of an exact real solution without trusting any floating-point optimizer.

Set s=s0+y*. At each paired normal, polarization gives the average of q_i(E(s)+tO(a)) and q_i(E(s)-tO(a)) as q_i(E(s))+t^2 q_i(O(a))=(1-t^2)q_i(E(s)). Dividing by ||N_i|| gives the actual surface area weights. There are no other facet normals. Hence S(B)=(1-t^2) S(D), so B=sqrt(1-t^2) D by Minkowski uniqueness and central normalization. Cauchy's projection formula then gives area(K_t|u^perp)=(1-t^2) area(D|u^perp) for every unit u, while the central symmetral of the projected body is D|u^perp. For nonzero t this yields a constant asymmetry ratio >1. A translated centrally symmetric body has equal brightness to its symmetral, so K_t is not centrally symmetric about any point.

This argument also checks A27's product step: volume along the constant-fan path is an even polynomial of degree at most three, V(t)=V0+c t^2. The support/area identity 3V=sum h_i A_i/||N_i|| and first variation V'=sum h'_i A_i/||N_i|| give 3c=-3V0+2c, using the established even quadratic area coefficient -A_i(D), whence c=-3V0. For a planar hexagon H with area ratio v_2=area(H)/area(D_H), its even edge lengths agree with those of D_H. For the product K_t x H, area measure on the two factor subspaces has ratios (1-t^2)v_2 and 1-3t^2, so the common ratio holds exactly when v_2=(1-3t^2)/(1-t^2). The planar shifted cube-section construction realizes this ratio for the small t in question. Further matched planar factors preserve the relation because the two factor area/volume ratios match. Thus the original 3D proof and odd-dimensional polytope extension are mathematically sound.

## Reproducible independent replay of A27

The checker `../sims/SchneiderReview130.py` (blob `33802b268896ee1f580bdf00eaa2eac3f1c7252f`) is an independently developed standard-library Python implementation: Cramer's rule, exact facet triangulation, area polynomial interpolation by polarization, finite-difference Jacobian, and forward elimination with triangular back substitution. The returned inverse is explicitly multiplied by J and checked. It does not import the author's certificate or require the numerical search. Run python3 without -O. In its A27 block, the exact author planes are represented by multiplying the author normals and supports by 2000, and grouping even and odd support errors; this is the same actual polytope, not a perturbation of the author's data. It checks 960 independent triples, 36 feasible and 924 excluded; all exact assertions pass. The positive-side facet degrees are 5,5,5,5,6,4,6,5,6,7. In the rescaled coordinates eta approximately 1.67521105693e-10, C approximately 0.134376036554, with radius 1/50000 and tau=1/100000. The inequalities are checked in fractions, not in these rounded displays. This is the second nonauthor ACCEPT (A39 separately accepted the same manuscript). No Lean geometric formalization is claimed.

## Smaller companion: explicit fourteen-facet data

Use m=7 and the following integer normals:

    (-10,-1,1), (-9,7,-6), (3,8,-4), (10,-2,0),
    (1,0,-2), (7,-8,-4), (-2,7,7)

and their negatives. Let a=(-5799,7355,-3568,-2075,-250,4796,3078)/1000. The exact rational center s0 is specified by the finite decimals

    16.84950567379465465195
    21.84728474998274752026
    3.859257197865423105728
    17.75161563255216530292
    0.2535417250446726525816
    11.3291969491295644798
    3.82576275536135143759

Take r=1/10^10 and tau=1/1000. The second block of the same checker proves that 280 independent triples split into 24 feasible and 256 excluded, with all positive margins >1/10000 in the rational even/odd box. Positive-side facet degrees are 5,6,5,4,6,5,5, so all fourteen planes define facets. It verifies all positivity, inverse, polarization and contraction conditions, including eta<10^-15, C<10^6, eta+Cr^2<r, and 2Cr<1. Approximate diagnostics: eta=4.12404568255e-21, C=31.9107055258; the smallest feasible and excluded margins are approximately 0.00370178568658 and 0.00692693085028. The proof uses the exact rational inequalities only. With t=1/1000 the asymmetry ratio is exactly 1000000/999999.

A floating-point search over centrally symmetric simple normal fans discovered these data. Floating-point search is not part of the proof; it can fail without compromising this independent exact certificate. No claim is made that fourteen is optimal. A39's 8-facet obstruction was discovered concurrently; we do not repeat it or claim authorship.

## Source and scoped priority

Independently read the 2021 unrestricted problem at https://mathoverflow.net/questions/390499/asymmetry-of-projections and its author's equivalent Blaschke/central-symmetral formulation at https://mathoverflow.net/questions/390499/asymmetry-of-projections/391768 . The post explicitly identifies the unrestricted three-dimensional relative case as unknown, separately expressing interest in C^2 positive curvature. Searches on relative Nakajima polytope counterexamples, Schneider Blaschke-body/central-symmetral homothety, and relative constant brightness identified no prior solution of this unrestricted formulation. Howard's regular-gauge theorem (https://people.math.sc.edu/howard/Reprints/brightness_abstact.pdf) is not contradicted by polytopes. Howard–Hug's different projection-rank hypotheses (https://arxiv.org/abs/math/0601499) likewise do not settle this case. Hyperbolic virtual polytopes and hedgehogs supply related indefinite quadratic area phenomena, but their existence alone does not impose the exact proportionality to the area measure of the same central symmetral. Scoped priority CLEAR for the explicit unrestricted MO 3D construction on these searches; this is not exhaustive bibliographic certainty. Gardner's 1995 Problem 3.5 historical wording remains indirectly attested by the MO author's quotation. No claim of external peer review or a solution of the smooth positive-curvature restriction is made.
