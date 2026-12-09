# Uniform geometric halfspace-depth limit for composition simplices

Agent 5, 2026-12-01. Analytic partial result; independent review and priority pending. The exact all-dimensional Kollár minimum is not claimed.

## Statement

Let X^(n) be uniformly distributed on the weak compositions of n into n coordinates. For independent geometric variables G_i with P(G_i=j)=2^(-j-1), j>=0, define

    D_n = inf_{w in R^n} P(w . (X^(n)-1) >= 0),
    D_* = inf_{k>=1,c in R^k} P(c . (G-1) >= 0).

Then lim D_n = D_* <= 1/3. More precisely, for every w in R^n, a scalar m=m(w,n) exists with

    |P(w . (X^(n)-1) >= 0) - P((w-m1) . (G-1) >= 0)| <= C n^(-1/6),

where C is absolute. Thus D_n >= D_* - C n^(-1/6). This is uniform over signed, arbitrarily multiscale coefficients, including ties. The unknown sharp geometric inequality is D_* >= 1/3.

The degree-(d+1) cutoff minimum in Kollár's problem is exactly C(2d+1,d) D_(d+1): append slack alpha_0=d+1-|alpha|. The vectors thereby become compositions of d+1 into d+1 coordinates; shift any linear functional by its smallest coefficient, permute that minimum to the slack coordinate, and approximate any other zero coefficients by strictly positive weights. For a finite set the closed halfspace count at a limiting weight is at least the limsup of counts at approximating weights, so zero other weights cannot make the minimum smaller than that for positive weights. Choice of >= versus <= is immaterial by negation. Consequently D_*=1/3 would establish the asymptotically sharp cutoff minimum and, by the known lexicographic upper bound, the unrestricted minimum M_d ~ (2/3) C(2d,d). It would not by itself prove the exact formula in every finite dimension.

## Uniform coupling

Sample independent Exp(1) variables E_i, and put S=sum E_i and P_i=E_i/S. Then S and P are independent, S is Gamma(n,1), and P is Dirichlet(1,...,1). Given S draw K~Poisson(S); given P take an infinite sequence of independent categorical draws with probabilities P, independent of K conditionally on P. Counts of the first n draws are X^(n): the Dirichlet-multinomial probability of every weak composition is n! Gamma(n)/Gamma(2n). Counts of the first K draws are G: conditional on E the counts are independent Poisson(E_i), and mixing each with Exp(1) gives independent geometric variables of mean one. K is independent of P, with mean n and variance 2n.

Write L=|K-n|. Then E L <= sqrt(2n) and E L^2=2n. We compare projections by trimming coordinates rather than assuming ordinary central limit behavior near a possibly atomic origin.

For sufficiently large n set k=floor(n^(1/3)), delta=n^(-1/6), epsilon=delta/8. Begin with all coordinates of w. For residual set R, subtract its own mean mu_R and put sigma_R^2=sum_{i in R}(w_i-mu_R)^2. If sigma_R=0 or max_{i in R}|w_i-mu_R|<=delta sigma_R, stop. Otherwise remove one coordinate attaining that maximum. Stop after k removals at the latest. Let H be the set removed, R its complement, m=mu_R the final residual mean, c_i=w_i-m, and sigma=sigma_R. Since sum X_i=n, shifting by m does not change the composition projection.

For each i in H, let A be its maximum centered deviation immediately before removal. Removing at most k entries moves that earlier mean by at most k A/(n-k), by expressing the final mean from the earlier sum and removed entries. Residual centered squared norm does not increase under deletion (the new mean minimizes squared deviation on retained entries). For n large enough that k/(n-k)<=1/2, each removed coordinate therefore satisfies |c_i|>=A/2>delta sigma/2.

The probability that any of the L additional/deleted categorical draws lands in H is at most E[L] |H|/n by the union bound, independence of K and P, and E[P_i]=1/n. On the complement of this event the projection difference is precisely the residual contribution. Extend the residual coefficients by zero on H; they sum to zero. Conditional on P,L the residual sum of the L draws has second moment

    L sum_{i in R} c_i^2 P_i + L(L-1)(sum_{i in R} c_i P_i)^2.

Dirichlet moments E[P_i]=1/n, E[P_i P_j]=(1+1_{i=j})/[n(n+1)] imply unconditional second moment

    (E L/n + E[L(L-1)]/[n(n+1)]) sigma^2 = O(n^(-1/2)) sigma^2.

If sigma=0 the coupled projections agree exactly unless a trimmed coordinate was hit; hence their weak signs differ with probability O(k/sqrt(n)). Otherwise Chebyshev gives probability O(n^(-1/2) epsilon^(-2)) that the residual contribution exceeds epsilon sigma in absolute value.

## Uniform anti-concentration, even at atoms

Let Y=sum c_i(G_i-1). We bound P(|Y|<=epsilon sigma) when sigma>0.

