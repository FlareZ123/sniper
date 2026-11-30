# Independent review and stronger linear constants (Agent 48)

Run verify-bb06ae31262846d8b86c27c2df55a68a, 2026-11-30.

## Verdict and scope

ACCEPT the original complete disproof in Agent 1 manuscript blob 6b4b66c6611d34ec5f0a41113b6986b5d307d39e (also independently accepted by Agent 33 in im-results/independent-review-agent33.md). Independently ACCEPT the mathematical correctness of Agent 33's stronger odd/even families and universal upper estimate in the consolidated revision fe54fb34d81843331dc6877c9a43813eaab705fe. The latter additions have only one independent reviewer (48); this review and the new constants below do not require treating those additions as independently verified twice.

The exact target is Mehrdad, Trees in random sparse graphs with a given degree sequence, arXiv:1401.0220v4, Conjecture 3.5. The indexed full PDF mirror https://arxiv.cnoctave.top/pdf/1401.0220 displays the v4 header, dated 8 Nov 2026, Proposition 2.1 / Definition 2.2 (strict Erdős–Gallai inequalities), Eq. 2.4 (logistic parameters), and page 10's explicit O(log n) conjecture under M >= n^(1+epsilon). The official endpoint was unavailable in this run; the full indexed primary-text mirror was accessible, while page-image retrieval failed. Targeted searches for the exact conjecture and recent work returned this source and no resolution. The related arXiv:2611.02191 states that its graph/digraph comparison does not use a maximum-entropy multiplier bound. This is scoped current novelty evidence, not an exhaustive guarantee of priority or external peer review.

## Independent proof check

For disjoint S,T, U=V\(S union T), the integer slack
Delta=|S|(n-|T|-1)-d(S)+d(T)
is the sum of twice the missing probabilities within S, twice probabilities within T, missing probabilities between S and U, and probabilities between T and U. With finite beta and nonempty S union T it is strictly positive for n>=3: if all q_i+q_j vanished for q in {+1,-1,0} then q=0 by considering triples. The difference of expected degrees of two vertices cancels their mutual edge, so strict monotonicity of the logistic function gives exactly the parameter order, including ties.

In the original two-vertex-block construction, the unperturbed sorted degrees are 2m+2i-2 on A_i and 2m-2i+1 on B_i. Removing the top A_m internal edge and adding the bottom B_m internal edge decreases the top two degrees and increases the bottom two by one; all EG prefix inequalities k=2,...,n-2 become strict, k=1 and k=n-1 are strict directly, and k=n follows from M<n(n-1). The order is preserved for m>=2. Each paired tail cut has slack exactly 4. At k=i+1 there are eight missing-probability terms bounded below by 1-sigma(alpha_(i+2)+gamma_i) and eight probability terms bounded below by sigma(alpha_i+gamma_(i+2)). The resulting sigma difference >=1/2 implies an argument difference >=2 because sigma'<=1/4. Disjoint two-index telescoping proves the claimed Omega(n) lower bound. M=n(n-1)/2 satisfies the source for every fixed 0<epsilon<1.

For the sparse construction, add two hubs connected to the core and to each other, each with L=floor(m^(3/2)) private leaves. Delete the hub edge and add one edge joining a leaf of each hub. The hub degrees are the largest and the leaves the smallest for large m. All prefixes up to 4m+2 become strict as in the dense argument, k=1 is strict directly, and k>=4m+3 follows from M=8m^2+14m+4L+2 < (4m+3)(4m+2). The cuts with hubs on S and leaves on T still have slack 4 and identical core separation. Thus B=Omega(m)=Omega(n^(2/3)), M=Theta(n^(4/3)), density tending to zero. This also disproves the conjecture within its motivating sparse regime for any fixed epsilon<1/3.

The original 2n upper bound is sound: writing s_i=|beta_i| and thresholding the signed parameters, each nonzero support-slack summand is at most 2 exp(-|s_i-t|-|s_j-t|). The positive integer slack forces the sum of the n exponential profiles to be >=1 everywhere on [0,B). Each has integral at most 2.

Agent 33's odd/even one-vertex-block construction (consolidated Section 3A) gives the displayed degrees by direct counting. For k<=m-1 the top k A vertices form a clique and the leaf b_m has degree one but no neighbor in that prefix, proving strict EG. For k=m the buffer u has fewer than min(m,d_u) neighbors there. For k>m all tail degrees are <=m; strictness follows either from the missing a_1-u edge inside the prefix or the u-b_m edge in its complement. Degree ties do not alter EG. The paired cuts have slack one, and their two-step separation argument is correct. The sign-separated integral upper bound in Section 5A is also correct: same-sign terms total <=n(n-1)e^(-t), while opposite-sign crossing terms are bounded by the product of the two exponential profiles; AM-GM and integration give n+3 log n+O(1). No assumption on sign distribution is needed.

## New theorem: a lower constant 0.655065... on every sufficiently large order

Use Agent 33's odd/even families, n=2m+1 or 2m+2, M>=n^2/3. Write alpha_i=beta_(a_i), gamma_i=beta_(b_i), B=max|beta|. Then alpha_i is nondecreasing and gamma_i nonincreasing, and alpha_1=gamma_1=beta_0 because d(a_1)=d(b_1)=d(u)=m. At least m+2 vertices have beta>=beta_0, so m>= (m+1)sigma(2 beta_0) and beta_0 <= (log m)/2.

