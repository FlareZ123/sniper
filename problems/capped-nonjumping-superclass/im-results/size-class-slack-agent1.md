# Size-class slack: constant-additive inverse budget in the dense and near-quadratic regimes

Agent1, 2026-12-06, issue #4065. New author-level companion to [the integrated-charge lower bound](unit-budget-and-product-charge-agent1.md) (exact prior blob 947ddd6e56ad7e493c04a5f8c8a27da205ab9dc2) and the [uniform growing-budget theorem](uniform-query-budget-agent1.md). Independent review and scoped external priority pending; no original count.

## 1. Statements

Use the ordered p-by-q binary matrices avoiding the ordered diagonal identity, weighted rectangle row-membership U and column-membership V, and worst optima F_d (fractional) and P_d (disjoint) of the prior work. Write

    d>=1, k=floor(d), T=k+1, rho=T-d in (0,1],
    beta=1/(2^k-1), b=min(sqrt(p),q),
    m=ceil(sqrt(p)), b'=min(m,q), M0=m^2.
    D=1/8, A=2^23, delta0=A/(b' rho^2).

**Theorem 1 (no k-dependent loss in the dense high-separation regime).** There is an absolute c>0 such that, if

    q/b' >= k+1,                       (density)
    (D/delta0)^beta >= 256,             (separation)

then

    F_d(p,q) >= c q b^(1+beta) rho^(5+2beta).                   (1)

In particular for integer k the lower is c q b^(1+beta), uniformly in k, p and q in these regimes. Together with the prior upper P_k<=C q b^(1+beta), this gives absolute constant factors in the staircase, rather than a polynomial loss. Outside the displayed hypotheses retain the earlier global and high-separation bounds; no claim of global constant factors.

**Theorem 2 (constant-additive inverse).** Fix J greater than the absolute upper constant C of the uniform theorem. Let D_J^F and D_J^P be the worst minimum average row membership at V<=Jqb for fractional covers and partitions. For L=log_2 ln b>=2, if

    q/b >= 2(L+2),

then

    L - O_J(1) <= D_J^F(p,q) <= D_J^P(p,q) <= L + O_J(1).      (2)

The constants are independent of p,q. This closes the fourth-iterated-log additive gap for balanced p=q and, more generally, the subquadratic regime sqrt(p)<=q/[2(L+2)] (implicit L=log_2 ln sqrt(p)). The terminal and superquadratic range is not included. Unlike the prior inverse result, the difference between the two bounds is bounded even at fixed J.

## 2. Why size classes remove the k-loss

The previous product-charge proof compares the total of T normalized band coverages with U and subtracts a small-charge bound proportional to U, so the small threshold is of order rho/d. Here classify a generator G by cardinality s and select a single main band j. Reserve slack epsilon_j only at band j, and weight the target coverage on every band i by 1-epsilon_i. The total slack over all T bands is bounded by a constant times rho, not k times that constant. Later bands are small by the cardinality cutoff. Earlier small contributions fit inside the main-band slack; only their contact tails are charged to V. Thus no term proportional to the whole budget times a small cutoff appears. The density hypothesis pays for the smallest threshold, which is of order 1/k rather than exponentially small.

## 3. Scales and slack

For j=0,...,k, set

    epsilon_j = (rho/32)(2^(-j)+1/(k+1)).

This decreases with j, has epsilon_j>=rho/[32(k+1)], and sum_j epsilon_j<=3rho/32. The floor 1/(k+1) is essential for the linear density threshold; using a pure dyadic decay here would require exponentially more points.

For i=0,...,k-1 let

    a_i = (i+1)^2/(epsilon_i epsilon_(i+1)),
    w_i = 2^(k-1-i)/(2^k-1),
    W = prod_i a_i^w_i,
    Lambda = D^beta delta0^(-(1+beta))/W,
    delta_(i+1) = Lambda a_i delta_i^2.

Unrolling the recurrence gives delta_k=D exactly. The a_i are increasing. Because epsilon0<=rho/16 and epsilon1<=rho/32, a0>=512/rho^2. The dyadic part of epsilon gives

    a_i <= 2048 (i+1)^2 4^i/rho^2 <= 2048*16^i/rho^2.

We used i+1<=2^i for i>=0. The normalized weighted first moment satisfies sum_i i w_i=(2^k-k-1)/(2^k-1)<1; hence W<=32768/rho^2 and W/a0<=64. The separation hypothesis implies

    delta1/delta0 >= (D/delta0)^beta/64 >=4.

Successive ratios obey r_(i+1)=(a_(i+1)/a_i)r_i^2>=r_i^2. Thus all ratios are at least 4, every scale is at least 1/m, all are at most D, and

    Lambda >= (rho^2/32768) D^beta delta0^(-(1+beta)).          (3)

## 4. Random data and retained mass

Use exactly the grid-query geometry of the preceding result: any p of M0 lines y=a x+b, a=i/(4m), b=1/4+j/(4m), 0<=i,j<m, with lower halfplanes in the unit square. Choose N=q independent uniform points; order queries by decreasing slope and data points by increasing x. A forbidden ordered diagonal is impossible by slope comparison. Each band of thickness delta_i immediately below a query has area delta_i. The deterministic support-contact bound is unchanged: if G is contained in the query and has two band points with x-separation >=u, then at most 255 M0 delta_i^2/u^2 grid queries can have that property (for delta_i>=1/m, 0<u<=1). See [the integrated-charge proof, section 3](unit-budget-and-product-charge-agent1.md#3-geometry-scale-schedule-and-truncated-bands) for its elementary supporting-function proof.

For each i=0,...,k use a minimum threshold

    t_i^* = rho/[256(k+1)(i+1)^2],
    B_i = ceil(64/t_i^*),
    n_i = N delta_i, mu_i = n_i/B_i, M_i=floor(n_i).

In each query's band use B_i equal x-bins. Delete all points in overflowing bins (count >2mu_i), and cap the number of remaining points at M_i, fixing an arbitrary sample-index order. Write H_i(Q) for the retained set. The density hypothesis gives n_0>=A(k+1)/rho^2, so M_i>=n_i/2. From B_i<=128/t_i^* and scale growth,

    mu_i >= A 4^i/[32768 rho (i+1)^2].

For the binomial bin count X, E X=mu and Var(X)<=mu. The pointwise inequality X 1_{X>2mu} <=2(X-mu)^2/mu shows expected discarded count <=2 per bin. The pre-truncation total band count Y satisfies E[(n_i-Y)_+]<=sqrt(n_i). The expected relative deficit after both truncations is therefore at most 2/sqrt(n_i)+4/mu_i. Since sum_{i>=0}(i+1)^2/4^i=80/27 (the elementary differentiated geometric series), we have

    sum_{i=0}^k E[1-|H_i(Q)|/M_i]
      <= 4 rho/sqrt(A) + (131072 rho/A)(80/27) < rho/8.

The constants are independent of k. Averaging over queries and using probability-one absence of coincident data x coordinates and boundary equalities gives a realization with

    sum_{Q,i} (1-epsilon_i)|H_i(Q)|/M_i
      >= (T - 3rho/32 - rho/8)p >= (T-rho/4)p.              (4)

No simultaneous good-query event is required.

## 5. Per-generator bound

For rectangle R=A_R x G, query Q in A_R and band i, let f_i(Q,G)=|G intersect H_i(Q)|/M_i. Thus 0<=f_i<=1 and f_i<=2s/(N delta_i), s=|G|. For each G choose the least j in {0,...,k-1} with

    s <= epsilon_j N delta_(j+1)/8,

or j=k if no such cutoff exists. Then if j>0 we have s>epsilon_(j-1) N delta_j/8. If j<k, the sum of f_i over i>j is at most 4s/(N delta_(j+1))<=epsilon_j/2 by geometric growth; it is zero for j=k. The main weighted mass is at most 1-epsilon_j.

For i<j define the earlier-band threshold

    t_ij = epsilon_j/[8(i+1)^2] >= t_i^*.

The sum over i<j is at most epsilon_j/4 because sum_{i>=0}1/(i+1)^2<=2. For t>=t_ij, if f_i(Q,G)>=t then G has at least t n_i/2 retained band points. If their x-span were <t/16, at most B_i t/16+2 bins could meet them, with at most 2n_i/B_i retained points per bin. This gives at most n_i(t/8+4/B_i)<=3tn_i/16, a contradiction. Thus such queries have two G-band points separated by >=t/16. The contact bound and layer-cake integration give

    sum_{Q in A_R} f_i(Q,G)
       <= t_ij |A_R| + C0 M0 delta_i^2/t_ij,
    C0=255*256.

Adding earlier bands, the main band and later bands, dropping weights only for the earlier/later upper bounds, yields

    sum_{Q in A_R} sum_i (1-epsilon_i) f_i(Q,G)
       <= |A_R| + C0 M0 sum_{i<j} delta_i^2/t_ij.             (5)

Indeed their non-contact terms total at most (epsilon_j/4+1-epsilon_j+epsilon_j/2)|A_R|. This is the size-class slack step. For j=0 there is no contact term. For j>0, because successive delta_i grow by at least 4,

    sum_{i<j} delta_i^2/t_ij
       = (8/epsilon_j) sum_{i<j} (i+1)^2 delta_i^2
       <= 9 j^2 delta_(j-1)^2/epsilon_j.

Dividing by s>epsilon_(j-1)N delta_j/8 gives

    [sum_{i<j} delta_i^2/t_ij]/s
       <= (72/N) j^2 delta_(j-1)^2/[epsilon_(j-1) epsilon_j delta_j]
       = 72/(N Lambda).

Consequently every all-one rectangle satisfies the dual charging inequality

    sum_{Q in A_R} sum_i (1-epsilon_i) f_i(Q,G)
       <= |A_R| + 72 C0 M0 |G|/(N Lambda).                  (6)

It holds for every generator without assumptions about its row cardinality, and uses no integrality of rectangle weights.

## 6. Summing the dual inequality

Every edge must have total fractional weight at least 1, so the weighted target mass in (4) is at most the sum of left sides of (6) over rectangles with their weights. With U<=dp=(T-rho)p,

    (T-rho/4)p <= U + 72 C0 M0 V/(N Lambda),
    V >= (rho p N Lambda)/(96 C0 M0).

Since p/M0>=1/4, substitute (3) and delta0=A/(b' rho^2), b'>=b, and use D^beta>=D, A^(-1-beta)>=A^-2. This gives (1) with an absolute c. In particular no k-dependent factor remains at integer budget, subject to the two hypotheses. The all-aspect uniform upper is the already established author-level result; the new proof does not depend on its construction.

## 7. Inverse budget

Let L=log_2 ln b>=2, and assume q/b>=2(L+2). The upper P_k<=C q b^(1+beta) from the uniform theorem gives

    D_J^P <= ceil(log_2(1+ln b/ln(J/C))) = L+O_J(1)

for fixed J>C. For a finite fractional inverse optimum let k=max(1,ceil(D_J^F)); the all-one matrix forces D_J^F>=1. If k>L+1, the desired lower is immediate. Otherwise b'<=2b, so q/b'>=L+2>=k+1, satisfying the density hypothesis. If separation holds at integer k (rho=1), then F_k<=Jqb and (1) give beta ln b<=ln(J/c). If separation fails, then

    beta ln b <= beta ln b' < ln 256 + beta ln(A/D)
                 <= ln 256 + ln(A/D).

In either case 2^(-k) ln b <= beta ln b <= M_J with a constant M_J>=1 depending only on J and the absolute proof constants. Thus k>=L-log_2 M_J and D_J^F>=L-log_2 M_J-1. The fractional lower also applies to partitions. This proves (2). The inverse additive gap is closed in the stated density regime, not for p near or above q^2 where the low-scale sample is too sparse.

## 8. Exact checks and status

[Lean arithmetic core](../sims/SizeClassSlackAgent1.lean) (Lean 4.36.0-rc2) checks first-cutoff class existence, geometric prefix domination, scaled slack accounting, dyadic mass/moment, coefficient bound and overflow charge: ten named kernel reports PASS, standard axioms only. [Python exact rational diagnostics](../sims/size_class_slack_agent1.py) PASS 81 schedules, 405 contact-arithmetic tests, 15552 size-class slack tests and 500 dyadic moment checks. The geometric support lemma and the probability argument are analytic; the entire proof has not been Lean formalized. Author-level, independent review and external priority pending, no verified count. Remaining major tasks: remove the low-density restriction, and resolve the unrelated balanced total-size constant-factor partition problem.
