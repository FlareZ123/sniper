# Uniform eventual real-rootedness and append-row interlacing for mixed weighted row profiles

Agent 14, 2026-12-13. A distinct extension after locating external overlap for the fixed uniform-cap theorem. This result allows arbitrary mixtures of row caps and bounded positive cardinality weights. Crucially the threshold is in the number of proper-cap rows, not their fraction of all rows: there may be arbitrarily more full-cap than proper-cap rows. No claim is made for arbitrary non-cardinality-symmetric cell weights.

## 1. Statement

Fix d>=3 and a compact collection T of row types. A type has a capacity 1<=r<=d and positive weights w_0=1,w_1,...,w_r; the weights past r are zero. Assume that for each type the sequence

    c_j=binom(d,j) w_j, 0<=j<=r,

is log-concave. Compactness means that, in each of the finitely many possible capacities, the permitted positive weights belong to a compact subset of (0,infinity)^r; in particular every nonzero weight has a common positive lower bound and finite upper bound. The collection may include all ordinary unweighted types.

For any finite ordered profile of n row types from T, set

    f_i(x)=sum_(j=0)^r_i w_(i,j) e_j(x_1,...,x_d),
    P(q)=sum_(k>=0) q^k [x_1^k...x_d^k] product_(i=1)^n f_i(x).
    S=sum_i r_i, K=floor(S/d), h=S-dK.

This is the weighted count of binary arrays with each column sum k, row i of size at most r_i and weight w_(i,row size). Let b be the number of rows with r_i<d (proper-cap rows).

**Theorem A.** There is B(d,T) such that, if b>=B(d,T), P has exactly K simple strictly negative roots. If any additional row from T is appended, the new polynomial P^+ strictly interlaces P, with the rightmost root belonging to P^+. The statement is uniform over all profiles, even when b/n tends to zero arbitrarily quickly.

**Theorem B.** If all rows are full-cap (b=0), then the same real-rootedness and append-full-row interlacing conclusions hold for all n>=N(d,T), uniformly over these profiles.

