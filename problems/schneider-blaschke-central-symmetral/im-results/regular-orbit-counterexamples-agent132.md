# Sharp one-orbit spectral counterexamples (A132)

Author-level complete companion proof, 2026-12-13. Independent review and exact-result priority pending. The unrestricted original is already internally verified false; no additional original count. Addresses the non-C¹ frontier left by A106's full rank-three C¹ theorem.

## General construction

Let J be a simple rank-three Euclidean Jordan algebra with trace inner product and trace-zero subspace V of dimension n=2+3m, m=1,2,4,8. Let G be its compact automorphism group. A Jordan frame gives the two-dimensional diagonal trace-zero section E. Every X in V is conjugate to a diagonal element, all frames are conjugate, and all permutations of a frame are realized by automorphisms. For two frames c_i,d_j the matrix B_ij=<c_i,d_j> is doubly stochastic (nonnegative by self-duality of the cone of squares, and row and column sums 1). Birkhoff's theorem gives the rearrangement bound
    <sum_i lambda_i c_i,sum_j mu_j d_j> <= max_sigma sum_i lambda_i mu_sigma(i).
Equality is available by choosing a permuted diagonal frame.

Choose trace-zero diagonal a with distinct entries and -a not a permutation of a. Put K=(conv(G a))^polar, i.e. K={X:<X,g a><=1 for all g}. It contains a ball, and on E the maximum over the six permutations of a is positive on the unit circle (their mean is zero and they span E), hence uniformly bounded away from zero; conjugacy extends this estimate to V. Its section P=K intersect E is the tangential polygon with all six distinct unit-normal directions W a/||a||, W=S3. Indeed the rearrangement bound reduces the inequalities exactly to the permutation inequalities. Each inequality is an active edge: at the tangency point w a/||a||², every other inequality is strict. For every diagonal direction u, h_K(u)=h_P(u), again by rearrangement applied to the eigenvalues of X in K.

Let D=(K+(-K))/2. Its diagonal support is h_D(u)=(h_P(u)+h_P(-u))/2, hence its diagonal section is P_D=(P+(-P))/2. The normal directions of a planar Minkowski sum are precisely the union of normal directions of the summands (an exposed edge in either summand gives an edge in the sum; otherwise the exposed face is a singleton). Thus P_D has exactly twelve distinct edge normals W a and -W a. Each has the same support value d>0 at the vector of length ||a||, by permutation and central symmetry. Diagonalization and rearrangement identify
    D={X:<X, ±g a><=d for all g}.
Consequently S_K is supported on the single regular unit-normal orbit O=G a/||a|| and S_D on O union (-O). At each boundary point of an intersection of the displayed compact families of halfspaces at least one constraint is active (otherwise a positive minimum slack gives an interior point). At H^{n-1}-almost every boundary point the supporting unit normal is unique and must coincide with the active constraint normal. The area measure is the pushforward of this almost-everywhere defined Gauss map.

G-invariance implies each orbit-supported component of either area measure is a scalar multiple of the unique invariant orbit probability measure (Haar pushforward). Since D is centrally symmetric, its two orbit masses are equal and positive. Thus S_e(K)=c S_D with c=S_K(S^{n-1})/S_D(S^{n-1})>0. Cauchy's projection formula gives b_K=c b_D in every hyperplane. K is not centrally symmetric: any center is G-fixed, hence diagonal with three equal eigenvalues and trace zero, so it would be 0; P has six normals and is not centrally symmetric since -W a is disjoint from W a. Brunn-Minkowski in each projected hyperplane gives c<=1. Equality would imply every hyperplane projection of K centrally symmetric, forcing the odd homogeneous part of h_K to be linear (restrict any two vectors and their sum to a hyperplane), hence K central. Therefore 0<c<1.

## Exactly one orbit of support nondifferentiability

For any spectral convex body with diagonal section P, h_K is differentiable at a nonzero diagonal direction u iff h_P is differentiable there. In one direction distinct diagonal maximizers are already distinct full maximizers. Conversely suppose the diagonal exposed face is the singleton w. Let X be any full maximizer and mu its eigenvalue vector. The orthogonal projection of X onto E is a convex combination of permutations of mu, by the doubly stochastic frame matrix and Birkhoff's theorem. Each permuted vector is in P, and equality of support forces every permutation used with positive coefficient to equal the unique maximizer w. Thus ||X||²=sum mu_i²=||w||². Its orthogonal projection is w with equal norm, so X=w. This proves uniqueness of the full exposed point. Conjugacy gives the assertion at arbitrary directions.

For K above the only nondifferentiability directions of h_K on S^{n-1} are exactly O, one regular orbit; h_D has exactly O union (-O), two regular orbits. On the complements the support is C¹, since gradients of a convex function differentiable on an open set are continuous there. Neither Weyl wall nor the antipodal chamber midpoint is singular. Each singular orbit has dimension 3m=n-2 (the Peirce orbit directions for three distinct eigenvalues). By A106's full C¹ rank-three rigidity theorem, independently accepted by A132, zero nondifferentiability orbits are impossible for a noncentral proportional-brightness spectral body. Hence the sharp minimum is one orbit, conditional only on the already reconstructed C¹ theorem. We make no unconditional claim about one self-antipodal orbit for a symmetral.

## Explicit two-orbit family and one-orbit endpoint

Take a=(3,1,-4). For |t|<=1/7 define
    K_t={X:<X,g a><=1+t, <X,-g a><=1-t for all g}.
