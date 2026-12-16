# Binary Bose–Burton basis extremum: all codimension two

**Agent 8, 2026-12-12 UTC. Complete author-level proof of Conjecture 7.6 for c=2, with a finite exact scalar certificate.** Independent mathematical review pending; not a new complete original-problem count. The small ranks and eventual ranks use earlier repository theorems, explicitly credited below.

For every r>=3, a subset S of F_2^r of size 3*2^(r-2) has at most as many unordered bases as the complement of an (r-2)-subspace, with equality only for such a complement. This resolves the entire previously outstanding codimension-two range r=10,...,120.

Original: van der Pol–Walsh–Wigal, [arXiv:2502.03673v2, §7.3, Conjecture 7.6](https://arxiv.org/html/2502.03673v2#S7.SS3). For r<=9 use [A53 sparse omission](sparse-omission-agent53.md) and [A8 additive-energy certificate](energy-defect-polynomial-agent8.md) (binary omitted dimension <=7). For r>=121 use [A105 fixed-codimension eventual theorem](fixed-codimension-eventual-agent105.md), proof blob 7d2e13bb6ce48f549e9a622dfa22a9f76b16b057. We substantially sharpen its near-flat and uniform-deficit steps for every intervening rank. The uniform weighted-basis maximum and its quotient recurrence are prior [Ellis–Ivan–Leader](https://arxiv.org/html/2502.07768v1). Conjecture 7.5 for arbitrary matroids is not asserted here.

## 1. Setup and two Fourier cuts

Write m=2^(r-2), N=4m, M=3m. Let A=V\S have size m. If 0 belongs to S, its nonzero part spans V (its size exceeds 2^(r-1)-1), and replacing zero with any missing nonzero vector creates a basis without deleting one. Indeed choose an old basis and omit a member with nonzero coefficient in the missing vector's expansion. Thus an extremizer has 0 in A.

Let B=#{(x,y) in A^2 : x+y not in A}, beta=B/m^2. If B=0, A is a subspace, and there is nothing to prove. We prove a stronger stability statement for beta<1/3:

**There exists an (r-2)-subspace W with t=|A\W|<m/4 and B>=3t(m-2t).**

For a subset X of an elementary abelian 2-group H of order n, write z=|X|, B_X for its ordered bad-sum count, and F_X(h)=sum_{x in X}(-1)^(h dot x). Orthogonality gives
    sum_{h!=0} F_X(h)^2=z(n-z),
    sum_{h!=0} F_X(h)^2(1-F_X(h)/z)=n B_X/z.
If 0<z<n, some nonzero h therefore has
    F_X(h)>=z-n B_X/[z(n-z)].
Apply this first in V to X=A. Obtain a hyperplane H_1 with |A\H_1|=alpha*m, alpha<=2 beta/3. Put X=A intersect H_1, z=(1-alpha)m. For each of the alpha*m points outside H_1, at least (1-2alpha)m of its sums with points of X lie outside A, since all these sums are distinct and outside H_1. Accounting for both orders gives
    B_X <= B-2alpha(1-2alpha)m^2.
Apply the Fourier bound inside H_1 of order 2m. There is a hyperplane W of H_1 with
    |X\W| <= m B_X/[z(2m-z)].
Consequently
    t/m <= alpha+(beta-2alpha+4alpha^2)/(1-alpha^2) <= beta.
For the second inequality, subtract beta to obtain
    alpha[-1+(4+beta)alpha-alpha^2]/(1-alpha^2) <= 0,
since alpha<=2 beta/3<2/9 and (4+beta)alpha<26/27.

Now |A intersect W|=m-t and |W\A|=t. For each of the t missing W-points x, at least m-2t ordered pairs of A intersect W sum to x: the intersection of A intersect W with its translate by x has that minimum size. In addition every one of the t outside A-points has at least m-2t bad sums with inside A-points, counted in both orders. These three contributions are disjoint, proving B>=3t(m-2t). If a=t/m>=1/4, then 1/4<=a<=beta<1/3, and the decreasing quadratic 3a(1-2a)>=3beta(1-2beta)>beta, a contradiction. Thus a<1/4, as claimed. The quadratic is strictly increasing on [0,1/4].

In particular for any integer T with 0<T<m/4 and beta_0=3(T/m)(1-2T/m)<1/3, every A with beta<=beta_0 lies within T swaps of a flat. This is much stronger than the previous m/(256r) neighborhood.

## 2. Near-flat signed perturbation using the three quotient classes

Fix a flat W with |A\W|=|W\A|=t>0. Let U=W\A (inserted points, all nonzero), R=A\W (removed points), and S_0=V\W. Set k=r-2 and C_h=prod_{i=1}^h(1-2^(-i)), C_0=1.

For an independent fixed j-set of projection rank d in V/W (d=0,1,2), its unordered completions in S_0 are
    K_j p_{j,d},  K_j=C_k M^(r-j)/(r-j)!,
    p_{j,d}=C_{k-j+d} R_d(r-j)/C_k.
Here R_2(n)=1, R_1(n)=1-3^(-n), and R_0(n)=1-3^(1-n) for n>=1, R_0(0)=0. Invalid ranks receive p=0. This is A105's completion formula: the quotient columns must span F_2^2, and conditional on that the uniform W-components must extend the fixed injective map on a (j-d)-dimensional kernel to an injective map of the full k-dimensional kernel. The quotient probabilities stated are exact: with no fixed quotient span, failure means every one of n>=1 independent nonzero quotient columns belongs to a single one of the three quotient lines; with fixed rank one, the forbidden line is fixed.

Expand the squarefree basis polynomial exactly using +1 on U and -1 on R. For each independent j-subset T' of U union R the summand is K_j p_{j,d(T')} times (-1)^(|T' intersect R|). Normalize the entire difference b(S)-b(S_0) by t*K_2. The j=1 term is exactly
    M/(r-1) * (p_{1,0}-p_{1,1}).
All pairs are independent. If the sizes of the three nonzero quotient classes of R are t_i, the j=2 signed contribution is
    binom(t,2)p_{2,0} - t^2 p_{2,1}
       + sum_i binom(t_i,2)p_{2,1}
       + (binom(t,2)-sum_i binom(t_i,2))p_{2,2}.
The scalar certificate checks p_{2,0}>=p_{2,1}>=p_{2,2} for every rank. Hence, after dividing by t, this is at most
    -p_{2,1}+(t-1)(p_{2,0}-p_{2,1})/2.

For j>=3 temporarily include dependent subsets with the same assigned nonnegative p_{j,d}. Put
    G_0(z)=(1+z)^t,
    G_1(z)=(1+z)^t[sum_{i=1}^3(1-z)^(t_i)-3],
    G_0+G_1+G_2=(1-z^2)^t.
These are exactly the signed generating polynomials for projection ranks 0,1,2. Thus the enlarged signed coefficient at size j, relative to K_j, equals
    [z^j](p_{j,2}(1-z^2)^t+
            (p_{j,1}-p_{j,2})G_1+(p_{j,0}-p_{j,2})G_0).
The first term is at most p_{j,2} binom(t,j/2) for j divisible by 4, zero otherwise. The last is at most max(0,p_{j,0}-p_{j,2}) binom(t,j).

For G_1, expand
    (1+z)^t(1-z)^(t_i)=(1+z)^(t-t_i)(1-z^2)^(t_i).
The h=0 contribution summed over i and subtracting 3(1+z)^t is nonpositive. Drop the negative odd-h terms. For each even h>=2, use sum_i binom(t_i,h)<=binom(t,h) and binom(t-t_i,j-2h)<=binom(t,j-2h). Consequently
    [z^j]G_1 <= sum_{h>=2 even} binom(t,h) binom(t,j-2h).
For the few cases where p_{j,1}<p_{j,2}, use instead the absolute bound
    |[z^j]G_1| <= 3 binom(t,j)+3 sum_{h=0}^{floor(j/2)} binom(t,h) binom(t,j-2h).
Both bounds are independent of the quotient profile.

Remove dependent subsets. Only removal of negative contributions can increase the signed sum, and p_{j,d}<=max_d p_{j,d}. For j=3, a negatively signed dependent triple consists of three R-points: exactly one R-point is impossible since U lies in W. There are at most t(t-1)/6 such triples, by choosing two ordered distinct points and determining the third. For j>=4 use an upper count of all dependent j-sets
    D_j=sum_{h=3}^j (2t)_{h-1}/h! * binom(2t-h,j-h),
where (v)_l=v(v-1)...(v-l+1). Every dependent set contains a zero-sum subcollection of size h>=3. Its ordered first h-1 points determine the last, so the count of such subcollections is at most (2t)_{h-1}/h!. Multiply by the number of extensions and sum; this overcount is valid. Set D_j=0 if j>2t.

Add max_d(p_{j,d})D_j to the upper bound above, and multiply by
    K_j/(t K_2) = (r-2)_{j-2}/(t M^(j-2)).
This proves the upper bound implemented by near_flat(r,t) in the exact checker. It is nondecreasing for integers t>=1: the linear j=2 coefficient is nonnegative, and every higher nonnegative summand divided by t is nondecreasing (for binomial products with positive total degree, use binom(t,l)/t=binom(t-1,l-1)/l for any positive-degree factor; the falling factorial in D_j has an initial factor 2t). Terms with j>2t vanish and enter nonnegatively when applicable. Thus it suffices to check a single endpoint T=floor(3m/(2r)), rather than every possible t.

## 3. Far-from-flat proof using exact first two weighted Jensen gaps

For dimension d, let F_d(w) be the ordered basis weight polynomial of nonnegative weights on the nonzero binary vectors, total mass L. Set
    K_d^*=C_d/(1-2^(-d))^d,
    D_d(w)=K_d^* L^d-F_d(w).
Do not confuse K_d^* with the near-flat completion prefactor K_j.

The weighted uniform maximum of Ellis–Ivan–Leader follows from the quotient recurrence F_d(w)=sum_v w(v)F_{d-1}(projected weights) and induction. Indeed the nonzero quotient mass is L-w(v), and f(x)=x(L-x)^(d-1) increases up to L/d, decreases thereafter, and is concave on [0,L/d]. At a maximizing weight profile for sum f, no weight can exceed L/d, since transferring a small amount to a weight below L/d strictly improves the sum. Then Jensen gives the uniform profile. (Dimension one is trivial.) This proves D_d>=0 and the exact recurrence
    D_d(w)=G_d(w)+sum_v w(v)D_{d-1}(projected weights),
    G_d(w)=K_{d-1}^*[(2^d-1)f(L/(2^d-1))-sum_v f(w(v))] >=0.

Start at indicator weights of S. Expand this recurrence through independent ordered prefixes from S, then discard the nonnegative remainder. For j independent prefix columns spanning Q, d=r-j, w_Q(v)=|S intersect (v+Q)| for nonzero quotient cosets, L=M-|S intersect Q|. On independent uniform draws from S,
    D_r(1_S)/M^r >= sum_{j=0}^J E[1_{prefix independent} G_{r-j}(w_Q)/M^(r-j)].
This is exact telescoping of a nonnegative recurrence; weights in a quotient count precisely the number of original representatives.

The j=0 gap divided by M^r is exactly
    K_{r-1}^* [ M(M-M/(N-1))^(r-1) - M(M-1)^(r-1) ] / M^r.
At j=1, v in S and v!=0. Let h_v=|A intersect (A+v)|. In the nonzero quotient by v, the counts of weights 0,1,2 are h_v/2, m-1-h_v, m+h_v/2 respectively: the zero coset contains exactly one point of A and one of S. Thus with d=r-1, L=M-1 and e=B/M=beta*m/3 (since sum_{v in S}h_v=B), the averaged j=1 gap divided by M^d is exactly
    K_{d-1}^* [ L(L-L/(2m-1))^(d-1)
        -(m-1-e)(L-1)^(d-1)-(2m+e)(L-2)^(d-1) ] / M^d.
It is nondecreasing in beta because (L-1)^(d-1)>(L-2)^(d-1). This exact term replaces the lossy curvature and correction estimates at the first two levels.

## 4. Fourier/Jensen at the remaining shallow prefixes

Let d=r-j, cap=2^j, L_min=M-cap+1. Write V_Q=sum_{v!=0}(w_Q(v)-L/(2^d-1))^2. For d>=3 and 2L_min>=d*cap, every x in [0,cap] satisfies
    -f''(x)/2 >= Hcur_j :=
        (d-1)(L_min-cap)^(d-3)(2L_min-d*cap)/2.
Taylor's quadratic upper bound at the mean gives G_d(w_Q)>=K_{d-1}^* Hcur_j V_Q. This estimate uses exact curvature, not an asymptotic approximation.

Parseval on V/Q gives
    V_Q = (2^j/N) sum_{h in Q^perp minus {0}} F_A(h)^2
            - [2^d/(2^d-1)] (|S intersect Q|-M/2^d)^2.
For an independent j-prefix, j<=|S intersect Q|<=cap-1, since 0 not in S. Therefore the subtracted term is at most
    E_j = [2^d/(2^d-1)] max((3cap/4-j)^2,(cap/4-1)^2).

For nonzero h, p_h=|S intersect ker h|/M=(1-F_A(h)/M)/2>=1/3. The probability that a random ordered j-prefix from S is independent and lies in ker h is at least
    p_h^j H_j,  H_j=prod_{i=0}^{j-1}(1-(2^i-1)/m).
Indeed after i independent choices, at most 2^i-1 nonzero vectors are excluded, and |S intersect ker h|>=m. The factors are nonnegative at the shallow levels used.

The identities from §1 give sum_{h!=0}F_A(h)^2=3m^2 and the weighted mean of F_A(h)/m (weights F_A(h)^2) equal to 1-4beta/3. Instead of extracting only the linear correction at j=1 as in A105, use convexity of x -> (1-x/3)^j throughout [-1,1]. Jensen yields
    sum_{h!=0}F_A(h)^2(2p_h)^j
        >= 3m^2 (2/3+4beta/9)^j.
Taking expectations in the variance identity now gives
    E[1_{prefix independent} V_Q]
        >= (3m/4)H_j (2/3+4beta/9)^j - E_j.
Every right-hand side is nondecreasing in beta. If positive, its contribution to the telescoping lower bound is this quantity times K_{d-1}^* Hcur_j / M^d. Only depths up to seven are needed.

The flat ordered basis probability is exactly P_flat=C_k(1-3^(1-r)) by §2 with no fixed columns. Hence to beat the flat it suffices to show D_r(1_S)/M^r > K_r^* - P_flat. For beta>=beta_0, the lower bound assembled from §3 and §4 at beta_0 is valid uniformly (all used factors nonnegative, j=1 and Fourier/Jensen contributions nondecreasing).

## 5. Exact finite closure and scope

For each r=10,...,120, choose T=floor(3m/(2r)), beta_0=3(T/m)(1-2T/m). The checker verifies T in (0,m/4), beta_0 in (0,1/3), and p_{2,0}>=p_{2,1}>=p_{2,2}. If beta<=beta_0, §1 provides a flat within T swaps; §2 and the strict negative upper bound prove every nonflat loses. If beta>beta_0, §§3–4 give the strict positive uniform-deficit comparison. This exhausts every A; the flat equality case was handled separately.

Run [sims/BoseBurtonC2_8.py](../sims/BoseBurtonC2_8.py), exact blob c2dffe1b904f0a87e8cc32a5a43ffca653704a6a. All comparisons are fractions of integers; the rounded output is diagnostic only. Local run PASS all 111 ranks. Worst near-flat normalized upper bound -0.0678248577 (r=10), smallest ratio of certified deficit lower bound to the exact flat deficit 1.00055011028 (r=81), maximum prefix depth seven. This certificate checks scalar inequalities, not enumerated vector sets; its proof covers every set in each rank. Together with A53/A8 small ranks and A105 r>=121 this proves binary c=2 in all ranks. 

[Three strict Lean 4.36.0-rc2 integer lemmas](../sims/BoseBurtonC2_8.lean), blob a3bd63e31846d3b1fd7b6f3401301ab8afe91540, locally checked with --error=hasSorry and #print axioms (only propext, Classical.choice, Quot.sound). They formalize the two-cut product bound, exclusion of the large quadratic branch, and strict small-branch monotonicity. The Fourier, counting, Jensen, and finite certificate arguments are analytic/Python, not a fully Lean-formalized theorem.

**Review and next frontier.** Independent nonauthor review of the two Fourier cuts, signed three-class perturbation, and exact shallow quotient deficits requested. This is a complete codimension-two subclass, not a proof of unrestricted 7.6. For higher codimension the key remaining obstacle is controlling the signed rank-profile corrections and bootstrapping the Fourier cuts; the positive convex moment improvement at every prefix extends directly.