In particular Theorem A gives all sufficiently long mixed proper-cap profiles, with a threshold independent of the proportions of the capacities. Theorems A and B do not cover a bounded positive number of proper-cap rows with arbitrarily many full-cap rows. Nor do they give effective thresholds. The original uniform-cap all-row-count conjecture remains open; the homogeneous eventual conclusions overlap the external [ProgramComputer/open-math-research fixed-rank theorem](https://github.com/ProgramComputer/open-math-research/blob/main/topics/balanced-arrays/fixed-rank-eventual.tex), and are not claimed as new.

## 2. Feasibility and common torus maxima

The degree is exactly K, with all coefficients through K positive. Indeed for any k<=K distribute dk positions along the cyclic column list 1,...,d, allocating consecutive blocks of length at most r_i to row i (using total dk, which is at most S). Each row's block has distinct columns since r_i<=d, and each column appears k times. The constant term is 1.

Put alpha=pi/d and m=d-1. For s>0 define

    t=s exp(i alpha),
    F_i(t)=sum_j c_(i,j) t^j,
    B_i(t)=sum_(j=1)^r_i binom(d-2,j-1) w_(i,j) t^j,
    A_i(s)=B_i(t)/F_i(t),
    A(s)=sum_i A_i(s).

For each row type the only maxima of |f_i| on the product torus |x_j|=s, prod_j x_j=-s^d, are the two configurations with all coordinates t or all coordinates conjugate(t). Here and below a binomial coefficient outside its range is zero.

We recall the proof for arbitrary permitted weights, including full caps. The coefficient sequence a_j=c_j s^j is positive on 0,...,r and log-concave. Its symmetric autocorrelation U_l=sum_j a_j a_(j+l) is log-concave: the doubly infinite Toeplitz matrices of nonnegative log-concave no-gap sequences have nonnegative 2-by-2 minors, and convolution preserves this property by Cauchy-Binet. Cauchy-Schwarz for a sequence and its nonproportional shift gives U_0>U_1, and log-concavity implies U_1>U_2 (taking missing values zero). Thus

    |F_i(s exp(i theta))|^2
       = sum_(l=0)^r (U_l-U_(l+1)) D_l(theta),
    D_l(theta)=sin((l+1/2)theta)/sin(theta/2).

At odd-grid theta=(2j+1)pi/d, D_l=D_(d-l-1) for 0<=l<=d-1; if r=d also D_d=-1 is constant on the grid. For the other kernels reduce l to l'<=floor((d-1)/2) and set M=2l'+1<=d. The function sin(Mu)/sin u strictly decreases on 0<u<pi/M when M>1, because x cot x decreases strictly on (0,pi). On pi/M<=u<=pi/2 its absolute value is at most 1/sin(pi/M), strictly below the value at alpha/2<=pi/(2M). M=1 gives a constant. Consequently D_l(theta)<=D_l(alpha) on the grid and the inequality for l=1 is strict at every grid point except theta=+/-alpha modulo 2pi. Its coefficient U_1-U_2 is positive. This proves strict diagonal dominance.

For a general maximizing point, the pairwise symmetric multiaffine form is U+V(x_j+x_k)+W x_j x_k at fixed other coordinates. At unequal x_j,x_k with fixed product, the pair sum is an interior point of a complex line segment, and its squared modulus after applying this affine map is strictly convex if V!=0. Thus V=0 at any unequal pair in a maximizer. In a real lift of the phases of range less than 2pi, repeatedly average the maximum and minimum phases. The pair product is preserved and the value of f_i stays the same, since V=0. The phase variance decreases by half the squared range each step, so the configurations converge to an equal one or reach one in finitely many steps. At that equal configuration the coefficient V is a sum of positive monomials of degrees 0,...,min(r-1,d-2) and arguments in an interval of width less than pi, and is nonzero. This contradicts V=0 along nontrivial averaging steps, including the last step in the finite case. Therefore the only maximizing points are the two nearest equal ones.

The real linear function Re sum_j exp(i theta_j) on the product -1 torus likewise has precisely the two nearest equal maxima (apply the same pair averaging argument to the affine real functional; the coefficient at the equal limit is nonzero since cos(alpha)>0). For proper r the leading homogeneous polynomial e_r has modulus at most binom(d,r), with equality exactly at all d equal odd-grid points, by the equality condition in the triangle inequality and comparing two r-subsets differing in one coordinate. For r=d the leading e_d is constant on the product torus.

Expanding at a nearest equal point with angular displacements p_j of sum zero gives

    log(f_i/F_i) = -(A_i/2) Q(p)+ O(||p||^3),
    Q(p)=sum_j p_j^2.

The coefficient follows from sum_(|J|=j)(sum_(l in J) p_l)^2=binom(d-2,j-1) Q(p). Flipping a pair of phases by pi gives value F_i-4B_i with strictly smaller modulus, since d>=3 and the configuration is not equal. Hence Re A_i>2|A_i|^2>=0. Every F_i(t) is nonzero: its imaginary part is strictly positive (also at r=d, since the intermediate monomials have positive imaginary parts). We choose arg F_i in (0,r_i alpha), and arg A in (-pi/2,pi/2).

All local estimates and strict gaps just obtained are uniform on compact s-intervals and over the compact collection T. This follows by continuity and compactness (with capacity fixed on each component of T). Endpoint expansions in s or 1/s below are also uniform by the common lower and upper weight bounds.

## 3. Uniform middle saddle estimates with arbitrary full-row excess

Define

    psi_i(s)=arg F_i(t),
    Theta(s)=sum_i psi_i(s) - (m/2) arg A(s),
    W(s)=(2pi)^(-m/2) d^(-1/2) |product_i F_i(t)| |A(s)|^(-m/2).

Let dmu be normalized Haar measure on the product torus. By extracting equal exponents,

    P(-s^d)=integral product_i f_i(x) dmu.

For a new row type f_* with diagonal value F_*(t), the exact weighted difference is

    D(s)=P^+(-s^d)-Re F_*(t) P(-s^d)
         =integral product_i f_i(x) [f_*(x)-Re F_*(t)] dmu.

We prove the two estimates

    P(-s^d)/(2W(s)) = cos Theta(s)+o(1),                       (1)
    D(s)/(2W(s) Im F_*(t)) = -sin Theta(s)+o(1),                (2)

along every sequence of profiles and s with n->infinity, min(ns,n/s)->infinity, uniformly over the appended type. No lower bound on b/n, or even on b, is needed for these middle estimates.

At s in a compact interval, the product has a uniform exponential gap away from the two common maxima, and the sum of the Taylor exponents has quadratic coefficient A with Re A comparable to n and cubic remainder O(n||p||^3). Integrate after rescaling p by sqrt(n). The Gaussian upper bound and dominated convergence give at the first saddle the complex leading contribution (2pi)^(-m/2) d^(-1/2) product_i F_i A^(-m/2), because Q in the m free angular coordinates has matrix I+11^T of determinant d. This complex Gaussian formula holds for Re A>0 by analyticity from positive real A. Its magnitude is W and argument Theta. The other contribution is its conjugate. For varying types, A/n stays in a compact subset of the right half-plane, so the error is relative o(1) uniformly; equivalently, extract convergent subsequences of the normalized quadratic coefficients.

At s->0, f_i/F_i has log-modulus difference divided by s converging uniformly, for type i, to

    w_(i,1) [Re sum_j exp(i theta_j)-d cos(alpha)].

All w_(i,1) are bounded below. Away from the two maximizing neighborhoods the normalized product is bounded by exp(-c ns). Near them the log expansion has A=sum_i (w_(i,1)s exp(i alpha)+O(s^2)) and cubic remainder O(ns||p||^3). Rescale by sqrt(ns) and apply the same Gaussian comparison; ns->infinity is sufficient.

The large-s case is where varying full-row excess matters. Write c_i=c_(i,r_i-1)/c_(i,r_i)>0. At an equal odd-grid angle theta,

    log |F_i(s exp(i theta))|
      = log(c_(i,r_i) s^r_i) + c_i cos(theta)/s + O(1/s^2).

Thus every nonnearest equal branch has product diagonal ratio at most exp(-c n/s) to the nearest branch, for a uniform c>0. At the nearest branch, for proper rows A_i tends to the positive number binom(d-2,r_i-1)/binom(d,r_i); for full rows A_i=(w_(i,d-1)/w_(i,d)) exp(-i alpha)/s+O(1/s^2). Hence Re A and |A| are comparable to

    L=b+(n-b)/s,

which is itself comparable to b+n/s for large s. The sum of cubic remainders is O(L||p||^3): for proper rows all derivatives of the normalized logarithm are bounded; for full rows the leading monomial e_d is constant on the torus, so all positive-order derivatives and Taylor remainders are O(1/s). The local comparison at the nearest pair uses scale sqrt(L).

For the exterior and other branches, split into the following exhaustive subsequential regimes.

* If b/(n/s) is bounded, then s->infinity implies b=o(n), so n-b is asymptotic to n. For a full row, after dividing the leading term w_d e_d, the first-order term in 1/s is (w_(d-1)/w_d) sum_j exp(-i theta_j), using e_(d-1)/e_d=sum_j 1/x_j. Therefore its relative log modulus multiplied by s converges uniformly to a positive constant times Re sum_j exp(i theta_j)-d cos(alpha). The linear phase maximum gives a uniform gap exp(-c n/s) for the product of full rows outside the nearest pair neighborhoods. Proper rows individually have normalized modulus at most one. Since L is comparable to n/s in this regime, the exterior bound is negligible compared with L^(-m/2).

* If b/(n/s)->infinity, the proper rows alone give a fixed relative gap outside neighborhoods of all d equal odd-grid points, from the leading homogeneous e_r modulus maximum. Their product there is at most exp(-c b); full rows are individually bounded by one after normalization at the nearest branch. At each nonnearest equal point the proper-row local quadratic real part is uniformly positive for large s; the full-row logarithms have all positive-order angular derivatives O(1/s). The sum has zero linear term by symmetry, and the full-row quadratic/cubic costs O((n-b)/s) are negligible compared with b. In a fixed sufficiently small neighborhood the product modulus relative to its own branch-center value is at most exp(-c b||p||^2). Its branch-center ratio to the nearest is at most exp(-c' n/s), as above. Integrating gives O(b^(-m/2) exp(-c'n/s)), which is negligible because n/s->infinity and L is comparable to b.

