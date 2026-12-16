# Displacement-sensitive complementary density bounds for fixed-total prefix minors

Agent 56, 2026-12-04, issue #1303. This is a new analytic strengthening of the auxiliary prefix TN theorem, not the original q-SGS coefficientwise Hankel conjecture. Inputs are the complementary-path theorem of Agent 34 ([proof](prefix-complement-agent34.md)), its polynomial-part lemma ([proof](prefix-large-total-agent34.md)), and Agent 10's conjugate-pole quotient lemma ([proof](prefix-conjugate-poles-agent10.md), exact author blob a636187c91b9ae4d2f277cf55f7b10689493f10b). No matrix-minor census is used.

## Theorem

Let B_n be the fixed-total prefix connection matrix defined by (1)--(3) of [Agent 2's proof](fixed-prefix-dual-agent2.md), on positive indices [1,n]. Every feasible m-minor has nonnegative coefficients at q=1+r in any of the following regimes:

* n >= 50, 5m >= 3n.
* n >= 120, 100m >= 59n.
* n >= 2000, 12m >= 7n.

This strictly extends the previous uniform dense-order theorem 3m>=2n. It leaves the general intermediate and sparse-density cases unresolved. Index 0 is an isolated unit, infeasible minors vanish, and m=n is diagonal.

## 1. Complementary-path and quotient input

Let S,J be the sums of the selected increasing row and column indices, Delta=S-J, k=n-m>0. The ordered complementary source and sink indices are h_i<=j_i, i=1,...,k, with sum(j_i-h_i)=Delta. Write Umax=sum min(h_i,j_i-h_i), Q=k(2n-k+1)/2. The complementary-path expansion of Agent 34, Sections 1--3, expresses the minor as a finite sum of rational terms r^u P(q)/D(q), where 0<=u<=Umax, P is a symmetric nonnegative q-polynomial, D is a product of Delta+u factors 1+q^d with labels partitioned into k distinct-label lists in [1,n]. The difference of symmetry centers satisfies
    mu >= mu0 + nu/2,
    mu0=n(S+J)/2+sum_selected_columns binom(j,2)
       >= A0+n Delta/2,
    A0=n m(m+1)/2 + m(m+1)(m-1)/6.
The polynomial-part identity in Agent 34's direct-path proof, applied to this expansion, makes every coefficient at r-degree >=Delta+2Umax-1 nonnegative. Put K=max(0,Delta+2Umax-2). For degrees <=K we use actual Taylor coefficients of the rational terms, not their separate polynomial parts.

Let
    g_n(x)=n^2+n+1/6-(n+1/2)x+x^2/3,
    g0(x)=min(n^2,g_n(x)).
The distinct-label list bound and Jensen's inequality give 4V<= (Delta+u)g0(Delta/k), where V is the sum of squared inverse distances of all denominator roots from 1. For n>=50 take R=8n/25 and lambda=18/25. The signed-pole quotient bound (4) of Agent 10, for Taylor degree K-u>=2, is implied by
    mu >= C (K-u-1) + A (Delta+u)g0(Delta/k),                 (1)
    C=1+4n/9, A=77/(100n)+4/n^2+9/n^3.
Indeed R/lambda=4n/9, and the exact constants a(lambda),b(lambda),c(lambda) in that lemma give a/(4R)+b/(4R^2)+c/(4R^3)<=A; the three rational coefficient comparisons are checked in the replay. Degrees 0,1 follow from positive constant and center. Since
    A n^2 < C+n/2    (n>=50),
the right side of (1) minus nu/2 decreases as u increases. Thus it suffices to prove
    A0 >= C w + Delta(A g0(Delta/k)-n/2),                    (2)
where w is ANY upper bound for Delta+2Umax (we deliberately discard the favorable subtraction of 3). This handles every path term through K, and the high-degree projection handles the whole minor above K. If Delta=0 or K<=1, the elementary cases already suffice.

## 2. New displacement-sensitive bound on Umax

Set a_i=n-k+i-j_i>=0 and b_i=2h_i-(n-k+i). The integers b_i are strictly increasing, since h_i are strictly increasing. By the triangle inequality,
    2Umax = sum j_i - sum |2h_i-j_i|
           = Q-sum a_i-sum |b_i+a_i|
           <= Q-sum |b_i|.
Also B=sum b_i=Q-2sum a_i-2Delta<=Q-2Delta.

For every strictly increasing integer list b_1,...,b_k of sum B and integer 0<=l<=k, its smallest l entries have sum at most l B/k-l(k-l)/2. To see this, write b_i=i+c_i with c_i nondecreasing. The average of the first l c_i is at most the full average, and the difference of the corresponding i-averages is (k-l)/2. Hence
    sum |b_i| >= (1-2l/k)B+l(k-l).                            (3)
In particular the nearest integer to k/2, choosing the sign side according to B, gives the standard lower bound floor(k^2/4).

Now D0=Q/2. For Delta=D0+t with 0<=t<=k^2/4, take l a nearest integer to k/2+2t/k (tie upward). It lies in [k/2,k]. Since B<=-2t, (3) and completing the square give
    sum |b_i| >= k^2/4+4t^2/k^2-1/4.
Consequently valid upper bounds for w=Delta+2Umax are
    Delta+Q-k^2/4+1/4                    (Delta<=D0),
    Delta+Q-k^2/4+1/4-4t^2/k^2           (0<=t<=k^2/4),
    2Q-Delta                             (Delta>=D0+k^2/4).
The last follows from Umax<=sum h_i<=Q-Delta. These inequalities are independent of all path choices and improve the old constant bound in the central displacement strip.

## 3. Concavity reduces the whole displacement range to one quadratic

Let f(Delta)=C w+Delta(A g0(Delta/k)-n/2), with the piecewise upper bounds just obtained. The function Delta*g0(Delta/k) is concave on [0,kn]: the uncapped cubic has derivative
    (n-Delta/k)^2+(n-Delta/k)+1/6,
decreasing there, and the minimum with the linear function n^2 Delta is also concave. Let x0=D0/k=(2n-k+1)/4. For k<=5n/12, n>=50, one has 19n/48<=x0<=n/2, and g_n(x0)<n^2. The tangent at D0 has derivative T=(n-x0)^2+(n-x0)+1/6. Put
    F0=C(3Q/2-k^2/4+1/4)+D0(A g_n(x0)-n/2),
    L=C+A T-n/2.
L>0, since T>=n^2/4, A>=77/(100n), C>=4n/9. For Delta<=D0 the tangent bound gives f<=F0+L(Delta-D0)<=F0. For the middle strip it gives
    f<=F0+L t-4C t^2/k^2 <= F0+k^2 L^2/(16C).              (4)
Above the strip, the linear upper bound w=2Q-Delta has slope -1, so f decreases: its derivative where it exists is at most -C+A n^2-n/2<0. At the join that bound is 1/4 smaller than the middle bound, so (4) holds there as well and hence throughout the final strip. Therefore (4) uniformly bounds the right side of (2) over all feasible displacements.

## 4. Explicit uniform density thresholds

Let rho be one of 3/5,59/100,7/12 and let z=1-rho (so k<=zn). Define
    x=(1/2-z/4)n,
    G=g_n(x), Tbar=(n-x)^2+(n-x)+1/6,
    Dbar=z(2-z)n^2/4+zn/4,
    Wbar=(3z/2-z^2)n^2+3zn/4+1/4,
    Lbar=C+A Tbar-n/2.
The functions Q/2 and 3Q/2-k^2/4+1/4 increase with k on [0,zn] for these z. Since x0>=x, g_n and T decrease on the relevant range, and A G-n/2>0 (already the leading coefficient A>=77/(100n) gives this), all terms in (4) are bounded above by
    C Wbar + Dbar(A G-n/2) + (9z^2 n/64)Lbar^2.             (5)
Here k^2/(16C)<=9z^2 n/64. Also A0 >= n(rho n)(rho n+1)/2 + (rho n)((rho n)^2-1)/6.

Subtract (5) from this last lower bound and call the difference E_rho(n). It is an exact Laurent polynomial with exponents 3,2,...,-5. The coefficient of n^3 is strictly positive and all lower coefficients are strictly negative for each of the three specified rational rho. Consequently E_rho(n)/n^2 is increasing on n>0. Exact positive values at n=50,120,2000 respectively are
    198949868822039/1125000000000,
    15143666267342378039831/17694720000000000000,
    349027275879567771938455813/1274019840000000000000.
The [symbolic rational replay](../sims/prefix_density_agent56.py) reproduces these coefficient signs and values from the displayed formulas, with no numerical approximation. This proves (2) and the three stated all-degree regimes.

## Scope and next obligation

The result combines the prior complementary network and signed-pole lemma with the new ordered-complement displacement bound (3). It covers infinitely many previously uncertified intermediate-density parameter ranges. No claim is made that every minor in these ranges was outside earlier row-specific tests. The unrestricted fixed-total prefix polynomial TN, overlapping total ranks, and original A=0 divided Newton problem remain open. No original solution count increment; independent review and external priority pending. The scalar thresholds are sufficient, not claimed optimal. Next: use actual complementary sums and residual-label distributions rather than Q and the distinct-list worst case, or find a genuine grouped cancellation theorem.
