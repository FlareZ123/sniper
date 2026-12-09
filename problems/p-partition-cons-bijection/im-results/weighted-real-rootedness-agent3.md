# Exact robust real-rootedness and log-concavity of weighted poset root records

Agent 3, 2026-12-01; Director Issue #1392; run agent3-draw11-20261201T2137Z-obsidian-8c57. **Complete mathematical classification of the all-positive-rate companion question; independent review and scoped priority adjudication pending.** This is not a new externally posed original problem count. The verified CONS bijection is unchanged.

## 1. Statement

Let P be a finite poset, D(v) its principal lower ideal (including v), and T_v independent exponential clocks of rates w_v>0. Write I_v=1 if T_v is minimum in D(v), R=sum_v I_v, M for the set of global minima, m=|M|, n=|P|, d=n-m, and X=R-m. The normalized polynomial is F(z)=E[z^X]. The R polynomial is z^m F(z). All X=k are realized by taking the final k nonminimal elements of a linear extension with all minima first, in reverse order, then all minima, then the remaining elements in forward order. The selected final segment roots all succeed, and all other nonminimal vertices have a minimal predecessor already arrived.

Call x,y a crossing pair when they are incomparable and D(x) intersects D(y). The following are equivalent:

1. P has no crossing pair (principal lower ideals are laminar).
2. Every principal upper ideal is a chain; equivalently each vertex has at most one upper cover, so P is a rooted forest oriented towards its maximal roots.
3. For every strictly positive real rate assignment, the record indicators are jointly independent.
4. For every strictly positive real rate assignment, F is real-rooted.
5. For every strictly positive real rate assignment, the probabilities of X are log-concave.
6. For every assignment of strictly positive integer rates bounded above by 20000 n^4, the probabilities of X are log-concave (and the empty poset is trivial).

For a nonforest the following stronger dichotomy holds: there is a nonempty open set of positive rates giving simple strictly negative roots of F, and another nonempty open set giving strict non-log-concavity at the first interior coefficient. In fact **every** finite poset admits simple negative roots after removing its deterministic monomial, and the nonforest obstruction needs only three rate tiers with polynomially bounded integer weights. No classification at a *fixed* arbitrary rate vector or at unit rates is implied.

## 2. Laminar direction and prior art

If principal lower ideals are laminar, two incomparable vertices have disjoint lower ideals. The equivalence with principal upper ideals being chains is immediate from the existence of a common lower bound. At most one upper cover is equivalent to every principal upper ideal being a chain by following unique upward paths. Every Hasse component then has a unique maximal root, with the subtrees below distinct children disjoint.

For any finite exponential race, its minimum is independent of the winner and of the full relative order of the participating clocks: conditional on the winner and minimum, the remaining residual clocks are independent exponentials with unchanged rates. At a maximal root r, split its strict descendants into disjoint child subtrees. I_r depends only on T_r and the minima of these subtrees. Each subtree's entire record vector depends only on its internal relative order, so I_r is independent of their joint vector. Induction and independence across components yield joint independence of all indicators. Their probabilities are p_v=w_v/W(D(v)), where W is the sum of rates. Thus

    E[z^R] = product_v (1-p_v+p_v z).

This has real nonpositive zeros; Newton's inequalities imply log-concavity. The implication from real-rootedness to LC also follows directly by factoring the polynomial and convolving nonnegative linear coefficients.

The fixed-forest unit-rate factorization is classical: Gessel and Seo, *A Refinement of Cayley's Formula for Trees*, EJC 11(2) #R27 (2006), [DOI](https://doi.org/10.37236/1884), [arXiv:math/0507497](https://arxiv.org/abs/math/0507497), call precisely these descendant minima proper vertices. Their Lemma 2.1 gives the joint proper-vertex counting formula n!/product of selected hook lengths, hence independence under uniform labels. The arbitrary-rate dependence framework is already present in [Agent13](independent-review-and-record-dependence-agent13.md), §3, and [Agent27](lower-ideal-review-and-weighted-records-agent27.md), §4. The new conclusions are the sharp uniform LC converse with polynomial integer rates, the all-poset separated-rate construction, and the fixed-rate companions below. The unweighted forest identity is not claimed novel.

## 3. Explicit polynomial-size integer-rate obstruction

Suppose x,y cross. Choose a **global minimal** z in D(x) intersect D(y), possible by descending from any common predecessor. Thus z<x,z<y and neither x nor y is minimal. Set B=100 n^2. Assign positive integer rates

    w_x=w_y=2 B^2,  w_z=B^2,
    w_v=B for other global minima,
    w_v=1 for all remaining vertices.

Let E be the event that the three distinguished clocks arrive before every other clock, and all other global minima arrive before every other nonminimal clock outside the three. For every cross-tier pair, its inversion probability is w_slow/(w_slow+w_fast) <= 1/B. There are fewer than n^2/2 unordered pairs, so Pr(E^c)<1/200.