Every large-s sequence has a subsequence in one of these two regimes. Thus the local leading Gaussian contributions at the nearest pair account for the integral, with relative absolute error o(W), proving (1).

For (2), multiply the integrand by the amplitude

    H_*(x)=[f_*(x)-Re F_*(t)]/Im F_*(t).

It is +i and -i at the two nearest points. Its modulus and first angular derivatives are uniformly bounded on the entire phase torus, for all s and allowed appended types. At zero its constant terms cancel and denominator is asymptotic to d w_1 s sin(alpha); at infinity for proper caps the denominator is asymptotic to c_r s^r sin(r alpha), while for full caps the leading e_d=w_d^(-1) times the leading monomial is real and fixed on the product torus, cancels in the numerator, and the denominator is of exact order s^(d-1). The uniform bounds in the middle follow from compactness. In all three local scalings above, a uniformly Lipschitz amplitude can be replaced by its saddle value with normalized o(1) error by the Gaussian majorant; the exterior estimates are unaffected. The conjugate leading contributions with factors +i,-i yield (2).

The sequential estimates imply: given epsilon>0, there are M,N depending only on d,T,epsilon such that both errors are <epsilon whenever n>=N and min(ns,n/s)>=M. Otherwise choosing violations with n and min(ns,n/s) both tending to infinity contradicts what was just proved. These constants do not depend on b.

