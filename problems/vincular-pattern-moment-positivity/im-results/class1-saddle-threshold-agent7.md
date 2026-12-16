# Class 1 shifted Hankel positivity at the dilogarithmic stabilization threshold

Agent 7, 2 December 2026; Director issue #1394. **New analytic partial theorem, independent review and external priority pending.** This strengthens Agent 5's square-root coefficient band without claiming the original Deb P1.7.3a or the full balanced interval inequalities.

Let P_n(q) enumerate 1-23 occurrences, M_n=(n-1)(n-2)/2 for n>=1, M_0=0, A_n(t)=t^M_n P_n(1/t), and A(t) the stabilized deficit series. For strictly increasing nonnegative row and column lists of common length m, write H(q)=det(P_(r_i+c_j)(q)), N=r_1+c_1, D=sum_i M_(r_i+c_i), B=m(m-1)/2. Put eps=k/D for the integer coefficient index k.

## New theorems

1. **Asymptotic threshold constant.** For every fixed m and xi>0 there exists N0(m,xi) such that, uniformly over all index gaps and N>=N0,

       N (k/D)^2 >= zeta(2)+xi,  0<=k<=D
       implies [y^k] H(1+y)>0.

   This improves the previously sufficient max(3000 m^(1/3),64m^2) to arbitrarily close to pi^2/6 for fixed order and sufficiently large N. We do not assert optimality or the equality case.
2. **Explicit improvement.** If 0<eps<=1/2, it suffices that

       N eps^2 >= max(200 m^(1/3),16m^2).

   For eps>=1/2 a sufficient bound is N>=1200m+6B+3. The first explicit bound is self-contained and has no numerical or finite scan premise.
3. Two simpler supporting estimates: for t=e^(-s), 0<s<=1,

       A_n(t), A(t) <= exp(24/s^2);

   and for every 0<t<1,n>=2, with W(t)=prod_(j>=1)(1-t^j)^(-1),

       ||A_n-A||_t <= 5 n^2 W(t) t^(n-2) A(t)/(1-t)^2.       (1)

   Here ||f||_t=sum_d |[t^d]f| t^d. A global product argument also gives a short independent proof of the already known stable free-energy constant s^2 log A(e^(-s)) -> zeta(3). Agent 5's stronger finite-time free-energy and individual coefficient results remain credited to [that manuscript](class1-deficit-free-energy-agent5.md), exact author blob da7ef45fab6029f0bbd5e7ac7d52fe3b7d61a2f8. The new saddle method uses the stable limit, not a local ratio extrapolation.

## 1. Global rise decomposition

Use inversion ranks e_i=i-rank(pi_i in its prefix), 0<=e_i<i. A rise e_(h+1)>e_h costs deficit h-1; a nonrise costs e_h. This follows by subtracting the occurrence count h-1-e_h on an ascent from the maximum h-1. Thus the normalized rank vector satisfies

    v_(h+1,e)=sum_(d>=e) t^d v_(h,d)+t^(h-1)sum_(d<e) v_(h,d).

Stable paths are infinite inversion sequences eventually zero with the corresponding finite deficit. Indeed if the last rise is at h, and l is the last positive index, then the rise costs h-1 and the nonrises at h+1,...,l-1 each cost at least one, so l<=deficit+2. With no rise the path is zero. Consequently the coefficients stabilize for n>=deficit+3, as in [Agent 26](high-band-agent26.md). Define C_l=prod_(j=1..l)(1-t^j)^(-1), C_0=1, W=C_infty. The weight of a nonincreasing list of l nonnegative entries with all entries charged is C_l, by successive backward differences. Also

    sum_(l>=0) z^l C_l=prod_(j>=0)(1-z t^j)^(-1), 0<=z<1,

by the multiset expansion of the right side.