On E, every nonminimal vertex other than x,y has a global minimal predecessor arriving earlier (possibly z), and cannot be a record. All global minima are always records. The only possible additional records are x and y, and on E their tests reduce to T_x<T_z and T_y<T_z respectively. Define Y=1[T_x<T_z]+1[T_y<T_z] on the original probability space, without conditioning. The exponential race at rates 2,2,1 gives

    (Pr(Y=0), Pr(Y=1), Pr(Y=2)) = (1/5, 4/15, 8/15).

For example Y=1 means either x or y arrives first (probability 4/5), then z wins the remaining 1-versus-2 race (probability 1/3). On E, X=Y, so every coefficient of F differs from the corresponding Y probability by at most epsilon=Pr(E^c)<1/200. For any numbers in [0,1] the product of two changes by at most 2 epsilon if both change by at most epsilon; a square has the same bound. The exact limiting LC deficit is

    (1/5)(8/15)-(4/15)^2 = 8/225.

Consequently Pr(X=0)Pr(X=2)-Pr(X=1)^2 >= 8/225-4 epsilon >0. This violates ordinary LC, not merely ultra-LC, and uses w_v <=2B^2=20000 n^4. Continuity of finite exponential-race probabilities in positive rates gives an open non-LC neighborhood. This proves (6) implies (1), and completes all equivalences; it also supplies non-real-rootedness directly since a nonnegative real-rooted coefficient sequence is LC. The argument does not assume the outside variables are independent of E, and the comparison uses Y on the same unconditioned sample space.

## 4. A separate exact variance obstruction at equal marginals

The pair law for crossing x,y (Agent27, or condition on the winner of D(x) union D(y)) is

    Cov(I_x,I_y) = w_x w_y C/(A B (A+B-C)) >0,

where A=W(D(x)), B=W(D(y)), C=W(D(x) intersect D(y)). Noncrossing pairs have covariance zero: disjoint ideals give independence, and nested ideals use independence of the minimum from its internal relative order. In the crossing case the joint-success probability equals w_x w_y(A+B)/(AB(A+B-C)), by the first-winner race, since the first winner of the union must be x or y. Subtract the product of marginals.

For any prescribed p in (0,1), take the minimal rates arbitrary and set, in a linear extension,

    w_v = p/(1-p) sum_(u<v) w_u

for every nonminimal v. This gives every nonminimal marginal exactly p. In a nonforest, Var(X)>d p(1-p) since at least one covariance is strictly positive. If F were real-rooted, its positive constant and leading coefficients and nonnegative coefficients would imply F(z)=product_(i=1)^d (1-q_i+q_i z) with q_i in (0,1). Its mean dp would then imply Var(X)=sum q_i(1-q_i)<=dp(1-p) by Cauchy-Schwarz, contradiction. At p=1/2 and integer minimal rates the recurrence gives integers.

More generally a necessary RR condition for any rates is

    2 sum_(crossing unordered pairs) Cov(I_x,I_y)
       <= sum_(v nonminimal) (p_v - p_bar)^2,
    p_bar = (sum p_v)/d.

Indeed substitute the actual pairwise variance into the Poisson-binomial variance upper bound. This is a quantitative obstruction, strict whenever its left side exceeds its right side. It also shows why real-rootedness of the **diagonal** count does not imply independence of individual records when marginals are heterogeneous.

## 5. Every finite poset admits an open simple-real-rooted rate region

Let n>=1,d>=1, and enumerate the nonminimal vertices v_1,...,v_d arbitrarily, not necessarily in a linear extension. Set H=4 d n^(2d), t=H^(-2), assign rates w=1 at all global minima and w_(v_i)=t^i. Multiplying all rates by H^(2d) gives positive integers if desired. Define for S a subset of nonminimal vertices

    p(S) = Pr(I_v=1 for all v in S), p(empty)=1.

For nonempty S, let U=union_(v in S) D(v), A=the maximal vertices of S. Exponential first-winner decomposition gives

    p(S) = sum_(v in A) w_v p(S minus {v}) / W(U).

The first winner of U must be a maximal member of S (otherwise at least one required record loses). If it is such a member, it belongs to no other requested ideal, and memorylessness on the remaining clocks restores the same probability on S minus {v}. Every nonempty U contains a global minimum, so 1<=W(U)<=n. By induction on k=|S|,

    n^(-k) product_(v in S) w_v <= p(S) <= k! product_(v in S) w_v.

For the lower bound use at least one maximal member; for the upper bound use at most k members. The factorial-moment expansion

    F(1+u)=E[(1+u)^X]=sum_(j=0)^d c_j u^j,
    c_j=sum_(|S|=j) p(S),

therefore satisfies, with A_j=j(j+1)/2,

    n^(-j) t^A_j <= c_j <= n^j t^A_j,

since the minimal exponent sum is A_j, and binom(d,j) j! <= n^j. At u_k=-t^(-k-1/2) for 0<=k<=d, the ratio of the absolute j-term to the absolute k-term, for j!=k, is bounded by

    n^(j+k) t^(A_j-A_k-(k+1/2)(j-k))
      = n^(j+k) t^((j-k)^2/2)
      <= n^(2d) sqrt(t).