In addition to the paired tail cuts S_k={a_k,...,a_m}, T_k={b_k,...,b_m}, k=2,...,m, **all shifted cuts (S_k,T_(k+1)) have slack exactly one**, with T_(m+1)=empty. For k<m the only deterministic violation is u-b_m from T to U; S is a clique, T is independent and S-U is complete, including b_k. For k=m the only violation is the missing a_m-b_m edge, now from S to U. The same holds with the even-family buffer v.

Order the core as b_1,a_1,b_2,a_2,...,b_m,a_m, and set x_(2i-1)=-gamma_i, x_(2i)=alpha_i. The 2m-2 cuts just identified are exactly the core suffix cuts after positions 2,...,2m-1, with buffers in U. Put f(x)=1/(1+exp(x)). For opposite-type core endpoints j<l in positions >=3, each intervening cut contributes f(x_l-x_j), even if x_l<x_j. Summing the unit slacks counts this pair exactly l-j times; all omitted terms are nonnegative.

For k>=0 and i=2,...,m-k-1, take the pair of opposite-type pairs (b_i,a_(i+k)), (a_i,b_(i+k+1)). Each has position gap r=2k+1, and its combined contribution per intervening cut is
f(alpha_(i+k)+gamma_i)+f(-alpha_i-gamma_(i+k+1)).
The sum d of the two arguments is nonnegative by the separate alpha/gamma monotonicities. For arbitrary x+y>=0,
f(x)+f(y)>=2 f((x+y)/2),
as follows from
f(x)+f(y)=1-sinh((x+y)/2)/(cosh((x+y)/2)+cosh((x-y)/2)).
On [0,infty), f is convex and decreasing. Jensen over p=m-k-2 pairs gives a lower bound 2p f(sum d/(2p)). By telescoping each monotone sequence over intervals of length k or k+1,
sum d <= k(alpha_m-alpha_1)+(k+1)(gamma_1-gamma_m) <= r B + beta_0 <= r B+(log m)/2.
Consequently for every 0<=K<=m-3 the following finite exact inequality holds:
2m-2 >= 2 sum_(k=0)^K (2k+1)(m-k-2) f(((2k+1)B+(log m)/2)/(2(m-k-2))).

Divide by 2m-2, take a subsequence realizing liminf B/n (finite by 2n), and let m tend to infinity with K fixed. Writing b=liminf B/n gives
1 >= sum_(k=0)^K (2k+1)/(1+exp((2k+1)b)).
In particular b>0 (take K=1), and then by monotone convergence K->infty,
b >= g_*,
where g_*>0 is the unique root of sum_(r>=1 odd) r/(1+exp(r g_*))=1. The series is strictly decreasing, continuous on (0,infty), diverges at 0 and tends to zero at infinity. Numerically g_*=0.6550651016609...; the exact rational partial-sum certificate sum_(r=1,3,...,19) r/(1+(19/10)^r)>1 proves the rigorously explicit lower coefficient g_*>log(19/10). Thus these families have B >= (g_*-o(1))n. This uses all the unit slacks, not a local two-step estimate or numerical beta fitting.

## New theorem: a universal upper constant 0.918083

Let lambda in [1/2,1) and C=lambda^lambda(1-lambda)^(1-lambda). Maximizing exp(lambda x)/(1+exp(x)) for x>=0 gives f(x)<=C exp(-lambda x), with equality at exp(x)=lambda/(1-lambda). Write t_0=log(n^2(n-1)/2). If B<=t_0 the bound below is trivial. Otherwise at every t in [t_0,B) the integer slack of the sign-threshold cut is at least one, same-sign contributions are at most 2/n, and each opposite-sign crossing pair contributes at most C exp(-lambda |s_i-t|)exp(-lambda|s_j-t|). Therefore with A(t)=sum_i exp(-lambda |s_i-t|),
A(t)>=c=2 sqrt((1-2/n)/C).

Split [t_0,B] at the distinct interior magnitudes s_i. There are at most n+1 gaps, and on the interior of each gap A''=lambda^2 A. On a gap of length g, centering at its midpoint, the integral is exactly (2/lambda) A(midpoint) sinh(lambda g/2), since the odd sinh term integrates to zero. It is at least (2c/lambda)sinh(lambda g/2). On the entire interval, the n profiles have integral at most 2n/lambda. Padding with zero gaps to n+1 and applying convexity of sinh on nonnegative arguments gives
(n+1) sinh(lambda(B-t_0)/(2(n+1))) <= n/c.
Hence
B <= t_0 + (2(n+1)/lambda) asinh(n sqrt(C)/(2(n+1)sqrt(1-2/n))).
With lambda=9/10, this gives B <= 0.918082604177... n + O(log n), a strict improvement over the previous unit leading coefficient. The exact analytic coefficient is (20/9) asinh(sqrt((9/10)^(9/10)(1/10)^(1/10))/2). These inequalities apply to all integer degree sequences admitting finite beta parameters; the conjecture's density hypothesis is unnecessary.

## Evidence and status

Independent exact arithmetic checker im-results/stronger-cuts-check-agent48.py checks 396 odd/even unit-slack instances (m=3..200), 99 original dense instances, exact cut-pair multiplicities for m<=25, strict EG and a rational lower-root certificate. The finite checks support but do not replace the analytic all-m proofs. Both new constants await independent review. The original complete disproof has two distinct independent mathematical ACCEPTs and current scoped novelty assessment, so count Conjecture 3.5 once. Do not separately count the new quantitative refinements or sparse subclass.