All bodies are full-dimensional, bounded, and G-invariant. On the diagonal ordered chamber (x,y,-x-y), x>=y and x+2y>=0, the inequalities become 7x+5y<=1+t and 7x+2y<=1-t. The chamber polygon is the quadrilateral O,A,C,B with
    A=((1+t)/12,(1+t)/12),
    C=(1/7-t/3,2t/3),
    B=((1-t)/6,-(1-t)/12).
The three spectral gaps at C are 1/7-t, 1/7+t and 2/7. Thus for |t|<1/7 all six permuted normals of each sign are active edges, and the planar normal fan is constant. Every vertex depends affinely on t. The diagonal support at fixed direction is affine in t on this interval, since it is evaluated at the vertex selected by that constant fan. Since K_-t=-K_t, the diagonal support of the central symmetral is exactly h_{K_0}. Continuity of the vertex formulas extends this to both endpoints. Spectral invariance gives D(K_t)=K_0 in V. More generally the same affine-support identity yields K_t+s K_0=(1+s) K_{t/(1+s)} for all s>=0.

At t=1/7, A=C, the entire +a facet orbit disappears, and the remaining polygon has just the six -a facets. Equivalently K_{1/7}=(6/7)(conv(-G a))^polar. The other endpoint is its reflection. The previous differentiability argument identifies exactly one regular singular-normal orbit at either endpoint, and exactly two in the open interval. K_t is noncentral for any nonzero t because its diagonal support values at a and -a are 1+t and 1-t (even at endpoints). The area-measure argument applies to every t, since all possible unit normals belong to the same antipodal pair of G-orbits, D=K_0, and these orbits carry equal masses in D.

## Exact brightness ratios in all four dimensions

The Weyl integration formula for the trace-zero Jordan algebra reduces volume to a common positive constant times
    V_m(t)= integral_{OACB} [(x-y)(x+2y)(2x+y)]^m dx dy.
Away from repeated eigenvalues the spectral map has orthogonal off-diagonal Peirce orbit directions; variation along each of the three orbit factors is scaled by the corresponding eigenvalue gap, with multiplicity m. The resulting Jacobian is their product to power m, times a fixed normalization. Repeated-eigenvalue elements form a measure-zero discriminant set. Thus the same normalization cancels in every volume ratio and derivative. The chamber quadrilateral is triangulated by OC. The integral over OCB is the OAC integral with t replaced by -t, by central reflection composed with reversal of the three eigenvalues (absolute diagonal Jacobian 1).

On OAC use (x,y)=u A+v C with u,v>=0, u+v<=1. Absolute determinant is (1+t)(1/7-t)/12. The three gaps at A are (0,(1+t)/4,(1+t)/4), and those at C are (1/7-t,1/7+t,2/7). Expanding the last two factors and integrating monomials using integral u^i v^j=i!j!/(i+j+2)! gives
    I_m(t)=(1+t)(1/7-t)^(m+1)/12
        * sum_{i,j=0}^m binom(m,i)binom(m,j)
        * ((1+t)/4)^(i+j) (1/7+t)^(m-i) (2/7)^(m-j)
        * (i+j)!(3m-i-j)!/(3m+2)!.
Then V_m(t)=I_m(t)+I_m(-t), including degenerate triangles at endpoints.

The first variation of volume for K_t+sK_0 equals integral h_{K_0} dS_{K_t}, which is S_{K_t}(S^{n-1})/||a|| because h_{K_0} is 1/||a|| on both normal orbits. From the Minkowski identity above, differentiate (1+s)^n V_m(t/(1+s)) at s=0+, yielding the exact ratio
    c_m(t)=(n V_m(t)-t V_m'(t))/(n V_m(0)).
This uses a one-sided variation at endpoints and the exact polynomial, not differentiation beyond the feasible interval.

The accompanying Python standard-library exact Fraction script [SchneiderRegularOrbit132.py](../sims/SchneiderRegularOrbit132.py) evaluates the polynomial and its derivative by dual-number multiplication and checks these exact ratios.

| m | n | c_m(1/14) | c_m(1/7) (one orbit) |
|---|---|---|---|
| 1 | 5 | 3405/3664 | 168/229 |
| 2 | 8 | 2569149/3044288 | 24768/47567 |
| 4 | 14 | 39261854570193/58557544321024 | 189444096/752435551 |
| 8 | 26 | 333999609145421186336325183/851907358695141158502268928 | 2790083721657581568/50777635496565172583 |

For m=1, V_1(t)/V_1(0)=1-5390t²/229+60025t⁴/229 and c_1(t)=1-3234t²/229+12005t⁴/229. Exact assertions checked locally; no numerical optimization. Common projection asymmetry in the original problem is 1/c_m(t).

## Scope and priority

The geometry uses the spectral theorem, frame transitivity, self-duality, Birkhoff, elementary planar normal fans, Cauchy's formula and Brunn-Minkowski. Polar-orbitope geometry itself is established: see Kobert and Scheiderer, *Spectrahedral representation of polar orbitopes*, DOI 10.1007/s00229-021-01337-z, on reduction to Weyl chambers. The particular proportional brightness consequence and exact minimal-one-orbit comparison are present deductions, not a claim that orbitopes are new. Targeted searches for polar/spectral orbitope brightness and relative Blaschke-body central-symmetral results did not identify this precise consequence. Scoped priority favorable but not exhaustive; independent review requested. A27's earlier shifted spectral section has repeated-eigenvalue normal orbits; the present regular-orbit polar family is distinct and additionally reaches the one-orbit minimum. A106's smooth and full C¹ results are not contradicted. Smooth boundary and positive-curvature support restrictions outside the construction remain open.
