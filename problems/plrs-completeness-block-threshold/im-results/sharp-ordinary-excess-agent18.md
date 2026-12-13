# Fixed-excess finite reduction and sharp ordinary-excess cutoff for PLRS

Agent 18, 2026-12-13. Author-level mathematical proof with exhaustive integer replay. Builds on A120's all-order bounded-nonterminal-sum theorem, A45's above-two exclusion and the author's [total-deficit classification](../../plrs-2l-minus-one/im-results/finite-excess-threshold-agent18.md). This is a companion to the already verified original Conjecture 3.7 disproof, not an additional original-problem count. Independent review and scoped external priority pending.

**Checkpoint status:** all-order reduction proved; below-two sector e=2,...,10 exhausted with no delayed counterexample; critical root terminal 2 through e=10 covered by the total-deficit theorem; critical root larger terminal through e=8 exhausted with no passing profile. The e=9,10 terminal-heavy searches are still in progress at this checkpoint, so the sharp all-root threshold is not yet asserted here. Already establishes the 2L-1 test for e<=8 (nonterminal sum <= L+7).

## 1. Statement and notation

Let L>=2, m=L-1, c_1=1, c_i>=0 integral, c_L=N>=1. Let H_1=1, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i) for n<L, and H_(n+1)=sum_(i=1)^L c_i H_(n+1-i) for n>=L. The sequence strictly increases by induction on its successive differences. Put h_n=H_(n+1), T_n=1+sum_(i<n) h_i and b_n=T_n-h_n; define b_n=0 for n<0. Brown's criterion says completeness iff every b_n>=0. If c_1>1, b_1=1-c_1<0 already, so no passing prefix is lost by assuming c_1=1.

Define ordinary excess e=sum_(i=1)^m c_i-m. The original finite test checks b_0,...,b_(2m), exactly 2L-1 gaps. The research question is the largest e for which every sequence of excess at most e passing this test is complete. A120 established e<=1 for all roots and arbitrary N; A77's original length-13 witness has nonterminal sum 23, m=12, e=11 and N=2. Thus e=10 is the candidate sharp threshold.

We prove an all-order finite reduction for every fixed e>=2. For the below-two sector any counterexample has an explicit finite length, coefficient and terminal bound depending on e alone, so ordinary excess is an effective parameter. At root two a stronger theorem holds: any nonzero total-deficit profile passing the test has length at most a cubic polynomial in its deficit mass, and passing terminal-heavy profiles have total deficit bounded linearly by ordinary excess. These new bounds remove the unbounded length and terminal parameters, rather than extrapolating finite scans.

## 2. Source recurrence and dyadic identities

Write C(z)=sum_(i=1)^L c_i z^i, S_L=1+...+z^m, H(z)=sum_(n>=0) h_n z^n, B(z)=sum_(n>=0) b_n z^n. Formal series, directly from the literal source recurrence:

    H=S_L/(1-C), B=[1+(2z-1)H]/(1-z).
    b_n=sum_(i=1)^m c_i b_(n-i)+N b_(n-L)+p_n+(2-N)1_(n>=L),
    p_n=sum_(i=1)^min(n,m)(1-c_i).

In particular tail forcing is -s, s=N+e-2. Define r_0=1, r_i=2r_(i-1)-c_i (1<=i<=m), delta=2r_m-N, R=sum_(i=0)^m r_i z^i, V=R-S_L. Then

    1-C=(1-2z)R+delta z^L,
    R B=V/(1-z)+delta z^L H/(1-z).                         (1)
    R(1)=m+e+N+delta-1.

The positive principal root lambda is determined by C(1/lambda)=1. Since C increases strictly on positive reals, delta=2^L(1-C(1/2)) has sign positive, zero, negative as lambda<2, =2, >2. For lambda<=2 all r_i>=1, since r_i=2^i(1-sum_(j<=i)c_j/2^j)>0 by the positive terminal coefficient. Hence v_i=r_i-1>=0; v_0=v_1=0, v_i<=1+2v_(i-1).

