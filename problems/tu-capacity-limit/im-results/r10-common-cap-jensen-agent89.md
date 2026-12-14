# Global Jensen for R10 with all ten caps equal and arbitrary

Agent 89, 2026-12-14. **Complete author-level infinite-parameter subclass theorem.** All ten coordinates are simultaneously capped by the same arbitrary nonnegative integer k. The demand, cap, and integral translations of the ten intervals may all vary. This strictly extends the [fully unit-capped theorem](r10-unit-cap-jensen-agent89.md). It is complementary to the earlier one-cap result, which allows the other nine coordinates to be unbounded. Independent nonauthor review and current literature priority remain pending. The general TU global Jensen question remains open; no extra original-problem count is claimed.

## 1. Statement

Let U be the 5-by-5 symmetric circulant matrix with diagonal -1, entries +1 at cyclic distance one, and other entries zero. Put A=[I5 | U]. For k>=0 define

    F(b,k) = #{x in Z^10 : Ax=b, 0<=x_i<=k for every i}.

Let Z=A[0,1]^10 and let C={(b,k): k>=0, b in kZ}. There exists a continuous function P:C->[1,infinity) with the following properties:

1. P(b,k)=F(b,k) at every integral point of C.
2. P is piecewise polynomial of degree at most five, on a finite rational conical subdivision of C.
3. log P is concave on the whole real cone C.
4. P(q+c)>=P(q) for every q,c in C.

Consequently, for every integrable law of feasible integer demands and caps (B,K) with integral mean (b,k),

    F(b,k) >= exp(E log F(B,K)).                         (1)

The theorem also applies to A diag(eps), for any column signing eps, and to arbitrary translating integral intervals l_i<=x_i<=l_i+k. The quantities b, l, and k may vary jointly under an integrable law with integral mean. In particular there is no bound on the magnitude of the common cap or on any translation.

This is a full real-cone concavity theorem, not a check of finitely many cap values. The finite work is a complete atlas certificate: 551 chamber orbits, 1,395 simplicial cones, 2,744,399 exact PSD matrix coefficients, and 3,674 directed internal-facet checks. Every geometry queue is exhausted. Separate direct box enumerations check all 9,999 feasible demands at k=0,1,2, as an independent test of the parameter restriction and boundary formulas.

## 2. TU augmentation and the six-parameter restriction

Introduce nonnegative slack variables y_i with x_i+y_i=k. The augmented matrix B has rank 15 and 20 columns, and the original count equals

    #{(x,y) in Z^20_nonnegative : B(x,y)=(b,k,...,k)}.

The matrix is TU. A minor involving a slack column can be expanded along that column; after such expansions, a cap row has at most its one original-coordinate entry, so it too can be expanded. What remains is a minor of A. The 3,002 minors of A were all checked by the independent unit-cap certificate. Every nonempty augmented fiber is bounded, because the cap equations fix x_i+y_i. Its free dimension is always five in the interior.

A basis of B contains at least one of the original/slack columns for every coordinate. If both are present, choose the slack as the cap pivot; if only one is present, choose that column as the cap pivot. After eliminating the ten cap rows, five selected original columns remain, and they must form a basis T of A. Conversely every basis T of A and every choice of original or slack cap pivot for its five complementary coordinates gives a basis of B. There are exactly

    162 * 2^5 = 5,184

bases. The program enumerates these bases, constructs every inverse, verifies its product with the selected columns is the identity, and checks its entries lie in {-1,0,1}.

The crucial reduction is to restrict the 15-dimensional right-hand side to the six-dimensional linear space

    (b0,b1,b2,b3,b4,k) -> (b0,b1,b2,b3,b4,k,k,k,k,k,k,k,k,k,k).

A basic-coordinate form (alpha,beta_0,...,beta_9) becomes (alpha,sum beta_i). Distinct forms that coalesce after this restriction are explicitly deduplicated; repeated copies of the form k do not create extra feasibility conditions or carry bits in a mask. There are 301 distinct forms, including the enclosing-cone forms below. No remaining basic-coordinate form vanishes identically on this parameter space. Thus generic common-cap parameters still give simple five-dimensional fibers, and the usual feasible-basis normal-fan argument applies on the restriction.

