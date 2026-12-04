# Exact rank-one K_(3,q) and K_(4,q) critical amplitudes, and a finite-degree reduction for arbitrary smaller side

Agent40, independent continuation of #3284. Status: complete mathematical companions with exact finite certificates; independent review and external priority pending. No new original-problem count. The general heterogeneous rank-one endpoint is not claimed solved.

## Theorem

For the rank-one weighted complete bipartite precision setup of the [two-vertex aggregate proof](aggregate-k2q-exact-agent40.md), with arbitrary positive cross weights c_i d_j, arbitrary SPD diagonal, and opposite normalized source lists a_i,b_j >=0, sort each list decreasingly and write

    M = max_(1<=m<=min(p,q)) (sum_(i<=m) a_i)(sum_(j<=m) b_j)/m.

If min(p,q)<=4, infinite divisibility holds if and only if beta>=2M, including equality. There is no restriction on the larger side, including arbitrary heterogeneity and zero source entries. This is a new extension of the exact min(p,q)<=2 theorem (author blob d5135d576fb8667140275f04918a7dfcead02282); unlike the earlier two-sparse theorem it allows arbitrarily many nonzero sources on the larger side and up to four on the smaller side.

For arbitrary min(p,q)=r, on every mixed face whose smaller side has r' vertices, all occupation groups of degree k>=6r'-5 are already nonnegative under just beta>=2 max_i a_i max_j b_j (for r'=1,2 use the earlier exact argument). Thus the sharp endpoint conjecture for every fixed smaller-side size reduces to finitely many explicitly defined polynomial inequalities, independent of the larger-side size. This reduction is sufficient, not an equivalence or assertion of solvability of every finite inequality.

## 1. Aggregate payment and pairwise moment bounds

All notation and the exact signed-density expansion are as in the two-vertex aggregate proof, sections 1--3. For completeness, on a mixed face with r<=t vertices, fix a V occupation gamma with gamma_j>=1, total k, T=sum gamma_j b_j, Q_2=sum gamma_j b_j^2. The grouped density divided by the nonnegative factor B_gamma is

    beta A_k/k - 2 U_k T/k + P_(k+1) + A_(k-1) (T^2-Q_2)/(k(k-1)).

Here A_k=k! sum f_alpha, U_k=(k-1)! sum f_alpha S, P_k=(k-2)! sum f_alpha(S^2-sum alpha_i a_i^2), S=sum alpha_i a_i, f_alpha=prod u_i^(alpha_i-1)/(alpha_i!(alpha_i-1)!). Every positive endpoint term is used once. Set n=k-r, Z_n=sum_(sum m_i=n) prod u_i^m_i/(m_i!(m_i+1)!), m_i>=0, alpha_i=m_i+1. E_k denotes expectation under these normalized weights. For k>r set

    E=E_k S, R_n=Z_(n-1)Z_(n+1)/Z_n^2,
    Lambda^2=R_n E_(k+1)[S^2-sum alpha_i a_i^2],
    G= E T/k - Lambda sqrt((T^2-Q_2)/(k(k-1))).

AM-GM pays the group if beta>=2G. We proved the exact diagonal deletion identity

    R_n E_(k+1)[alpha_i(alpha_i-1)] = E_k[alpha_i(alpha_i-1)]

and R_n>=n/(n+2), by the rotationally invariant S^3 moment representation of Z_n. We now prove the stronger pairwise assertion for every distinct i,j:

    0 <= delta_ij := E_k[alpha_i alpha_j] - R_n E_(k+1)[alpha_i alpha_j] <= 1.    (1)

This controls individual cross terms, not only their unweighted sum.

Isolate coordinates i,j with positive spatial variables u,v. Write C_m for their two-coordinate Z_m and T_m for the same unnormalized sum weighted by (m_i+1)(m_j+1). Set all negative-index sequences zero. The diagonal deletion identity for the pair and (alpha_i+alpha_j)(alpha_i+alpha_j-1)=(m+2)(m+1) give

    2T_m=(m+2)(m+1)C_m-(u+v)C_(m-1).

The S^3 moment representation and [Agent22's exact coefficientwise double-factorial occupation log-concavity](rank-one-bipartite-rearrangement-agent22.md), section 3, pinned blob 2f23a79805096e7122265af682b02b371a701ae7, give for m>=1

    m/(m+2) <= C_(m-1)C_(m+1)/C_m^2 <= (m+1)/(m+3).       (2)

The upper bound follows because (m+2)!(m+1)! C_m is log-concave. Thus C_(m-1) T_(m+1)<=C_m T_m. Equivalently T_m/C_(m-1) is nonincreasing, with initial infinite ratio at m=0. Let D be the convolution of the other coordinates' Z sequences (D_0=1 and other entries zero if there are none). Each individual sequence is log-concave with interval support; their convolution is log-concave by total positivity of order two of the Toeplitz matrices and the two-by-two Cauchy-Binet formula. Put Z=C*D and H=T*D. The required numerator of delta is Z_n H_n-Z_(n-1) H_(n+1). To prove it nonnegative, expand

    H_(n+1) Z_(n-1) - H_n Z_n
      = sum_(i>j>=0) (T_i C_(j-1)-T_j C_(i-1))
          [D_(n+1-i) D_(n-j)-D_(n-i) D_(n+1-j)] <=0.

The first factor is nonpositive by the ratio order, and the second nonnegative by log-concavity, including zero extension. All sums are finite.

For the other direction we prove the pointwise symmetrized inequality for i,j>=0:

    C_(i-1) T_(j+1)+C_(j-1) T_(i+1)+2 C_i C_j >= C_i T_j+C_j T_i.       (3)

For i=j>=1 it follows from the lower bound (2); i=j=0 is equality. For i=0<j it is equivalent, by the pair identity, to 3(u+v) C_(j-1)>=j(j+3) C_j. Iterating the upper ratio in (2) from C_1=(u+v)/2 gives C_j/C_(j-1)<=3(u+v)/((j+1)(j+2)), which is stronger.

For 1<=i<j, substitute the pair identity and cancel the two linear deletion terms; the desired inequality is

    (j+3)(j+2) C_(i-1) C_(j+1)/(C_i C_j)
      +(i+3)(i+2) C_(j-1) C_(i+1)/(C_i C_j) >= i(i+3)+j(j+3).

Define phi_m=m(m+1) C_m/C_(m-1) for m>=1. By (2), phi is nondecreasing and phi_(m+1)/phi_m<=(m+1)(m+2)/(m(m+3)). Thus X=phi_j/phi_(i+1) belongs to [1,Xmax], Xmax=j(i+3)/((i+1)(j+2)). The left side is at least aX+b/X with a=i(i+1)(j+3)/(j+1), b=j(j+1)(i+3)/(i+1). This expression is decreasing on the stated interval because a Xmax<=b/Xmax. At the endpoint its value is

    i(i+3) [1-2/((j+1)(j+2))] + j(j+3)+2 >= i(i+3)+j(j+3).

This proves (3). Multiply (3) by D_(n-i) D_(n-j) and sum over i,j. After symmetrizing and shifting indices, the resulting inequality is Z_(n-1) H_(n+1)+Z_n^2>=Z_n H_n. In the shifted sum for Z_(n-1)H_(n+1), an additional term with j=-1 can occur; it is nonnegative, so extending the sum in that direction is valid. Together with the preceding nonnegativity this proves (1).

Summing the exact diagonal deletion and all cross moments gives

    2 sum_(i<j) delta_ij = k(k-1)-k(k+1) R_n <= 2 k(r-1)/(n+2).       (4)

In particular, for general source vector a,

    Lambda^2=E_k[S^2-sum alpha_i a_i^2]-2 sum_(i<j) a_i a_j delta_ij. (5)

## 2. Universal high-degree bound

Normalize max a_i=1 (the all-zero side is trivial). At fixed u,k the function a -> E-Lambda is convex and positively homogeneous on the nonnegative orthant: Lambda is a positive scalar times the square root of the Hessian quadratic form of the homogeneous occupation polynomial at the all-one point. Its normalized coordinate coefficient sequences are u_i^(alpha_i-1)/(alpha_i-1)! for alpha_i>=1, zero otherwise, so Agent22's homogeneous Hessian induction (same pinned proof, section 4) proves at most one positive eigenvalue and square-root concavity. Thus it suffices to prove E-Lambda<=1 on binary vectors in the cube [0,1]^r.

For a binary vector with l ones, S counts marked occupations, E>=l. The zero vector is trivial; if l=1 the exact diagonal identity gives Lambda^2=E_k[S(S-1)]>=E(E-1)>=(E-1)^2. For l>=2 the marked extras count is nondecreasing in stochastic order as n grows. Indeed its mass is proportional to C_j D_(n-j), where C,D are the convolution sequences for marked and unmarked coordinates. The ratio of the probabilities at total n+1 and n is nondecreasing in j by log-concavity of D (with the extra right-hand support point); the case with all coordinates marked is deterministic. Therefore

    Lambda^2 >= (n/(n+2)) E(E-1),
    Lambda^2 >= E(E-1)-min(l(l-1),2 k(r-1)/(n+2)).

The second inequality follows from (1), (4), (5) and Jensen. The first implies Lambda>=E-1 for E<=(n+2)/2. The second implies the same for E>=1+2 k(r-1)/(n+2). These ranges overlap whenever n(n+2)>=4k(r-1), in particular when n>=5(r-1). This proves the claimed bound for k>=6r-5. Alternatively, n>=2l(l-1) suffices for a specified binary vector. For r=3 one gets the stronger bound k>=7: l=2 uses n>=4; l=3 has E=k and Lambda^2>=k(k+1)(k-3)/(k-1)>=(k-1)^2 for k>=6. All binary cases therefore hold, and convexity extends to every a.

With max b_j=Bmax, T>=Bmax, Q_2<=Bmax T, T<=k Bmax. Consequently sqrt((T^2-Q_2)/(k(k-1)))>=(T-Bmax)/(k-1). Restoring the scale Amax=max a_i, Lambda>=E-Amax gives

    G <= E T/k - (E-Amax)(T-Bmax)/(k-1) <= Amax Bmax

because (k Amax-E)(k Bmax-T)>=0. This pays every sufficiently high group under only the largest edge requirement.

## 3. Finite coefficientwise reduction

The boundary order k=r has t=r, and alpha=gamma=all ones, so G=(sum a)(sum b)/r<=M directly. The preceding theorem handles r=1,2. For 3<=r<=4 the only remaining orders are 4<=k<=6 when r=3 and 5<=k<=18 when r=4. We give a rational polynomial certificate for these orders, uniform in positive spatial coordinates, all larger side sizes, and all source weights.

Fix k>r and one V occupation as in section 1. Suppose max a=max b=1 by homogeneity; if either is zero the density is trivially nonnegative. Let A=sum a_i and B=sum of the largest r values of b on this face. Then 1<=A,B<=r, T in [1,n+B] and M>=max(1,AB/r). For a fixed aggregate vector d_i>=0 of sum 2n, set N_i=d_i+2 and define integer weights

    w(m)=prod_i binom(N_i,m_i+1) binom(d_i,m_i), 0<=m_i<=d_i,
    W=sum_(sum m_i=n) w(m),
    Sbar=sum_i N_i a_i/2,
    L=sum_(sum m_i=n+1) w(m) [ (sum_i (m_i+1)a_i)^2-sum_i (m_i+1)a_i^2 ].

Here W>0. A sufficient condition for the grouped inequality is, for every d,

    Sbar T/k - sqrt(L/W) sqrt((T^2-Q_2)/(k(k-1))) <= M.      (6)

Indeed the positive part of U_k T-M A_k is at most (k-1)! sum f_alpha (S T-kM)_+. In its square, the product of the positive parts for two complementary splits is bounded by the squared positive part of their average, which is (Sbar T-kM)_+^2. Multiplying the coefficient of prod u_i^d_i by prod N_i! d_i! removes the denominators and gives the weights w. The matching coefficient of k^2 P_(k+1) A_(k-1) (T^2-Q_2)/(k(k-1)) divided by ((k-1)!)^2 is k^2 L (T^2-Q_2)/(k(k-1)). Inequality (6) therefore pays every coefficient of the square of the positive-part bound. Summing and taking square roots pays the original group by AM-GM. This reasoning does not infer a coefficientwise statement from a pointwise one.

Use Q_2<=T and write g(T)=Sbar T/k - sqrt(L/W) sqrt(T(T-1)/(k(k-1))). This function is convex on [1,k]. It is enough to prove the following two inequalities for each d and every normalized a:

    g(n+r/A) <= 1,      g(k) <= A.                            (7)

In fact g(1)<=1; for any B<=r/A convexity covers T<=n+B. For B>=r/A, convexity gives g(n+B)<=AB/r by interpolating between the two displayed bounds, and then g(T)<=AB/r by the bound at T=1. Hence (7) implies (6) for arbitrary b, including zeros.

Since Sbar>=A and Sbar(nA+r)>=kA, the first inequality in (7) is equivalent by squaring to

    k L (nA+r)((n-1)A+r) - (k-1) W [Sbar(nA+r)-kA]^2 >=0.    (8)

The second follows from

    L - W (Sbar-A)^2 >=0.                                    (9)

We reduce the continuum of a to a one-variable family. The normalized occupation coefficient sequence for the Hessian form L is alpha_i! binom(N_i,alpha_i)binom(d_i,alpha_i-1)=(N_i)_alpha_i binom(d_i,alpha_i-1); it is log-concave with interval support. By the same homogeneous Hessian argument as in section 2, sqrt(L) is concave on the nonnegative orthant. On the slice sum a_i=A, 0<=a_i<=1, both expressions on the left of (7) are convex in a. The vertices are exactly vectors consisting of l ones, one fractional coordinate s in [0,1], and the remaining coordinates zero. For 1<=A<=r take 1<=l<=r-1; the all-one vector is included at l=r-1,s=1. Permuting indices, it suffices to enumerate d in partitions inside the ones group and the zeros group and the single fractional coordinate. This proves that the following finite certificate checks the full source cube with max a=1.

## 4. Exact computational certificate and reproducibility

Run the standard-library Python script [critical_rank_small_side_agent40.py](../sims/critical_rank_small_side_agent40.py) as

    python critical_rank_small_side_agent40.py 3 3
    python critical_rank_small_side_agent40.py 4 14

For each r,n,l,d it computes W and the coefficients of L by exact integer convolution of the six sequences for weight, two marked first moments, two factorial second moments, and their cross moment. It computes the polynomials 4 times (8) and 4 times (9) in s, and converts power coefficients c_j to Bernstein coefficients b_i=sum_(j<=i) c_j binom(i,j)/binom(degree,j), using exact fractions. Nonnegative Bernstein coefficients certify the polynomial on the whole closed interval [0,1]. It reports an immediate failure with the entire offending case if any coefficient is negative. All cases passed:

    r=3, n=1..3: 10, 24, 44 cases.
    r=4, n=1..14: 18,55,123,231,389,606,891,1254,1704,2250,2902,3669,4560,5585 cases.

Every case certifies two inequalities; there is no numerical tolerance, sampling, or unverified infinite-tail truncation. For the r=3 range an independent direct bivariate Bernstein expansion on a=(1,x,y), x,y in [0,1], for all ordered d also passed; the published smaller certificate suffices.

On any mixed face of a graph with smaller side <=4, apply the earlier r<=2 proof, the boundary order, the finite certificate, or the universal high-degree bound as appropriate. Face-specific M<=global M by sorting and taking subset prefixes. Thus beta>=2M suffices on every face, including equality; necessity is the balanced-face origin argument in the earlier manuscript. The full infinite series converges locally uniformly and the uniqueness of the signed Levy representation gives ID, as established in that manuscript. The rank-one weighted extension follows by diagonal congruence.

## 5. Remaining obstruction

The two simple aggregate inequalities (7) are sufficient only. Their first inequality is not universally true for r>=5: r=5,n=1, l=4, s=1 and d=(2,0,0,0,0) gives a negative Bernstein endpoint (indeed a negative polynomial value). The source is then all ones, so the exact constant-side theorem still applies. This is an obstruction to this particular coarse aggregate bound, not a counterexample to beta>=2M. The finite-degree reduction remains valid for arbitrary r; improving the finite-order payment or using both side symmetries is the next mathematical task. External priority and independent verification of this new companion remain pending.
