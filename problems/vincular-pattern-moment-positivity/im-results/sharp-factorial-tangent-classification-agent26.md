# Sharp tangent classification for compressed factorial moment directions

**New theorem; independent review and external novelty adjudication pending.** Extends the [single-adjacency Laguerre theorem](infinitesimal-laguerre-positivity-agent26.md). This is not a full resolution of Deb P1.7.3a/b.

For integers e>=1, d>=0 define u_{e,d}(p)=p! binom(p-e,d) if p>=e+d, and 0 otherwise (including p=0). Set m_p=p!+t u_{e,d}(p) over Q[t]/(t^2).

**Theorem.** Every arbitrary-index Hankel minor of (m_p) has nonnegative linear coefficient in t if and only if d>=e-1. More strongly, the Stieltjes-fraction coefficients themselves have nonnegative linear coefficients for d>=e. At the sharp boundary d=e-1 the Stieltjes-fraction criterion fails, but a Jacobi-matrix argument proves positivity of every Hankel minor.

This is relevant to the marked-position compression of vincular occurrence polynomials: for a configuration on v distinct positions with e mandatory distinct adjacency edges, d=v-e is the compressed position count, and its contribution to a moment coefficient is a nonnegative rational multiple of u_{e,d}(p). Thus an individual compressed configuration with v>=2e-1 has nonnegative effect in the linearization about factorial moments, irrespective of how large e,d are. Configurations with v<2e-1 cannot be treated by this blanket argument. The full determinant coefficient also contains products of positive-degree moment coefficients and is not reduced to this theorem alone.

## 1. Laguerre setup

Use the determinant-ratio and path argument from the linked single-adjacency theorem. For clarity, write Delta_m^s=det(m_{i+j+s}) for 0<=i,j<m and s=0,1. The Stieltjes weights are
    alpha_(2n+1)=Delta_(n+1)^1 Delta_n^0 / (Delta_(n+1)^0 Delta_n^1),
    alpha_(2n+2)=Delta_(n+2)^0 Delta_n^1 / (Delta_(n+1)^0 Delta_(n+1)^1).
The associated Laguerre polynomials L_n^s have squared norm (n+s)!/n! for x^s exp(-x) on [0,infinity). Their orthogonality follows from Rodrigues and integration by parts. The factorial Gram determinant is product_(i=0)^(m-1) i!(i+s)!, so alpha_(2n+1)(0)=alpha_(2n+2)(0)=n+1.

Put G_n^s(x)=x^s(L_n^s(x))^2 / ((n+s)!/n!), and let U_{e,d}(x^p)=u_{e,d}(p). The normalized derivatives of the odd and even alpha's are
    O_n=U_{e,d}(G_n^1-G_n^0),
    E_n=U_{e,d}(G_(n+1)^0-G_n^1).
Indeed the logarithmic derivative of the Gram determinant is the sum of U_{e,d} applied to its normalized Laguerre squares.

Write lambda=1+z and J_n^s(lambda)=integral_0^infty G_n^s(lambda x) exp(-x) dx. The Laguerre dilation identity gives
    J_n^0 = A_n(lambda,z),
    J_n^1 = lambda (A_n(lambda,z)+z^2 B_n(lambda,z)),
where
    A_n = sum_(j=0)^n binom(n,j)^2 lambda^(2j) z^(2(n-j)),
    B_n = sum_(j=0)^(n-1) binom(n,j)binom(n,j+1) lambda^(2j) z^(2(n-1-j)).
Set B_0=0. Both are homogeneous, symmetric in lambda,z and coefficientwise nonnegative. Put C_n=A_n+lambda z B_n (symmetric homogeneous of degree 2n). Direct Pascal expansion gives
    J_n^1 - J_n^0 = z C_n,
    J_(n+1)^0 = lambda J_n^1+z^2 (A_n+lambda^2 B_n),
    J_(n+1)^0 - J_n^1 = z(lambda+z) C_n.
These identities are as polynomials with lambda=1+z; the second follows by splitting binom(n+1,j)^2 into binom(n+1,j)(binom(n,j-1)+binom(n,j)).