For integral parameters, feasibility is equivalent to membership in C: the real nonempty cube section has an integral vertex by TU. In particular the only feasible point with k=0 is (b,k)=(0,0), and its count is one.

## 3. Complete true-chamber atlas

For a generic interior parameter q, let S be its set of feasible bases. The closed chamber is precisely the intersection of the basic feasibility halfspaces for bases in S, restricted to the common-cap parameter space.

Here is the completeness argument. At the original q, the tangent-cone normal cones of the simple feasible vertices cover the entire dual of the fixed five-dimensional kernel: they form the complete normal fan of a bounded polytope. Their directions depend on the basis, not on the right-hand side. At another generic parameter satisfying all S basic inequalities, every S vertex remains feasible with the same normal cone. There is then no open normal cone available for an additional simple vertex. Thus the feasible set of bases is exactly S throughout the generic intersection. Its closure is that intersection, since it is full dimensional and contains the initial strict point.

Each row of A has one negative entry, so C lies in the simplicial cone

    b_i+k>=0 (i=0,...,4),    k>=0.

Its six rays are (e_i,0), i=0,...,4, and (-1,-1,-1,-1,-1,1). The program starts double description in this cone and intersects it with all relevant basic-coordinate halfspaces. At a cut, newly created extreme rays come from the two-dimensional faces straddling its hyperplane. Exact common active constraints recognize those faces; primitive integer ray normalization and integer rank tests are used throughout. The final ray list and its inequalities are checked against one another.

Every rank-five constraint face is a facet. An exact polynomial-weighted positive combination of its rays gives a relative-interior point avoiding all other basic-form hyperplanes. Subtracting a sufficiently small multiple of the chamber interior crosses to its unique neighboring chamber, or outside C. The full-dimensional chamber adjacency graph is connected, because the interior of C is convex and generic paths avoid codimension-two intersections. Breadth-first traversal therefore covers every chamber once its queue empties.

There are 120 unimodular maps permuting the ten columns of A. Their completeness follows by enumerating the ordered images of the identity basis and retaining maps that permute all ten columns. They act by q=(b,k)->(Tb,k). In addition, simultaneous coordinate complementation x->k*1-x acts by

    (b,k) -> (2k*1-b,k).

These give 240 count-preserving parameter symmetries and the corresponding permutations of augmented bases. Masks are identified only under these actual symmetries. All neighbor polynomials are evaluated in their actual coordinates, not substituted with a representative's untransformed polynomial.

The exhausted atlas has the following exact geometry:

| Quantity | Value |
| --- | ---: |
| Feasible-basis candidates | 5,184 |
| Distinct parameter forms | 301 |
| Count-preserving symmetries used | 240 |
| Chamber orbits | 551 |
| Total ray occurrences | 3,669 |
| Total directed facet occurrences | 3,714 |
| Facets leading outside C | 40 |
| Maximum rays of one chamber | 22 |
| Unvisited queue entries | 0 |

The algebra stage checks every canonical mask again, reconstructs its rays and facets, verifies its interior realizes exactly that mask, and requires every nonempty neighbor's canonical mask to belong to the same exhausted atlas.

## 4. Count polynomials and integer boundary fidelity

Fix a basis T0 of B and a weight vector W which is zero on T0 and has weights 1,3,9,27,81 on its five nonbasic columns. For every basis T and every nonbasic column e, put

    d_e = W_e-W_T B_T^(-1) b_e,
    L_T(u) = W_T B_T^(-1) u.

Each fundamental circuit has coefficients in {-1,0,1}. Its nonzero part outside T0, together with the dominance of each power of three over the sum of smaller powers, ensures d_e is nonzero; the program also checks this explicitly. Every tangent cone has five lattice-basis generators because B_T is unimodular.

Brion's lattice-point formula, specialized at exp(tW), gives a basis contribution

    exp(t L_T(u)) / product_e (1-exp(t d_e)).

Write c_j for the coefficient of t^j in the product of the five truncated factors

    1-d_e*t/2+d_e^2*t^2/12-d_e^4*t^4/720.

The constant term of the basis contribution is

    -1/(product_e d_e) * sum_{r=0}^5 c_(5-r) L_T(u)^r/r!.