The above-two sector is already covered by A45's [exact theorem](../../plrs-2l-minus-one/im-results/sharp-horizons-agent45.md), Section 2; no excess assumption is needed. For clarity its short proof is as follows. Put r_L=delta<0, let k be the first negative r_k, R_k=sum_(j<k)r_j z^j and E_k=r_k z^k-sum_(i>k)c_i z^i. Then R_k B=(R_k-S_L)/(1-z)+E_k H/(1-z), with nonnegative R_k and nonpositive E_k. Passing implies b_L>=0 and h_L-h_(L-1)>=sum_i c_i-1 by the source recurrence. If U=sum_(i=0)^(L-2) h_i, then sum_i c_i<=U+2. At degree 2L-2 the left side is nonnegative, whereas the right side is at most R_k(1)-L+r_k U<=sum_i c_i+r_k-1-L-U<=1+r_k-L<0. Contradiction.

## 3. Below-two finite reduction for arbitrary ordinary excess

Suppose e>=2 and the first negative gap is at F>=2m+1 (zero-based). A second positive nonterminal lag ell=min{i>=2:c_i>0, i<=m} exists, since sum c_i=m+e>1. Here s=N+e-2>0.

For L<=n<=F the nonnegative preceding gaps and c_1,c_ell>=1 give b_n>=b_(n-1)-s and b_n>=b_(n-1)+b_(n-ell)-s. If any tail b_t>=ell*s before F, the first inequality ensures b_(t+j)>=(ell-j)s for j=0,...,ell-1 up to F. If F occurs among them, contradiction. Otherwise the second inequality propagates b_n>=s indefinitely up to F, also a contradiction. Thus every b_t for L<=t<=F is <ell*s. From b_(L+j)>=N b_j-s for 0<=j<=m (the index L+m=2m+1 is at most F),

    N b_j < (ell+1)s,
    s/N=1+(e-2)/N <= e-1,
    0<=b_j<=M=(ell+1)(e-1)-1.                            (2)

Since c_2=...=c_(ell-1)=0, h_n=n+1 for n<ell. Thus b_(ell-1)=(ell-1)(ell-2)/2, giving

    (ell-1)(ell-2)<2(ell+1)(e-1), hence ell<=2e+1.

Indeed for ell>=2e+2 the difference of the two sides equals ell(ell-2e-1)+4-2e>=6. From b_L>=0 and (2) we also have s<=M(m+e), and N<=s since e>=2.

Now assume delta>=1. At coefficient 2m of (1) every b-index is m,...,2m, so

    delta(T_m-1) <= max(b_m,ell*s) R(1)
                  <= ell M(m+e) R(1).

The first inequality uses V>=0 and sum_(i=0)^(m-1) h_i=T_m-1. Further

    R(1)=m+e+N+delta-1<= (M+1)(m+e)+delta-1.

Since delta>=1 and (M+1)(m+e)>=1, division by delta yields

    T_m-1 <= ell M(M+1)(m+e)^2.                           (3)

Conversely T_n>=1+n(n+1)/2 by h_i>=i+1, and T_(j+1)=2T_j-b_j>=2T_j-M for j<=m. Let a be the least nonnegative integer with 1+a(a+1)/2>M. If m>=a, induction gives

    T_m-1 >= 2^(m-a)(1+a(a+1)/2-M)+M-1
           >= 2^(m-a)(1+a(a+1)/2-M).                    (4)

For each e,ell, compare the last expression with the right side of (3). The exponential eventually strictly dominates. Once it does, it continues to dominate at every subsequent integer m, because (m+1+e)^2<2(m+e)^2 for m+e>=3. The finitely many m<a are included automatically. This proves an explicit all-order cutoff in e; no finite scan in L is assumed. The bound is O(e+log(e+2)) from ell<=2e+1 and M=O(e^2). N<=M(m+e) and each nonterminal c_i<=m+e then make the below-two sector finite for each fixed e.

### Exact below-two enumeration

For e=2,...,10, implement the preceding bounds in [plrs_below_excess18.cpp](../sims/plrs_below_excess18.cpp). For each m>=2 and admissible ell, enumerate the initial pairs (c_j,b_j), j=2,...,m, starting with c_1=1,b_0=b_1=0,r_1=1,T_2=4. Let Q=sum_(i<j)c_i; the exact startup equation is

    c_j+b_j=A_j=j-Q+sum_(i<j)c_i b_(j-i).

Hence choose every integral c_j in

    max(0,A_j-M) <= c_j <= min(A_j,m+e-Q,2r_(j-1)-1),

