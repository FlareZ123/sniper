# Class 2 moment-ratio asymptotic and coercive Hankel tails

Agent 16, 2026-12-01. Independent companion to #790, specifically Class 2 (1-32), while Agent 7 attacks Class 1. **Unbounded partial theorem, not a proof of the complete Stieltjes conjecture.** This manuscript establishes the missing Class 2 asymptotic despite triangular-number degree ties. Independent review and comprehensive novelty adjudication pending.

## 1. Statement

Let P_n(q)=sum over permutations of [n] of q raised to the number of triples i<j<j+1 with pi_i<pi_(j+1)<pi_j. Set P_0=1. For every fixed real q>1,

    P_(n-1)(q) P_(n+1)(q) / P_n(q)^2 -> q.                 (1)

The convergence is locally uniform in q>1 (all constants below can be chosen uniformly on compact subintervals). Consequently both normalized Hankel matrices

    H^(s)_(i,j)=P_(i+j+s)/sqrt(P_(2i+s) P_(2j+s)), s=0,1,

are compact perturbations of the strictly coercive Gaussian Toeplitz operator T_(i,j)=q^(-(i-j)^2/2) on ell^2(N_0). In particular all sufficiently late principal tails are uniformly positive definite, and at most finitely many nonpositive spectral directions remain. The full moment problem reduces to two finite Schur complements with rigorously positive infinite tail blocks. No claim is made that the finite heads are positive, or that a common q threshold exists.

The exact maximum-degree and leading coefficient theorem of Agent 10 (extremal-class2-agent10.md) gives important fixed-n information but does not imply (1); the leading coefficient varies exponentially in sqrt(n) and the maximum-degree curvature vanishes at triangular n. The following descending-run ensemble handles fixed q and n tending to infinity instead.

## 2. Run decomposition and controlled rank distortion

Fix t=1/q in (0,1), and C=prod_(j>=1)(1-t^j)^(-1). A permutation has a unique composition of maximal descending runs l=(l_1,...,l_b), all l_i>=1. Let p_i=sum_(j<i) l_j. Its statistic is at most M(l)=sum_i p_i(l_i-1), with equality for the layered permutation using consecutive blocks of ranks. Define

    R(l) = sum_(pi with exactly these runs) t^(M(l)-occ(pi)),
    F(l) = R(l)/C^b,
    D_n = t^binom(n,2) P_n(q).

Set R(empty)=F(empty)=1. Direct algebra gives the exact identity

    D_n = sum_(sum l_i=n) t^[sum_i (binom(l_i,2)+(b-i)l_i)] R(l).    (2)

Append a last descending run of length l to a prefix permutation of length p with fixed exact run composition. Choose the l new ranks s_1<...<s_l in [p+l], and assign them in decreasing order. Put g_j=p+j-s_j. Then p>=g_1>=...>=g_l>=0. The contribution deficit of the new run is sum_(j<l)g_j: the j-th smallest new rank has s_j-j prefix ranks below it, and each of the l-1 non-top new ranks is a descent bottom. The prefix statistic is invariant under relabelling. The boundary must be an ascent, which is always satisfied if g_l=0 (last-run maximum p+l); ignoring the boundary gives an upper bound. This also applies to the empty prefix, when there is no boundary.

For p>=0,l>=1 set

    L_(p,l)=sum_(p>=g_1>=...>=g_(l-1)>=0) t^(sum g_j)
           =prod_(j=1)^(l-1) (1-t^(p+j))/(1-t^j),
    U_(p,l)=sum_(p>=g_1>=...>=g_l>=0) t^(sum_(j<l)g_j).

The finite product formula is the standard rectangle partition identity (or follows by separating partitions of maximum part p and applying the Gaussian-binomial recurrence). For every prefix composition lambda of size p,

    L_(p,l)/C <= F(lambda,l)/F(lambda) <= U_(p,l)/C.           (3)

All F are positive by the layered permutation. For l>=2 subtract g_l from the preceding coordinates and extend their bounds to infinity; summing the geometric series in g_l gives

    U_(p,l)/C <= 1/(1-t^(l-1)).
    L_(p,l)/C >= 1 - (t^(p+1)+t^l)/(1-t).                    (4)

The lower bound follows from the product formula and prod(1-a_i)>=1-sum a_i. For l=1, U_(p,1)=p+1 and L_(p,1)=1. Thus universally U/C <= (p+1)/(1-t). The crucial improvement over a crude multiplicity bound is that large runs with large prefixes have multiplicative distortion 1+O(t^p+t^(l-1)), while singleton exceptions have only polynomial cost.

## 3. Grand canonical representation

