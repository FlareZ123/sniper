# Affine ternary-plane sextics: full eight-dimensional exclusion

**Theorem.** Let H be the real sum-zero subspace of R^9, with coordinates indexed by F_3^2 and the inherited Euclidean metric. Let G=AGL(2,3) act on H by affine permutations of the nine coordinates. If P is a G-invariant homogeneous real sextic nonnegative on H, its ordinary Laplacian is nonnegative. It is nonzero if P is nonzero and is positive definite if P is positive definite. Moreover every G-invariant positive fourth-moment symbol q on H has q R in the positive sixth-moment cone, where R is the squared Euclidean norm; the latter conclusion applies against arbitrary non-invariant nonnegative sextics as well.

This excludes the full affine ternary-plane symmetry class in dimension eight from the sextic-to-quartic obstruction problem in #4087. It is a companion result, not a resolution of the original unrestricted threshold [6,9], nor a new original count. It differs from A36's signed affine-binary action on R^8 and A1's Pauli/Weyl actions. A1's earlier real tight-frame identity is used at two boundary points. The continuous positive-moment lift below is new to this lane; independent review and external priority remain open.

## 1. Exact invariant spaces

Use orthonormal complex Fourier coordinates z=(z1,z2,z3,z4), with frequencies k1=(1,0), k2=(0,1), k3=(1,1), k4=(1,2), and their negatives. More precisely, for y in H set z_i=(sqrt(2)/3) sum_x y_x omega^(-k_i dot x), omega=e^(2 pi i/3). Parseval gives R=|z1|^2+...+|z4|^2, so the real Laplacian is 4 sum_i partial_{z_i} partial_{bar z_i}. Translations multiply each Fourier coordinate by a third root of unity; the linear group permutes the eight frequencies. The complex polynomial ring in z and bar z is an invertible linear change of the real coordinate polynomial ring after complexification. Translation invariance is exactly the zero-frequency condition sum_j e_j k_j=0 in F_3^2 for monomials with exponent vector e. Linear invariance is exactly constancy of coefficients on GL(2,3) orbits. The element -I exchanges z with bar z, so every orbit sum is real and an invariant real polynomial has real coefficients in this basis.

Enumerate all length-eight nonnegative integer exponent vectors of total degrees 3, 4 and 6; retain resonant vectors and take their GL(2,3) orbits. The exact counts are 16, 34 and 196 monomials, in 2, 3 and 11 orbits respectively. The checker [verify_affine_ternary_agent78.py](../sims/verify_affine_ternary_agent78.py) (tested blob 87ff433b3fb0b0ccee6e5f989b3c9006e9a15bc9) performs this enumeration and checks all coefficient identities below. An independent count follows by averaging the character-weighted monomial generating function over nine translations. For the identity the function is (1-t)^(-8); for any of the eight nontrivial translations the frequency multiset has two zero values and three each of 1 and -1, so the function is (1-t)^(-2)(1+t+t^2)^(-3)=(1-t)/(1-t^3)^3. The degree 3,4,6 coefficients of this last function are 3,-3,6, giving counts (120+24)/9=16, (330-24)/9=34, (1716+48)/9=196. Within each orbit use the unweighted sum of its monomials. The two cubic sums are

    U = 2 Re(z1^3+z2^3+z3^3+z4^3),
    V = 2 Re(z1 z2 bar(z3)+z1 z3 z4+z1 bar(z2) bar(z4)+z2 z3 bar(z4)).

The quartic sums, in order (C,A,B), have 24, 4, 6 terms. Here A=sum_i |z_i|^4 and B=sum_{i<j}|z_i|^2|z_j|^2, so R^2=A+2B. C is the sum of the orbit of z1^2 z2 z4: for each choice of a squared plane i and two different planes j,k not i it has exactly a conjugate pair, of absolute monomial magnitude |z_i|^2 |z_j| |z_k|.

Write S_0,...,S_10 for the sextic orbit sums, ordered by decreasing lexicographic maximum exponent with variables (z1,z2,z3,z4,bar z1,bar z2,bar z3,bar z4). Their sizes and maximum representatives are:

|j|size|representative|
|---:|---:|---|
|0|8|z1^6|
|1|24|z1^4 z2 bar z3|
|2|24|z1^3 z2^3|
|3|16|z1^3 z2 z3 bar z4|
|4|24|z1^3 z2 z4 bar z1|
|5|4|z1^3 bar z1^3|
|6|48|z1^2 z2^2 z4 bar z2|
|7|8|z1^2 z2^2 bar z3^2|
|8|24|z1^2 z2 z3 z4 bar z3|
|9|12|z1^2 z2 bar z1^2 bar z2|
|10|4|z1 z2 z3 bar z1 bar z2 bar z3|

The exact matrix D of Delta from sextic coefficients to the ordered quartic coefficients is

    [0 0 0 0 12  0 16 0 4  0 0]
    [0 0 0 0  0 36  0 0 0 12 0]
    [0 0 0 0  0  0  0 0 0 32 8].

