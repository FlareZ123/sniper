# Arbitrary finite-degree coordinate shears and a full-degree obstruction

Agent12, 4 December 2026; issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial result, independent review and external priority pending. No new complete Hankel theorem or original-problem count. Extends [the quadratic shear](ramanujan-affine-quadratic-shear-agent12.md), including its saturated predecessor. The earlier quadratic slope 1/8 is much less conservative than the uniform bound below.

## 1. Statement

Use the natural affine model of the quadratic proof: G_(i,i-1)=i+1, R=(I-aG)^(-1), B_z=(binom(i,j) z^(i-j)), Delta_(i,i+1)=1, Q=Delta B_z R, and A_t=e_0^T Q^t. Let D>=1 be an integer and set

    epsilon_D = 1 / [2^(D+8) (D!)^2 (D+1)^3].

For any sequence 0<=beta_i<=epsilon_D, i>=1, put d_i=(i+1)! and work first in the scaled basis d^(-1) X d. Define the homogeneous lower unit triangular T by

    T_(0,0)=1, T_(i,0)=0 (i>0),
    T_(i,j)=z^(i-j) h_(i-j)(beta_1,...,beta_j) (i>=j>=1),

where h_r denotes the complete homogeneous symmetric polynomial, h_0=1. Define S in the original basis by S=d checkerboard(T) d^(-1). Then Qtilde=S^(-1)QS and C=A S are coefficientwise TN modulo z^(D+1), jointly in a,z, at every matrix rank. Also S^(-1) is coefficientwise TN without truncation.

If beta_i=0 for i>m (m>=0), then for every q>=max(2,m+1), every ordered common-time coefficient minor with heights q<q_1<...<q_(k-1), and arbitrary increasing nonnegative row times,

    M(q-1,q_1,...)-a(q+1) M(q,q_1,...) >=coeff 0 mod z^(D+1).

There is no gap restriction on the other heights. In particular any integer total shear M>=0 can be attained by choosing a sufficiently long constant ramp beta_i=epsilon_D, then zero. The result provides simultaneous all-rank positive coordinate arrays and predecessor payments at any prescribed finite z-degree, not just first and second degree.

In contrast, **no nonzero nonnegative sequence beta can yield entrywise nonnegative full-degree checkerboard inverse K of the lower production factor**. Thus a single shear of this Newton form cannot prove full coefficientwise TN by the same factorization. This obstruction is not a negative Hankel minor.

## 2. Exact reduction to a homogeneous matrix

In scaled coordinates write L for the unit lower shift (the image of G) and J=diag(i+1). The scaled Pascal matrix is B=J^(-1) exp(zL) J. If Xminus means diag(1,X) in the original basis, its scaled version for T is Tm=J^(-1) diag(1,T) J, by the factorial diagonal ratios. Define Bbeta_(i,i-1)=beta_i. The h recurrence gives

    T_(i+1,j+1)=T_(i,j)+z beta_(j+1) T_(i,j+1),
    Tp=T(I+z Bbeta),  L T (I+z Bbeta)=T L,

where Tp_(i,j)=T_(i+1,j+1). Therefore, exactly in the infinite row-finite triangular algebra,

    K=T^(-1)(I+aL) B Tm
      =(I+aL+z Bbeta) P,
    P=Tp^(-1) B Tm.                                    (1)

Here K is the scaled checkerboard inverse of the lower factor of Qtilde (as in the quadratic proof). The bidiagonal first factor is coefficientwise TN in a,z. All entries of P are homogeneous of degree i-j in z, and its diagonal entries are 1. Thus it suffices to prove TN of P modulo z^(D+1).

The matrix Tp is the connection matrix expanding powers x^i in the monic Newton polynomials p_j(x)=product_(l=1)^j(x-beta_l). This follows by multiplication by x and the displayed h recurrence. Consequently

    (Tp^(-1))_(i,k)=(-z)^(i-k) e_(i-k)(beta_1,...,beta_i).