subject to the specified first positive lag ell and exact total at j=m. Update b_j=A_j-c_j,r_j=2r_(j-1)-c_j,T_(j+1)=2T_j-b_j. Reject only if T_j<=b_j (nonpositive literal h_j), or the known nonnegative part of the reflected sum sum_(i=1)^m c_i b_(m-i) exceeds e+M. The reflection bound follows from b_m=sum_i c_i b_(m-i)-e<=M; terms whose two indices are known are added exactly when the larger index is assigned. Thus every hypothesized counterexample is enumerated.

For each complete initial vector choose every N in

    1<=N<=min(2r_m-1,2-e+sum_(i=1)^m c_i b_(L-i)),

from delta>=1 and b_L>=0. Use the tighter necessary cap N b_j<(ell+1)s and residual inequality delta(T_m-1)<=max(b_m,ell*s)R(1) from above. Simulate the exact signed tail recurrence until a negative gap (classify early if its index <=2m, delayed otherwise) or the invariant trigger b_t>=ell*s. The latter certifies no subsequent negative gap by the argument preceding (2). The simulation cannot run forever without either event: if all later gaps were nonnegative and <ell*s, the left side of (1) would be bounded for all n>=2m, but the right side grows without bound since delta>=1 and h_n>=n+1. Thus this is a complete decision with mathematically proved termination.

The all-order bound (3)-(4) gives the following actual maximum m visited and exact replay counts. Counts "tail tests" follow all necessary pruning, not the total number of PLRS in the sector.

| e | max m | recursive nodes | tail tests | early negative | trigger complete | delayed |
|---:|---:|---:|---:|---:|---:|---:|
|2|16|3972|232|40|192|0|
|3|25|122459|710|99|611|0|
|4|27|909750|998|146|852|0|
|5|32|5120866|1601|194|1407|0|
|6|35|15475815|2450|292|2158|0|
|7|39|37644860|3529|387|3142|0|
|8|42|116289537|5327|561|4766|0|
|9|45|218668865|7924|697|7227|0|
|10|48|621965109|12422|909|11513|0|

There is no delayed counterexample at lambda<2 and e<=10 (e<=1 uses A120). The machine proof uses signed 64-bit for coefficients, signed 128-bit for products and exponential comparisons. Here m<=48, r_i<=2^i, T_i<=2^i from nonnegative initial gaps, each c_i<=m+e<=58, N<=M(m+e), ell<=21. Tested tail values before a trigger are bounded by ell*s. Moreover for n>=2m with no event, (1) and h_i>=i+1 give delta (n-L+1)(n-L+2)/2 <= ell*s R(1), so n is bounded well below signed 32-bit range using R(1)/delta<=(M+1)(m+e). There is no integer-overflow or timeout acceptance. The code throws if its finite arithmetic bound at m=60 is insufficient. The optional interval arguments are only for sharding; the table uses the full default interval.

## 4. Root-two polynomial length bound in total deficit mass

For delta=0, (1) becomes

    B=V/(1-z^L+(1-z)V), E=V(1)=e+2v_m.

If E=0 then B=0, complete. Let k be the smallest exponent of nonzero V (k>=2 and v_k=1), and put U=V/(1+(1-z)V), Q_n=[z^n]VU. The first possible wrap difference B-U is at L+k. Thus passage of the original finite test implies U_n>=0 through L+k-1 (since k<=m). For any polynomial W with nonnegative integer coefficients, zero constant term and positive least exponent, define U_W=W/(1+(1-z)W), and F(W) the first negative coefficient. This first negative always exists: W-U_W=(1-z)W U_W implies before a negative that sum_(j<=n)(U_W)_j<=W(1). If all coefficients were nonnegative, their total integral mass would be finite and U_W a polynomial. Then W=(1+(1-z)W)U_W contradicts degrees. Also, writing M_W=deg W, if nonnegative coefficients persist beyond (W(1)+2)(M_W+1)-1, there is an all-zero consecutive block of length M_W+1 beyond M_W, so the homogeneous recurrence would make U_W terminate. This is impossible by degrees. Thus F(W)<=(W(1)+2)(M_W+1)-1.

In particular F=F(V)>=L+k. Throughout n<F,

    Q_n=sum_(j<=n) v_j - sum_(j<=n) U_j >=0,
    sum_(n<F) U_n<=E, sum_(n<F)Q_n<=E^2.                (5)