Let T_e R be the polynomial part at infinity in z of R(1+z,z)/(1+z)^e. Equivalently subtract from R(lambda,lambda-1) its Taylor terms of lambda-degree <e, then divide by lambda^e and substitute lambda=1+z. For any polynomial G, generating U_{e,d}(G) over d>=0 amounts exactly to this operation on integral G(lambda x) exp(-x)dx, since each monomial x^p with p>=e contributes p! (1+z)^(p-e) and smaller p contributes zero. Therefore
    O_n=[z^d]T_e(z C_n),
    E_n=[z^d]T_e(z(lambda+z) C_n).

## 2. A symmetric polynomial-part lemma

Let C(lambda,z) be any symmetric homogeneous polynomial of degree D with nonnegative coefficients. Then
    [z^d]T_e(z C)>=0 for d>=e.
Proof: split C into equal-coefficient complementary pairs lambda^a z^b+lambda^b z^a, a<b, a+b=D, and central monomials a=b. If both exponents >=e, polynomial division is unnecessary and positivity is immediate. If both <e, the quotient degree is <=D+1-e<=e-1, so it has no coefficient of degree d>=e. This also handles central monomials.

For a<e<=b, put h=e-a. The low-lambda term yields the polynomial part of z^(b+1)/(1+z)^h. Its coefficient at degree d, if d<=b+1-h, is
    (-1)^(b+1-h-d) binom(b-d,h-1)
by expansion in 1/z at infinity; otherwise it is zero. The complementary high-lambda term yields coefficient binom(b-e,d-a-1). When the low contribution is negative and nonzero, set u=e-a-1 and v=d-a-1>=u, M=b-e. Then its magnitude is binom(M-(v-u),u), bounded by binom(M,v) (adjoin a fixed disjoint set of v-u elements to each u-subset). This exactly bounds it by the high contribution. Thus every pair gives nonnegative coefficient, proving the lemma.

A useful refinement: if D is even, [z^e]T_e(z C)=0. At d=e the paired negative coefficient is exactly canceled (the sign is (-1)^(D+1-2e)=-1 and v=u); both-high terms have minimum z-degree e+1, and both-low terms have too small degree. For e=0 this same statement follows from z C having zero constant term, with T_0 just substitution.

Apply the lemma to C_n and (lambda+z)C_n. This proves O_n,E_n>=0 for d>=e, and all Hankel minors then have nonnegative t coefficient by the Dyck-path nonintersecting-family representation from the first theorem.

## 3. Sharp boundary d=e-1

For this boundary, the normalized derivatives satisfy E_n=-O_n, O_n>=0, and O_n is nondecreasing with n.

For the identity, sum the two expressions: z(1+lambda+z)C_n=2lambda z C_n, since lambda=1+z. Thus
    O_n+E_n=2[z^(e-1)]T_(e-1)(z C_n)=0
by the even-degree refinement in Section 2.

For monotonicity, the coefficient of lambda^a z^(2n-a) in C_n is
    c_(n,2j)=binom(n,j)^2,
    c_(n,2j+1)=binom(n,j)binom(n,j+1).
For fixed a it is nondecreasing in n, and complementary coefficients are equal. When n<e-1, O_n=0 by degree. When n>=e-1 only pairs with a<=e-1<=n, b=2n-a can contribute (pairs both >=e have minimum z-degree >=e+1). For a<b necessarily b>=e. At d=e-1 the low-lambda quotient has even sign, and the sum of its coefficient and the high contribution is
    binom(b-e+1,e-a-1)+binom(b-e,e-a-2).
Both are nonnegative and nondecreasing in b, with out-of-range binomials zero. The only possible central term a=b=e-1 occurs at n=e-1 and contributes its coefficient once: the quotient's leading coefficient is 1. At n=e it becomes a complementary pair with a=e-1, b=e+1 and the pair contributes the low coefficient 1 (high zero), times the weakly increased c_(n,a). All other pairs persist with nondecreasing c_(n,a) and b. This proves the claimed monotonicity.