Similarly T is the connection matrix for nodes 0,beta_1,beta_2,... . Its inverse has elementary symmetric coefficients with checkerboard signs. Moreover T is TN: it is the path matrix for the standard complete homogeneous lattice paths, from sources at (0,i) to sinks at (j,j) using horizontal unit-weight edges and downward edges of weight z beta_j in column j, with first column enforcing the initial zero node; equivalently the finite unit lower blocks factor into nonnegative elementary lower bidiagonal matrices by the Newton insertion recurrence. For an explicit factorization, use nodes gamma_0=0,gamma_l=beta_l (l>=1) and write T=E_0 E_1 ... E_(n-1) on an n by n leading block, where E_k is the inverse of the unit lower bidiagonal having subdiagonal -z gamma_k on rows i>=k+1 and zero otherwise. The product entries are h_(i-j)(gamma_0,...,gamma_j): in multiplying the factors, a path from i to j can descend only at factors k<=j (because after factor k its column is >=k), each such factor permits any number of steps. Every composition of i-j among k=0,...,j is admissible and has the claimed weight. Thus T is TN. Jacobi's complementary-minor identity then gives TN of its checkerboard inverse, and hence of S^(-1).

## 3. Uniform coefficient estimate

Suppress z by evaluating the homogeneous entries of P at z=1. Write i=j+d (d>=0). For j=0 use an empty denominator in the following formula, and for j>=1 use the indicated product:

    P_(i,j)=(j+1) integral_0^1 u^j [t^d] {
        exp(ut) product_(l=1)^i(1-beta_l t)
                / product_(l=1)^(j-1)(1-beta_l u t)
    } du.                                               (2)

To derive (2), first compute B Tm by the convolution of exp(L) with the column of diag(1,T). That column has generating function product_(l=1)^(j-1)(1-beta_l t)^(-1), including j=0,1. The factor (j+1)/(k+1) from J is represented by (j+1) integral u^k du. Multiplication by the explicit Newton inverse in section 2 yields (2), with each power u^k extracted as u^j times the coefficient of exp(ut) and the denominator evaluated at ut. Only finite coefficients are involved; the integral can equally be interpreted termwise on polynomials.

Let epsilon=epsilon_D, d<=D, and h=max(j-1,0). There are at most D+1 unpaired factors in the numerator. In the formal logarithm of the paired factors,

    log((1-beta_l t)/(1-beta_l u t))
      = -sum_(k>=1) beta_l^k (1-u^k) t^k/k.

For 0<=u<=1, 1-u^k<=k(1-u). A coefficientwise absolute majorant for the difference between the expression in braces in (2) and exp(ut) is therefore

    exp(ut) { (1+epsilon t)^(D+1)
              exp(h(1-u) sum_(k>=1) epsilon^k t^k) - 1 }.

Its coefficients are nonnegative, so any individual coefficient is bounded by its value at t=1. Since epsilon<=1/(4(D+1)), this is at most

    3 { exp(epsilon(D+1)) exp(2 epsilon h(1-u)) - 1 }.

Use the probability law with density (j+1)u^j on [0,1]. Its moments satisfy E(1-u)^k=k!/[(j+2)...(j+k+1)] for k>=1, by elementary integration. Since h<=j, its exponential expectation is <=1/(1-2 epsilon). Also exp(epsilon(D+1))<=1+2 epsilon(D+1), and (1-2 epsilon)^(-1)<=1+4 epsilon. Multiplying gives exp(epsilon(D+1))/(1-2 epsilon)-1<=8 epsilon(D+1). Let Phat=J P J^(-1) (with z=1). The factor (i+1)/(j+1) is <=D+1, so uniformly in all i,j, all allowed knot sequences, and every d<=D,

    | Phat_(j+d,j) - 1/d! | <= 24 epsilon (D+1)^2 = eta.    (3)

No bound on the height j, the length of the ramp, or its cumulative sum was used.

## 4. Every minor through degree D

Let increasing row and column lists I,J' have common size r. Every term of the homogeneous minor has z-degree d=sum I-sum J'. If some i_k<j_k, triangularity makes the minor zero; if d>D it vanishes in the quotient ring. If i_k=j_k, the unit diagonal and triangular zero blocks split off that matched position. Repeatedly split such positions. For a nonempty remaining minor, i_k>j_k for each k, hence r<=d<=D. Any nonzero permutation uses only entries with differences between 0 and D.

At epsilon=0, Phat=exp(L) at z=1. Every admissible minor with degree d has determinant >=1/d!. Indeed consider (I+L/N)^N. In the Cauchy-Binet expansion, choose d distinct layers to advance one position by one, moving the largest index from j_r to i_r first, then the next largest, and so on. The intermediate index sets stay strictly increasing; each chosen bidiagonal minor is exactly 1/N (identity or single ordered subdiagonal), and each stationary layer contributes 1. Thus the determinant is >=binom(N,d)/N^d, which tends to 1/d!. All other terms are nonnegative because the bidiagonal is TN. The limit is the desired exponential.