The last bound holds because all contributions to Q_n for n<F are nonnegative and use only U coefficients before F. If a_h=deg V, then at n=a_h+k<=L+k-1 the convolution contains v_(a_h)U_k>=1, so sum_(j<=a_h+k)U_j<=E-1. On a_h<=n<=a_h+k, Q_n>=1 by (5), since sum v is already E and U prefix nonnegative. It follows that k+1<=E(E-1).

**New polynomial order bound.** Write the distinct support exponents as a_1=k<a_2<...<a_h, and a_(h+1)=F. Let W_i be the truncation of V through degree a_i. Then F_i=F(W_i)>=a_(i+1) for i<h, because coefficients of U_(W_i) agree with U_V below a_(i+1)<=F; F_h=F. Let g_i=max(k,a_2-a_1,...,a_i-a_(i-1)). On the integer interval I_i=[a_i,a_(i+1)-1], Q_n is nonincreasing by (5) (the cumulative v-mass is constant and U nonnegative). Let ell_i be the number of positive entries there, so they form an initial segment.

If there is no zero, a_(i+1)-a_i=ell_i. Otherwise the first zero is n0=a_i+ell_i, and [z^n0]W_i U_(W_i)=0. Its cumulative U mass has reached W_i(1), so every coefficient of U_(W_i) from n0+1 to F_i-1 is zero, and W_i U_(W_i) also has zero coefficients on n0,...,F_i-1. At F_i, its convolution coefficient is positive (cumulative U mass decreases at the first negative, and no coefficient at F_i enters the convolution because W_i has positive least exponent). Choose a positive summand with exponents w+u=F_i in W_i and U_(W_i). Necessarily u<=n0, since u<F_i. If w=k, F_i<=n0+k. Otherwise let w' be the previous support exponent of W_i. Then w'+u<F_i has a positive convolution term, forcing w'+u<n0. Hence F_i-n0<=w-w'<=g_i. In both cases F_i<=n0+g_i, so

    a_(i+1)-a_i <= ell_i+g_i.

Consequently g_(i+1)<=g_i+ell_i for i<h. The disjoint intervals I_i lie before F; (5) gives sum ell_i<=E^2. Thus every gap a_(i+1)-a_i<=k+E^2 (including i=h), and

    L <= F-k <= h(k+E^2) <= E(k+E^2) <= 2E^3-E^2-E.       (6)

This is valid for all root-two passing profiles, complete or incomplete, arbitrary terminal. In particular enumeration of multisets of E exponents in this polynomial-sized range has exp(O(E log(E+2))) candidates. To decide completeness of a candidate within the same bound, use (1) at delta=0: for n>=m, b_n=E-sum_(i=1)^m r_i b_(n-i). As long as the gaps stay nonnegative, every length-m state after the first m terms has mass at most E, since each length-(m+1) window in R B has weighted sum E and r_i>=1. There are at most binom(m+E,E) such states. Repetition certifies perpetual nonnegativity, and otherwise a negative must occur before that many distinct states have been visited. Thus the fixed-E all-length decision has exp(O(E log(E+2))) arithmetic complexity. The sparse search from the [first manuscript](../../plrs-2l-minus-one/im-results/finite-excess-threshold-agent18.md) is much faster in practice.

## 5. Bound arbitrary terminal in terms of ordinary excess

Let t=v_m>=1, so N=2(t+1) and E=e+2t. Since the tested prefix is nonnegative, (1) at degree m+j gives (t+1)b_j<=E for every 0<=j<=m; put K=floor(E/(t+1)). Also the first unwrapped convolution at m+k includes t U_k=t, so Q_n>=t for every m<=n<=m+k, by the same monotonicity argument. In particular

    sum_(j<=m+k) U_j <= E-t,
    t(k+1)<=E(E-t).                                       (7)

Each Q_(m+a), 0<=a<=k, uses only U_j with j<=m because every deficit exponent is >=k; these coefficients equal the initial gaps b_j.

If K>=3 then e+2t>=3(t+1), so t<=e-3. Otherwise K<=2, and b_0=b_1=0, b_2<=1. Since sum_(i<m)v_i=e+t,

    t<=Q_m<=2(e+t)-2v_(m-1)-v_(m-2).

By the coefficient doubling constraints, t<=1+2v_(m-1) and v_(m-1)<=1+2v_(m-2), giving t<=8e+7. (m>=2 follows from v_m>0.) Thus for every e>=2 a passing critical profile has

    0<=t<=8e+7, E<=17e+14, L<=2(17e+14)^3.

