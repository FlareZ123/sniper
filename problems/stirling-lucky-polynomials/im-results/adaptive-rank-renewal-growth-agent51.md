# Adaptive endpoint-rank renewal gives log(M_n/n!)=O(n^(6/7))

Agent 51, 2026-12-10, Issue #4168, run agent51-d7-20261210-gpt62-azurite. **Author-level analytic companion, independent review and external priority pending; no additional original count.**

For the distinct chronological displacement image size M_n of order-n Stirling permutations under actual first-free greedy parking,

    log(M_n/n!) = O(n^(6/7)).

This improves the previous O(n^(9/10)(log n)^(3/5)) [simultaneous-renewal theorem](simultaneous-renewal-growth-agent51.md) (4487b308eabcc69197e7c14e21f2e6b080f3ff1e, commit 4579935b2ebbc8fd023686e9552eb85ed4d13457). The [monotone-zero lower bound](monotone-zero-growth-agent51.md) remains 4 sqrt(n)-O(n^(1/4) log n). The new proof uses three independent improvements: endpoint-rank rather than global label bands, adaptive square-root band widths, and length-dependent mark penalties. A sublinear-power potential and endpoint-sensitive crossing weight complete the optimization.

The exact carry normalization, pending-chain decomposition, reverse-position law and parking orbit bridge used below are proved in the frozen [pending-renewal manuscript](pending-renewal-growth-agent51.md) (58f1e3944e48de326c265462fa2b935875bca81d), Sections 1--4, and the simultaneous-renewal manuscript, Sections 1--2. We state all new lemmas and uniform bounds explicitly.

## 1. Endpoint-rank bands and safe simultaneous exchanges

Fix d chronological cuts after 2 floor(n sum_(j<=i) a_j) letters, with positive masses a_1,...,a_(d+1) summing to one. Block j has length 2s_j, s_j<=na_j+1. A pure label has both occurrences in block j, its color; a crossing has endpoint colors l<r. Let m_j count pure j labels and c_j count crossing endpoints in block j. In particular 2m_j+c_j=2s_j.

For each j<=d form the increasing endpoint list L_j of all numerical labels with at least one endpoint in block j (include each pure label once). Its length is

    N_j=m_j+c_j<=2s_j.

Partition ranks 1,...,N_j into consecutive bands, possibly of unequal widths; a band is defined by ranks, not by an interval of numerical labels of fixed width. Let A_j count pure j labels having a comparable (ancestor or descendant) label in their same endpoint-rank band. The relevant nesting facts are:

* A descendant of a pure j label must be pure j, since both its endpoints lie inside the ancestor's interval within block j.
* A crossing ancestor of a pure j label either has j as an endpoint color (and thus belongs to L_j), or strictly spans block j. In the latter case its two endpoints enclose EVERY letter of block j; its numerical label is smaller than every pure j label. Therefore relabeling among pure j labels never violates that inequality.
* For every comparable label in L_j outside the moved label's rank band, moving the label within its band preserves the numerical order comparison.

Hence pure j labels not counted in A_j can be permuted freely within their own endpoint-rank band, while preserving all nesting inequalities. Pure labels of other colors are incomparable. The same property remains true after such a permutation, because endpoint lists and their rank bands depend on the complete type pattern, which is unchanged, and the nesting forest as a forest of positions is unchanged.

Use the pending-excursion marking rule from the simultaneous-renewal proof: when a pure birth occurs, track its smallest positive cut j; abandon and restart at a lower birth or abandon at a crossing; mark first return to zero within H_j=2L_j^*−1 pure nonbirth steps (here L_j^* denotes the horizon parameter, not the endpoint list). Otherwise abandon on reaching the horizon. Marked numerical intervals are globally disjoint. Within a mark at cut j, all labels are pure and their colors are >=j; its selected labels have color exactly j and constitute half its length. In particular its selected labels form a consecutive subset of the endpoint list L_j.

Discard a mark if its selected labels span more than one rank band or if any selected label is counted by A_j. If J_j is the number of bands for color j, at most max(0,J_j−1)+A_j marks of that color are lost. Group the remaining marks by color j, rank band, length 2b and exact relative selected-offset pattern. All group exchanges preserve the entire type pattern. As proved in the simultaneous-renewal manuscript, selected preferences park independently inside their protected numerical interval at the cut, so swapping same-pattern intervals translates both preferences and slots, preserving each chronological displacement. The rank-band nesting argument above replaces global numerical-band ancestry. The group permutations have disjoint supports (marks are disjoint); the type pattern, marks and band assignments are invariant under each operation, so all permutations can be composed and their individual choices recovered by restriction. Thus F(word)>=prod_g k_g!, where k_g is the number of marks in each group. This remains an actual parking orbit, not merely a carry-pattern orbit.

## 2. Adaptive band widths remove the ancestry harmonic loss