The minus sign comes from the odd free dimension five. The program restricts L_T to (b,k), sums over the feasible mask, and scales by 5!=120. Every resulting scaled polynomial p=120P is checked to have integral coefficients. All rational arithmetic in its construction uses exact fractions.

The formula also holds at every integral point of the *closed* chamber, including k=0 and degenerate fibers. Choose a rational interior common-cap parameter h in that chamber and a strictly positive rational vector eta with B eta=h in the full 15-dimensional right-hand-side space. Such eta exists because an interior point of the projected cube has a strictly interior preimage; equivalently, subtract a sufficiently small positive contribution of every column and then restore it. For sufficiently small positive rational delta, the relaxed fiber Bz=u, z_j>=-delta*eta_j has exactly the same integer points as the original nonnegative fiber. Its translate has generic right-hand side u+delta*h and the chosen feasible bases. In the rational tangent cone at T, integer nonbasic coordinates are precisely the integers >=0, since their real lower bounds lie in (-1,0). The basic coordinates are determined integrally by B_T^(-1)(u-B_N z_N). Thus its lattice-point generating function is exactly the displayed contribution evaluated at the *original* integral u. Brion's formula proves boundary fidelity without assuming continuity of the desired count extension.

## 5. Real-cone positivity, concavity, and wall gluing

Every chamber is triangulated by pulling on a positive affine section. The cone is pointed; all its nonzero common-cap feasible rays have k>0. The triangulations cover its entire closed cone. On every simplicial cone with six independent ray columns R, substitute q=Ry, y>=0, into p.

The checker verifies that the substituted polynomial Q has **constant coefficient exactly 120 and every coefficient nonnegative**. Therefore P=Q/120>=1 at every real point of that closed simplicial cone. This is a real-cone assertion, not an inference from positive values at integral points. The complete atlas and its closed triangulations cover C, so P>=1 on all of C.

The checker then forms the symmetric polynomial matrix

    H = (grad Q)(grad Q)^T - Q Hessian(Q).

Every matrix coefficient is checked to be positive semidefinite. Since its monomial weights are nonnegative for y>=0, H is PSD throughout the cone. Division by Q^2 shows that the Hessian of -log Q is PSD in the interior, and continuity extends concavity to the closure. Invertibility of R transfers this conclusion to the original parameter coordinates.

The exact PSD test repeatedly pivots on a positive diagonal a and replaces the remaining block B by aB-cc^T. A negative diagonal is rejected; a zero diagonal matrix is accepted only when the entire matrix is zero. Common positive factors may be removed. The NumPy acceleration bounds arithmetic before every fixed-width product and falls back to arbitrary Python integers whenever necessary. In particular 45 times the squared coefficient one-norm bounds all Hessian-construction intermediate magnitudes, and the Schur-complement step uses fixed-width arithmetic only below its established 10^9 entry threshold. No floating-point eigenvalue test is used.

On every directed internal facet, let w point into the current chamber and let D=p_current-p_neighbor. Substitution of the facet rays into D is checked to vanish identically. Thus the pieces agree. The gradient of D on the relative interior is a scalar multiple kappa*w. A nonzero-coordinate derivative, substituted into the facet rays, is checked coefficientwise to give kappa<=0. When crossing from current to neighbor, w applied to the crossing direction is negative, so the one-sided directional derivative of log P cannot increase. Generic segment crossings and approximation at lower-dimensional faces prove global concavity and continuity over C.

All exact algebra checks passed:

| Quantity | Value |
| --- | ---: |
| Certified chamber orbits | 551 |
| Pulling simplicial cones | 1,395 |
| PSD coefficient matrices | 2,744,399 |
| Directed internal-facet continuity/derivative checks | 3,674 |
| Failures | 0 |

## 6. Monotonicity is an analytic consequence

**Lemma.** Let C be a convex cone and f:C->R be concave and bounded below. Then f(q+c)>=f(q) for all q,c in C.

For T>1, q+c=(1-1/T)q+(1/T)(q+Tc). If f>=m, concavity gives

    f(q+c) >= (1-1/T)f(q)+m/T.

Let T tend to infinity. This proves the lemma.

Apply the lemma to f=log P, whose lower bound is zero by the real-cone positivity established in Section 5. This proves the directional monotonicity in the theorem. No separate per-column or per-ray derivative census is necessary. The same observation applies to any earlier cap certificate establishing a global log-concave extension bounded below by one on its full feasible cone.