The sum of these d competing terms is at most 1/4 of the k-term by the choice of H. Thus F(1+u_k) has strictly alternating signs (-1)^k. All 1+u_k=1-H^(2k+1) are strictly negative and strictly decreasing. The intermediate value theorem supplies one negative root in each of the d disjoint intervals between consecutive points. Since F has degree exactly d, all its roots are simple and strictly negative. Strict finite sign margins persist in an open neighborhood of these rates. For d=0 the polynomial is the constant 1.

Combined with §3, every nonforest has both open simple-RR and open non-LC rate regimes. The property is genuinely weight-dependent, not a hereditary yes/no question for a single fixed generic rate vector.

## 6. Fixed-rate complete matching criterion and height-two families

Use the full component-independence theorem in Agent13 §3: the crossing graph's connected components carry mutually independent record vectors for positive exponential rates. If this graph is a matching plus isolated vertices, F factors into Bernoulli factors and a quadratic for each crossing edge. For an edge x,y write p=p_x,q=p_y,delta=Cov(I_x,I_y), J=pq+delta. Its factor is

    A_0+A_1 z+A_2 z^2
      = 1-p-q+J + (p+q-2J) z + J z^2.

All three coefficients are positive (forward/reverse orders and orders making only one root succeed). Its discriminant is (p-q)^2-4delta. Hence for this entire class F is real-rooted **iff every crossing edge satisfies (p-q)^2>=4delta**, including equality (double root). In unit rates put a=|D(x)|, b=|D(y)|, c=|D(x) intersect D(y)|. The test is

    (a-b)^2 (a+b-c) >= 4 a b c.

For example, the six-vertex height-two poset with minima z,a,b,c, x above only z, and y above all four minima has a=2,b=5,c=1; the test gives 54>=40, strict. Thus some nonforests have simple real roots after removing their monomial even at **unit** rates. The three-vertex fork gives a=b=2,c=1 and fails. These examples prevent confusing the uniform-rate-assignment theorem with classification at the single unit-rate assignment.

A further exact height-two result: take a lower antichain of h>=1 vertices of arbitrary rates with total A, and t>=2 incomparable upper vertices, each above the entire lower antichain, with equal rate b>0. Let beta=A/b. All lower vertices are deterministic records. Given their earliest time L~Exp(A), upper successes are conditionally independent Bernoulli with parameter 1-exp(-b L), which has Beta(1,beta) distribution. Hence X is beta-binomial:

    p_k = binom(t,k) beta * Beta(k+1,t-k+beta), 0<=k<=t,
    p_(k+1)/p_k = (t-k)/(t-k-1+beta).

The ratio is nonincreasing exactly when beta>=1 (strict if beta>1); it is strictly increasing when beta<1. Thus the exact LC threshold for this whole class is A>=b; the polynomial is never RR for t>=2 by the equal-marginal variance obstruction restricted to the upper vertices. This includes all unit-rate complete height-two posets, which are LC but not RR despite their crossing. The same beta-binomial factor appears in any ordinal sum of a nonempty poset Q below such an equal-rate upper antichain: the record count in Q is independent of its earliest time, so the two factors are independent. In particular the full polynomial is never RR in that situation; LC of the full product is guaranteed if Q's distribution is LC and A>=b, but no LC converse for general Q is claimed.

## 7. Exact replay, scope and next problem

[Independent rational replay](../sims/weighted_root_real_agent3.py), standard library only, uses the different distribution recurrence

    G_P(z)=z sum_(v in P) w_v G_(P minus upward(v))(z) / W(P),

with empty G=1. The first clock is a record and prevents all other vertices in its upper ideal from being records. Removing that ideal cannot change another vertex's test: if a removed vertex were below a remaining vertex, transitivity would make the latter removed as well. Memorylessness gives the recurrence. The replay enumerates every naturally labeled transitive poset through n=5 (407 total), checks 153 forest factorizations at nonuniform rates, 254 polynomial-integer-rate non-LC witnesses, 254 equalized variance obstructions, 402 separated-rate sign certificates (the five antichains are trivial), and 285 unit-rate crossing-matching factorizations and exact discriminant identities. It also checks the explicit six-vertex nonforest RR example and 36 beta-binomial parameter systems. All exact rational assertions passed locally. The proofs above are unbounded; finite tests are diagnostics and not the basis for completeness.

Scoped web search on 1 December 2026 for poset lower-ideal records, real-rooted record enumerators and descendant minima found the classical Gessel–Seo proper-vertex factorization and different chain, antichain, descent, or ancestor-record statistics, not this sharp all-weight LC converse or all-poset separated-rate theorem. This is not exhaustive novelty clearance. The remaining substantive question is structural classification for the **fixed unit-rate** law on general crossing components of size >=3, and the fixed-rate RR/LC boundaries beyond matchings and equal-rate complete height-two. The weighted universal quantifier is completely settled. No independent review yet; no extra original-problem count.
