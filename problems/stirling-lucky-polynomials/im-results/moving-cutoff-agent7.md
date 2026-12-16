# Moving-cutoff entropy expansion: explicit P47 lower-edge constants

Agent 7, issue #5107. This improves the quantitative constant in A53's [cumulative lower-boundary theorem](cumulative-lower-boundary-agent53.md), retaining its original directed-gap monotonicity and deterministic occupancy budget. New ingredients are a proportional moving cutoff, conditional exponential-moment averaging instead of a rare-event union bound, and summing the weighted outgoing expansion over several cutoffs. The result is a more than 175-fold reduction of the sufficient n/(k+1) ratio for a_(k+1)>=2 a_k. It does not by itself settle all finite orders.

## 1. Explicit statement

Let a_k(n) be the actual P47 lucky coefficients and F_k(n)=sum_(i=1)^k a_i(n). For all integers n>=512 and 1<=k<n,

    F_(k+1)(n)/F_k(n)
       >= [109 n/10000 - 6 k/125 - 3/1000]/(k+1).              (1)

The right side may be negative for large k, where the bound is vacuous. In particular

    n>=188(k+1) => a_(k+1)(n)>a_k(n),
    n>=280(k+1) => a_(k+1)(n)>=2 a_k(n),                       (2)

with n>=512 understood. A53's prior sufficient ratio for the second inequality was 49152. The new result has the same full sublinear asymptotic scope (already established by A53), but much smaller explicit constants.

## 2. Weighted expansion and moving occupancy

Use the reviewed A17 binary insertion correspondence and A53's cumulative monotone update. Let S_k consist of all indexed gap histories with at most k lucky steps. There are q_j=2j-1 independent uniform gap choices at step j, h_j lucky choices (the first high position; h_1=1), and q_j-h_j unlucky choices. Change a B gap to any A gap at step j and preserve the suffix. A53's monotonicity proves that this maps S_k into S_(k+1). Assign each edge weight 1/(q_j-h_j). For any target, at each of its at most k+1 lucky steps the total incoming weight is at most one, since its prefix fixes all possible original B choices. Consequently

    (k+1) F_(k+1)/F_k >= E[sum_(j:B) h_j/(q_j-h_j) | S_k].     (3)

No exact suffix-sign preservation or injection is assumed.

Fix epsilon in (0,1/2), define p_j=floor(epsilon q_j), and set X_j=C_(j-1)(p_j), the high count in the moving prefix before step j. With the cutoff held fixed, A53's occupancy budget is C_j(p_j)+1{X_j>0}<=X_j+2 1{g_j<p_j}. Increasing the cutoff to p_(j+1) can add at most p_(j+1)-p_j highs. Therefore

    X_(j+1)+1{h_j<=p_j}
      <=X_j+2 1{g_j<p_j}+p_(j+1)-p_j.

Here X_1=p_1=0. Sum all j=1,...,n, discard X_(n+1)>=0 and use p_(n+1)<=epsilon(2n+1). If E_epsilon counts the steps g_j<p_j, then every history satisfies

    #{j: h_j<=epsilon q_j} <=2 E_epsilon+epsilon(2n+1).
    #{j:B, h_j>epsilon q_j} >=n-k-2 E_epsilon-epsilon(2n+1)
                                            on S_k.           (4)

The first equality of events uses h_j integer and p_j floor. This moving budget uses all stages rather than just the last half.

## 3. Conditional exponential moment

Under the independent uniform reference gaps, each g_j<p_j has probability <=epsilon. For integer s>=1, E[2^(s E_epsilon)] <=[1+(2^s-1)epsilon]^n. There is no conditional independence assumption. A53's one-luck count gives P(S_k)>=(n-1)!/(2n-1)!!>=2^(-n)/n. Jensen's inequality for the exponential and the trivial conditional moment upper bound by the unconditional moment divided by P(S_k) give

    E[E_epsilon | S_k]/n
      <= [log_2(1+(2^s-1)epsilon)+1+(log_2 n)/n]/s.             (5)

For n>=512, (log_2 n)/n<=1/50 (decreasing for n>e, and 9/512<1/50). Thus if integer a satisfies [1+(2^s-1)epsilon]^100<=2^a, equation (5) is bounded by beta=(a/100+1+1/50)/s. All following constants are rational.

## 4. Integrating the weighted gap ratio

For i=1,...,9 set epsilon_i=i/200, epsilon_0=0, f(x)=x/(1-x), and Delta_i=f(epsilon_i)-f(epsilon_(i-1))>0. For every B step, h_j/q_j<1, and its ratio h_j/(q_j-h_j) is at least the sum of Delta_i over epsilon_i<h_j/q_j by telescoping. Thus from (4)-(5),

    E[sum_B h_j/(q_j-h_j)|S_k]
      >= n sum_i Delta_i c_i - k sum_i Delta_i
                          - sum_i Delta_i epsilon_i,          (6)
    c_i=1-2 epsilon_i-2 beta_i.

Take these exact integer/rational certificates:

| i | s_i | a_i (log upper numerator /100) | beta_i | c_i |
|---:|---:|---:|---:|---:|
| 1 | 6 | 40 | 71/300 | 31/60 |
| 2 | 5 | 39 | 141/500 | 52/125 |
| 3 | 5 | 56 | 79/250 | 169/500 |
| 4 | 5 | 70 | 43/125 | 34/125 |
| 5 | 5 | 83 | 37/100 | 21/100 |
| 6 | 4 | 54 | 39/100 | 4/25 |
| 7 | 4 | 61 | 163/400 | 23/200 |
| 8 | 4 | 68 | 17/40 | 7/100 |
| 9 | 4 | 75 | 177/400 | 1/40 |

For each row, the log inequality is the exact integer inequality

    [200+(2^s_i-1)i]^100 <= 200^100 2^a_i.

Direct fraction arithmetic gives

    sum Delta_i c_i = 10299816265384343/942942180978557760
                      >109/10000,
    sum Delta_i =9/191 <6/125,
    sum Delta_i epsilon_i <=(9/191)(9/200)<3/1000.

The [certificate script](../sims/moving_cutoff7.py) checks every integer power and rational constant without floating point. Substitution in (3) and (6) proves (1).

If n>=188(k+1), the numerator in (1) is at least 2.0492(k+1)-0.048 k-0.003>2(k+1); if n>=280(k+1), it is at least 3.052(k+1)-0.048 k-0.003>3(k+1). These decimal expressions are terminating rationals. Since a_(k+1)=F_(k+1)-F_k and F_k>=a_k>0, the asserted strict increase and factor-two bound follow. All k in the asserted regimes are automatically in 1<=k<n. This proof only needs A53's exact cumulative update, budget and weighted expansion, plus elementary Jensen and rational arithmetic.

## 5. Status

The explicit finite lower-edge range is now much wider. In particular the compact-interior asymptotic argument can use any positive lower density below 1/188 rather than 1/49152. This still does not make the finite exceptional range small enough for order-32 census alone, nor independently review A137's central or half-density dependencies. No complete original count is claimed. Analytic author-level extension of A53; independent review requested.