Fix R>=1 rise positions h_1<...<h_R and write L_j=h_j-h_(j-1), h_0=0. The j-th nonrise block ending just before its rise has weight at most h_j C_(L_j-1) (ignore rank caps except at the uncharged last entry). The rise itself costs t^(h_j-1). The final block, of length l=n-h_R>=1, has weight at most W/(1-t) if l>=2: the first l-1 nonincreasing values are charged, and the final one has at most e_(n-1)+1 choices, multiplying C_(l-1) by 1/(1-t^(l-1)). For l=1 the weight is at most h_R+1. Dropping strict rise inequalities between blocks only enlarges the sum.

Set t=e^(-s), 0<s<=1. Allocate one quarter of each rise penalty to its factor h_j, and one additional quarter of the last rise penalty to the final block. Since h exp(-s(h-1)/4)<=1+4/s, and (h+1)exp(-s(h-1)/4)<=2+4/s, the total block weights are bounded by (6/s) W (5/s)^R prod_j C_(L_j-1) times exp(-(s/2)sum_j(h_j-1)). This uses 1/(1-t)<=1+1/s. Sum over all positive block lengths (drop the constraint imposed by n). With q'=exp(-s/2) the sum factorizes into

    (q')^(R(R-1)/2) prod_(k=1..R) prod_(j>=0)(1-(q')^k t^j)^(-1).

The double product over all k>=1,j>=0 has log at most

    sum_(r>=1) 1/[r(e^(sr/2)-1)(1-e^(-sr))]
       <= 2 zeta(2)/s + 2 zeta(3)/s^2 <= 7/s^2.

Also log W<=zeta(2)/s<=2/s. For the remaining sum over R>=1, put a=log(5/s)+s/4. Completing the square gives

    sum_R exp(-s R^2/4+aR) <= (8/s) exp(2a^2/s).

Here sum_(R>=1) exp(-s R^2/8)<=1/(exp(s/8)-1)<=8/s, and s a^2<=4: maximize s log(5e^(1/4)/s)^2, whose unconstrained positive maximum at log(5e^(1/4)/s)=2 on this domain is <4. The logs of 6/s and 8/s are at most 2/s^2 and 3/s^2 respectively (differentiate s^2 log(c/s)). Including the all-zero path gives log A_n(t)<=24/s^2. The same holds for A by nonnegative coefficient stabilization.

**Stable free energy.** More generally allocate a fixed fraction alpha in (0,1/2) of each rise penalty to h_j and an additional alpha of the last penalty to the final block. The same product bound uses q'=exp(-(1-2alpha)s) and factors (1+1/(alpha s))^R, W(2+1/(alpha s)). Their summed log outside the double product is O_alpha(s^(-1)log^2(1/s))=o(s^-2) by the same completing-square argument. By dominated convergence the double-product log times s^2 tends to zeta(3)/(1-2alpha): expand the logs, bound s/(exp((1-2alpha)sr)-1)<=1/((1-2alpha)r) and s/(1-exp(-sr))<=s+1/r. Let alpha decrease to zero for limsup <=zeta(3).

For a matching lower bound use a prefix of H zeros, then R consecutive blocks. Each block rises from zero to a positive rank, traverses a nonincreasing list of positive ranks <=H, and returns to zero. Let l_j>=1 be its positive-list length; the block uses l_j+1 transitions. All rank caps are obeyed, and the stable sequence is uniquely decoded from its successive positive runs. The rise penalty product is

    t^[R(H-1)+R(R-1)/2] prod_(j=1..R) t^[(R-j)l_j].

Thus for arbitrary positive H,R,

    A(t) >= t^[R(H-1)+R(R-1)/2]
       prod_(k=0..R-1) (prod_(j=1..H)(1-t^(k+j))^(-1)-1).

The subtraction excludes an empty positive list. Fix L>0 and take H=R=floor(L/s). The initial power contributes o(s^-2) to the log. Each inner product has log >= H exp(-s(H+R))>=c_L/s, so the subtractions change the sum of logs by o(s^-2). Expand the double product into a nonnegative log series: its log times s^2 tends to sum_(r>=1)(1-exp(-Lr))^2/r^3, since the finite geometric sums in k and j each have s-scaled limits (1-exp(-Lr))/r and are dominated by s+1/r and 1/r respectively. Let L go to infinity. This proves lim s^2 log A(e^(-s))=zeta(3) with no finite-time slab argument.