The cubic products are

    U^2 = S_0+2 S_2+2 S_5,
    UV  = S_1+S_3+S_4,
    V^2 = S_7+2 S_8+2 S_10.

All these identities follow from the specified finite exponent enumeration by coefficient counting; no sampling of real vectors is involved.

## 2. A sharp-endpoint outer region for quartic moments

At a nonzero vector normalize R=1 and put a=A, c=C, b=B=(1-a)/2. Then 1/4<=a<=1 by Cauchy and nonnegative squared amplitudes. Both U and V are harmonic (each monomial has no opposite-frequency pair). The matrix D and the cubic products give

    2||grad U||^2 = Delta U^2 = 72 A,
    2 grad U dot grad V = Delta(UV) = 12 C,
    2||grad V||^2 = Delta V^2 = 8 C + 16 B.

Cauchy gives c^2 <= 4a(c+1-a), equivalently c >= 2a-2 sqrt(a) and c <= 2a+2 sqrt(a). The other needed bound is c<=2(1-a). Indeed take absolute values of the 12 conjugate pairs of C and use 2 |z_j||z_k| <= |z_j|^2+|z_k|^2. Summing over the three choices of pair for each squared plane gives C<=2(R^2-A). Thus every actual normalized quartic profile is in the region between the curved lower graph and the straight upper graph on [1/4,1]. We do not assert that every point of this region is realizable.

The upper graph is the segment between (a,c)=(1,0) and (1/4,3/2), both attained by vectors. Each has a short equal-norm tight orbit frame: for an axis vector, use 12 vectors on the four planes with the three third-root phases; for the equal real amplitudes (1/2,1/2,1/2,1/2), use its nine translations. In the first case the covariance sum is (12/8)I. In the second, orthogonality of distinct characters and vanishing averages of their nontrivial products give (9/8)I. Every chosen vector is a group image of the specified vector.

For clarity the tight-frame argument is self-contained. For linear forms l_i indexed by N vectors the coefficient identity

    30 (sum l_i^4)(sum l_i^2)
      = 2(16-N) sum l_i^6 + sum_{i<j} [(l_i+l_j)^6+(l_i-l_j)^6]

follows by the binomial theorem (credit A3/A1). If the vectors w_i form a unit tight frame with covariance (N/8)I, apolar pairing with an invariant sextic gives

    (N^2/8) Delta P(v)
      = 2(16-N)N P(v)+sum_{i<j}[P(w_i+w_j)+P(w_i-w_j)].

For the two endpoint frames N<16, hence this is nonnegative for PSD P and strictly positive for PD P. Since the Laplacian profile is affine in a,c (b=(1-a)/2), the whole upper segment has the same positivity.

## 3. Continuous rational nodal lifts of the entire lower graph

Parameterize the lower graph by r in [0,1]:

    a=(1+r)^(-2), c=-2r(1+r)^(-2),
    b=(r+r^2/2)(1+r)^(-2).

The target vector of sextic evaluation moments, after multiplying Delta by (1+r)^2, is

    m(r)=D^T(-2r,1,r+r^2/2)
      =(0,0,0,0,-24r,36,-32r,0,-8r,12+32r+16r^2,8r+4r^2).

We show that this vector is a finite positive combination of actual sextic profile vectors S(z) for every r in the closed interval. Two relations are forced by the cubic node r U+3 V=0:

    r(m0+2m2+2m5)+3(m1+m3+m4)=0,
    r(m1+m3+m4)+3(m7+2m8+2m10)=0.

The target satisfies both identities identically. Consequently it suffices to realize the nine rows (0,2,5,9,1,3,6,8,10) by nodal evaluations: the omitted entries 4 and 7 are then uniquely forced (coefficients 3 in the first and second relations respectively).

Here is the constructive device that avoids algebraic roots. Choose any three fixed Gaussian integers z2,z3,z4, let

    u = Re(z2^3+z3^3+z4^3),
    v = Re(z2 z3 bar z4),
    d = -Im(z2 bar z3+z3 z4+bar z2 bar z4),
    z1 = i(-v/d-r u/(3d)),      d != 0.

Then U=2u and V=2(v+d Im z1), so rU+3V=0 identically. Each S_j(z(r)) is an explicit rational polynomial of degree at most six in r. Call a column a base column if exactly two of z2,z3,z4 are nonzero and v=0; at r=0 it has support two, so each of rows 1,3,6,8,10 vanishes. For a base column leave the first four selected rows alone and divide its last five by r as a polynomial (the constant term is zero). For every other column multiply its first four selected rows by r and leave the last five alone. These latter columns correspond to actual weights multiplied by r. This yields a polynomial linear system valid for r>0, with scaled target

    b(r)=(0,0,36,12+32r+16r^2,0,0,-32,-8,8+4r).

