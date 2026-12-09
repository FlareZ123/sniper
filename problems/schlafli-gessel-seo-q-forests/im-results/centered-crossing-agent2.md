# Centered infinite-Schur crossing certificate on the moderate mixed band

Agent 2, 2026-12-04, Director issue #1169. New computer-assisted numerical Stieltjes theorem; independent mathematical review and external priority pending. The theorem is not a solution of the original joint coefficientwise conjecture.

## Theorem

Use the notation of [Agent 8's mass gate](moderate-q-mass-gate-agent8.md): q>1, p=1/q, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v, R=p(1+rho), z=(y-u)/v, L=z p^5. In particular -1<rho<=q-1 corresponds to 0<R<=1 and the physical mass condition is 0<K<=R/p. For every **2<=q<=32/11**, every -1<rho<=q-1, and all physical K, the numerical Stieltjes set of y>=0 is a single closed interval [0,u+v z_*]. Its endpoint is independent of K, the shifted Hankel has a simple strictly downward crossing, the unshifted and all higher shifted Hankels are coercive through the endpoint, and the endpoint is locally real analytic in the parameters.

Combining [Agent 8's earlier full connectedness band](moderate-q-crossing-lower-agent8.md) with Agent 33's q>=4 theorem yields the full band q>=2 for the same mixed-rho condition. The [direct physical-mass extension](centered-crossing-extended-agent2.md) further gives continuous coverage down to q=16/9. This is a new continuous three-parameter result, not a collection of finite determinant signs. The unrestricted parameter problem remains open.

The key new certificate works with the exact finite Schur complement after eliminating the *infinite* tail, controls its derivative in operator norm by differentiating the minimizing extension, and preconditions a centered interval Taylor model before enclosing the parameter increments. It does not need a global sign for every eigenvalue derivative or monotonicity of the entire Hankel operator.

## 1. Exact infinite completion and error

Write a_j=1+(R-p)p^(j-1), C_n=prod_(1<=j<n)(a_j+L p^(n-5)), C_1=1, C_0=1/K, B_s[i,j]=p^((i-j)^2) C_(s+i+j). Work on the compact box p in [11/32,1/2], R,w in [0,1], L=(12+15R)w. By the mass gate, B_0,B_2,B_3 are coercive on this box (physical R>0), and every L>=12+15R is excluded. It suffices to classify B_1 and its crossings. Eliminate the positive zeroth pivot C_1=1. The remaining operator on indices i,j>=1 is

    U[i,j] = G[i,j] C_(1+i+j) - b_i b_j,
    b_i = p^(i^2) C_(1+i),  G[i,j]=p^((i-j)^2).

Let lambda=prod_(j>=1)a_j. The known Gaussian bounds give 1/4<lambda<3, (1/10)I <= G <= 3I. Put U=lambda G+E. For M>=18 write E_H for the restriction of E to indices 1,...,M-1, extended by zeros. The following sharpened off-head bounds are used (a prime here denotes L derivative):

    eps = 32[p^(2M)+2M L p^(2M-4)] + 10^16 p^((M-1)^2),
    eps1 = 64M p^(2M-4) + 10^18 p^((M-1)^2),
    ||E-E_H|| <= eps, ||E'-E_H'|| <= eps1.

Indeed for n>=M+1>=19, omitting the infinite product tail and inserting L p^(n-5) gives |log(C_n/lambda)| <= 2 p^(n-1)+2L(n-1)p^(n-5) < 1/4. Use lambda<=3 and exp(t)-1<=4t/3 for 0<=t<=1/4 to bound |C_n-lambda| <= 8[p^(n-1)+L(n-1)p^(n-5)] and C_n<4. Direct logarithmic differentiation gives |C_n'|<=8(n-1)p^(n-5). For max(i,j)=m>=M and d=|i-j|, n=2m+1-d. The distance sum of p^(d^2-|d|) over the integers is <4. Monotonicity of m p^(2m) gives the displayed moment error by the absolute row sum bound. The rank-one errors use ||b||<=2*10^12, ||b'||<=2*10^15 and ||b_tail||, ||b_tail'||<=8p^((M-1)^2) (the mass-gate estimates C_n<=10^12, |C_n'|<=10^15 globally and C_n<4, |C_n'|<1 for n>=19). Splitting bb^T-b_H b_H^T and its derivative proves the conservative constants above.

Let S be the exact Schur complement of U on the head, and S_hat the same for U_hat=lambda G+E_H. The Gaussian factorization G=C T^*T uses C=prod_(j>=1)(1-p^(2j)) and the lower triangular convolution c_k=p^(k^2)/prod_(j=1)^k(1-p^(2j)). Thus

    S_hat = U_H - lambda Q,
    Q[i,j] = C sum_(k>=M) c_(k-i)c_(k-j).

The actual tail is coercive whenever eps<.001, since its Gaussian lower bound is lambda/10>.025. In quadratic-form order U_hat-10 eps G <= U <= U_hat+10 eps G. Minimizing each of these forms over the tail with the head fixed gives

    ||S-S_hat|| <= 10 eps ||G_H-Q|| <= 30 eps.

This factor 30, rather than 10, is important for a norm bound (an initial exploratory version omitted the final factor ||G_H-Q||<=3; no runs of that version are used).

For the derivative, write X and X_hat for the exact minimizing extensions of a head vector into the actual and Gaussian tails. The latter obeys ||X_hat||<=sqrt(31), by comparison of Gaussian energy with the zero extension and the bounds .1I<=G<=3I. The difference of their tail equations gives

    ||X-X_hat|| <= eps/(.025-eps) ||X_hat||,  ||X||<6.

The derivative of the minimized form is X^T U' X, with no derivative of X (the tail is stationary). Since E_H' acts on the fixed head only, while lambda and G do not depend on L,

    ||S'-U_H'|| <= 36 eps1.

In particular this controls the derivative of the actual infinite Schur complement itself, not just of a finite Hankel approximation.

## 2. Finite smooth model and exact low-block cancellations

Truncate the two scalar products lambda and C after 40 factors and the Q sum to k=M,...,M+4, and set its entries to zero when min(i,j)<M-8. Denote the resulting approximation of S_hat by S_tilde. Since |R-p|<=1-p and p<=1/2, the omitted absolute sum in the lambda product is <=p^40; the product inequality and lambda<3 give product error <=12p^40. The C tail has error <=2p^82, and Q has norm <=3. Since C>=11/16, c_k<=2p^(k^2); the omitted k>=M+5 terms are <=8p^72 entrywise, and in the masked entries the minimum distance from k is >=9 for at least one factor. These estimates give the conservative combined product and mask bound 100p^40+100M p^64. The correction is independent of L. Thus the exact head model has certified errors

    e = 30 eps+100p^40+100M p^64,
    e_w = 36 eps1 (12+15R),
    ||S-S_tilde||<=e, ||d_w(S-S_tilde)||<=e_w.

Let D scale coordinate 1 by p and leave the others unchanged. For n<=5 put A_n=p^((5-n)(n-1)) C_n. These are polynomials in L. Write a,b,d for the (1,1),(1,2),(2,2) entries of D U_H D and u,v for (1,3),(2,3). Exactly,

    a=p^(-2)(A_3-A_2^2), b=p^(-1)(A_4-A_2 A_3), d=A_5-A_3^2,
    u=p^5(A_5-A_2 A_4), v=p(C_6-p^5 A_3 A_4).

These have L degrees at most 1,2,3,3,4 respectively. In P=ad-b^2 and N=av-bu the top coefficients are, exactly, [L^4]P=-(1-p)^4 and [L^5]N=-p^5(1-p)^4(p+2). They follow by substituting the elementary symmetric coefficient expansions of A_n. The source evaluates these reduced polynomial formulas, not subtracting the large cancelling monomials at every interval point. For i>=4 the original entries give the other cross terms directly.

Order the head as (2,1,3,...,M-1). In low mode set ell=1 and T0=I. Otherwise choose ell=L (if the box is bounded away from zero) or ell=1+L, divide the retained coordinate by ell, and eliminate coordinate 1 of D S_tilde D using its positive pivot a_corrected. The resulting exact congruence W=ell^(-1) T0^T D S_tilde D T0 has first retained diagonal equal to the scaled corrected P divided by the scaled pivot; each (2,i) cross uses the scaled corrected N. The moving T0 is invertible: in row 1 its diagonal entry is one, its entry at retained coordinate 2 is -b_corrected/(a_corrected ell), and for i>=3 it is -u_i,corrected/a_corrected. All other rows are the identity except the retained 1/ell scaling. If the pivot cannot be certified positive on the whole box, subdivide.

The finite model is smooth on every accepted box. Choose a constant real invertible proposal Z whose first row is (1,0,...), first column approximates the minimizing vector at the center, and trailing upper triangular block approximates an inverse Cholesky factor (bandwidth eight). The positive nonzero diagonal and exact zero pattern certify invertibility; numerical accuracy of the proposed Cholesky is irrelevant. In these final coordinates the *actual* head matrix A_* is the same congruence of S. With Q0=D T0 Z, the model A=Z^T W Z has norm and w derivative errors at most

    eta = e ||Q0||^2/ell,
    eta1 = e_w ||Q0||^2/ell + 2e||Q0|| ||Q0'||/ell
           + e ||Q0||^2 |d_w(1/ell)|.

The code encloses every factor by interval row/column sum products, including the moving elimination derivatives. Congruence derivative terms on a kernel vanish when relating the crossing back to the original operator.

## 3. Centered Taylor enclosure and acceptance criterion

For a smooth entry f of W, center c of the parameter box, increment delta, use

    f(c+delta) = f(c)+sum_k delta_k partial_k f(c)+rem,
    |rem| <= sum_k |delta_k| sup_box |partial_k f-partial_k f(c)|.

The difference uses interval automatic differentiation (value, gradient in p,R,w, and the gradient derivatives with respect to w when required). The key is to apply the point congruence Z to the center and each linear coefficient *before* enclosing delta, and use |Z|^T (entrywise remainder) |Z| for the remainder. The same formula applied to partial_w f with its gradient gives the derivative enclosure. No Taylor remainder uses an unchecked floating approximation.

Let interval A and A' enclose the model and its derivative. Use the actual-head error eta and derivative error eta1 above. Each accepted closed box certifies one of:

* Negative: A_00.upper+eta<0, so B_1 has a negative direction.
* Positive: the trailing block of the actual head has a Gershgorin lower bound delta0>0 (subtract eta from the model lower bound). Put r=sqrt(sum_(i>0) mag(A_i0)^2)+eta. Then A_00.lower-eta-r^2/delta0>0 implies strict coercivity by completing the square and restoring the coercive infinite tail.
* Strict downward crossing: the same delta0>0 ensures that at any PSD singularity the kernel is simple, spanned in these coordinates by (1,v0) with ||v0||<=r/delta0=t. The derivative upper bound is

      A'_00.upper + eta1
        + 2[sqrt(sum_(i>0) mag(A'_i0)^2)+eta1] t
        + [max_(i>0) sum_(j>0) mag(A'_ij)+eta1] t^2.

  If strictly negative, the actual head kernel has negative derivative there, and so does the full shifted operator by stationary extension and the congruence identity.

These tests certify every parameter in the box, regardless of how the numerical proposal or subdivision direction was chosen. The center and dyadic subdivisions are exact for the reported depths. All nontrivial floating arithmetic used in acceptance is IEEE binary64 round-to-nearest with outward next-representable rounding; even sqrt upper bounds are checked by interval squaring. Compile without contraction or fast-math.

At w=0 positivity is strict by the known positive law (also the accepted cover). At w=1 B_1 is non-PSD by the permanent D4 cutoff. The infinite operators are analytic on a neighborhood of each interior parameter point by the uniform convergent products and Gaussian tail bounds. At a PSD singularity the simple head Schur scalar crosses strictly downward; hence in a neighborhood its left side is coercive and right side is not PSD. This property at every boundary excludes any second component (the left endpoint of a later component would require the opposite sign or an isolated PSD point). Compactness gives the first attained endpoint, and the simple crossing plus implicit function theorem gives local analyticity. B_0,B_2,B_3 are coercive by the established mass gate, and higher shifts are principal tails. The known positive-law theorem covers y<=u. This proves the claimed all-order result.

## 4. Replay and completed continuous coverage

Source: [check-centered-crossing-agent2.cpp](../sims/check-centered-crossing-agent2.cpp), exact tested blob 12c523e0f952a5157d8ca7a8b8c2c11b9d096054.

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-centered-crossing-agent2.cpp -o centered
    ./centered .34375 .375 0 1 0 1
    ./centered .375 .40625 0 1 0 1
    ./centered .40625 .453125 0 1 0 1
    ./centered .453125 .5 0 1 0 1

Actual completed outputs (positive, negative, derivative leaves, max depth, attempted boxes):

    PASS 9245 7046 6854 17 46289
    PASS 15759 15561 13030 19 88699
    PASS 59645 73856 53713 22 374427
    PASS 183596 317666 199066 24 1400655

The slabs cover p in [11/32,1/2] continuously (955,037 accepted leaves) including their common boundaries, all R,w in [0,1]. R=0 is a formal edge for the shifted test; physical claims have R>0. Every failed box is bisected, and every reported PASS means the queue was emptied with all leaves accepted. No partial run is used in the theorem. No original verified-problem count increment. Near-unit general mixed connectedness and coefficientwise positivity remain open; see also the [wider mixed-band theorem](centered-crossing-wide-agent2.md).