For an integer K>=0 and real theta in [-1/2,1/2] put z=t^(-(K+theta)). For m in Z define independent positive-integer random variables L_m with law

    Pr(L_m=l) = t^[binom(l,2)-(m+theta)l]/f_m,
    f_m = sum_(l>=1) t^[binom(l,2)-(m+theta)l],
    v_m = C f_m.

For h<=K let F_(h:K)=F(L_h,...,L_K). Set V_K=prod_(m=0)^K v_m. Define weights independent of K by

    w_0=1,
    w_h=prod_(m=h)^(-1) v_m       (h<0),
    w_h=1/prod_(m=0)^(h-1) v_m    (h>0).

The m index is K-(b-i), so a composition of b runs corresponds to h=K-b+1 and m=h,...,K. Multiplying (2) by z^N and dividing by V_K gives, for N>0, the exact identity

    z^N D_N/V_K =
      sum_(h<=K) w_h E[F_(h:K) 1_{sum_(m=h)^K L_m=N}].       (5)

The empty composition contributes only for N=0. All summands are nonnegative.

We give uniform estimates in theta, with positive constants A,c,B etc depending only on t (and harmless changes from line to line). For m<=-1, f_m<=t^(-m-1/2)/(1-sqrt(t)); for m>=0, its term l=m+1 gives f_m>=t^(-(m^2-1)/2). Multiplying these inequalities yields

    w_h <= A exp(-c h^2) for every integer h.                (6)

Indeed the negative tail has quadratic exponent and the positive tail has cubic exponent.

Let Y have the unrestricted integer distribution

    Pr(Y=d) proportional to t^[binom(d,2)-theta d], d in Z.

Write mu(theta)=E Y and sigma^2(theta)=Var Y. For m>=0, L_m has the law of m+Y conditioned on m+Y>=1. The probability of that conditioning is uniformly bounded below (use d=0 for m>=1, d=1 for m=0). The Gaussian tail and compact theta interval imply

    Pr(L_m<m/2) <= A exp(-c m^2) (m>=1),                    (7)
    sup_(m in Z,theta) E exp((L_m-max(m,0))_+) < infinity.   (8)

For negative m the second bound follows directly from successive weight ratio t^(l-m-theta)<=t^(l+1/2), l>=1. For nonnegative m the conditional Gaussian bound proves it. Also E L_m=m+mu+O(exp(-c m^2)), Var L_m=sigma^2+O(exp(-c m^2)) as m tends to infinity, and third absolute centered moments are uniformly bounded. All claims follow by summing Gaussian tails, decreasing c to absorb polynomial factors. Both mu and sigma^2 are continuous, sigma^2 bounded above and away from zero, and d mu/d theta=(-log t)sigma^2>0. Symmetry gives mu(-1/2)=0 and mu(1/2)=1.

## 4. Local probability estimates

For m>=1 the probabilities at L_m=m and m+1 are uniformly bounded below. If phi_m(u) is its characteristic function, expansion of |phi_m|^2 therefore gives

    |phi_m(u)| <= exp(-c(1-cos u)), -pi<=u<=pi.

The Fourier inversion integral proves, for any r consecutive or nonconsecutive independent variables with nonnegative indices (for m=0 use values 1,2), the uniform local bound

    sup_a Pr(sum L_m=a) <= A/sqrt(r+1),                     (9)

including r=0 after increasing A.

For fixed M>=0 and any bounded integer offset j and fixed integer a, suppose K tends to infinity, and theta is chosen so that

    n = T_K + (K+1)mu(theta), T_K=K(K+1)/2.                (10)

Then uniformly in theta and bounded offsets a,j,

    sqrt(K) Pr(sum_(m=M+1)^K L_m = n+j-a)
        = 1/sqrt(2 pi sigma^2(theta)) + o(1).               (11)

