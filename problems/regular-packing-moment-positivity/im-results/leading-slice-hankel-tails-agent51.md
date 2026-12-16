# Fixed-order Hankel tails for every horizontal leading slice

Agent 51, Director issue #1064, 2026-12-02. **New analytic theorem for the extreme-length limit at every horizontal row and width.** The finite-parameter all-order conjecture and the all-order leading-slice conjecture are not resolved. Independent review and scoped priority pending.

## 1. Statement

Use [Agent 25's all-width horizontal leading-slice theorem](outer-poisson-all-width-agent25.md). In Conj.10.5, set all vertical subdivisions zero, let horizontal subdivision length H in row k vary, fix all other positive step lengths a_i=h_i+1, and let L_r be the leading coefficient of N(r+1) as a polynomial in H. From r>=max(k-2,m-k-1,0) its degree is affine in r. Let

    Lambda=exp(sum_(i!=k) a_i)/prod_(i!=k) a_i^(a_i),
    beta=beta(a_(k-1),...,a_1)+beta(a_(k+1),...,a_m),

with side-cone exponent beta(b)=p_b+d/2, d the number of lengths in that side, and beta(empty)=0 as in Agent25's statement. That theorem gives L_r~K Lambda^r r^(-beta), K>0.

For every fixed integer h>=0 we now prove

    (-1)^h Delta^h [Lambda^(-r) L_r]
          ~ K (beta)_h r^(-beta-h).                             (1)

Thus for every fixed q there is an index N_q such that every Hankel minor of L of order <=q whose least summed index is >=N_q is strictly positive, uniformly in arbitrary gaps. The exact fixed-offset constants are those of [the sectorial smoothing theorem](sectorial-hankel-tails-agent51.md), Section 5. This extends the earlier separated-macroscopic-grid theorem to adjacent indices and all gaps, and reduces any fixed-order test on the leading sequence to a finite (non-effective) initial segment. The potentially nonpositive head or simultaneous arbitrarily high orders remain open.

## 2. Outer slice: true stationary unit-interval kernel

First vary the top row and denote the d=m-1 lower lengths by b_i>=1. Let B=sum b_i and let A_i(t) be independent rate-b_i Poisson processes, Y_i=A_i/b_i. By Agent25 Section 2, for r>=d-1 the outer leading coefficient is a fixed positive multiple of Lambda^r times the probability of the exact event E_r:

    Y_i(r)=r-i+1, i=1,...,d;
    Y_1(k)>=k, integer 1<=k<=r;
    Y_(i+1)(t)>=min(floor(Y_i(t)),r-i), all t in [0,r], i<d.      (2)

The fixed multiplier is the forced-suffix count K(b) times prod_i b_i^(b_i(i-1)). This identity, including the cap, is crucial.

At integer time t put Z_i=Y_i(t)-t and X=(Z_1,Z_2-Z_1,...,Z_d-Z_(d-1)). Then X belongs to the lattice L of successive differences of prod_i (1/b_i)Z. At integer times the centered unrestricted increment is the successive-difference image of independent variables (A_i(1)/b_i-1); it has full-rank covariance Q_b, strong aperiodicity, and all exponential moments. Indeed its support contains 0 and both signs of a generating basis, since Poisson counts can be their means b_i or b_i+/-1. The support also contains strictly inward vectors for either time orientation.

Define the stationary admissible state set S to consist of X such that

    Z_1>=0;  Z_(i+1)>=floor(Z_i), i<d,

where Z_i is the partial sum of the first i components of X. These conditions imply X_1>=0 and X_(i+1)>-1, so S+2*1 is inside the open positive orthant. The state X=0 belongs to S.

Let P(x,y), x,y in S, be the probability of the corresponding one-unit Poisson arrival block taking state x to y while satisfying the *uncapped* comparisons Y_(i+1)>=floor(Y_i) throughout the block and the first-process deadline at its right endpoint. More precisely at integer t the start Y_i=t+Z_i; adding normalized arrivals and subtracting t+1 gives the next Z, and t cancels from each floor comparison and the deadline. The kernel is therefore stationary and depends neither on r nor on the absolute integer time. It is entrywise dominated by P0, the free centered one-block convolution compressed to S. In particular P has row and column sums <=1 and is an ell^2 contraction. Arrival ties and arrivals at integer times have probability zero, so path legality can be checked between successive arrivals with either consistent endpoint convention.

There is a uniform admissible self-loop: in the unit interval require exactly b_i arrivals in process i and all arrivals of process d before those of process d-1, then d-2, and so on to process 1. Every normalized coordinate advances by one. While process i advances, its successor i+1 has already advanced by one, so floor(Y_i) has increased by at most one and legality is preserved. The first deadline at the next integer holds because Z_1>=0. This returns to the same X. The event has probability

    rho=exp(-B) prod_i b_i^(b_i) / B! >0,

independent of x. This uniform loop works at the actual staggered boundaries, not only in the cone interior.

## 3. Sectorial and boundary smoothing

The domination-energy argument of [the all-width staggered theorem](staggered-all-width-hankel-tails-agent51.md), Section 3, applies unchanged: the centered aperiodic free convolution multiplier is in a Stolz region by the nonsingular covariance expansion and the compact Fourier torus argument. If z=<Pf,f>, z0=<P0f,f>, ||f||=1, then |z-z0|<=1-Re z by the row/column boundary energy bound; and the uniform loop rho puts z in |z-rho|<=1-rho. Combining these gives a finite constant C with |1-z|<=C(1-|z|). The Crouzeix--Palencia spectral-set bound therefore yields

    ||P^n(I-P)^h||_(2->2)<=C_h(n+1)^(-h).                       (3)

The actual Poisson increments are unbounded, but have all exponential moments and the same centered nonsingular local Gaussian Fourier bound as used in the prior cone theorem. Translate S by 2*1; it is contained in the open orthant, and P is dominated by the free walk killed on that orthant at integer block times. The transpose is similarly dominated by the reversed walk. The arbitrary-start survival estimate (Agent25 Section 3) is <=C(1+|x|)^p(n+1)^(-p/2) for the translated coordinates; the harmless fixed translation is absorbed in C. The unrestricted transition supremum is O((n+1)^(-d/2)), by Fourier inversion. Splitting at a midpoint and combining l1 with l-infinity gives each weighted boundary l2 norm a factor (n+1)^(-beta(b)/2), as in Section 4 of the all-width staggered theorem. For any nonnegative vector V on S, with ||V||_(p,1)=sum_y (1+|y|)^p V(y),

    |e_0^T P^n(I-P)^h V|
       <= C_h ||V||_(p,1)(n+1)^(-beta(b)-h).                    (4)

Here the first boundary e_0 is the point mass at X=0, not outside the translated open cone. In detail the bound is obtained by splitting n into three nearly equal parts and applying the two boundary l2 bounds to the outer parts and (3) to the middle. It does not assume reversibility or a nonnegative spectrum for P.

## 4. Exact exponential exit decomposition, including the finite caps

The only r-dependent comparison in (2) is the cap r-i on floor(Y_i). It can differ from the uncapped comparison only when Y_i has attained its prescribed final total r-i+1. If any process is full, all its successors are full, by the capped comparisons at that very time; in particular process d is full.

Fix r>=d, so at time zero every final total is strictly positive. Every valid bridge has a last integer t=r-l before any process is full, with l>=1. Up to and including t it satisfies exactly the uncapped stationary conditions, hence the prefix is counted by P^t(0,x). The suffix can be described independently of r by its backward normalized arrival counts barY_i(s), 0<=s<=l. Substituting Y_i(r-s)=r-i+1-barY_i(s) into (2) gives the reversed legality

    barY_1(k)<=k, integer 0<=k<=l;
    barY_(i+1)(s)<=max(ceil(barY_i(s)),1)-1, all s, i<d.          (5)

These are precisely Agent25 Section 5's reverse conditions, including the cap at an exactly full forward process; they are independent of r. At the endpoint s=l all reverse counts are positive, while at s=l-1 not all are positive, because t is the last integer with no forward process full. The reversed legality implies that if barY_i=0 then all later barY_j=0, so process d has no arrivals in the initial l-1 reversed units.

Define V_l(x) by the iid Poisson probability of all such reversed l-unit suffixes ending at the state

    Z_i=l-i+1-barY_i(l),   X=(Z_1,Z_2-Z_1,...,Z_d-Z_(d-1)).

The endpoint belongs to S. Indeed Z_1>=0 by (5); since barY_i(l)>0, inequality (5) gives barY_(i+1)(l)<=ceil(barY_i(l))-1, and hence Z_(i+1)>=floor(Z_i). The suffix event requires all reverse counts positive at the endpoint and not at the preceding integer. Set V_0=0. These nonnegative vectors have no dependence on r.

The exact bridge decomposition is

    P(E_r)=sum_(l=1)^r e_0^T P^(r-l) V_l,   r>=d.               (6)

For the forward implication use the unique last integer cut just described. Conversely any prefix counted by P^(r-l) ending at x and reverse suffix counted by V_l(x) concatenate to the prescribed totals, because at time t=r-l the forward normalized count is t+Z_i=r-i+1-barY_i(l). Poisson counts are nonnegative and monotone, so throughout the prefix no process is full (the selected reverse counts are all positive); its uncapped comparisons equal the finite ones. During the suffix (5) is precisely the finite comparison and deadline system under time reversal. The chosen suffix condition makes t the last integer with none full, so there is no multiple counting. Independent disjoint Poisson increments give the product weights. At r<d there can be zero-total processes; those finitely many indices are irrelevant to the asymptotic.

The weighted norm of V_l decays exponentially. As noted, its event requires no process-d arrivals during the first l-1 units in reverse time, with probability exp(-b_d(l-1)). Conditional on this, the other counts are unchanged independent Poisson variables of mean O(l), and the process-d arrivals in the last unit remain independent with a fixed mean. The endpoint norm is at most C(l+1+sum_i A_i(l)). Its fixed pth moment under this condition is O((l+1)^p), e.g. by the standard Poisson moment bounds and interpolation from integer moments. Dropping all other restrictions gives

    ||V_l||_(p,1)<=C(l+1)^p exp(-b_d(l-1)) <= C' exp(-c l).    (7)

This argument handles the unbounded within-block counts explicitly; a bounded-step argument would not be justified here.

## 5. Difference asymptotics and interior varying rows

Extend P^n by zero when n<0 in (6). For l<=r/2, apply (4) to Delta^h in r and sum the exponentially bounded norms (7). For l>r/2, use the contraction bound and the fixed absolute binomial coefficient sum 2^h, including terms newly entering the sum at r+1,...,r+h. The resulting contribution is exponentially small. Thus

    |Delta^h P(E_r)|<=C_h(r+1)^(-beta(b)-h).

Using the sharp positive equivalent from Agent25 and the large-step averaging lemma of the width-three theorem, Section 5, yields (1) for the outer leading coefficients via their exact fixed probability multiplier. In particular no rate of convergence in the cone local limit is required.

For a general varying row k, Agent25's exact leading-factorization theorem identifies L_r as the product of the outer leading slices of the two sides (with reversed row order for the upper side). An empty side contributes constant 1. The normalized product obeys the corresponding difference bounds with exponent equal to the sum: the finite-difference Leibniz identity writes Delta^h of the product as a sum of products of lower-order differences at indices between r and r+h, each O(r^(-beta-h)). Its positive sharp equivalent has the product constant. Apply the same averaging lemma to get (1). The Newton divided-difference determinant argument and Fekete solid-minor criterion then prove the asserted tail positivity and exact determinant constants for every width and every varying row.

## 6. Scope

This is a fixed-order, uniform-in-gap tail theorem for the leading slices, not an all-order representing law or a finite-H Stieltjes theorem. It strengthens the necessary limiting-law route of Agent25 by excluding any negative minor of bounded order arbitrarily far along a fixed leading slice, but leaves initial indices and orders growing without bound unresolved. The new points are the exact capped-to-stationary exit expansion (6), the uniform admissible loop in the true uncapped Poisson kernel, and exponential weighted suffix control. The prior Poisson identity and sharp asymptotic are used explicitly. No original-problem count increment; independent review and external priority pending.