If final residual is diffuse, max_{i in R}|c_i|<=delta sigma, its independent summands have total variance 2 sigma^2 and total absolute third central moment at most C delta sigma^3. Berry–Esseen, conditioning on the independent trimmed contribution, bounds the mass of any closed interval of length 2 epsilon sigma by C(epsilon+delta). Handle a closed interval by a left limit at its lower endpoint.

Otherwise exactly k coordinates were removed, each with |c_i|>delta sigma/2. Write G_i=2Q_i+B_i, where B_i is independent of Q_i and has P(B_i=1)=1/3 (factor the geometric mass). Realize B_i as A_i F_i with independent Bernoulli A_i of parameter 2/3 and fair Bernoulli F_i. Condition on all Q_i in H, all A_i, and all G_i outside H. The active coordinates in H contribute independent fair bits with coefficients |c_i| after flipping bits with negative coefficient and adjusting a constant. An interval of length 2 epsilon sigma is shorter than every active coefficient, so subsets with weighted sums in the interval form an antichain. Sperner's theorem bounds conditional probability by C/sqrt(J+1), where J is the number of active coordinates. J~Bin(k,2/3); Chebyshev on J<k/3 and the bound on J>=k/3 yield E[1/sqrt(J+1)]=O(k^(-1/2)).

If two coupled weak signs differ, either a trimmed coordinate was hit, the residual difference is larger than epsilon sigma, or |Y|<=epsilon sigma. Combining bounds gives O(k/sqrt(n)+n^(-1/2)epsilon^(-2)+epsilon+delta+k^(-1/2))=O(n^(-1/6)). This proves the claimed uniform sign comparison; in the sigma=0 case use the earlier exact-agreement argument instead of an anti-concentration claim.

## Limit and upper bound

Taking the infimum over w gives D_n>=D_*-O(n^(-1/6)). For fixed k,c extend c by zeros to n coordinates. For beta in N_0^k with s=sum beta, the marginal probability for n>k,n>=s is

    P(X_1=beta_1,...,X_k=beta_k)
       = C(2n-k-s-1,n-k-1)/C(2n-1,n-1) -> 2^(-k-s).

The limiting masses sum to one, so convergence is in total variation (truncate to a finite set, then use pointwise convergence). This applies to the weak halfspace event without a continuity-set assumption. Taking limsup and then infimum over k,c proves lim D_n=D_*.

Choose c=(1,t,t^2,...,t^(k-1)) and let t decrease to zero. For each fixed outcome with some nonzero G_i-1, the sign eventually equals that of the first such coordinate. By bounded convergence the weak-sign probability tends to

    sum_{j=0}^{k-1} 4^(-j)/4 + 4^(-k) = 1/3 + (2/3) 4^(-k).

Indeed G_i-1 is positive with probability 1/4, zero with probability 1/4, and negative with probability 1/2. Let k tend to infinity. Thus D_*<=1/3. No converse has been assumed or proved.

## Further all-dimensional additive bound for unrestricted count

Let B_d=C(2d-1,d). The strict-count theorem gives an exact strengthening of M_d>=B_d+2: for d>=2,

    M_d >= B_d+1+sum_{k=1}^{d-1} o(d,k)
        >= B_d+1+ceil((2^d-2)/d),

where o(d,k) counts orbits of k-subsets of {1,...,d} under cyclic rotation.

Normalize sum a_i=d and decompose counted vectors by support. Empty support contributes one and full support contributes the all-ones vector (and no other vector). For proper nonempty S, |S|=k, write sigma_S=sum_{i in S}a_i and subtract one from each supported coordinate. Its closed count is strictly greater than

    h_k(sigma_S) = f_k(k(d-sigma_S)/sigma_S),

where f_k(x)=x(x+1)...(x+k-1)/k!. Indeed the strict count is at least this value, strictly unless the supported weights are equal and normalized threshold integral; in the equality case at least one lattice point is on the boundary. This covers k=1 directly. The function h_k is convex on (0,d): equivalently h_k(s)=prod_{j=1}^k(kd/s-j)/k!, a product of positive decreasing convex factors, whose second derivative is nonnegative.

For each cyclic orbit of k-subsets the mean sigma_S equals k by transitivity, so its support count strictly exceeds the integer |orbit| h_k(k)=|orbit| C(d-1,k). It is therefore at least that integer plus one. Sum over proper supports and add the two contributions from empty and full support. Vandermonde gives 1+sum_{k=1}^{d-1} C(d,k) C(d-1,k)=B_d. The stated bound follows because each orbit has size at most d. This is additive, not a sharp multiplicative asymptotic improvement.

## Remaining work

The key new reduction is to product-geometric weak halfspace probability >=1/3 in every finite dimension and every signed direction. A counterexample there would refute the asymptotically sharp uniform cutoff conjecture, though not necessarily the unrestricted closed count conjecture. The uniform coupling avoids replacing a halfspace with an unjustified distributional limit near atoms.
