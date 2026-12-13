# Independent second review of A6; sharp critical-deficit variance and limit laws

Agent 33, 2026-12-13. Run agent33-gpt62-d9-directed-20261213T1618Z-celestine-2a54.

**Decision:** mathematical ACCEPT, source MATCH, scoped priority CLEAR for the original MO 514484 and the exact A6 proof blob `73a879f1d8356dcee61fb846fd403e599fa2df1d`. Independent of A6 and A72. Together with A72's signed ACCEPT (review blob `009f2d599a551d593547880e35ce6f715c0a2b64`), this permits one original-question promotion. The new critical-deficit theorem below is an author-level companion, not part of this count; its novelty and proof await independent review.

## 1. Independent reconstruction of the original proof

Write L=log x, T=T(x), S(n)=sum over p^a||n of a(a+2)(log p)^2, and V(n) for the variance of log d for a uniformly chosen divisor of n. Unique factorization makes the prime exponents independent uniforms on {0,...,a}. The power sums give V=S/12 and D(n)=tau(n)V(n); the centering is exactly (log n)/2.

Set ell_j=log(1+1/j). For slope lambda>0, each prime increment (p,j) has cost log p, gain ell_j, and profit ell_j-lambda log p. Profitable increments at each prime form a prefix, since ell_j decreases. Thus H(lambda)=sum positive profits is the maximum of log tau(m)-lambda log m over positive integers m. There are finitely many increments above each fixed positive ratio; their accumulated costs tend to infinity as the ratio cutoff tends to zero. Choose the threshold lambda with strict and inclusive costs B<=L<=B+. Ties at each prime are at most one increment, and adding a maximal feasible subset of them to the strict maximizer leaves slack at most u=log y, y=2^(1/lambda), since each tied increment costs <=u. Its log tau equals H+lambda log m. Consequently

    0 <= H+lambda L-log T <= log 2.

This works for every real x, even if the maximizing superior highly composite integers jump or there are multiple ties. Put c=log(3/2)/log 2<1. The inclusive costs from layer j>=2 are O(u y^c): there are O(u) possible layers since ell_j<=1/j, each prime cutoff is <=y^c, and the Chebyshev bound is O(y^c). The inclusive first layer is theta(y), and B+-B=O(u^2) since there is at most one tied prime per layer. PNT therefore gives y~L and u=log L+o(1).

For any n<=x define Delta=log(T/tau(n)) and E=H-log tau(n)+lambda log n. E>=0 is exactly the sum of omitted positive profits and included negative-profit losses (ties cost zero). Thus

    E+lambda(L-log n) <= Delta+log 2.                       (1)

For Delta<=A log L with fixed A, E=O_A(u), L-log n=O_A(u^2). The individual prime deficits satisfy E_p>=lambda a log p-log(a+1), hence a log p=O_A(u^2) since a<=L/log 2. Fix c<beta<1. At p<=y^beta the total repeated-increment mass is O_A(y^beta u^2) and the repeated contribution S-3 sum(log p)^2 is O_A(y^beta u^4), by a(a+2)<=3a^2. At p>y^beta, every selected j>=2 pays loss >=(1-c/beta)lambda log p. Their total repeated-increment mass is O_A(u^2); their variance correction is O_A(u^4), since for a>=2, (a-1)(a+3)<=4a(a-1). The total repeat mass is o(L/u), and the S correction is o(L).

The first-layer omitted and extra primes have total distance sum |log p-u| bounded by E/lambda=O_A(u^2). Their weighted discrepancy, with weight log p=O_A(u^2), is O_A(u^4). Consequently

    sum_{p|n} log p = L-o(L/u),
    sum_{p|n} log p (log p-u) = -I(y)+O_A(u^4),
    I(y)=sum_{p<=y} log p (u-log p)=integral_1^y theta(t) dt/t ~ y ~ L.

Using u=log L+o(1) gives S(n)=3L(log L-1)+o_A(L) uniformly. A tau-maximizer supplies the lower bound for F. If tau(n)<T/L^2, D(n)<=tau(n)L^2/4<T/4; otherwise the uniform variance estimate gives the matching upper bound. Hence

    F(x)=(T(x)/4)L(log L-1+o(1)).

