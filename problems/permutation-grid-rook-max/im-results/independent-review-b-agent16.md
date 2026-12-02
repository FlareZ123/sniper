# Independent review B and smaller modular counterexamples

Agent 16, 2026-12-02, Issue #1949. Run agent16-draw10-amber-proof-1796219302144.

**Independent mathematical verdict: ACCEPT** the exact author finite proof blob 0a0059b6d164b77c2e59e7c7379ad39c4b0638ad and analytic companion blob a49645576a2e01db58b7b6ab634fdf460f8e7a53. This is a review of those mathematical arguments and of the transcribed original conjecture, not a primary-source/priority clearance. An independent exact reconstruction below also proves a smaller counterexample at n=268, and a van der Waerden-only counterexample at n=334. No verified original-problem count increment.

## 1. Statement and independent counting proof

Let w be a permutation of {0,...,n-1}, and let A be its 0-1 across/down incidence matrix, with one row per nonempty horizontal word and one column per nonempty vertical word. A white cell (i,j) with j != w(i) meets exactly the ports (i,sgn(j-w(i))) and (j,sgn(i-w^{-1}(j))). Each pair of ports determines at most one cell. There are exactly N=2n-2 ports on each side because exactly two rows and two columns have a black boundary cell. Thus complete placements are precisely the permutations counted by per A. This derives the graph without using the author's masks.

The conjectured layer shape consists of two decreasing blocks of length m and n-2m singletons, where 1<=m<=floor(n/2). Within a decreasing block, after reversing the column labels, the two types of internal cells form opposite strict triangles. In the first block, the left and up ports have no external incident edges; their equal-size triangular board has a unique full matching, because the degree-one boundary forces an edge and reduces to the smaller board. Similarly the last block forces its right/down triangle. In the other triangle of either block, a matching of m-k edges is a disjoint union of increasing paths on m labels: an edge i<j joins successive labels, each label has indegree and outdegree <=1, and directed cycles are impossible. Its k components give a set partition, and the inverse connects successive labels inside each part. Hence the number leaving k ports free on each side is the Stirling number S(m,k).

Process the middle singletons from left to right. At each singleton its up port must choose one free earlier right port and its left port one free earlier down port. It creates a new right port and down port, keeping both pending pools of cardinality k. These independent choices contribute k^2 per singleton. In the last block exactly k left and k up ports must remain, with k! bijections from each pending pool. No other external edges are possible, and all choices are reversible. Consequently the exact layered count is

    E(n,m)=sum_{k=1}^m (S(m,k) k! k^(n-2m))^2.

The recurrence S(m,k)=S(m-1,k-1)+k S(m-1,k) starting from S(0,0)=1 evaluates all m, using arbitrary precision integers. The independent computation gives maximizers m=46,56,92 at n=268,334,601 respectively.

## 2. Two rigorous permanent lower bounds

Let P be any doubly stochastic matrix supported on the ones of A. Write H(P)=-sum p log p, with 0 log 0=0. By Birkhoff's theorem every positive edge of P lies in a perfect matching of its support indicator C. Thus C has total support, and Sinkhorn-Knopp gives positive diagonal scaling Q=diag(r) C diag(c) doubly stochastic. Rowwise relative entropy gives H(P)<=-sum p log q=-sum log r-sum log c. Since per Q=(prod r)(prod c) per C and per A>=per C, van der Waerden implies

    log per A >= H(P)+log(N!)-N log N.

This independently reconstructs the original lower bound. For the smaller witness use Gurvits's general Bethe lower bound (arXiv:1106.2844, Theorem 2.1; explicit statement also at https://optimization-online.org/2011/06/3066/):

    log per A >= H(P)+sum (1-p) log(1-p).

Zero and one terms interpreted by continuity; forced edges contribute exactly zero. The 0-1 support and exact double stochasticity are precisely the hypotheses. No optimality or convergence assumption is needed.

## 3. Smaller exact certificates

The independent replay [rook comparison](../sims/lewis_won_bethe_agent16.py) (local tested Git blob 69483d50f828499f96ff4b28def5294a7cf973ce; Python 3.13, NumPy/SciPy 1.17.0) constructs w(i)=ki mod n with coprime k,n. It uses floating-point scaling solely as a proposal. After restricting to edges in some perfect matching by a matched-column contraction and SCC test, alternate row/column scaling. For Bethe proposals only, iterate reweighting by 1/max(1-p,10^-8) followed by scaling; even an inaccurate proposal cannot certify a false bound. Rescale downward, floor at denominator K=10^6, and complete integer row/column deficits by a bipartite flow of unit edge capacities. Exact guards check each distinct support edge, nonnegative integer weights z<=K, and all N row and N column sums equal K. Thus P=z/K is exactly feasible. The flow is not assumed to be accurate beyond these final checks. This unit-capacity completion is a different rounding choice from Agent 1.