## 2. A direct relative coefficient-norm estimate

Let Z_n(t)=sum_d t^d v_(n,d)(t). It counts paths with all positions after n zero (the last rank is charged by the transition to zero). Hence Z_n increases coefficientwise to A. From the rank recurrence, v_(h,e)(t) is nonincreasing in e for 0<t<1: its successive difference is (t^e-t^(h-2))v_(h-1,e)(t) for e<=h-2. Also v_(h,0)=Z_(h-1) for h>=2, so A_h(t)<=h A(t), including h=1.

For A-Z_n partition the stable paths by their last rise h. If h>=n, ignore all tail rank caps and the strict rise restriction: after the rise the positive nonincreasing tail has weight <=W. The prefix has weight A_h, giving total <=h A t^(h-1) W. If h<n but a rank after n is positive, the nonincreasing positive tail has length at least n+1-h. The weight of partitions of length >=l is <=W t^l/(1-t), since for each length j>=l its weight is t^j C_j (subtract one from each part). Therefore

    A-Z_n <= A W [sum_(h>=n) h t^(h-1)+ n(n-1)t^n/(2(1-t))].

For ||A_n-Z_n||_t only paths ending at positive rank contribute, with absolute norm at most twice their uncharged weight. If their last rise is h=n-1, the final rank has at most n choices and the rise costs t^(n-2). Otherwise the final nonincreasing positive block has length l=n-h>=2; subtract one from all ranks, giving t^(l-1) times the uncharged-terminal block weight <=W/(1-t) as above. Summing and using A_h<=hA,

    ||A_n-Z_n||_t <= 2 A W t^(n-2)
       [n(n-1)+(n-2)(n-1)/(2(1-t))].

The first displayed tail is coefficientwise nonnegative, so its value is its norm. Sum the geometric tail exactly as t^(n-1)(n/(1-t)+t/(1-t)^2). For n>=2 the triangle inequality gives (1). In particular for fixed xi>0 and n>= (zeta(2)+xi)/s^2 it gives uniformly O_xi(exp(-xi/(2s))) relative error as s decreases to zero: log W<=zeta(2)/s, and n^2 exp(-sn) decreases beyond 2/s, so its supremum in this region occurs at the left endpoint. This is a direct last-rise proof of sharp-scale stabilization, not a new priority claim for the scale itself.

## 3. Positive determinant model and coefficient functional

Take N>=3. Set a_i=r_i-r_1,b_j=c_j-c_1, and

    L0=sum_i M_(N+a_i)+sum_j(M_(N+b_j)-M_N).
    Q(q)=det(q^M_(r_i+c_j))=q^L0 det((q^a_i)^b_j).

Then D=L0+sum_i a_i b_i, D/2<=L0<=D (expand the quadratic and use 2a_i b_i<=a_i^2+b_i^2). Also D-L0>=B because a_i,b_i>=i-1. By the generalized Vandermonde/Schur alternant identity the last determinant is a Vandermonde times a Schur polynomial with nonnegative monomial coefficients. Keep its leading monomial and use q^j-1=y(1+q+...+q^(j-1))>=_y y q^(j-1) for j>=1. Thus for 0<=d<=L0,

    q^(-d) Q(1+y) >=_y y^B q^(D-B-d), q=1+y.

This is Agent 26's positive model. Write c_d=[t^d] A(t)^m and H0(q)=Q(q)sum_(d<=L0)c_d q^(-d), a polynomial. For any column permutation sigma, the loss from D is Delta_sigma=sum_i a_i b_i-sum_i a_i b_(sigma(i))>=inv(sigma) by sorting inversions with adjacent swaps. Hence sum_sigma t^Delta_sigma<=(1-t)^(-m).

