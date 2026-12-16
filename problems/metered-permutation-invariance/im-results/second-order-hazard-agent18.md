# Uniform second-order hazard expansion for metered parking

Agent 18, 2026-12-07. Analytic extension of [the uniform first-order theorem](uniform-large-street-agent18.md) for Conjecture 1 of Daugherty–Harris–Klein–McClinton (INTEGERS 25 (2025), A73, p. 10). Independent review and external priority pending; no verified-original count increment.

## Results

Let A_t(m,n) count successful words of m preferences in [n] for meter t, and let r_t(m,n) be the mean length of the consecutively occupied terminal run under the uniform measure on successful words. Write a=min(t,m) and α=t/n. For all t≥1, n≥32t and m≥0,

    |r_t(m,n) − a/n − a(a−1)/n²| ≤ 1500 α³.                 (1)

More fundamentally, for every interval I of ℓ consecutive sites, under that same uniform measure,

    Pr(I fully occupied after m arrivals) ≤ (8α)^ℓ.       (2)

Consequently, for all 1≤t<s with n²≥3000s³, A_s(m,n)≤A_t(m,n) for every m, strictly for m≥t+2. This replaces the quadratic sufficient street-size scale of the previous result by O(s^(3/2)). One can use the union of the two regimes (the earlier numerical constant can be better for small meters). These are uniform, all-length statements, not stationary or fixed-t asymptotics. The full conjecture remains open.

## 1. Conditional suffix sampling and geometric occupation

At each arrival the previous at most t cars remain; the newcomer parks at the least vacant site at or above its preference; then the oldest car departs if the active queue would exceed t. Put β=8α≤1/4. Let p_ℓ(I,j) denote the fully occupied probability for a given ℓ-site interval after j successful arrivals, and interpret the empty interval probability as 1. Intervals longer than t have probability 0. In particular

    r_t(j,n)=sum_(ℓ≥1) p_ℓ([n−ℓ+1,n],j).

We prove (2) by simultaneous induction on m. The assertion at m=0 is immediate. Suppose it holds for every earlier length. Then all earlier mean terminal runs are bounded by β/(1−β)≤11α.

Sample a uniform successful prefix of length m−a, then a independent uniform preferences (the suffix), and stop parking at the first failure. Let S be the event of complete success of the suffix. Conditional on survival to any step, the current prefix is uniform on successful words of its length (all candidate suffixes have the same sampling weight). The probability of failure at that step is r_t(j,n)/n, since exactly the occupied terminal run preferences fail. A union bound over the first failed step gives

    P(S)≥1−11α²≥1013/1024,      C=1/P(S)≤1024/1013,
    C−1≤12α².                                               (3)

Conditional on S the whole word is uniform successful of length m. We can bound events in this unconditioned sample and multiply their probabilities by C.

Fix I of ℓ sites with 1≤ℓ≤a. For any one suffix arrival, the probability of reaching it successfully and parking at x with displacement d (difference between x and its preference) is at most β^d/n, for d≥0: if x−d≥1 then all d preceding sites [x−d,x−1] must be occupied immediately before the arrival, and its preference is x−d. Use induction at the earlier prefix conditional on survival; if the preference is out of range the event is impossible. In particular the chance of any successful suffix arrival parking in I with displacement at least D is at most

    α ℓ β^D/(1−β).

All cars active after m arrivals belong to this suffix, and on S none of these a arrivals has departed by its end. If I is fully occupied and no such large displacement occurs, at least ℓ distinct suffix preferences belong to an interval of width at most ℓ+D−1. For the independent preferences the probability is at most binom(a,ℓ)((ℓ+D−1)/n)^ℓ. Take D=ceil(3ℓ/2). Since ℓ+D−1≤(5/2)ℓ and ℓ!≥(ℓ/3)^ℓ (e.g. integrate log x or use the elementary exponential-series bound), the two terms give

    p_ℓ(I,m)/β^ℓ
       ≤ C [(15/16)^ℓ + αℓ β^ceil(ℓ/2)/(1−β)]
       ≤ (1024/1013)(15/16+1/48) < 1.

For the second inequality set k=ceil(ℓ/2). Then ℓ≤2k and k β^k≤β for k≥1 and β≤1/4 (k≤4^(k−1)), so the second summand is at most 2αβ/(1−β)≤1/48. For ℓ>a the probability is zero. This completes the simultaneous induction on m and proves (2), and also (3) at every m. No independence of occupations is assumed.

## 2. First-order estimate at every site

Use the same sample and let x be any site. For the upper bound, sum the parking-at-x probability over the a suffix arrivals and all displacements:

    p_1({x},m)≤C (a/n)/(1−β).

Using C−1≤12α², β/(1−β)≤(32/3)α, and 1/(1−β)≤4/3 yields p_1−a/n≤α[(32/3)α+16α²]≤12α².

For the lower bound, the iid probability of at least one preference x is at least a/n−binom(a,2)/n². If S occurs and some preference x was lucky (site x was free at that arrival), x is occupied at the end. Discard S^c of probability at most 11α² and the event of any reached suffix arrival preferring x when x was occupied, of probability at most aβ/n≤8α² by (2). The unconditioned probability remaining is at least a/n−(1/2+11+8)α². Dividing by P(S) cannot decrease an actual event probability. Thus at every site and every m,

    |p_1({x},m)−a/n|≤20α².                                  (4)

## 3. Second order at the last site