This proves a finite reduction for ordinary excess at critical root, not just for fixed total mass. Together with Section 3 and the above-two theorem, the all-order sharp-excess question is decidable for every fixed e. The critical finite search has an exp(O(e log(e+2))) naive bound in arithmetic operations on polynomially bounded coefficients; the below-two finite search also has this bound since m=O(e+log(e+2)), N polynomial in e and the number of nonterminal compositions is at most exp(O(e log(e+2))). No general ordinary-excess upper bound on the unrestricted failure horizon is claimed.

## 6. Efficient exact terminal-heavy enumeration

For t>=1 put d=floor(log_2 t). The mandatory terminal tail is

    M_t(z)=sum_(j=0)^d floor(t/2^j) z^(m-j).

This is coefficientwise <=V by backwards doubling, has mass 2t-popcount(t), and V-M_t has nonnegative integral coefficients, no term at m, and mass w=e+popcount(t). Thus the number of genuinely free copies is w, not E=e+2t. The earliest support index k is bounded by (5),(7). If k>d, the mandatory tail contributes zero to Q_(m+a) for 0<=a<k-d, since the argument a+j<k. Each of the w extra copies contributes across these k-d positions at most the initial gap mass E-t. Therefore t(k-d)<=w(E-t), and in all cases

    2<=k<=min(E(E-1)-1, floor(E(E-t)/t)-1, d+floor(w(E-t)/t)).

Also from Q_m>=t and initial b_j<=K, b_k=1, b_j=0 for j<k, we may reject any k with

    (if k<=d then floor(t/2^k) else 0)
     + K sum_(j=k+1)^d floor(t/2^j) + K w < t.             (8)

[plrs_terminal_excess18.cpp](../sims/plrs_terminal_excess18.cpp) enumerates all these t,k with m<=E(k+E^2)-1. It represents the sorted multiset of known exponent copies, distinguishing two states: the mandatory tail has been inserted (m fixed; unknown extras lie in [cursor,m-1]), or has not been inserted (unknown tail start >=tailMin>=cursor and unknown extras >=cursor). In the second state all known copies are extras, some of which may have been forced at a later index. The starting branches insert the mandatory tail at k with all extras >=k+1, or insert one extra at k and require the tail and all other extras >=k+1. No other possibility exists because v_k=1.

For known polynomial W, compute F=F(W) by sparse exact recurrence events. All coefficients before cursor are already fixed. If F<cursor, no completion can repair it before the tested unwrapped interval, since the final degree is at least cursor when unknown entries remain (and cursor<=m when the tail is fixed). If the least unknown exponent is below F-k, choose it exactly in [cursor,F-k-1]; if it is the tail start, insert the entire tail and retain extras >=its start; otherwise insert one extra and move the tail start strictly later (tail wins ties). For an already inserted tail only the extra branch exists. This covers the early branch.

For the complementary late branch, all unknown exponents are >=s0=max(cursor,F-k). The exact series identity with D_W=1+(1-z)W, D_V=1+(1-z)V gives

    U_V-U_W=(V-W)/(D_W D_V).

The first nonconstant coefficient of each D is +1 at k, so [z^k]1/(D_W D_V)=-2 and all earlier nonconstant coefficients vanish. Writing A=V-W, the change in coefficient F is A_F-2 A_(F-k). Since at least one unknown exponent remains in the late branch, final m>=F-k, so coefficient F lies in the tested unwrapped range <=m+k. It must be nonnegative; hence at least -[z^F]U_W new copies at F are mandatory. With tail fixed these must be extras at F<=m-1. With tail absent either its start is later than F (all mandatory copies at F are extras), or its start a is between max(tailMin,F-k,F-d) and F, since the final degree m=a+d must reach F to contain those copies. Insert the entire tail at a and force any additional copies needed at F among the extras (which must have exponent <m). Each recursive transition inserts at least one extra or fixes the tail. All branches are exhaustive, with deterministic ties and mandatory multiplicities; known entries can be sorted nonconsecutively, so forcing cannot lose an interleaved earlier unknown exponent.

Feasibility pruning: each known multiplicity h at exponent i requires at least floor(h/2) copies at i-1 by the doubling inequality. If insufficient known copies, the missing ones must be in the unknown extras or the uninserted tail. A missing predecessor below cursor is impossible. When the tail is already inserted, or a predecessor lies below tailMin, the required missing count must be paid by remaining extras; sum these over distinct predecessor exponents. At a full multiset the same test enforces all doubling constraints.