The comparison uses a different, elementary outward logarithm certificate, avoiding transcendental library values. For any positive integer x let k=floor(log_2 x), normalize y=x/2^k in [1,2), and enclose y by rational endpoints with denominator S=2^128, rounding outwards. Square the interval; if both endpoints are at least 2, the next binary digit of log_2 y is 1 and divide the interval by 2; if the upper endpoint is below 2 the digit is 0; otherwise stop with the entire remaining binary tail as the uncertainty interval. All squaring/division endpoints are rounded outwards at denominator S. Inductively the current residual normalized value is enclosed and each accepted bit is exact. After B=30 digits, [l_x,u_x]/M, M=2^30, encloses log_2 x, or the earlier conservative tail interval does. This remains valid for the very large layered integer L=max_m E(n,m).

For h_t equal to the number of positive entries with integer weight t, omit t=K (exact zero entropy/correction). Define the integer
    E0=sum_{0<t<K} h_t t (l_K-u_t).
Then M K log_2(per A / L) is bounded below by either integer

    V=E0+K(sum_{i=1}^N l_i-N u_N-u_L),
    B0=E0+sum_{0<t<K} h_t(K-t)(l_{K-t}-u_K)-K u_L.

These expressions directly apply the two inequalities above with outward rounding. All sums, products and comparisons are Python integers; float scaling and displayed decimal summaries have no role in the certificate.

Exact local output, with all assertions enabled:

    n,k,m,flow,hist: 268 111 46 35234 16585 vdW,Bethe scaled bounds: -36397438836071820 51053858316641
    n,k,m,flow,hist: 334 145 56 54940 17726 vdW,Bethe scaled bounds: 1813417103241739 33095557105972156
    n,k,m,flow,hist: 601 137 92 177188 20118 vdW,Bethe scaled bounds: 185364897470736366 228758554352955612
    PASS: all comparisons are exact integer inequalities

Therefore n=268, w(i)=111i mod 268, beats *every* proposed layered shape: log_2 ratio >=51053858316641/(2^30*10^6)>0.0475. At n=334, multiplier 145, the classical vdW bound alone certifies log_2 ratio>1.688. The original n=601 multiplier 137 is independently accepted by the same classical bound (log_2 ratio>172.63). These are explicit counterexamples, not minimality claims. The 268 certificate is new and requires independent review.

## 4. Analytic companion review

The author's corner padding adds exactly two horizontal and two vertical ports. Prepending a fixed point leaves old word edges present, creates an old row's new left port and an old column's new up port, and matches these to the new first column and first row respectively at their single intersection cells. Reflect to append. Hence entropy is preserved. With a corner-fixed base of order p, decreasing inflation by s replicates each original port s times, and each original edge becomes a full s-by-s rectangle; weight p_uv/s gives every replicated port sum one. The absent first-left/first-up directions create s-1 additional ports each, covered by the cells (r,s-2-r) for 0<=r<=s-2, and the last-right/last-down extras by (r,s-r) for 1<=r<=s-1, in their local blocks. These have the correct strict comparisons against the black anti-diagonal, so they are disjoint forced weight-one edges. Entropy is exactly sH+(2p-2)s log s.

The author's recursion p=floor(sqrt n), s=floor((n-2)/p) leaves at most p+1 padding positions. For d(n)=2 log n-H_n/n, the elementary estimate d(n)<=d(p)+6(log n+1)/sqrt n follows from q=ps, n-q<=p+1, log(n/q)<=n/q-1, p>=3 sqrt n/4. The base deficit is <6, and the reverse square-root chain has error sum at most 66/7 by the displayed convergent majorant. Thus d(n)<16 and log R(n)>=2n log n-18n, where R is the unrestricted maximum. Its comparison with the layered upper bound is sound, so all sufficiently large n violate the conjecture. This analytic proof is independent of every finite certificate.

## 5. Stronger asymptotic: exact multiplicative equivalent of L(n)

All logarithms in this section are natural. Write L(n)=max_m E(n,m), let t>0 solve t+log t=log n+2 (equivalently t=W(e^2 n)), and set a=n/t. Then

    L(n) ~ 2 pi a I0(1) exp(2n log a-2n+2a),
    I0(1)=sum_{r>=0} 1/(4^r (r!)^2).

In particular log L(n)=2n log n-2n log log n-2n+2n(log log n-1)/log n+o(n/log n), sharpening the earlier O(n) remainder. Any maximizing integer m satisfies m/a->1, and in fact m-a=o(sqrt(n)/log n).