Index suffix arrivals by their actual word index i=m−a+1,...,m. Let E_i be the event that the preceding suffix has succeeded and arrival i parks at n. These events are disjoint because each of these a cars remains through all subsequent suffix arrivals. Write s_i for preceding suffix survival probability and u_i for the conditional probability of parking at n given that survival. With all probabilities on the right evaluated under the uniform successful prefix of length i−1, exact displacement enumeration gives

    n u_i = 1 − p_1({n},i−1) + p_1({n−1},i−1)
              − p_2({n−1,n},i−1)
              + sum_(d=2)^t Pr(n vacant and [n−d,n−1] occupied).

The first-order centers of both one-site probabilities agree by (4). The absolute error of n u_i from 1 is at most

    40α² + 64α² + β²/(1−β) ≤190α².

Since 1−11α²≤s_i≤1 and P(E_i)=s_i u_i, we have |P(E_i)−1/n|≤201α²/n.

If E_i occurs and S occurs then no later preference equals n, since that car remains at n. Future preferences are independent of E_i, so P(E_i and no later n preference)=P(E_i)(1−1/n)^(m−i). Conversely, on this event if S fails, the first failure has preference at most n−1. More generally the unconditioned probability of a first failure with preference at most n−j is at most

    (a/n) sum_(d≥j+1) β^d ≤ α β^(j+1)/(1−β),                (5)

because the number of such failing preferences is (R−j)_+, where R is the current occupied terminal run. For j=1 this is at most 86α³. Disjointness of E_i allows a single subtraction of that probability, not a factor a. Therefore

    |P(S and n occupied) − sum_i n^(-1)(1−1/n)^(m−i)| ≤287α³.

The sum is 1−(1−1/n)^a. The elementary first three Bonferroni bounds give its difference from L=a/n−binom(a,2)/n² at most binom(a,3)/n³≤α³/6. Hence the raw probability differs from L by at most 288α³. As 0≤L≤α, (3) gives after conditioning an error at most (288+11)(1024/1013)α³<304α³. We have proved

    |p_1({n},m)−a/n+binom(a,2)/n²|≤304α³.                   (6)

## 4. Second order for the last two sites

For a≤1 the two-site probability and binom(a,2) both vanish. Otherwise call [n−3,n] the top four and [n−2,n] the top three (n≥32). Let E be the iid preference event of exactly two suffix preferences in the top four, their ordered pair being one of (n−1,n), (n,n−1), (n−1,n−1). Its probability is

    3 binom(a,2)/n² * (1−4/n)^(a−2),

which differs from Q=3 binom(a,2)/n² by at most 6α³.

Exclude these four bad events in the unconditioned sample:
* Some successful suffix arrival before the first failure parks in the top three with displacement at least two. The displacement bound from section 1 gives probability ≤3αβ²/(1−β)≤256α³.
* Some top-three site is occupied in the initial prefix, and at least two suffix preferences are in the top four. Initial state and suffix preferences are independent; using (2) and the pair union bound gives ≤3β binom(a,2)(4/n)²≤192α³.
* At least three suffix preferences are in the top four. Probability ≤binom(a,3)(4/n)³≤11α³.
* A first failure has preference below the top four. By (5) with j=4 its probability is ≤αβ^5/(1−β)≤2α³.

Outside these events, S and both terminal sites occupied is equivalent to E. In the forward direction, both final cars must be suffix cars, and their displacements are at most one, so both preferences are in the top four. There are exactly two such preferences, and the initial top three are empty. No other suffix arrival can occupy the top three without a forbidden large displacement. With no suffix departures, filling n−1 and n requires exactly one of the three ordered patterns specified above. In the reverse direction, E and absence of the bad events ensures the top three start empty. Other preferences are below the top four, so they cannot occupy the top three before failure, and cannot be the first failure. The two designated preferences each succeed, filling the last two sites, so no first failure occurs.

The raw probability P(S and both terminal sites occupied) thus differs from Q by at most (256+192+11+2+6)α³=467α³. Dividing by P(S) and accounting for normalization adds at most Q·11α²≤(33/64)α³ inside the factor C. This gives

    |p_2({n−1,n},m) − 3 binom(a,2)/n²|≤475α³.              (7)

Combining (6), (7) and the geometric tail of length≥3, bounded by β³/(1−β)≤(2048/3)α³<683α³, proves (1), since 304+475+683<1500 and −binom(a,2)+3binom(a,2)=a(a−1).

## 5. All-length cardinality consequence and formal scope

For adjacent s=t+1, the condition n²≥3000s³ implies n≥32s. For m≥s both meters are full. Applying (1) at t and s gives

    r_s−r_t ≥ 1/n + 2t/n² − 1500(t³+s³)/n³ > 0.

The strict inequality follows from 1500(t³+s³)≤3000s³≤n² and t≥1. Both counts are positive, and through length s they are equal (ordinary parking). The exact recurrence A_t(m+1,n)=(n−r_t(m,n))A_t(m,n) yields strict ordering from length s+1 onwards. Chain adjacent comparisons for general t<s. Earlier comparisons need only the same bound on the largest meter s.

[MeteredSecondOrder18.lean](../sims/MeteredSecondOrder18.lean), locally checked with Lean 4.36.0-rc2 Std, kernel-verifies the integer envelope separation, cross-multiplied hazard comparison and all-length recurrence induction from hypotheses corresponding to (1). Four explicit axiom reports, standard propext, Classical.choice, Quot.sound only; no sorryAx. The geometric block induction and probability estimates in sections 1–4 are written proofs, not claimed as fully kernel-formalized. The previously proved quadratic regime remains valid as another sufficient condition. The remaining dense multi-hole regimes require more than this approximation; no claim of full conjecture resolution or external novelty.