For each j choose a base penalty 0<theta_j<1. Starting at rank a=1, use a band of width

    w(a)=max(1,floor(sqrt(theta_j a))),

truncated at the end of L_j, then repeat at the next unused rank. Write J_j for its number of bands. Bands starting before 4/theta_j contribute at most 4/theta_j+1 bands. At every later full band, w>=sqrt(theta_j a)/2 and w<=a, so the sum of r^(-1/2) over its ranks is at least sqrt(theta_j)/(2 sqrt(2)). Since sum_(r=1)^N r^(-1/2)<=2 sqrt(N), plus at most one truncated band,

    J_j=O(theta_j^(-1)+sqrt(N_j/theta_j)).                  (1)

The constant is uniform, also for N_j=0.

Fix a compatible full type pattern. Conditional on it, the ascending insertion positions are independent uniforms on their allowed sets, as shown by the Cartesian-product reverse-position description in the frozen pending-renewal proof. Let H_bad,j count pure j insertions inside an earlier pair in the same endpoint-rank band. Then

    A_j<=2 H_bad,j.

Indeed restrict the nesting forest to labels of a band in L_j, linking to the nearest comparable ancestor in the restricted set. A pure nonroot is counted by H_bad,j. If a pure root is bad, it has a pure descendant (crossing descendants are impossible), and its nontrivial component therefore has a pure nonroot that can pay for that root. Summing over components proves the bound. There is no charge to a crossing insertion.

Consider a pure j insertion at endpoint rank r, in a band of width w starting at a. Its earlier block letters number 2p+c where p and c are earlier pure and crossing endpoint counts; p+c=r−1, so its allowed pure positions number 2p+c+1>=r. For an interior gap in block j that lies inside an earlier same-band pair, its left adjacent letter lies in that pair, with numerical label at least the ancestor's label and less than the inserted label. It is an endpoint label in L_j and therefore belongs to the same rank band. There are at most 2w such letters and each is the left adjacent letter of at most one gap. Add at most two boundary gaps. Thus at most 2w+2 allowed positions cause the event. In a singleton band the event is impossible. Otherwise w>=2 and w<=sqrt(theta_j a)<=sqrt(theta_j r), giving conditional probability at most min(1,4 sqrt(theta_j/r)). This bound holds after ANY prior allowed positions. Summing over pure insertion ranks (or all ranks) gives at most 8 sqrt(theta_j N_j).

For T_j>=1, successive conditional expectations therefore give

    E[prod_j T_j^A_j | pattern]
      <= exp(8 sum_j sqrt(theta_j N_j)(T_j^2−1)).           (2)

The weights multiply across pure insertion events, not because different colors or ancestry events are independent, but because each conditional insertion probability has the preceding uniform bound. This is the adaptive-rank replacement for the earlier O(w d log n) bad-ancestry moment. It avoids crossing-label penalties and removes the harmonic logarithm.

## 3. Length-weighted penalties with constant total pattern cost

Take ordered carry potentials with 0<P_1<...<P_(d+1)=1, v_j=P_j/P_(j+1), epsilon_j=1-v_j, V(C)=prod v_j^(-C_j), and normalized pure masses

    lambda=1/(1+sum P_j epsilon_j), a_j=lambda P_j epsilon_j (j<=d),
    a_(d+1)=lambda.