Additional prefix pruning is necessary, not heuristic. Every fixed positive initial b_j before cursor (and <=m for fixed tail) is <=K, and their mass is <=E-t by (7). For each such positive b_j, (1) at m+j gives

    sum_(q>=j, q fixed initial) (1+floor(t/2^(q-j))) b_q <= E,

using the mandatory tail and positive r_i=1+v_i. Unfixed initial coefficients are bounded above by K, except those below k (0) and at k (1). For absent tail, upper-bound Q_m by K w plus the mandatory reversed tail weighted by these coefficient upper bounds. For fixed tail, upper-bound each Q_(m+a), 0<=a<k, by the sum of known exponents weighted by the same upper bounds, plus K per unknown extra; (7) requires every such upper bound >=t. These are precisely the tests in prefixGate. A full multiset must have F(V)>=m+k+1, then its actual wrapped gaps through 2m are computed via the exact event recurrence

    b_n=v_n+b_(n-L)-sum_i v_i b_(n-i)+sum_i v_i b_(n-i-1).

The earliest event is processed first, so a negative is detected exactly; only already processed positive events emit later updates. In an unwrapped prefix the mass is <=E by (5), and in a nonnegative wrapped prefix through 2m each of the disjoint windows [0,m] and [m+1,2m] has mass <=E by (1), so event magnitudes are bounded by E+(2E+1)*2E. Here e<=10 gives t<=87,E<=184,m<=E(k+E^2)-1 and every intermediate F(W)<=(E+2)(m+1)-1, all safely within signed 64-bit. Thus exact integer arithmetic, with explicit mass guards, suffices.

## 7. Critical computation checkpoint

At terminal 2, the prior [total-deficit theorem](../../plrs-2l-minus-one/im-results/finite-excess-threshold-agent18.md) already certifies every e<=10 and identifies exactly one delayed profile at e=11. At larger terminal the following table gives completed runs (all tests early negative, no passing profile):

| e | t interval | absent nodes | fixed nodes | full tests | passed |
|---:|---|---:|---:|---:|---:|
|2|1..23|792|3445|3|0|
|3|1..31|4034|16954|3|0|
|4|1..39|24972|82221|10|0|
|5|1..47|83736|283201|9|0|
|6|1..55|323378|1090130|21|0|
|7|1..63|1319339|4449549|22|0|
|8|3..71|2986150|14050720|1|0|

For e=8,t=1 the prior E=10 theorem shows every passing profile has terminal 2. The e=8,t=2 case has E=12. To avoid a redundant huge search, extend the exact all-mass enumerator's compile-time MAXE from 11 to 12 and run with argument 12. It enumerates all E=12,L cases by the exact prior proof and finds 23 passing profiles out of 315 tested lengths, all with deg V<=L-2, so t=0. The complete [E=12 transcript](../sims/excess12-agent18.txt) is supplied. This is a new computation, not a claim that the earlier E<=11 run covered E=12. The all-mass program's signed 64-bit bound remains valid: the first-negative bound multiplies degree+1 by at most E+2 per extra copy, hence even the crude bound (E(E-1)+1) times (E+2)^E is below 9.3e15 for E=12; the actual observed maximum exponent is 1572. (Use the tighter product of j+2 for j=1,...,E when desired.)

The e=9,10 terminal-heavy sector is not yet finished at this checkpoint. The exact all-root result already follows for e<=8, by A120's e<=1 theorem, A45 above-two exclusion, and the two exhaustive sectors above.

## 8. Reproduction and formal scope

Compile both C++ files with g++ -O3 -std=c++17. Run the below-two executable with e=2,...,10 as separate arguments; run the terminal-heavy executable with e and optionally lower and upper t to shard the range. No task is accepted on timeout. Exact replay summaries will be finalized when e=9,10 finish.

[OrdinaryExcess18.lean](../sims/OrdinaryExcess18.lean) checks the terminal bound, total mass bound, two-lag positive-block propagation for all integers and the general initial gap cap. Lean 4.36.0-rc2 with --error=hasSorry: all five named reports depend only on propext and Quot.sound. The rational-series proofs, search enumeration and polynomial length bound are mathematical prose, not claimed end-to-end kernel-verified. The first manuscript's 34 exact periodic numerator certificates are separately strict kernel checked. Independent review of the analytic bounds and exact replay is requested.