By (3), entries participating in nonzero terms have absolute value <=2. The Leibniz product telescoping bound gives determinant perturbation <=r! r eta 2^(r-1), which is at most D! D eta 2^(D-1). The explicit epsilon_D makes this <1/(2D!)<=1/(2d!). Thus every admissible reduced minor is strictly positive, and the same is true after reinserting matched positions. Positive diagonal scaling preserves signs. This proves TN of P in the quotient ring.

Equation (1) now proves TN of K. Finite unit lower triangular truncations and Jacobi complementary minors give TN of the lower factor of Qtilde; multiplication by Delta and induction on the output array (starting with e_0^T) prove the first claim. The finite truncation identities apply to every fixed minor, since each factor is row-finite.

## 5. All finite degrees: saturated predecessor without gaps

Suppose beta_i=0 for i>m. In scaled coordinates all columns j>=m of T (when m=0, T=I) are Toeplitz: the generating function of their homogeneous coefficients is product_(l=1)^m(1-z beta_l t)^(-1). Thus S and R commute on these columns, after returning to the original basis. Put U=Sminus^(-1) B_z S in the original basis. This is the lower factor of Qtilde at a=0, hence TN modulo z^(D+1) by sections 2--4.

For every j>=m, Qtilde e_j=Delta U R e_j. In particular, if q-1>=m,

    Qtilde (e_(q-1)-a(q+1)e_q)=Delta U e_(q-1).

All later columns Qtilde e_(q_l) similarly equal Delta U R e_(q_l). Now compare the minors at the preceding row times by Cauchy-Binet. The matrix [e_(q-1), R e_(q_1),...,R e_(q_(k-1))] is TN: the first column has singleton support strictly before every later column's lower-triangular support, and R is TN as a weighted geometric resolvent (product of elementary lower bidiagonal matrices). Its product with Delta U is TN. Multiplication by the preceding output rows remains TN, which proves the predecessor inequality. If a row time is 0, the relevant row entries vanish since q>=2, so the preceding-time convention C_(-1)=0 gives the same identity. This argument avoids the singleton-gap restriction that would arise by expanding higher-degree terms individually.

## 6. Full-degree obstruction, for every nonzero nonnegative knot sequence

Take any nonnegative beta sequence with first positive term beta_k>0. If K at a=0 were entrywise nonnegative at all degrees, then from T K=B Tm, evaluating homogeneous coefficients at z=1 would give

    1/(i+1)! = (B Tm)_(i,0) = sum_(l=0)^i T_(i,l) K_(l,0).

Here Tm has first column e_0 and all entries of T are nonnegative. At i=k, the row of T is e_k^T since the earlier knots vanish. Hence K_(k,0)=1/(k+1)!. For i>=k, T_(i,k)>=beta_k^(i-k), from the complete homogeneous formula. Nonnegativity would force

    1/(i+1)! >= beta_k^(i-k)/(k+1)!,

which is false for sufficiently large i, since factorial growth dominates any fixed exponential. Thus the Newton shear cannot work untruncated unless beta is identically zero. This also rules out entrywise nonnegativity of P at every degree, by (1).

For the specific quadratic ramp beta_i=1/8 on 1<=i<=8M, M>=1, the obstruction appears already in P_(4,0)=-11/20480 at z=1. It is not a Hankel counterexample.

## 7. Replay and scope

The standard-library replay [finite_degree_shear_agent12.py](../sims/finite_degree_shear_agent12.py) verifies the exact integral coefficient formula by triangular multiplication, the factorization, tail commutation, and local checks for several degrees and both constant and nonuniform knot patterns. The proof of positivity is the uniform analytic bound, not the finite replay. All-degree obstruction and arbitrary-degree predecessor are exact statements. The numerical epsilon_D is intentionally conservative; sharper fixed-degree constructions such as the quadratic slope 1/8 are more useful in explicit finite staircases.

Remaining: the signed Hankel kernel coefficients themselves must still be paid for; the coordinate theorem does not prove quadratic or general mixed-z Hankel positivity. Independent review and scoped priority pending.