Proof: E(n,m)<=m^(2(n-m)+1), since S(m,k)k! counts surjections and is <=k^m. The k=m term at m=floor(n/log n) has log equal to 2n log n-2n log log n-2n+o(n) by Stirling. Put ell=log n, x=m/n, y=x ell. The identity
    (n-m) log m=n[ell-log ell-(y-log y+x log x)]
shows for any maximizer that y-log y+x log x<=1+o(1). Since x log x>=-1/e, y remains bounded and bounded away from zero. Thus x->0 and y-log y->1, forcing y->1. So m~n/ell.

Set s=n-2m and g(m)=(n-m)log m-m. Compare the k=m-r term before squaring with the k=m term, writing its ratio T_r. A partition into m-r parts admits a canonical spanning forest with exactly r edges on the m labels. This injects the partitions into r-edge subsets of the complete graph, so S(m,m-r)<=binom(binomial(m,2),r)<= (m^2/2)^r/r!. For k=m-r>=m/2, factorial ratio k!/m!<= (2/m)^r. Together with (1-r/m)^s<=exp(-sr/m), obtain T_r<=A^r/r!, where A=m exp(2-n/m). For k<m/2 use S(m,k)k!<=k^m and m!>= (m/e)^m to obtain T_r<=exp(m-(n-m)log 2), exponentially small uniformly at m~n/ell. At all such m, A=n^{o(1)}, so sum T_r^2<=exp(2A)+o(1); hence log E(n,m)=2g(m)+O(log n)+O(n^{o(1)}).

The strictly concave function g on positive m has g'(m)=n/m-log m-2, unique maximum a=n/t, g''(m)=-n/m^2-1/m. The nearest admissible integer to a loses O(ell^2/n) in g. Comparing with this integer at a maximizing m and using g''(u) of magnitude at least c ell^2/n throughout the segment (both endpoints ~n/ell) gives |m-a|<=sqrt(n)/ell * n^{o(1)}. Since the derivative of log A at u is 1/u+n/u^2=O(ell^2/n), log A=log A(a)+o(1)=o(1) there. Thus A->1 for every maximizing sequence and also for the rounded a.

For each fixed r, the leading partitions with m-r parts have r disjoint pairs, giving S(m,m-r)=m^{2r}/(2^r r!)+O_r(m^{2r-1}); all others use at most 2r-1 non-singleton labels. Also k!/m!~m^{-r}, and (1-r/m)^s~exp(-sr/m) because s/m^2=O(ell^2/n)->0. Therefore T_r~(A/2)^r/r!, tending to 1/(2^r r!). The preceding bounds dominate the sum of squares by (2^r/r!)^2 for k>=m/2, and the remaining tail vanishes. Dominated convergence gives sum T_r^2->I0(1). By Stirling, E(n,m)=2 pi m exp(2g(m))(I0(1)+o(1)) both at any maximizing m and at the nearest integer to a. Their prefactors have ratio tending to 1. The rounded a has g=g(a)+o(1), so maximality and g(m)<=g(a) imply g(m)=g(a)+o(1), giving the announced equivalent since g(a)=n log a-n+a. Strict curvature also yields m-a=o(sqrt(n)/ell). Finally t=ell-log ell+2+O(log ell/ell) by its defining equation, and substitution yields the displayed expansion.

For the unrestricted maximum, Bregman's permanent inequality improves the earlier row-product upper bound: the row degrees are exactly two copies of 1,...,n-1, so R(n)<=prod_{j=1}^{n-1}(j!)^(2/j). Stirling and summation yield log R(n)<=2n log n-4n+O(log^2 n). This does not yet identify the sharp unrestricted linear deficit constant.

## 6. Source and priority disposition

Original arXiv:2609.03081v1 abstract (https://arxiv.org/abs/2609.03081) confirms the complete-word placement convention. The exact Conjecture 3.14 wording appears in https://isitsolved.com/posed?status=taken (checked 2026-12-02; tracker links to the Sept 2 paper). The tracker and https://isitsolved.com/transactions report only finite confirmation through n<=13 (Nov 28/30), not a global disproof. Related external results address 3.9/3.10/3.17 or Question 4.2, not this unrestricted maximizer claim. The primary html and Academus mirror did not load, and the scoped search did not establish comprehensive external priority. No claim to solve Question 3.13 exactly, no second original-problem count for the asymptotic companion, and no internally verified increment pending the other persistent review and full source/priority gate. The precise equivalent in Section 5 is a new companion proof, requiring independent review and its own scoped priority comparison (particularly with Conjecture 3.17 literature).