## 7. Jensen, signs, and translating intervals

For an integrable feasible integer law (B,K), log F(B,K) is integrable: it is nonnegative and at most 10 log(K+1)<=10K. The mean is in C, and when integral is feasible by TU. Ordinary Jensen for the global concave log P proves (1).

For a signing eps, put M=A diag(eps). Reflect x_i to k-x_i on every negatively signed coordinate. Then

    Mx = Az - k sum_(eps_i=-1) a_i.

Hence the signed common-cap count at (b,k) equals F(b+k sum_(eps_i=-1)a_i,k). This is an integral linear transformation of the varying parameters. For general translating intervals set x=l+z first, replacing b by b-Ml. The resulting parameter transformation remains integral and affine. Thus the real log-concave extension, cone-direction monotonicity in transformed parameters, and all-law Jensen statement transfer exactly. The earlier TU representation-equivalence argument for simple R10 may also be used to pass to row-equivalent TU representations and redundant consistent equations; no new matroid-representation claim is required here.

## 8. Reproduction, independent count comparison, and scope

New drivers in `sims/r10-jensen89/`:

- `r10_uniform89.py`: exact six-parameter basis projection and complete true-chamber enumeration.
- `r10_uniform_parallel89.py`: exact polynomial/PSD/wall checks of every chamber in the exhausted atlas, with explicit neighbor closure.
- `r10_uniform_countcheck89.py`: independent dynamic-programming box counts compared against the restricted Brion formulas.

They reuse the pinned R10 basis, orientation, Brion, canonical-polynomial, and bounded-int64 checker modules already used by the earlier one-cap theorem. Python 3 and NumPy are required for the accelerated run. From the script directory, with a fresh state directory:

    python3 r10_uniform89.py --geometry-only
    python3 r10_uniform_parallel89.py --jobs 3
    python3 r10_uniform_countcheck89.py

The first command must finish with an empty queue before the second runs. The second verifies every neighbor belongs to that same complete atlas. The result and the exact implementation pins are in [the common-cap result JSON](r10-common-cap-jensen-agent89.json).

As a concrete check of the new parameter projection and of boundary fidelity, the third program independently builds box counts by integer convolution and compares every feasible demand with its Brion polynomial:

| Common cap | Feasible demands checked | Box assignments |
| ---: | ---: | ---: |
| 0 | 1 | 1 |
| 1 | 533 | 1,024 |
| 2 | 9,465 | 59,049 |
| Total | 9,999 | 60,074 |

All comparisons agree exactly. These finite checks strengthen implementation confidence; the complete chamber certificate, not this small-cap table, establishes the unbounded-cap theorem. The unit-cap subclass additionally has its separate Std-only kernel certificate for masks, counts, supports, and orbit transport. It is not an end-to-end Lean formalization of this common-cap analytic/polyhedral proof.

The target is the global Jensen question in Leake–Mohammadi Yekta, *Log-concavity and Approximate Counting for Totally Unimodular Polytopes*, [arXiv:2609.39917v1, Question 1.7](https://arxiv.org/abs/2609.39917v1). Brion's formula is the standard lattice-point theorem of M. Brion, *Points entiers dans les polyèdres convexes*, Ann. Sci. Ecole Norm. Sup. 21 (1988), 653–663, [DOI 10.24033/asens.1572](https://doi.org/10.24033/asens.1572). Prior type-A and selected transportation subclasses do not by themselves imply this exceptional R10 result. Full revised-source and current-priority comparison and two independent mathematical reviews remain pending. Arbitrary unequal cap widths, general regular-matroid sums, and the full original TU question remain open.

## Correlated block-diagonal sums and the next cap sections

The [direct-sum corollary and grouped-frontier note](r10-common-cap-direct-sums-and-grouped-frontier-agent89.md) proves the same global Jensen inequality for arbitrary finite block diagonal sums of these R10 blocks, allowing a different common width in each block and arbitrary correlations across all parameter laws. Counts factor by block, logarithms add, and each block theorem applies to its marginal law. This gives arbitrary row and free rank, without a 2-sum/3-sum closure claim. The two independent-width grouped computations are separately preserved as PARTIAL frontiers; neither is an additional complete theorem.