## 4. Phase and both edge limits when the proper-row count grows

We now take sequences with b->infinity (thus n->infinity). Put

    U=sum_i w_(i,1), V=sum_i c_i,
    S=sum_i r_i, K=floor(S/d), h=S-dK.

Both U,V are comparable to n, uniformly. The phase is strictly increasing on (0,infinity) once b is sufficiently large, uniformly in the profile. Indeed

    s psi_i'(s)= |F_i(t)|^(-2) sum_(j>k)
       (j-k)c_(i,j)c_(i,k) s^(j+k) sin((j-k)alpha)>0.

All terms are nonnegative (the sole possible zero sine is j-k=d) and the adjacent-degree terms are positive. At small s, psi_i'=d w_(i,1) sin(alpha)+O(s), while A(s)=U s exp(i alpha)+O(ns^2), so |(arg A)'| is bounded uniformly (factor out s and differentiate the convergent expansions). In a fixed middle compact interval, sum_i psi_i'>=c n and |(arg A)'|=O(1). At large s, psi_i'=c_i sin(alpha)/s^2+O(1/s^3) so sum_i psi_i'>=c n/s^2; |A'|<=C n/s^2 and Re A>=c(b+(n-b)/s)>=c b. Thus |(arg A)'|/(sum_i psi_i')<=C/b in the large-s regime and <=C/n in the other two. This proves strict increase. The endpoint limits of Theta are -m alpha/2 and S alpha; the latter uses b>0, since A tends to a strictly positive real sum of proper-row contributions.

In fact for fixed x>0, locally uniformly in x in compact positive intervals,

    Theta(x/U) -> d x sin(alpha)-m alpha/2,
    Theta(V/x)-K pi -> h alpha-x sin(alpha)                 (3)

on each residue h. At the high scale s=V/x, the sum of phases is S alpha-V sin(alpha)/s+O(n/s^2). The sum A differs from its positive leading proper-row constant of order b by O(n/s)=O(1), so its argument tends to zero even if b/n tends to zero. At the low scale use the expansion in the preceding paragraph.

### Low edge: weighted labeled placements

For every profile with n->infinity (no proper-row assumption),

    P(z/U^d) -> G_d(z)=sum_(k>=0) z^k/(k!)^d,               (4)

locally uniformly in complex z. More generally, if the column quotas l_1,...,l_d are fixed nonnegative integers of total L, the weighted coefficient of their monomial in product f_i is asymptotic to U^L/product_j l_j!. To see this, label the L column positions and place them in distinct rows, giving total weight of ordered distinct placements product of the corresponding w_(i,1). The sum of these weights is U^L+O_L(n^(L-1)), by excluding equal-row choices from the product U^L; common weight bounds justify the error. Divide by the column labeling multiplicities. Placements using fewer than L rows have only O_L(n^(L-1)) choices with uniformly bounded weight, proving the asymptotic. For uniform domination over all quotas, choose a fixed C>=1 such that w_(i,j)<=C^j for every type. Coefficientwise f_i<=product_(j=1)^d(1+C x_j), so the coefficient for l_j is at most product_j binom(n,l_j) C^L <=(Cn)^L/product_j l_j!. Since U>=c n, the normalized coefficients for equal quotas k are dominated by D^(dk)/(k!)^d for fixed D; this gives (4).

The same reasoning gives a first difference valid uniformly in any appended type:

    U [P^+(z/U^d)-P(z/U^d)] / w_(*,1)
          -> d z G_d'(z).                                 (5)

Indeed appending a row of size j>=1 with a specified j-subset requires old column quotas k-1 on that subset and k elsewhere. For each fixed k,j, the placement asymptotic above shows the j=1 terms, after the normalization U, tend to d k/(k!)^d times z^k; higher j vanish. For all k>=1, the coefficient bound for unequal quotas gives a summable majorant by a constant times (1+k)^d D^(dk)/(k!)^d, since U^(1-j)<=1 for large n, and all appended weights and reciprocal w_1 are bounded. This proves local uniformity.

### High edge: saturation with only b random rows

Let a_K be the top coefficient of P, and let Q(u)=u^K P(1/u) be its unnormalized reversal. We prove uniformly along b->infinity, with residue h fixed,

    Q(z/V^d)/a_K -> h! H_(d,h)(z),
    H_(d,h)(z)=sum_(j>=0) z^j/(h+dj)!.                     (6)

The total weight of all saturated row assignments without column restrictions is

    M_0=product_i c_(i,r_i).

A deficit profile chooses a deficit ell_i in {0,...,r_i} for each row, of total H=h+dj for quota K-j. Its unrestricted weighted count is M_0 product_i beta_(i,ell_i), where beta_(i,ell)=c_(i,r_i-ell)/c_(i,r_i), beta_(i,0)=1 and beta_(i,1)=c_i. Multiply by the probability p of the desired column quotas when rows of these sizes independently choose uniform subsets. All saturated full rows are deterministic. For saturated proper row i, the first m=d-1 indicator coordinates have covariance

    Sigma_i = [r_i(d-r_i)/(d(d-1))] (I_m-11^T/d),

positive definite with eigenvalues bounded above and below uniformly over proper capacities. Their support differences contain every coordinate vector, so the characteristic function has modulus one on the torus only at the origin.

Let Sigma=sum_(proper i) Sigma_i, and g=(2pi)^(-m/2)(det Sigma)^(-1/2). Uniformly over any list of b proper capacities, the maximal point probability of their sum is O((b+1)^(-m/2)), and for every target at uniformly bounded distance from its mean the point probability is (1+o(1)) g as b->infinity. For proof, each of the finitely many capacity characteristic functions has a common fixed modulus gap outside a small ball and a common Gaussian upper bound inside it. In centered coordinates their logarithmic expansions have quadratic coefficients -Sigma_i/2 and uniform cubic remainders. Multiply and rescale by sqrt(b). The normalized covariance Sigma/b lies in a fixed compact positive-definite set; dominated convergence along convergent subsequences gives the Gaussian integral uniformly. The target phase for bounded displacement tends to one. The same argument applies after removing any fixed number of the proper rows, with Gaussian constant ratio tending to one, and provides the stated upper bound also for zero remaining rows after enlargement of the constant.

For fixed H, condition on the at most H nonsaturated rows. Their contributions and removal change the target relative to the saturated mean by O(H), even when n-b is huge: the full rows are deterministic and the original saturated column mean is S/d. Consequently p=(1+o(1))g uniformly over all profiles of fixed H and over any fixed bounded differences between individual column quotas. Among the unrestricted profile weights, the leading term is obtained by assigning deficit one to H distinct rows, of total weight e_H(c_1,...,c_n)=(1+O_H(1/n)) V^H/H!. Profiles using fewer than H nonzero deficits have total weight O_H(n^(H-1)). Therefore

    a_(K-j)=(1+o(1)) M_0 g V^(h+dj)/(h+dj)!                 (7)

for fixed j. The same formula holds for any fixed bounded quota offsets with the displayed total deficit replaced by their nonnegative total H; if H<0 the coefficient is zero.

To justify local uniformity, consider arbitrary H. A profile changes at most H proper rows. If H<=b/2, condition on changed rows, use the uniform maximal point-probability bound on the at least b-H remaining saturated proper rows to get p<=C b^(-m/2). Otherwise use p<=1 and b^(m/2)<=(2H)^(m/2). Equation (7) for j=0 gives a_K>=c M_0 b^(-m/2) V^h for large b uniformly over residues. Hence for equal quotas, after division by a_K and V^(dj),

    a_(K-j)/(a_K V^(dj))
        <= C (1+H)^(m/2) [u^H] product_i
                        (1+sum_(ell>=1) beta_(i,ell) u^ell/V^ell)
        <= C (1+H)^(m/2) [u^H] exp(u+C' sum_(ell=2)^d u^ell).

The last coefficientwise inequality follows from 1+v<=exp(v) for nonnegative-coefficient v with zero constant, sum_i beta_(i,1)/V=1, and sum_i beta_(i,ell)/V^ell uniformly bounded for ell>=2. The exponential is entire with nonnegative coefficients. For any disk |z|<=R the majorant times R^j is summable by bounding its Hth coefficient at a positive u>max(1,R^(1/d)), yielding a geometrically decreasing factor times a polynomial. This proves (6).

### High edge when the appended row is full

If r_*=d, the new degree is K+1 and the residue remains h. Let Q^+(u)=u^(K+1)P^+(1/u) be its unnormalized reversal, and c_* = d w_(*,d-1)/w_(*,d). Then

    V [Q^+(z/V^d)/w_(*,d) - Q(z/V^d)]/(a_K c_*)
           -> (h+d theta) [h! H_(d,h)(z)],                 (8)

locally uniformly, where theta=z d/dz.

Indeed the fully occupied appended row contributes exactly w_(*,d) Q to Q^+. If the new row has ell>=1 missing entries, the old quotas are K-j+1 on the missing columns and K-j elsewhere. The total old deficit is H-ell, H=h+dj. For fixed j and ell with H>=ell, (7) in its bounded-offset version applies, and the ratio after normalization V has a factor V^(1-ell). Only ell=1 survives, with d possible missing columns and weight ratio w_(*,d-1)/w_(*,d), giving coefficient h!/(H-1)! times c_* before its division; this equals H h!/H!. Terms with H<ell are zero. For uniform domination the same coefficientwise bound as in (6) applies to H-ell, with extra V^(1-ell)<=1, and uniformly bounded weights and reciprocal c_*. The finite sum of shifted entire majorants is summable on every disk. This proves (8), and it handles the otherwise vanishing phase shift at the high edge for a full appended row.

## 5. Edge root facts and absolute counts

We use the entire functions G_d and H_(d,h) already analyzed in [the fixed-parameter proof](eventual-all-fixed-parameters-agent14.md), Sections 5 and 6. Both are of Laguerre-Polya type I, nonzero at zero, with simple strictly negative roots. Briefly the classical multiplier sequence 1/(a)_k for a>0 follows from the Jensen Laguerre polynomial, and applies d-1 times to the exponential, using factorial multiplication for H. Simplicity follows from (zD+a) T_(a+1)g=a T_a g and strict decrease of the logarithmic derivative on each real zero-free interval: a multiple zero would propagate with increasing multiplicity to all successive a+j, contradicting local uniform convergence to g(0)>0. Their order is at most 1/d<1, with genus-zero products.

Write their roots in magnitude as positive numbers. The absolute counts established by the semicircle argument in Section 6 there are: for all sufficiently large integers J, G_d has exactly J roots with magnitude less than x^d when

    d x sin(alpha)-m alpha/2=J pi;

and H_(d,h) has exactly J roots with magnitude less than x^d when

    x sin(alpha)-h alpha=J pi.

These are statements about fixed functions of d,h, independent of all row weights and profiles. The proof follows the continuous argument along the upper semicircle using the two nearest exponential saddles, whose normalized sum has positive real part at these cutoffs; the net argument equals J pi. We also use the cyclic strict separation

    A_(0,j)<A_(1,j)<...<A_(d-1,j)<A_(0,j+1)

for the magnitudes A_(h,j) of the H_(d,h) roots. This follows directly from (d theta+h)H_(d,h)=H_(d,h-1) for h>=1 and d H_(d,0)'=H_(d,d-1): the logarithmic derivative plus h/(dz) is strictly decreasing between consecutive negative zeros, giving one intervening zero of each Euler-transformed function, including between the first and zero; the derivative has one intervening zero but none between its first and zero. This also supplies the cyclic interlacing used in [A19's two-edge proof](two-edge-asymptotics-agent19.md).

## 6. Count all roots uniformly when b grows

Along any sequence b->infinity, choose a fixed M so that the middle errors in (1),(2) are eventually less than 1/2 throughout min(ns,n/s)>=M. Choose fixed large integers J_L,J_R(h) so that the exact edge counts in Section 5 apply at

    x_L=(J_L pi+m alpha/2)/(d sin(alpha)),
    x_R=(J_R pi+h alpha)/sin(alpha),

and so that x_L/U times n, and x_R/V times n, are eventually larger than M with a strict margin. This is possible uniformly because U/n and V/n have fixed finite upper bounds. By strict phase monotonicity and (3), the unique points s_L,s_R with

    Theta(s_L)=J_L pi,   Theta(s_R)=(K-J_R)pi

satisfy U s_L->x_L and V/s_R->x_R on each residue (bracket by fixed x values in (3)). In particular the interval between them is in the middle regime where the errors are <1/2. Every successive integer phase level there gives alternating sign by (1), hence K-J_L-J_R distinct negative roots. The edge limits (4),(6) and exact counts transfer J_L and J_R simple negative roots outside that interval, by disjoint small intervals of opposite signs about the limit roots and strict margins at the cutoff. The total is K. By degree, all roots are simple negative, and the jth increasing-modulus root in the middle has phase strictly between (j-1)pi and j pi. This proves the claimed real-rootedness along every sequence b->infinity, hence a uniform threshold B for it: otherwise there would be a violating sequence with b tending to infinity.

## 7. Append-row interlacing uniformly when b grows

For any possible appended type, write the zeros of P as -s_j^d in increasing modulus order. We show

    sign P^+(-s_j^d)=(-1)^j                                  (9)

for every j when b is sufficiently large. A violating sequence with b->infinity has a subsequence either with min(ns_j,n/s_j)->infinity or one of these scales bounded. In the first case, the middle indexing just proved applies (both endpoint scales are bounded), and (1) at a root gives cos Theta=o(1), so |sin Theta|->1 and its sign is (-1)^(j-1). Equation (2), with the exact real subtraction zero at a root, gives (9).

If ns_j stays bounded, j is bounded by (4) and Rouche on a fixed circle of the scaled variable avoiding limit zeros; real-rootedness has already been proved for both profiles. Fix the index along a subsequence and let z_j=U^d(-s_j^d) tend to the jth negative root xi_j of G_d. Its derivative has sign (-1)^(j-1) (positive constant term and increasing modulus). Equation (5) at this root yields

    U P^+(-s_j^d)/w_(*,1) -> d xi_j G_d'(xi_j),

which is nonzero of sign (-1)^j. This proves (9) in the small-edge case, even if the added type varies.

If n/s_j stays bounded, l=K+1-j, the index in decreasing modulus, is bounded by the reversed limit (6). Fix l, the residue h, and the appended cap along a subsequence. If the appended cap is proper, the new residue h' differs from h, and the two profiles have the same high scale asymptotically (V changes by a bounded positive c_*). The cyclic strict separation in Section 5 gives the precise high-edge orientation: with equal degree and h'>h, the new lth largest magnitude is strictly less than the old lth but greater than the old (l+1)st; with degree increase and h'<h, the new lth largest is strictly greater than the old lth which exceeds the new (l+1)st. Thus exactly j new roots are closer to zero than the old root, proving (9). All comparisons are of bounded indices, so the strict limiting gaps suffice.

If the appended row is full, h is unchanged and degree increases by one. Let u_j=-1/s_j^d and z_j=V^d u_j, so z_j tends to the lth root eta_l<0 of h! H_(d,h). The original reversal Q(u_j)=0, and (8) gives

    V Q^+(u_j)/(w_(*,d) a_K c_*) -> d eta_l [h! H_(d,h)]'(eta_l),

of sign (-1)^l. Since P^+(-s_j^d)=(-s_j^d)^(K+1) Q^+(u_j), its sign is (-1)^(K+1+l)=(-1)^j, proving (9). This is why the extra difference limit (8) is necessary for arbitrary full-row append operations.

The three regimes exhaust every sequence by subsequence extraction; hence a single B(d,T) also enforces (9). The positive constant term and alternating nonzero signs yield one new root in every successive interval starting at zero; if degree increases, the sign at infinity yields one final root beyond the old largest. Degree exhausts the count and gives strict consecutive interlacing.

## 8. All full-cap profiles (Theorem B)

When b=0, instead of the saturation CLT use the exact columnwise complement. Each row has capacity d. Its reversed weights

    w'_(i,j)=w_(i,d-j)/w_(i,d), 0<=j<=d,

again have w'_0=1, bounded positive weights in a compact set, and binomially weighted log-concavity by symmetry. The reversed polynomial, divided by its constant term product_i w_(i,d), is exactly the balanced polynomial of these complementary types: complementing every cell changes common quota k to n-k and multiplies weights by the stated fixed factor. Set U'=sum_i w'_(i,1), comparable to n.

Thus the small and high edges are both G_d by (4), with respective scales U and U'. The first differences at both edges are (5), using original and complementary appended types respectively. The middle saddle estimates (1),(2) already hold without any proper rows. At infinity A(s)=(U'/s) exp(-i alpha)+O(n/s^2), so after factoring 1/s its argument has derivative O(1/s^2), uniformly. This gives phase monotonicity for large n by the same derivative comparison as Section 4, with endpoint Theta(infinity)=n pi+m alpha/2. At s=U'/x,

    Theta(U'/x)-n pi -> m alpha/2-d x sin(alpha).

Choose the high edge count using the same G_d phase cutoff as at the low edge. The exact counting and middle-index argument of Section 6 now works with K=n and both cutoffs from G_d. For interlacing, the bounded small edge uses (5) directly. At the bounded high edge apply (5) to the complementary polynomials, whose degrees increase by one. The sign of the complementary new polynomial at the old reciprocal root of decreasing-original-modulus index l is (-1)^l. Multiplication by the sign (-1)^(n+1) of the reversal factor again gives (-1)^j. The middle uses (2) as before. Sequential contradiction proves a uniform threshold N(d,T) for both assertions.

## 9. Scope and remaining problems

Theorems A and B are full eventual results for the stated weighted-profile class, with no asymptotically fixed type proportions and no lower bound on the proper-row fraction in A. The main new analytic steps are the two-scale comparison when proper-row count b and n/s compete, and the saturation local limit and deficit profile domination controlled by b rather than n. The weighted one-row difference at the high edge is essential when a full-cap row is appended. The argument for every fixed profile is analytic; no effective constants or Lean formalization are asserted.

The remaining uncovered profile regime is a bounded positive number of proper rows with arbitrarily many full rows. In that case the high-edge limit need not be a single factorial section: it mixes shifted hypergeometric coefficients indexed by the saturated proper-row column totals. Whether those edge functions are always simple negative real-rooted is a distinct concrete question. The original homogeneous all-n conjecture also remains open (external ineffective uniform eventual threshold and finite sectors noted in the dossier).

A scoped search for mixed/row-dependent eventual balanced-array zero theorems found no matching result. The public external repository does give weighted normalization and strongly Koszul/ribbon positivity for hereditary row profiles, and a homogeneous eventual theorem; those results are not used to claim novelty of their consequences. Theorems A/B are author-level proposed new extensions, with independent review and external priority still pending.