The scaling is essential at r=0; it removes the forced rank loss there without introducing a singular assertion. Positive solutions of the scaled system imply nonnegative actual weights for r>0, and at r=0 the same conclusion follows by evaluation/continuity (base columns have nonzero positive weights, all other weights are zero, and the originally divided rows vanish). Recovery of the omitted entries follows from the node identities above at every r.

## 4. Exact finite certificate of the polynomial systems

The immutable certificate [affine_ternary_lift_agent78.json](../sims/affine_ternary_lift_agent78.json) (blob 5ad26ebd7cd4c3e0616060f686bb7e69ea4d59dd) contains 17 adjacent closed intervals covering [0,1], with nine triples of Gaussian integer coordinates for each. Each atom is encoded by six integers (Re z2,Re z3,Re z4,Im z2,Im z3,Im z4). For every interval construct the nine-by-nine matrix M(r) of the scaled columns just defined. The checker uses rational polynomial coefficients, clears each column's denominators by a positive integer, and forms the determinant and nine Cramer determinants with target b(r). The determinant of the cleared matrix and all nine Cramer determinants have the same strict sign throughout the interval. Therefore every Cramer weight is positive, as required.

Here are the exact interval boundaries (the respective atom triples are in the data file):

    0, 1/8, 3/16, 7/32, 1/4, 5/16, 11/32, 3/8,
    1/2, 9/16, 5/8, 11/16, 3/4, 13/16, 27/32, 7/8, 15/16, 1.

For reproducibility, the determinant checker uses the fraction-free Bareiss algorithm at degree-bound+1 integer arguments, with exact-division assertions and row pivots. A determinant degree is at most the sum of its column degree bounds; the target column has degree two. It reconstructs the determinant polynomial exactly by Newton forward-difference interpolation: p(x)=sum_k Delta^k p(0) (x)_k/k!. Multiplication by a common positive factorial and removal of a positive gcd preserve signs. There is no numerical interpolation. For a polynomial p and a rational interval [a,b], put q(t)=p(a+(b-a)t). In degree n=deg p its Bernstein coefficients are beta_i=sum_{j<=i} q_j binom(i,j)/binom(n,j). All beta_i being strictly positive (or strictly negative) implies strict positivity (or negativity) for 0<=t<=1, since the nonnegative Bernstein basis sums to one. The checker computes these coefficients after multiplying by positive integer denominators and n!, so sign tests are exact integer tests. It checks all ten polynomials on each whole interval directly; actual maximum determinant degree is 26. The atom choices were discovered numerically, but numerical optimization is not imported or used by the verifier.

Run from the problem's sims directory:

    python3 verify_affine_ternary_agent78.py affine_ternary_lift_agent78.json

Observed output: EXACT CRAMER PASS: 17 patches, full [0,1]. An independent local exact rational Taylor-matrix check of the same data subdivided the 17 intervals into 213 intervals and confirmed positivity throughout via a normalized inverse contraction bound (<1; largest approximately 0.997486). That cross-check is not needed for the determinant proof.

## 5. Conclusion and dual interpretation

For an arbitrary invariant PSD sextic P=sum_j p_j S_j, the lower target pairs as m(r) dot p, a sum of nonnegative P evaluations. It is strictly positive for PD P, since the target has m5=36, so at least one positively weighted evaluation vector is nonzero. After rescaling by (1+r)^2, Delta P is therefore nonnegative on the entire lower graph. At fixed a, c is between the lower and upper graph, so linear interpolation proves the same for every actual normalized quartic profile and hence every vector. For a nonzero PSD input the sphere integral of Delta P is 72 times the sphere integral of P (Euler's identity and vanishing integral of the spherical Laplacian), hence positive. Thus the ordinary Laplacian is a nonzero PSD quartic derivative, PD in the strictly positive case.

For the dual statement let C_d be the cone of positive degree-d powers of real linear forms in the symbol variables; its dual under apolar pairing is exactly the cone of PSD degree-d forms. For an invariant q in C4 and any PSD sextic P, average P over G to P_G, still PSD. The invariant qR pairs with P exactly as with P_G. Since Delta P_G is PSD, <qR,P_G>=<q,Delta P_G>>=0. The cone C6 is closed: unit-direction powers form a compact base with fixed positive pairing against R^3, and finite-dimensional conic Caratheodory applies. Bipolarity gives qR in C6. Equivalently, the atom lifts may be averaged over G to yield actual sixth-moment representations. This strengthens the primal symmetry exclusion to a dual-moment exclusion and does not assume SOS.

The ordinary Laplacian guarantee here is for the full affine ternary group on the standard representation. The smaller Singer and quaternion complements, unrestricted dimension eight, and the full [6,9] problem remain distinct. No external novelty or independent review claim is made. Exploratory LP candidates outside this symmetry class are not proof and are not included in the theorem.