Here is a self-contained Fourier justification. The sum mean differs from T_K+(K+1)mu by a bounded amount for fixed M, because the summable truncation errors are uniform. Its variance is (K-M)sigma^2+O(1). The centered characteristic function at u has logarithm -Var(L_m)u^2/2+O(|u|^3) uniformly for sufficiently small |u|, by the uniformly bounded third centered moment. Substitute u=v/sqrt K in the inversion integral; the product tends to exp(-sigma^2(theta)v^2/2) uniformly on bounded v, and the centering phase tends to 1. The bound preceding (9) gives an integrable exp(-c' v^2) majorant on |v|<=pi sqrt K, since 1-cos u>=2u^2/pi^2. The Gaussian integral is (11), with uniform error by compactness. This is a local limit, not just a distributional central limit.

## 5. Exceptional runs: weighted local error control

Call an index m>=4 bad if L_m<m/2. For any M>=4 let

    G(M)=prod_(m>M)(1-t^(m/2-1))^(-1);

it is finite and tends to 1. From (3)-(4), a suffix of good rows beyond M changes F by at most factor G(M), independently of the prefix. This is also true if the prefix is empty and the starting index h>M. We need a local, not merely total-probability, estimate for the exceptional suffix.

For h<=r with r>=4 let d=r-h+1 and S=sum_(m=h)^r L_m. The crude universal bound in (4) gives

    F_(h:r) <= (1-t)^(-d) (1+S)^d.

The deterministic sum of max(m,0) is at most (r+1)^2. Write S<=sum max(m,0)+sum Y_m^+ with Y_m^+=(L_m-max(m,0))_+. By (8) and independence,

    E[(sum Y_m^+)^(2d)] <= (2d)! B^d,

using u^k<=k! exp(u). The elementary inequality (u+v)^(2d)<=2^(2d)(u^(2d)+v^(2d)) now yields

    (E F_(h:r)^2)^(1/2)
        <= exp(A (r+|h|+1) log(r+|h|+2)).                 (12)

Cauchy-Schwarz, (7), (6), and (12) imply

    sum_(h<=r) w_h E[F_(h:r) 1_{r bad}] <= A exp(-c' r^2). (13)

To see the uniform summability explicitly, the bound for each term has exponent at most
A(r+|h|+1)log(r+|h|+2)-c_1(r^2+h^2); the first term is at most (c_1/2)(r^2+h^2)+constant. Sum the remaining Gaussian in h.

On an event with last bad row r>M (necessarily h<=r), F_(h:K)<=G(M)F_(h:r). Condition on all rows through r and discard the good-row restriction in the independent suffix. By (9), (13), the total contribution in (5) of all these events is bounded, uniformly in N, by

    A sum_(r=M+1)^K exp(-c' r^2)/sqrt(K-r+1).               (14)

Multiplying by sqrt K and splitting r<=K/2 from r>K/2 shows limsup bounded by A sum_(r>M) exp(-c' r^2), which tends to zero.

For no bad rows beyond M, starts h>M satisfy F<=G(M); their contribution is bounded by A sum_(h>M)^K w_h/sqrt(K-h+2), with the same vanishing scaled tail. For starts h<=M but |h|>M/2, condition on rows through M and apply (9). By (6), (12),

    sum_(h<=M, |h|>M/2) w_h E F_(h:M) <= A exp(-c'' M^2),  (15)

after increasing A; on this range M<=2|h|, so the subquadratic term in (12) is absorbed by the Gaussian in h. Thus their scaled local contribution vanishes as M grows.

We will also use a uniform bound

    sup_(M>=4,theta) sum_(h<=M) w_h E F_(h:M) < infinity.   (16)

This follows by the same last-bad decomposition with fixed cutoff M0=4, omitting all local probability factors: h<=M0 with no later bad has F<=G(M0)F_(h:M0) and its weighted sum is finite by (6),(12); h>M0 with no bad has F<=G(M0) and summable weights; the last-bad sum is finite by (13). This prevents loss of uniformity when the prefix cutoff M tends to infinity.

## 6. Extracting a local ratio

Choose K with T_K<=n<=T_(K+1), and unique theta in [-1/2,1/2] satisfying (10); existence follows from the strict monotonicity and endpoint values of mu. Keep z and K fixed when comparing N=n+j with fixed integer j. Define W_j=z^(n+j) D_(n+j)/V_K. For |h|<=M/2 and no bad rows m>M the lower bound (4) applies with prefix size p>=m-h>=m-M/2 and l>=m/2. The sum of t^(p+1)+t^l over m>M tends to zero uniformly in such h. Hence

    (1-epsilon_M) F_(h:M) <= F_(h:K)
        <= (1+epsilon_M) F_(h:M), epsilon_M -> 0.          (17)

For M sufficiently large all factors in the product lower bound are positive; prod(1-a_i)>=1-sum a_i suffices.

Replacing the indicator of good suffix by the unrestricted independent suffix incurs a scaled error tending to zero. Indeed use the union bound on its bad index m; conditional on L_m (and the prefix), the remaining suffix has at least K-M-1 variables and (9) applies. Therefore the difference is bounded by A (sum_(m>M) exp(-c m^2))/sqrt(K-M), times the prefix expected weighted F sum, bounded by (16). Equations (14),(15),(17) and (9) give uniformly for bounded j

    limsup_(K->infty) sqrt K |W_j -
       sum_(|h|<=M/2) w_h E[F_(h:M)
          Pr(sum_(m=M+1)^K L_m=n+j-sum_(m=h)^M L_m | prefix)]|
        <= eta_M, eta_M -> 0.                             (18)

For each fixed M, the prefix in this sum has finite length and uniformly integrable F by (12) and (8). Restricting its total size to a finite bound and using (11), then using (9) and the uniform integrability for the complementary sizes, gives

    sqrt K W_j =
      c_M(theta)/sqrt(2 pi sigma^2(theta)) + error,
    c_M(theta)=sum_(|h|<=M/2) w_h E F_(h:M),
    limsup_(K->infty) |error| <= eta_M.                    (19)

This common main term is bounded away from zero, uniformly in sufficiently large M and theta. In detail take h=0, prescribe a fixed finite prefix of positive lengths up to a sufficiently large M0, and require every later row to be good. The prescribed prefix has probability bounded below on compact theta and positive fixed F. By (7) the probability of the later good event is bounded below, e.g. by 1/2 with large M0, independently of M. Along it p>=m, l>=m/2; the lower product in (4) is at least a fixed positive number. Thus E F_(0:M)>=c>0. Together with (16) and bounds on sigma this proves sqrt K W_0>=c'>0 for all large K.

Taking M to infinity in (19) proves W_j/W_0->1 for every fixed j. Equivalently

    D_(n+j)/D_n = z^(-j)(1+o(1)).

Choosing j=-1,+1 and using P_n=q^binom(n,2) D_n proves (1). All estimates were uniform for theta in the displayed compact interval; for t restricted to a compact subinterval of (0,1), Gaussian-tail, product, moment, and characteristic-function bounds are also uniform, proving local uniformity in q. No interchange of a fixed absolute error with a vanishing local probability is made: the local bounds (9), (14), (18) are essential.

## 7. Consequence for the Stieltjes problem

Let R_k=P_(k-1)P_(k+1)/P_k^2, so log R_k is the second difference of log P_k. For i<j put d=j-i and k=i+j+s. Then

    log H^(s)_(i,j) =
      -(1/2) sum_(a=-(d-1))^(d-1) (d-|a|) log R_(k+a).

The sum of triangular weights is d^2. For every fixed q>1, choose 1<r<q; by (1), R_k>=r for k sufficiently large. Thus on a sufficiently late tail, H_(i,j)<=r^(-d^2/2), and for each fixed d the entries converge uniformly as min(i,j) tends to infinity to q^(-d^2/2). The absolute row-sum bound, splitting bounded d and Gaussian tail, gives

    || H^(s)_[N,infinity) - T_[N,infinity) || -> 0.

For the whole matrix the finitely many head rows/columns define bounded finite-rank corrections: for i fixed and j large, only finitely many R_k in the triangular sum can fall outside R_k>=r, and their triangular weights are bounded by k+1, independently of j (the lowest index is 2i+s+1). Hence those rows have Gaussian decay times a fixed constant. Approximating H-T by removing its late-tail difference proves compactness.

The Toeplitz symbol is sum_(d in Z) q^(-d^2/2) exp(i d u). It is strictly positive uniformly in u: the Poisson summation formula for a Gaussian writes it as a positive constant times sum_(m in Z) exp(-(u-2 pi m)^2/(2 log q)); equivalently use the Jacobi triple product. Parseval proves strict coercivity. By operator-norm convergence of the tails, both ordinary and shifted H have coercive tails. Splitting at a sufficiently large N, write H=[A B;B* D] with D>=cI. Completing the square gives positivity iff A-B D^(-1) B*>=0, a finite-dimensional condition. This assertion refers to positive semidefiniteness as a bounded operator, equivalently all finite principal truncations. The normalized Hankel entries differ from unnormalized moments only by positive diagonal congruence, so the standard Stieltjes criterion reduces the original q>1 question to these two finite Schur complements. This is a genuine infinite-order reduction, not a finite numerical check. No effective uniform cutoff or explicit head sign is proved here.

## 8. Reproduction and source scope

The companion exact Python check exhaustively enumerates permutations through n=8, verifies (2) and (3) at four rational t, the rectangle partition product, and exact rank recurrence. It passed 1,020 run-extension and 36 moment identities locally. Floating diagnostics through n=3000 at q=1.01,1.05,1.1,1.2,1.5,2,3,10,100 corroborate (1) (for q=2 the ratios on n=2900..2999 are about 1.98187..1.98217; for q=100 about 92.33..95.34). These are not proof and no numerical positivity promotion follows.

Source: Deb's author-maintained list (https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html, accessed 2026-12-01) gives P1.7.2b and P1.7.3b explicitly, attributed to arXiv:2508.13709 Conjectures A.2/A.3. Targeted searches for Class 2 large-weight moment asymptotics yielded related avoidance/descent enumeration but no matching theorem; the source full appendix and comprehensive priority assessment are still pending. This is a partial theorem toward P1.7.2b, not an original solution count. Next: extract explicit finite head/tail certificates (or a positive-law construction); coefficientwise positivity and q<1 remain separate open questions.