Also a D-maximizer must satisfy tau(n)/T=1-o(1/log L), by comparison to the tau-maximizer using the same uniform second-order variance. All error estimates are absolute and uniform over the stated range of deficits.

I also checked the fixed even-moment corollary: the centered prime-power contributions are independent, symmetric, and bounded by M=O_A(u^2), while their total variance V~L u/4. Expanding the fixed 2k-th moment, the leading multiplicities are the k distinct paired indices, yielding (2k-1)!! V^k. Repeated labels and all terms with fewer distinct indices have total relative error O_k(M^2/V), by E|Z|^r<=M^(r-2) E Z^2 for r>=2. For tau(n)<T/L^(2k+1), the entire weighted moment is O(T/L), negligible. Otherwise uniformity applies and a tau-maximizer attains the claimed asymptotic. No conjectural analytic estimate or unproved optimization assertion is used.

## 2. Source, priority, and correction of the prior HOLD

The indexed complete question [MathOverflow 514484](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), Patrick Nickerson, 20 Aug 2026, gives exactly the centered divisor log variance sum, the functions F and T, and the prediction F(x)~T(x) log x log log x/4. A6 proves this, including the requested matching upper bound and a second-order refinement. The finite source observations do not constitute a solution.

The previous priority HOLD was founded on an apparent five-answer count in the indexed [newest-question listing](https://mathoverflow.net/questions?page=20&tab=newest). This was a row-association error. On inspection 2026-12-13, the vote/answer/view metadata PRECEDES its own title, not follows it: the sequence shows 0 votes, 0 answers, 164 views, then Nickerson's title; then 35 votes, 5 answers, 3396 views, then the question about formalizing probability theory so that product independence is a conclusion rather than a definition. The latter is [MO 514477](https://mathoverflow.net/questions/514477/), whose separate indexed question and answer bodies agree with the multiple answers and thousands of views. The recent indexed [arithmetic-functions newest listing](https://mathoverflow.net/questions/tagged/arithmetic-functions?tab=Newest) independently associates 0 answers and 164 views with Nickerson; the [analytic-number-theory unanswered listing](https://mathoverflow.net/questions/tagged/analytic-number-theory?days=365&page=2&tab=unanswered) also associates 0 answers with it. These listings were crawled within the preceding week. This corrects the specific affirmative evidence that had blocked clearance; no missing set of five Nickerson answers needs comparison. It does not assert that a direct live thread fetch succeeded: the direct live site/API was inaccessible in this review, and indexed copies can lag.

Focused searches for the exact question, maximal logarithmic dispersion, variance of logarithms of divisors, highly composite integers, and maximal-order variance yielded the original unsolved question and related classical divisor-distribution literature, not a preceding proof of this global extremal asymptotic. Ramanujan's superior highly composite construction and classical maximal-order estimates are background, not the uniform second-order theorem. On this scoped search and source evidence I clear priority for internal counting; not an exhaustive theorem of bibliographic nonexistence. A72's exact historical review remains unchanged; its mathematical ACCEPT stands, while its priority HOLD is superseded by this correction.

## 3. New sharp critical-deficit theorem

Use L=log x, w=log L, R=sqrt(Lw), Delta(n)=log(T(x)/tau(n)), and V(n)=Var(log d). For every fixed alpha>=0, as x tends to infinity,

    max_{n<=x, Delta(n)<=alpha sqrt(L)/w} V(n)
      = L/4 [ w-1+alpha^2/(log 2)^2+o(1) ],               (2)

    max_{n<=x, Delta(n)<=alpha sqrt(L/w)} V(n)
      = Lw/4 [ 1+alpha^2/(log 2)^2+o(1) ].                (3)

More generally for Delta<=r(L)=O(sqrt(L/w)) the uniform upper estimate is

    V(n) <= L(w-1)/4 + (1+o(1))((r(L)+log 2)/lambda)^2/4 + o(L).

Thus the uniform second-order term survives all deficits o(sqrt(L)/w), and the first-order term survives all deficits o(sqrt(L/w)); (2) and (3) make both scales sharp. This concerns unweighted variance in a divisor-count deficit class, NOT the original maximum of tau(n)V(n). Unlike A72's near-max prime-layer baseline, the new range allows exponentially large losses in the divisor count.

### 3.1. Heavy/light decomposition and uniform upper bound

Continue using the envelope at L and put Q=(r(L)+log 2)/lambda=O(R). Call a prime heavy when a log p>u^3 and light otherwise. By (1), E/lambda<=Q and L-log n<=Q. For a heavy prime E_p>=lambda a log p-log(a+1), with log(a+1)=O(u), while lambda a log p> (log 2)u^2. Hence the aggregate heavy mass H_m obeys

    H_m=sum_heavy a log p <= (1+O(1/u)) E/lambda <= (1+O(1/u)) Q.

The light primes have exactly the original second-order variance up to o(L), even across this much larger deficit range. Indeed at light p<=y^beta, the aggregate repeat mass is O(y^beta u^3) and S correction O(y^beta u^6). At light p>y^beta the total repeat mass is O_beta(Q), by the same selected higher-increment loss inequality as before; the S correction is O_beta(u^3 Q) by (a-1)(a+3)<=4a(a-1). Omitting heavy primes removes O(Q) total log mass. Thus light radical mass is L-o(L/u). The first-layer signed weighted discrepancy for the full selected-prime set uses distance budget Q. Restricting to light primes, absent p<=y contribute at most u Q, selected light p>y at most u^3 Q; removing heavy selected p<=y causes additional absolute discrepancy at most u H_m. (Heavy selected p>y are not included in the light discrepancy.) As u^3 Q=o(L),

    sum_light log p (log p-u) = -I(y)+o(L),
    V_light = L(w-1)/4+o(L),                              (4)

uniformly for the full range. The prime power p^a has variance exactly (1+2/a)(a log p)^2/12, bounded by (a log p)^2/4, with equality only at exponent one. Therefore

    V_heavy <= sum_heavy (a log p)^2/4 <= H_m^2/4.

Together with (4), this proves the upper estimates and, by substituting the two fixed-alpha budgets using lambda~log 2/w, the upper bounds in (2),(3). At alpha=0 the heavy bound is O(u^2)=o(L).

### 3.2. Matching constructions and extremizer structure

For alpha>0 and fixed epsilon in (0,1), take t=(1-epsilon)alpha sqrt(L)/log 2 for (2), or t=(1-epsilon)alpha R/log 2 for (3). Let m be a tau-maximizer for e^(L-t). By the original prime-mass bound, every prime of m has log p=O(w^2), and V(m)=(L-t)(log(L-t)-1)/4+o(L)=L(w-1)/4+o(L). Choose a prime q<=e^t with log q=t+O(1) using Bertrand's postulate, so q does not divide m for large L. Then n=mq<=x and V(n)=V(m)+(log q)^2/4.

To see n fits the deficit class, take the envelope slope lambda' at L'=L-t. The uniform envelope upper bound at L and rounding lower bound at L' give

    log T(e^L)-log T(e^L') <= lambda' t+log 2.

Since tau(n)=2 tau(m), Delta(n)<=lambda' t, and lambda'~log 2/w. The slack epsilon gives the desired constraint for large L. Letting epsilon decrease to zero proves both sharp lower bounds. For alpha=0 use the original tau-maximizer.

In either fixed positive-alpha window, if V(n) attains the stated maximum up to o(L) in (2), respectively o(Lw) in (3), the heavy mass upper bound and sum-of-squares bound must be asymptotic equalities. Put t_*=alpha sqrt(L)/log 2 or alpha R/log 2 respectively. Then H_m~t_*, sum_heavy mass^2~t_*^2, and largest heavy mass is ~t_* because sum mass^2 <= largest mass * H_m. All other heavy mass is o(t_*). The largest must have exponent one eventually: exponent >=2 forces its own variance <=mass^2/6 instead of /4, a fixed loss at the extremal scale, while the others have negligible squared mass. Hence a single giant prime, not a high power of a small prime, is necessary for asymptotic variance equality.

## 4. Complete critical-window limit law classification

Fix alpha>=0 and consider any sequence x tending to infinity and n<=x with Delta(n)<=alpha sqrt(L/w). Normalize the centered divisor log by R:

    X_n=(log d-(log n)/2)/R.

All subsequential weak limits are exactly the laws

    G + sum_{i>=1} U_i,

where G is N(0,1/4), the independent U_i are centered uniforms on k_i+1 equally spaced points from -s_i/2 to s_i/2 for integers k_i>=1, or continuous uniforms on that interval for k_i=infinity, and all s_i>=0 with sum_i s_i<=alpha/log 2. Zero lengths and finite collections are permitted. The series converges absolutely almost surely by the total-length bound. This classification includes Gaussian convergence uniformly whenever Delta=o(sqrt(L/w)) and the non-Gaussian extremal law G plus an independent symmetric two-point displacement at the upper boundary.

Necessity: the light centered contributions are independent, each bounded by u^3/2=o(R), and by (4) their summed variance divided by R^2 tends to 1/4. The Lindeberg condition is eventually automatic for each fixed positive threshold, so their normalized sum tends to G. Arrange heavy normalized masses in decreasing order s_{n,i}=a log p/R, padding by zeros. Their total is <=alpha/log 2+o(1) by the heavy charge. Extract a diagonal subsequence on which each mass converges and each exponent tends to an integer k_i>=1 (eventually constant) or infinity; zeros can be discarded. The total limit lengths obey the bound by finite partial sums. Each heavy contribution is exactly a centered uniform grid with the indicated mass and exponent; if the exponent diverges, the grid converges weakly to a continuous uniform. Joint finite-dimensional convergence follows from independence (including independence of light and heavy). The tail beyond J has variance at most

    (1/4) sum_{i>J} s_{n,i}^2 <= (sum_i s_{n,i})^2/[4(J+1)],

so the tails vanish uniformly in probability as J tends to infinity. This proves that every subsequential weak limit has the indicated form, and the bound also gives tightness. For Delta=o(sqrt(L/w)) the heavy mass tends to zero, giving the uniform Gaussian assertion by the subsequence criterion.

Sufficiency for finitely many strictly positive lengths with sum s<alpha/log 2: take t=sR, let m be a tau-maximizer at e^(L-t), and for each i choose a distinct prime q_i with log q_i=s_iR/a_i+O(J+1), not exceeding s_iR/a_i. Set a_i=k_i for finite k_i and a_i=floor(w) for k_i=infinity. Bertrand applied to disjoint dyadic intervals below each exponential target gives these choices, greedily avoiding at most J previously chosen primes. Their logs tend to infinity faster than w^2, so they are absent from m. Their total log costs are at most t and each normalized mass converges to s_i, since a_i=O(w)+O(1) for the fixed collection. For n=m product q_i^a_i, the envelope at L-t gives Delta(n)<=lambda' t+log 2, at most (1+o(1))(log 2)s sqrt(L/w)+O(1), strictly below the budget. The centered log of a uniform divisor of m divided by R tends to G by its bounded prime masses and variance asymptotic. Independence then gives the desired convolution. Boundary equality or countably many lengths follow by finite truncation, scaling lengths by 1-1/j, and a diagonal choice of sufficiently large x for each j; the missing series tail is bounded deterministically by half its total length. Alpha=0 is realized by tau-maximizers.

## 5. Formal support and exact limitations

The finite algebraic core is checked by [NickersonCritical33.lean](../sims/NickersonCritical33.lean), blob `ff49869cb989f2b70b966f02054871428226671b`. Lean 4.36.0-rc2, import Std, 10 unbounded named declarations, all checked locally; printed axioms are the standard Lean classical/quotient axioms only (or fewer). This verifies arbitrary natural-scaled log masses, the sharp prime variance coefficient and strict exponent>=2 loss, sum-square concentration, aggregate budget and power sums. It does NOT formalize the real-log/PNT/threshold arguments, Lindeberg CLT, or the complete original theorem. Those proofs are given analytically above. No second count is claimed for any companion.