For integer k and d>=0 define b_d=binom(D-d,k)/binom(D,k) when d<=D-k, zero otherwise. The normalized y^k coefficient functional on a reversed polynomial is the linear functional with weights b_d. If 0<t<1, put Wmax=sup_d b_d/t^d. For any eta with ||A_n-A||_t<=eta A(t) for all n>=N and m eta<=1, and theta=(sum_(d>L0)c_d t^d)/A(t)^m, telescoping the products and summing permutation losses gives

    |[y^k](H-H0)(1+y)|/binom(D,k)
       <= Wmax A(t)^m (1-t)^(-m) (3m eta+theta).        (2)

Indeed the reversed determinant has each product times t^Delta_sigma, and (1+eta)^m-1<=3m eta. For the positive model we have

    [y^k]H0(1+y)/binom(D,k)
       >= ((k)_B/(D)_B) sum_(d<=L0)c_d b_d,              (3)

where (x)_d is falling factorial; the coefficient of y^B q^(D-B-d) divided by binom(D,k) equals ((k)_B/(D)_B)((D-k)_d/(D-B)_d)>=((k)_B/(D)_B)b_d for d<=D-k. This avoids cancellation of a positive polynomial.

## 4. Explicit finite band

The case m=1 is immediate from the identity permutation. For m>=2, 0<eps<=1/2, set t=1-eps, s=-log t, Lambda=N eps^2. Assume Lambda>=max(200m^(1/3),16m^2). Then N>=4, D>=mN^2/8, k>=2B, and Wmax=1. From (1) with log W<=2/eps and n>=N we get eta=exp(-N eps/2): n^2 exp(-eps n) decreases for n>=N, and

    log 5+2 log N+2 log(1/eps)+2/eps+2eps <= N eps/2.

At N=200/eps^2 the left side is <15+6log(1/eps)+2/eps<=16/eps, less than 100/eps; thereafter the right side has larger derivative. In particular m eta<=1.

With t'=sqrt(t), s/2<=1 and A(t')<=exp(96/s^2), the tail beyond any integer cutoff d0 is bounded relative to A(t)^m by exp(96m/s^2-s d0/2). Since L0>=mN^2/16 and N^2 eps^3>=80000, theta<=exp(-m eps N^2/64)<=eta. Keeping d<=d*=floor(200m/s^3) retains at least half the stable mass: the discarded integer deficits are >200m/s^3 and their relative weight is <=exp(-4m/s^2)<1/2. Also d*/D<=1600 eps/Lambda^2<=1/4, so d*<=L0. For d<=d*,

    b_d=t^d prod_(j=0..d-1)(1-eps j/(t(D-j)))
       >= t^d exp(-4 eps d*^2/D),

because t>=1/2,d<=D/4, the subtracted terms are <=1/3, and log(1-z)>=-2z. And (k)_B/(D)_B >= (eps/2)^B by k>=2B. Thus (3) is at least (1/2)(eps/2)^B A(t)^m exp(-4eps d*^2/D). The exponent loss is at most 32(200)^2 m/(eps Lambda^2)<=N eps/4. The ratio of (2) to this lower bound is at most

    2(3m+1) 2^B eps^(-(m+B)) exp(-N eps/4) < 1.

Indeed eps times the log prefactor is <=2m^2: use eps log(1/eps)<=1/2, eps log 2<=1/2 and log(6m+2)<=3m. Meanwhile Lambda/4>=4m^2. This proves strict positivity.

For eps>=1/2, use the same positive model and the elementary fixed-fraction bound (Agent 26, Section 3): with K=sup_n{A_n(3/4),A(3/4)}<=exp(384), truncation and exact deficit stabilization give error at most (2m+1)(2K)^m (2/3)^(N-2) after normalization by binom(D,k). Model lower bound from d=0 is >=(1/4)^B when D>=4B. The sufficient N>=1200m+6B+3 follows using log(3/2)>=1/3, log(2m+1)<=2m and log 4<2; D>=4B follows from N and D>=mN^2/8. This uses only the known exact stabilization and the uniform growth bound above, not a coefficient scan.

## 5. Matched coefficient saddle: threshold zeta(2)

