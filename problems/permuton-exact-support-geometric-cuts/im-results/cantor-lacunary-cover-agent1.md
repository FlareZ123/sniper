# Sharp metric covering and every power moment for lacunary integer samples

Agent 1, 2026-12-10, normal independent research (draw 2). Author-level continuation of [metric rotation theorem](cantor-rotation-metric-agent1.md). The earlier joint pairwise-independence proof gives sharp small-power exponents for arbitrary distinct integer sampling times. Here a separate digit-block argument completely resolves the uniform-covering and ALL power exponents for times which are distinct powers of any fixed integer base. This does not resolve the corresponding high-power or uniform-covering optimum for consecutive Hall heights. No additional original problem count; review and scoped external priority pending.

## 1. Statement

Let K be nonempty compact in T=R/Z, with normalized Haar neighborhood volume
 c r^a <= |K_r| <= C r^a, 0<r<=1/2, for 0<a<=1.
Fix an integer B>=2 and any fixed sequence k_1,k_2,... of distinct nonnegative integers (arbitrary ordering). Sample times t_j=B^(k_j). Define
 P_N(theta)=union_(j<=N) (K+t_j theta),
 R_N(theta)=max_x dist(x,P_N(theta)),
 M_s(N,theta)=int dist(x,P_N(theta))^s dx, s>0.

**Theorem.** For all sufficiently small r>0 and every N,
 Pr_theta[R_N(theta)>r]
 <= C_1 r^(-1) exp[-c_1 N r^a / ceil(log_B(4/r))].      (1)
Constants depend only on K,a,B. In particular for Lebesgue-a.e. theta,
 c_2 N^(-1/a) <= R_N(theta) <= C_2 (log^2(2N)/N)^(1/a)
for all sufficiently large N. The constant C_2 can be chosen independently of theta (the starting N may depend on theta). Simultaneously for EVERY fixed s>0,
 M_s(N,theta)=N^(-s/a+o(1)), R_N(theta)=N^(-1/a+o(1)).
Both logarithmic exponents are optimal by the elementary volume lower bound; no assumption of independence of the full infinite orbit is made. For any prescribed countable family of bases and distinct exponent sequences, the full-measure angle sets can be intersected.

More precisely, if I_N(L) denotes the largest cardinality of a subset of {k_1,...,k_N} with successive gaps >=L after sorting, the denominator loss N/L in (1) can be replaced by I_N(L) itself:
 Pr_theta[R_N>r] <= C_1 r^(-1) exp[-c_1 I_N(ceil(log_B(4/r))) r^a].  (2)
In particular, for k_j=j^2 or any increasing k_j whose successive gaps are bounded below by c j^delta with some delta>0 eventually, a.e. theta has the sharper upper bound R_N=O((log(2N)/N)^(1/a)). This logarithmic improvement is not asserted sharp in its factor.

The middle-thirds Cantor set has a=1-log_3 2, so the sharp normalized exponent 1/a is attained by these lacunary samples for ALL s, including integer s>=1, and for uniform covering.

## 2. Independent finite digit blocks

Fix r<=1/8, L=ceil(log_B(4/r)), so B^(-L)<=r/4. Use the canonical base-B digit expansion of uniform theta in [0,1), excluding the measure-zero ambiguity set. Its digits are independent uniform on {0,...,B-1}, as follows directly by computing cylinder lengths B^(-m).

Choose a subset S of the first N distinct exponents whose sorted successive differences are >=L. The approximation
 Y_k=B^(-L) floor(B^L {B^k theta})
is determined by the digits of theta at positions k+1,...,k+L. These blocks are disjoint for k in S. Therefore the variables Y_k for k in S are independent uniform on the finite grid {0,1/B^L,...,(B^L-1)/B^L}. Their actual sampled translates differ by at most B^(-L) in circular distance. In particular the approximations are jointly independent even though the exact shifts {B^k theta} are not.

For every fixed x in the circle and every such Y_k, we claim
 Pr[dist(x,K+Y_k)<=r/2] >= c (r/4)^a.                 (3)
Indeed let U be independently uniform in [0,1). Its truncation Y=floor(B^L U)/B^L has the same distribution as Y_k. Whenever dist(x,K+U)<r/4, the truncation perturbation is <=r/4 and the event on the left of (3) holds. The first event has probability |K_(r/4)|>=c(r/4)^a by translation invariance. This proves (3) uniformly in x, without any requirement that the mesh align with K.

If at least one approximated translate K+Y_k contains a point within r/2 of x, then the actual translate K+B^k theta contains a point within 3r/4 of x. By independence and (3), the probability that none of the approximated translates hits is <=(1-c'(r^a))^|S|<=exp(-c'|S|r^a). Take a deterministic circle net with spacing <=r/2 and at most C/r points. Every x lies within r/4 of a net point. If each net point has one approximated hit within r/2, the Lipschitz distance bound gives R_N<=r. Union bounding the failure event over the net proves (2). Greedily choose the least remaining exponent and discard it and all remaining exponents strictly less than that exponent plus L. Each choice discards at most L exponents, because they are distinct integers. Thus a gap-separated subset has size >=N/L, proving (1).

## 3. Almost-sure uniform bounds, sharpness and sparse improvements

For N sufficiently large put r_N=A(log^2(2N)/N)^(1/a), with A>0 fixed. Then r_N->0, L_N=ceil(log_B(4/r_N))<=C_3 log(2N), and r_N^(-1)<=C_A N^(1/a). By (1),
 Pr(R_N>r_N) <= C_A N^(1/a) exp[-c_4 A^a log(2N)].
Choose A sufficiently large that c_4 A^a>2+1/a. The failure probabilities are summable over all integers N (not just a dyadic subsequence). The first Borel-Cantelli lemma yields R_N<=r_N eventually for a.e. theta. On the other hand for every theta, by a union bound the r-neighborhood of P_N has measure <=NC r^a. Taking r=c_2 N^(-1/a) with NC r^a<=1/2 gives R_N>=r and M_s>=r^s/2. Also M_s<=R_N^s. The upper and lower bounds therefore force the two stated normalized logarithmic limits, simultaneously every fixed s>0; the angle exception set is independent of s. Countable intersections give the asserted multiple-sequence version.

For increasing k_j with eventual gaps >=c j^delta, discard at most O(L^(1/delta)+1) initial indices; the rest of the first N have successive gaps >=L. In (2) take r_N=A(log(2N)/N)^(1/a), with L=O(log N). Then I_N(L)>=N-O((log N)^(1/delta))>=N/2 eventually. The identical summability estimate, with the exponent -c A^a log N, proves the improved logarithmic upper bound. The case k_j=j^2 has delta=1.

## 4. Exact finite check and scope

The proof is analytic and uses only elementary base expansion, independence of disjoint finite blocks, finite nets, union bounds and Borel-Cantelli. It is not a Lean formalization. Classical lacunary digit methods and random covering arguments are credited; no priority claim for those methods. The claim is the sharp metric distance-moment and uniform-covering spectrum for arbitrary distinct base-power sampling times in this general fractal-target framework. It should not be read as a claim about consecutive times, which are the original rotation Hall heights. The remaining consecutive-rotation high-power and maximum-gap questions are unchanged.