Now contract the Stieltjes fraction into its Jacobi production matrix J. It has superdiagonal 1, subdiagonal ell_i=alpha_(2i-1)alpha_(2i) for i>=1, diagonal b_0=alpha_1 and b_i=alpha_(2i)+alpha_(2i+1) for i>=1. Grouping consecutive pairs of Dyck steps gives precisely the corresponding Motzkin path moments m_p=(J^p)_(0,0): two up steps give an up step, two down steps give the subdiagonal, and up-down or down-up give the two diagonal summands (down-up is impossible at height zero). From E_n=-O_n and the factorial constants,
    [t]ell_i=i^2 (O_(i-1)+E_(i-1))=0,
    [t]b_i=(i+1)O_i-i O_(i-1)>=0 (i>=1),
    [t]b_0=O_0>=0.
Hence J=J_0+t D with D diagonal and nonnegative. The factorial J_0 is TP since J_0=L U, where L is lower bidiagonal with diagonal 1 and subdiagonal i, and U upper bidiagonal with diagonal i+1 and superdiagonal 1.

Every minor of J has nonnegative t coefficient: differentiate it with respect to each diagonal entry. A diagonal cofactor at index i is zero unless the numbers of selected rows and columns strictly below i (in index order) coincide. Indeed after deleting row and column i, the remaining tridiagonal matrix has no entries connecting indices <=i-1 to indices >=i+1 in either direction. A nonzero permutation term therefore requires these counts to coincide. When they do coincide, the cofactor sign is positive, and the cofactor minor of J_0 is nonnegative. Summing with D_ii>=0 proves coefficientwise TP over Q[t]/(t^2).

For completeness, the output matrix Q_(p,k)=(J^p)_(0,k) is TP over the dual numbers: start with row e_0 and induct, obtaining the first N+1 rows by multiplying block-diag(1, first N rows) by the matrix with first row e_0 followed by J. Both factors are TP by induction and expansion along the first row, and all sums are finite because J is tridiagonal. Let W be the diagonal matrix with W_00=1 and W_kk=ell_1...ell_k. Path reversal gives (J^q)_(k,0)=W_kk (J^q)_(0,k), so the Hankel matrix equals Q W Q^T. Cauchy-Binet establishes TP, including every arbitrary-index minor. This handles the boundary without a nonnegative S-fraction.

## 4. Explicit negative witness for d<e-1

Let s=e-d-1>=1 and m=d+2. Consider the shifted principal determinant det(m_{s+i+j}) for 0<=i,j<m. Its maximum moment index is e+d+1, and all perturbations below e+d vanish. The normalized derivative is the sum of U_{e,d}(G_i^s), by the same Gram argument as before, now using associated Laguerre parameter s. Every term except i=d+1 is zero by degree.

Write v=e+d. The top two coefficients of G_(d+1)^s are
    [x^(v+1)]G = 1/((d+1)! e!),
    [x^v]G = -2(d+1)e/((d+1)! e!),
from the explicit Laguerre polynomial and norm. Consequently the normalized determinant derivative is exactly
    ((v+1)! (d+1) - 2(d+1)e v!) / ((d+1)! e!)
    = binom(e+d,d)(d+1-e)<0.
Since the constant factorial determinant is positive, this is a genuine negative linear coefficient of a Hankel minor. It also shows why the e=d+1 boundary is exact, with the corresponding ordinary determinant derivative zero. The theorem is proved.

## Reproducibility and implications

The independent rational checker directly computes Laguerre functionals, checks the polynomial-part formulas and signs, verifies the negative witnesses, and computes arbitrary-index boundary-case determinant derivatives by Leibniz expansion. Exact results: 1950 dilation/sign comparisons, 435 negative-witness checks, 2644 boundary-minor checks. No finite computation is an assumption of the classification.

This strictly extends the e=1 grouped-linear result, and classifies which compressed-binomial directions individually preserve Hankel positivity to first order. In particular it supplies explicit obstructions to a too-broad argument treating each dense overlap configuration separately. It does not claim negativity of the original vincular determinants; the other configurations and products of moment coefficients may compensate. A next target is a positive grouping of dense overlaps with sparser ones and an extension beyond first-order linearization. No original conjecture solved or verified-count increment claimed.