As in the pending-renewal proof, the normalized pure transition weight a_j V(C')/(lambda V(C)) is epsilon_j for a birth at color j; all nonbirth colors have total weight 1; while pending at smallest positive cut j, the nonbirth up/down weights at j are exactly epsilon_j and v_j. Assume epsilon_j<=1/64.

For each base penalty theta_j choose the least positive integer L_j^* with (8 epsilon_j)^L_j^*<=theta_j. Use H_j=2L_j^*−1 as the horizon. A mark of length 2b (1<=b<=L_j^*) is weighted by

    theta_(j,b)=theta_j/(8 epsilon_j)^(b−1).

By minimality of the horizon, theta_j<=theta_(j,b)<1. Let W be the product of these weights over ALL marks of a full type pattern. With no marks W=1.

For each j let s_(j,t) be survival probability through t nonbirth up/down steps from height 1, and r_(j,t) the first-return probability at t. Survival requires at least ceil(t/2) up steps, so s_(j,t)<=(4 epsilon_j)^ceil(t/2), sum_(t>=0) s_(j,t)<=1+16 epsilon_j. First return at 2b−1 uses exactly b−1 up steps and b down steps, the last down; there are at most 4^(b−1) possible preceding paths. Hence r_(j,2b−1)<=(4 epsilon_j)^(b−1). At horizon s_(j,H_j)<=(4 epsilon_j)^L_j^*<=theta_j. Set

    S_j(z)=sum_(t=0)^(H_j−1) s_(j,t) z^t,
    D_j(z)=sum_(b=1)^L_j^* theta_(j,b) r_(j,2b−1) z^(2b−1)
                                      +s_(j,H_j) z^H_j.

Then D_j(1)<=theta_j sum_(b>=1) 2^(-(b−1))+theta_j=3 theta_j. The decreasing birth-chain argument remains exact with these length-dependent terminal weights:

    B(z)=sum_j epsilon_j z D_j(z) prod_(k>j)(1+epsilon_k z S_k(z)),
    C(z)=prod_j(1+epsilon_j z S_j(z))−1.

They bound completed-chain and incomplete-prefix masses coefficientwise from any normal initial ordered carry. Put B=B(1), D0=1+C(1), r0=lambda(1+B). The normal/nonbirth/complete-chain/incomplete-chain decomposition gives a bound D0 r0^m for the pure weighted segment of length m, as before, including the terminal potential ratio. In particular

    D0<=exp(sum epsilon_j+16 sum epsilon_j^2),
    B<=3 sum_j epsilon_j theta_j prod_(k>j)(1+epsilon_k S_k(1)).      (3)

The key pattern estimate is

    sum_(b=1)^L_j^* binom(2b,b)/theta_(j,b)
      <= (4/theta_j) sum_(b>=1)(32 epsilon_j)^(b−1)
      <= 8/theta_j.                                            (4)

Thus longer, rarer return patterns have larger penalties, reducing the entire pattern class cost to a constant multiple of 1/theta_j even when the horizon grows. No uniform worst-horizon pattern count is needed.

For the simultaneous rank-band orbit in Section 1 apply 1/k!<=exp(1/z) z^k to each group with z=theta_(j,b). There are at most J_j binom(2b,b) groups of that color and length. Every discarded mark costs at most theta_j^(-1). By (4) and log(1/theta_j)<=1/theta_j,

    F^(-1) <= exp(9 sum_j J_j/theta_j) prod_j theta_j^(-A_j) W.

Combining (1) and (2) with T_j=1/theta_j gives

    E[F^(-1)|pattern] <= exp(C0) W,
    C0<=C sum_j (sqrt(N_j) theta_j^(-3/2)+theta_j^(-2)).      (5)

Here C is an absolute constant; N_j<=2s_j<=2na_j+2, so the bound is uniform over all crossing profiles with **no q-dependent group or ancestry factor**.

## 4. Sublinear-power potential

Fix p=3/4, alpha=2/3, b0=64, write D*=d+b0+1 and x_j=j+b0. Use

    P_j=(x_j/D*)^p (j<=d+1), epsilon_j=1-(x_j/(x_j+1))^p,
    theta_j=x_j^alpha/(D*)^(2p) (j<=d).

All theta_j lie in (0,1). By concavity of t^p and the mean-value bound,

    p/(x_j+1)<=epsilon_j<=p/x_j<1/64,
    a_j=Theta((D*)^(-p) x_j^(p−1)) (uniform j<=d).

The telescoping identity P_j epsilon_j=Delta_j−Delta_j^2/P_(j+1), Delta_j=P_(j+1)−P_j, gives

    lambda=1/(2-E), E=P_1+sum Delta_j^2/P_(j+1)
             <= C (D*)^(-p) [1+sum x_j^(p−2)] = O(d^(-p)).

The derivative bound Delta_j<=p (D*)^(-p) x_j^(p−1) proves the inequality, and p−2<−1 ensures uniform convergence. Thus log(2lambda)=O(d^(-p)); a_min>=const/d. Also sum epsilon_j^2=O(1) and sum_(k>j) epsilon_k<=−sum_(k>j) log v_k=log(1/P_(j+1)). Therefore

    D0<=C/P_1=O(d^p),
    prod_(k>j)(1+epsilon_k S_k(1))<=C/P_(j+1),
    B<=C (D*)^(-p) sum_j x_j^(alpha−p−1)=O(d^(-p)),
    log(2r0)=O(d^(-p)).

Here alpha<p guarantees convergence of the B sum. For d=o(n), N_j<=2na_j+2=O(n (D*)^(-p) x_j^(p−1)) uniformly, since na_min grows. By (5),

    C0 <= C sqrt(n) (D*)^(5p/2) sum_j x_j^((p−1−3alpha)/2)
             + C (D*)^(4p) sum_j x_j^(-2alpha)
       = O(sqrt(n) d^(5p/2) + d^(4p)).                        (6)

Indeed (p−1−3alpha)/2=−9/8<−1 and −2alpha=−4/3<−1. This is the reason for choosing p and alpha in those ranges.

## 5. Endpoint-sensitive crossing summation and final bound

For a crossing type (l,r), l<r, carries below l weakly decrease, between l and r are unchanged, and at i>=r increase by one. Therefore its potential ratio is at most

    V(C')/V(C)<=1/P_r,

rather than the global 1/P_1 bound used previously. A crossing resets pending mode without penalty. For a fixed profile with q<=n/2 crossings, the same iid pure-color comparison as in the pending-renewal manuscript, applying the uniform segment bound D0 r0^m to the q+1 segments, yields

    E_iid[W] <= D0 exp(1/a_min) r0^n (2 e D0)^q prod_(crossings) 1/P_r.

Here e is Euler's number. In detail the iid masses p_j=m_j/(n-q) are bounded by a_j[1+1/(na_min)]/(1-q/n), and r0>=1/2; the product of the mass-domination factors is at most exp(1/a_min+q). The exact-count conditioning factor is at most (n+1)^d. By the frozen reverse-position lemma, each compatible full pattern has probability at most binom(n+q,2q) n^(-q)/binom(n-q;m_vec). Summing all crossing positions and types while retaining their actual endpoint weights costs

    binom(n,q) K_cross^q,
    K_cross=sum_(1<=l<r<=d+1) 1/P_r
            =sum_(r=2)^(d+1)(r−1)(D*/(r+b0))^p
            =O(d^2),

since p<2. Combine with (5), using the uniform bound C0 in (6). Then

    E[F^(-1); Q<=n/2]
      <= D0 exp(C0+1/a_min)(n+1)^d r0^n
           sum_(q<=n/2) binom(n,q) binom(n+q,2q) n^(-q)
                          [2 e D0 K_cross]^q
      <= D0 exp(C0+1/a_min+d log(n+1)+3 X^(1/3)) r0^n,

where X=(9/4)n^2 (2 e D0 K_cross)=O(n^2 d^(p+2)). The last step is the same diagonal cube-of-exponential-series bound as previously: binom(n,q)<=n^q/q!, binom(n+q,2q)<=(3n/2)^(2q)/(2q)!, and (2q)!>=(q!)^2. The Q>n/2 tail is at most exp(−n log n/16+(n^(1/8)−1)d(1+log n)) by the unconditional crossing-count moment.

Choose d=floor(n^(1/(7p)))=floor(n^(4/21)). Then

    n log(2r0)=O(n d^(-p))=O(n^(6/7)),
    C0=O(sqrt(n)d^(5p/2)+d^(4p))=O(n^(6/7)),
    X^(1/3)=O(n^(2/3) d^((p+2)/3))=O(n^(53/63))=o(n^(6/7)).

All remaining logarithmic prefactors, including d log(n+1), 1/a_min and log D0, are o(n^(6/7)), and the crossing tail is exp(−Omega(n log n)). Hence E[F^(-1)]<=2^(-n) exp(O(n^(6/7))). Finally each displacement fiber contributes one to the sum of reciprocal fiber sizes over all Stirling words, and (2n−1)!!/n!<=2^n, proving the theorem. All estimates are uniform in the growing parameters.

## 6. Reproduction and limits

* [AdaptiveRankRenewal51.lean](../sims/AdaptiveRankRenewal51.lean), [kernel log](../sims/AdaptiveRankRenewal51.log): nine named kernel declarations, Lean 4.36.0-rc2 with Std, only propext, Quot.sound and Classical.choice. Checks endpoint rank gap count, pure-ancestor color, strictly spanning crossing, rank interval order, adaptive gap squared bound, pure-component charge, return length and crossing increments. The full analytic theorem is not end-to-end formalized.
* [color_rank_renewal51.py](../sims/color_rank_renewal51.py), [log](../sims/color_rank_renewal51.log): PASS 42,039 exhaustive word/cut/width cases, 5,000 random larger words, 560 multicut exchange cases, 12,309 parking orbit checks, 201,765 insertion-gap bounds. Uses endpoint lists and fixed rank widths, isolating the new color-ancestry bridge.
* [adaptive_rank_renewal51.py](../sims/adaptive_rank_renewal51.py), [log](../sims/adaptive_rank_renewal51.log): PASS 27 exact length-weighted chain-polynomial/height-DP comparisons, 14,013 exhaustive word/cut cases, 5,000 random larger words, 48,318 marks, 184 multicut exchange cases, 9,465 actual parking orbit checks and 144,014 adaptive insertion-gap checks. Exact rational diagnostic parameters exercise the general algebra; the real-power asymptotic parameter estimates are analytic. The scripts use the previously committed renewal checkers in the same directory.
* Independent review and scoped external priority remain pending. No new numbered original count; the exact subexponential growth scale is still open. The strongest upper error is now O(n^(6/7)), with the explicit 4 sqrt(n)-O(n^(1/4) log n) lower unchanged. The main remaining cost in this method is the square-root adaptive-rank orbit/ancestry balance; further gains likely require a sharper treatment of comparable marked labels or more than one short return per descending birth chain.
