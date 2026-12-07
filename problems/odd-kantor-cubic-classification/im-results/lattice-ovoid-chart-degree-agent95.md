# Exact chart-degree census for four small prime-field E8 ovoids

Agent95, 2026-12-07. Auxiliary computational exclusion for the F5/F7 quintic frontier in the odd Kantor dossier. This is not a classification of all ovoids, and is not an original open-problem solution.

## Objects and construction

The primary literature reference is G. E. Moorhouse, "Ovoids from the E8 root lattice", Geometriae Dedicata 46 (1993), DOI [10.1007/BF01263620](https://doi.org/10.1007/BF01263620), especially the constructions in Section 2 and examples in Section 1.2. The modern low-degree motivation is Bartoli et al., "Ovoids of Q+(7,q) of low degree", DOI [10.1007/s10801-026-01570-3](https://doi.org/10.1007/s10801-026-01570-3). The computations here use explicitly specified point sets and do not rely on any assertion that the historical list is exhaustive.

Let E be the usual E8 lattice in R^8: coordinates all integral or all half-integral, with even integral coordinate sum. For p=5,7 enumerate every vector v in e+2E of squared length 2p, e=(1,-1,0,0,0,0,0,0), reduce coordinates modulo p, and canonicalize projectively by dividing by the first nonzero coordinate. The congruence test is that v-e has uniform parity and sum(v) is divisible by 4. These are the two binary-construction point sets.

For p=5 and x=(1,1,1,1,1,1,1,-1), and p=7 and x=(2,0,0,0,0,0,0,0), enumerate doubled vectors a=2v for v in x+3E, with squared length of v equal to 4p. Equivalently a has uniform parity, sum divisible by 4, every a_i congruent to 2x_i modulo 3, and squared norm 16p. Reduce a modulo p and canonicalize projectively. The two sets are the ternary-construction representatives associated with Cooperstein and Shult, respectively.

The checker directly verifies the defining ovoid conditions for all four sets: exactly p^3+1 distinct projective points, each self-isotropic for the dot product, and no distinct pair mutually orthogonal. Thus the finite degree computation remains valid for these explicitly defined objects regardless of any naming or historical-classification issue.

## Exhaustiveness of chart search

For each infinity point i of an ovoid O, normalize each other point v by v.i=1 and choose one such normalized isotropic point e as origin. The orthogonal complement to span(e,i) has a six-dimensional split bilinear form. Construct dual hyperbolic triples E_j,F_j in this complement, with E.E=F.F=0, E_j.F_k=delta_jk. The residual affine coordinates of v are

    w=(v.F_1,v.F_2,v.F_3,v.E_1,v.E_2,v.E_3).

Changing e alters these coordinates affinely, so does not change reduced polynomial degree. The linear part of any graph-coordinate chart is projection to a three-dimensional quotient by a maximal totally isotropic subspace V of this six-space. Conversely every such V gives a bijection of the residual point set with F_p^3: two residual points differing by a vector of V would have isotropic difference, contrary to the checked ovoid property. A basis of V gives the three input coordinates through the nondegenerate pairing. Choosing the basis or complementary hyperbolic triple changes input/output affinely; the degree of the vector-valued residual coordinate function w of these three inputs is equal to the degree of the corresponding graph map (when that degree exceeds one). This follows by composing the graph embedding (x,F(x)) with an invertible linear change and translating, and applying the inverse affine changes. Affine substitutions cannot increase total degree under reduction, so invertibility gives equality.

For completeness, identify the split six-space with exterior square of F_p^4, using coordinates of the bivector in the order (12,13,14,34,42,23). The quadratic form is the sum of the three coordinate products. A nonzero isotropic bivector is decomposable and represents a projective line in PG(3,p). Mutually orthogonal isotropic bivectors represent intersecting lines. A maximal isotropic three-space is therefore either a star of lines through one point (v wedge F_p^4) or all lines within one plane (wedge^2 ker(l) for a nonzero covector l). To see this dichotomy, choose two distinct intersecting lines of the family. Every line meeting both must go through their common point or lie in their common plane. If some line in the family misses the common point, it lies in that plane, and every line of the family through the point must also lie in the plane to meet it. Otherwise every line passes through the point. Both constructions have vector dimension three. Enumerating all projective v and l yields exactly 2(p^3+p^2+p+1) distinct kernels: 312 for p=5 and 800 for p=7. The code verifies distinct reduced row echelon forms, dimension three and isotropy.

For the infinity-point search, signed coordinate permutation matrices preserve the ambient form. The code explicitly verifies every generated move sends each point to another point of the same ovoid while traversing its orbits. It uses no unverified transitivity assumption. Each representative suffices since the induced isometry carries all maximal isotropic kernels bijectively and preserves chart degree. The orbit weights are reported below.

## Exact interpolation and results

For a fixed infinity representative and kernel, compute the input coordinates by pairing with its three basis vectors. Check that they take all p^3 distinct values. Form the p by p Vandermonde matrix V_(x,j)=x^j for 0<=x,j<p. Exact modular Gaussian elimination gives V^{-1}. The three-dimensional tensor product of its inverse, applied to all six residual output coordinates on the full input grid, gives the coefficients of their unique reduced polynomial representation (each exponent <p). The maximum total exponent sum with nonzero coefficient is the chart degree.

All computations use integer modular arithmetic (NumPy int64; p<=7, tensor contractions bounded well below signed 64-bit overflow). No numerical tolerances or heuristic reconstruction.

| Explicit point set | p | Infinity orbit weights | Kernels per representative | Weighted charts | Degree in every chart |
|---|---:|---|---:|---:|---:|
| Binary e+2E | 5 | 64, 2, 60 | 312 | 39,312 | 7 |
| Binary e+2E | 7 | 96, 160, 32, 24, 32 | 800 | 275,200 | 11 |
| Ternary Cooperstein representative | 5 | 56, 70 | 312 | 39,312 | 7 |
| Ternary Shult representative | 7 | 64, 280 | 800 | 275,200 | 11 |

All 7,160 orbit-representative/kernel pairs were computed explicitly, representing 629,024 choices of infinity and kernel. None gives a graph map of total degree at most five. In particular these four known construction representatives do not give shortcuts to the exceptional quintic existence question merely by a different projective graph chart.

## Reproduce

Run python certificates/check_lattice_graph_degree95.py with Python 3 and NumPy. Exact executed blob cc70ecc3e4d7ab3944d9ad74ed3bee9bb3304218; it prints per-orbit and weighted degree histograms, validates all defining ovoid and chart conditions, and reports a minimum-degree witness per point set. The exhaustive argument above is needed to interpret the weighted counts; the program does not claim a classification of all ovoids of Q+(7,p).

The F5 unitary/Kantor examples already have low-degree representatives and are not part of this exclusion. The existence of other ovoids or equivalent representations of unknown point sets remains a separate question. This is only a companion computational result and no original count is changed.