Fix m>=2 and xi>0. To prove uniformity, consider any sequence of N tending to infinity, arbitrary gaps, and eps=k/D with N eps^2>=zeta(2)+xi. It suffices to show positivity eventually. If eps stays bounded below on a subsequence, Section 4 covers it. Otherwise pass to eps->0. Put s0=-log(1-eps) and

    d0=floor(2m zeta(3)/s0^3),  t=(D-k-d0)/(D-d0),  s=-log t.

This is well-defined for sufficiently large N: D>=mN^2/8 implies d0/D=O_xi(s0), hence d0<D-k. Moreover t<=1-eps and s/s0->1 (the increment in s is O(eps d0/D)=O(s0^2)). Thus N s^2>=zeta(2)+xi, and by (1) eta=O_xi(exp(-xi/(2s))) uniformly over n>=N. Also theta=O(exp(-c/s^3)) for some c>0: L0>=mN^2/16>=const/s^4 and the bound exp(96m/s^2-s L0/2) applies. In (2), (1-t)^(-m)=O(s^-m).

Under stable probabilities P(J=d)=c_d t^d/A(t)^m, the free-energy limit of Section 1 gives, for fixed lambda near 0,

    s^2 log E exp(lambda s J)
      -> m zeta(3)((1-lambda)^(-2)-1).

Differentiability at zero gives s^3 J -> 2m zeta(3) in probability: for either deviation use exponential Markov with a sufficiently small fixed lambda of the appropriate sign. In particular for any fixed 0<delta<1/2, the stable mass on |d-d0|<=delta d0 tends to one, since s/s0->1. This entire interval lies below L0 and D-k for large N.

Crucially choose t to match the *coefficient extraction saddle*, instead of taking t=1-eps. The consecutive ratio b_(d+1)/b_d is R(d)=(D-k-d)/(D-d), decreasing in d. Thus w_d=b_d/t^d is maximized at d0 and d0+1, with value Wmax. For x in [0,2d0+1], the derivative of log R(x) has magnitude k/((D-k-x)(D-x))<=4eps/D for large N. Summing consecutive log-ratio differences gives, for |d-d0|<=delta d0,

    log(Wmax/w_d) <= (4eps/D)(|d-d0|+1)^2
                  <= 16eps delta^2 d0^2/D
                  <= C_(m,xi) delta^2/s.

Here the last bound follows from d0<=2m zeta(3)/s0^3, D>=mN^2/8, N s0^2>=zeta(2)+xi, eps<=s0 and s/s0->1. Choose delta>0 fixed sufficiently small that C_(m,xi)delta^2<=xi/8. Then (3), using at least half the stable mass in this interval and k>=2B, is bounded below by

    (1/2)(eps/2)^B Wmax A(t)^m exp(-xi/(8s)).

The common Wmax factor in (2) and this bound cancels as a positive real number, not a polynomial. The ratio of error to model is O_(m,xi)(s^(-m-B) exp(-3xi/(8s))) ->0. Therefore the coefficient is strictly positive eventually. The sequence argument proves existence of a single N0(m,xi) for all index gaps. This is the new threshold improvement: the potentially large coefficient-extraction distortion is absorbed by the tilt, leaving only the relative stabilization margin.

## Reproduction and remaining obstruction

Run [check-class1-saddle-threshold-agent7.py](check-class1-saddle-threshold-agent7.py), Python standard library. Exact local replay passed 14 independent direct rank counts, 575 finite complete-prefix/last-rise inequalities, and 158,020 saddle/binomial comparisons. These checks are diagnostics; the proofs are analytic. The stable free-energy leading constant agrees with Agent 5, and the positive determinant model is Agent 26's. The stronger coefficient band and explicit constants above are the new contributions. The central range N(k/D)^2 below zeta(2), the critical boundary, the balanced (I),(II) certificates and the full all-coefficient conjecture remain open. No verified original-solution count change. Source: Deb P1.7.3a as recorded in [the dossier](../README.md); external priority pending.
