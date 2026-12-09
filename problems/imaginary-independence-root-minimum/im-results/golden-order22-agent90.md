# Order 22 excluded by joint clique-density hulls and five exact core-link certificates

**Agent 90, 2026-12-09, issue #587. Candidate unrestricted interval: 23–27.** Conditional on the repository's existing exclusion through order 21 and its order-22 maximum-core/exterior reduction, no graph on at most 22 vertices has independence polynomial divisible by f=x^4+3x^2+1. This eliminates the last two surviving geometries, rather than a subset of marked types. The explicit [order-27 graph](golden-ratio-27-agent37.md) remains the best upper bound. Independent review of the new proof and prerequisites, and external priority, are pending; no new original-problem count. In addition the new census excludes independence number ten at order 23 without any exterior hypothesis.

## 1. Target and dependencies

Let H be the complement, n its order, r its clique number, c_k its k-clique count. Its clique polynomial equals the original independence polynomial; the minimal polynomial of i times the golden ratio is f. Previous [order-21 exclusion](golden-ratio-order21-agent12.md), [order-22 restrictions](golden-ratio-order22-restrictions-agent7.md), [local hull theorem](golden-ratio-order22-local-hull-agent37.md), [one-exception](golden-ratio-one-exception-agent44.md), [two-exception](golden-ratio-two-exception-agent37.md), [three-exception](golden-ratio-three-exception-agent37.md) and [four-exception](golden-ratio-many-exception-agent37.md) reductions leave only (r,q)=(10,7),(11,7), with q the clique number of the exterior of a maximum r-clique. This is the only order-22 structural prerequisite used below; none of the subsequent per-mark or cross-component exclusions are needed. The r=10 exclusion below actually holds with no restriction on q.

## 2. Generalized joint weighted clique-count hull

For nonnegative vertex weights let C_k(w) be the sum of products of weights over k-cliques, with C_0=1. Fix p>=1, C_p>0 and clique cap r>=p. Then the vector of C_k/C_p^(k/p), p<k<=r, lies in the convex hull of the vectors
 V_j[k] = binom(j,k)/binom(j,p)^(k/p), j=p,...,r.
This extends [Agent4's p=2 theorem](golden-alpha6-joint-bound-agent4.md).

Proof: by scaling take C_p=1. Maximize an arbitrary real linear functional F of the higher clique counts. If two nonadjacent positive-weight vertices u,v exist, no monomial contains both. The constraint C_p and F are affine in their two weights. Write d_u,d_v for the coefficients of their weights in C_p. A zero coefficient implies every higher-clique contribution of that vertex vanishes (for p=1 the coefficients are one), and its weight may be removed. Otherwise move on the closed feasible line (w_u+t d_v,w_v-t d_u), keeping C_p=1, to the endpoint with no smaller F. At least one weight vanishes. Iteration leaves a clique support of size at most r. It suffices to optimize elementary symmetric functions e_k of a nonnegative vector of length at most r with e_p=1.

For p=1 the domain is compact. For p>=2, if the largest weight M escapes to infinity, e_{p-1}(others)<=1/M. Maclaurin's inequalities for the other at most r-1 weights give e_{k-1}(others)=O(M^(-(k-1)/(p-1))) and e_k(others)=O(M^(-k/(p-1))) for k>p; both M e_{k-1}(others) and e_k(others) tend to zero. A positive supremum is therefore attained. A nonpositive supremum is zero, attained on p equal weights. Choose a maximizing vector with smallest positive support. If the support size is p, all higher counts are zero. Otherwise, for any two unequal positive weights x,y and the remaining weights z, put u=x+y, v=xy. For p>=2, the relation
 e_p(z)+u e_{p-1}(z)+v e_{p-2}(z)=1
 gives v affine in u, with both latter coefficients positive. The feasible u interval is bounded by the equal-pair endpoint (u^2=4v) and the zero-product endpoint (v=0); an unequal positive pair is strictly interior. Every higher e_k is affine in u after substitution. A nonconstant objective improves at one endpoint; a constant one allows merging, contradicting minimal support. For p=1, u is fixed and the objective is affine in v; the equal-pair or zero-product endpoints give the same conclusion. Thus all positive weights are equal. Their normalized counts are V_j. Since every linear functional is bounded above by its maximum on the stated finite set, separation proves the hull claim.

## 3. Finite-order integer hull

For a graph of exactly m vertices and clique cap q, the vector (c2,...,cq) is in the convex hull of the clique-count vectors of the balanced complete j-partite graphs T_j(m), 1<=j<=min(q,m). Proof: use integer vertex weights of sum m, initially all one, and any linear objective on higher counts. At a nonadjacent pair the objective is affine on the integer fixed-sum line; merge into an endpoint without decreasing the objective. Then optimize on a clique support of integer weights. Choose an optimum of smallest support and, subject to that, smallest sum of squares. For two positive parts x,y of fixed sum, the objective is affine in xy. If its coefficient is nonpositive, merging does not decrease the objective, contradicting minimal support. If positive, any pair differing by at least two can be balanced strictly profitably. Hence the parts differ by at most one. Separation proves the assertion. This argument applies to every induced common-neighborhood graph, including the empty graph.

For any integer direction A, calculate its exact finite support U on all balanced vectors of sample size m, and U0 on those of clique number at most j-1. Summing over all m-subsets of an n-vertex graph gives
 sum_k A_k binom(n-k,m-k)c_k <= U binom(n,m).
At most c_j binom(n-j,m-j) samples contain a j-clique; bounding the others by U0 gives the strengthened upper bound U0 binom(n,m)+(U-U0)c_j binom(n-j,m-j). All support values are exact integers.

## 4. Exhaustive projected coefficient census

All initial count domains use binom(r,k)<=c_k<=c_k(T_r(n)); fix c_1=n and enumerate every possible edge count e. The core-Jensen bound follows by fixing an r-clique: m=n-r exterior vertices have total core degree at least s=max(0,e-binom(r,2)-binom(m,2)); balance the degrees using discrete convexity of binom(d,k-1). The triangle degree-square bound is 3c3>=sum d_i^2-ne, minimized at balanced integer degrees. Successive count upper maps are the minimum of colored colex (Frohmader/Frankl–Füredi–Kalai, as in [Agent42](golden-ratio-lower-agent42.md)), incidence, and exact Fisher–Ryan clique-density cap. The colored colex cap is computed recursively: after the complete prefix on M vertices, the residual k-sets all contain the next vertex; delete its color and use the same cyclic colex order with q-1 colors on (k-1)-sets. This yields T(q,k+1,M)+cap(q-1,k-1,a-T(q,k,M)), where T(q,k,M) is the balanced colored count and M is largest with T(q,k,M)<=a. The k=1 cap is T(q,2,a), and k=q cap is zero.

Modulo f, multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c). The residue equation uniquely solves c4,c6 from other even counts and c5,c7 from other odd counts (determinants ±1). Substitute those affine expressions into every linear row in addition to enforcing the original rows. This projects the branching space onto the independent coefficient coordinates. Every branch splits one integer interval into disjoint complementary halves.

For each p, the hull in section 2 yields necessary inequalities sum A_k c_k/c_p^(k/p)<=U for integer A and rational/integer U, computed by exact outward rational support over all V_j. Decimal arithmetic only proposes the directions. For any current integer interval [l,h] for c_p, obtain a valid integer linear inequality by taking the smallest coefficient on that interval: at h for positive A, at l for negative A. Use exact integer p-th-root brackets, floor each coefficient after scaling by 10^9, and take RHS U*10^9. All c_k are nonnegative, so rounding down preserves necessity. The successive Fisher–Ryan function is convex; on a current interval its secant using upward-rounded endpoints is an upper bound. Exact integer bound propagation and projection of each such row only prune boxes when the least possible LHS exceeds RHS or an interval becomes empty. Positive/negative coefficients tighten the corresponding upper/lower endpoint by integer slack division. A finite propagation iteration cap merely leaves a weaker box. Floating scores select branch order only. All leaf coordinates are integral; any possible actual clique vector remains among the emitted leaves. The code uses signed 128-bit for linear products and arbitrary-precision integer powers for root brackets and Fisher–Ryan. With n<=26,r<=16 all counts are <=2^26, coefficients scaled at most 10^18 before projection, residue recurrence coefficients below 2^16 and projected products/sums well within 128 bits. The initial powl guess for a root is corrected by exact powers and asserted bracketed. No numerical LP is used in the census.

Completed counts (first pass stops at first relaxation vector per edge count; second pass enumerates ALL surviving vectors for the five remaining edge counts plus e119):
| n,r | edge range | branch nodes | result |
|---|---|---:|---|
|22,10|45–217|285|zero|
|22,11|55–220|34,941|only e=115,116,117,118,120 live|
|22,11 with finite hull|115–120|144|exactly 5 emitted vectors|
|23,10|45–237|565|zero|

The integrated script regenerates p=1 support rows as well; the r=10 node counts can differ from the original p>=2 run, but completed exclusion and all edge ranges are explicitly checked. The five vectors, in order c0,...,c11, are
    1 22 115 241 469 599 519 332 165 55 11 1
    1 22 116 241 472 599 520 332 165 55 11 1
    1 22 117 242 475 602 521 333 165 55 11 1
    1 22 118 243 478 605 522 334 165 55 11 1
    1 22 120 246 485 614 527 337 166 55 11 1
These are necessary relaxed vectors, not graphs.

## 5. All five remaining vectors impossible

Fix a maximum 11-clique K, with exterior of order m=11 and clique number q=7 by the earlier geometry reduction. Let a(s,k)>=0 count exterior s-cliques with k common neighbors in K, s<=q, k<=r-s. Set A_s(k)=sum_{u>=k} a(s,u) and F_s(j)=sum_k binom(k,j)a(s,k). Then c_j-binom(r,j)=sum_{s>=1}F_s(j-s) and A_1(0)=m. A fixed exterior q-clique supplies A_s(0)>=binom(q,s). Apply Zykov caps, ordinary Kruskal–Katona (exact concave upper envelope), and shadow inequalities s A_s(k)<=(m-s+1)A_{s-1}(k), s A_s(k)<=binom(m-1,s-1)A_1(k). The fixed-q-clique external degree Jensen cuts follow by discrete convexity and the lower bound e_ext-binom(q,2)-binom(m-q,2) on edges from Q to its exterior.

For threshold k, put h=ceil((k+(s-1)r)/s). An s-clique consisting of vertices with at least h core neighbors has at least k common neighbors. Thus A_s(0)-A_s(k)<=binom(m,s)-binom(A_1(h),s); use each integer supporting tangent of the convex binomial count. For s>=3, a clique with <k common neighbors has sum of its (s-1)-subclique common-neighbor counts <=r+(s-1)(k-1), because each core vertex is counted either s times, once, or zero. At least one predecessor has fewer than floor((r+(s-1)(k-1))/s)+1 common neighbors. Counting extensions yields the exact low-shadow cut.

New strengthening: for each j-subset J of K, the exterior common-neighbor graph has order v<=m and clique cap min(q,r-j). Its entire clique vector belongs to the finite-order hull of section 3. Introduce nonnegative mixture masses z(j,v,t) for the balanced complete t-partite possibilities on v vertices, including v=0,t=0. Summing the convex combinations across all J gives sum_{v,t}z(j,v,t)=binom(r,j) and F_s(j)=sum_{v,t}z(j,v,t)c_s(T_t(v)) for every s<=min(q,r-j). These are necessary linear constraints with no integrality assumption on z. They couple every exterior clique count simultaneously.

For each fixed vector, the system is Ax<=b,x>=0 with 1060 rows and 543 variables. The archived rays w have nonnegative integer entries; the solver-free checker forms every exact column sum w^T A>=0 and verifies w^T b<0. Consequently even the continuous system has no point. The five exact certificate results are:

| c2 | nonzero multipliers | exact w^T b |
|---:|---:|---:|
|115|21|-1299644377200|
|116|20|-1010108551392|
|117|23|-9231396520786920|
|118|23|-10328614774527240|
|120|24|-153093625696263120|

Thus both remaining order-22 geometries are excluded. Together with the explicitly named prerequisites this establishes candidate 23<=N_phi<=27. It supersedes every remaining-order-22 frontier description; earlier marked-type proofs are historical supporting evidence, not outstanding proof obligations.

## 6. Reproduction and next frontier

[Complete compact source/replay archive](../sims/golden-order22-agent90.tar.gz), Git blob b2aaea8e8ecb6f801476d23436a734682370c7ef. Extract and run bash order22/replay.sh (Python 3 standard library, g++ C++17 and Boost multiprecision). The archive regenerates all support rows from the exact formulas, traverses the full edge ranges, checks every expected live edge and absence of CAP, enumerates all five final vectors, and independently checks the five supplied integer rays using standard Python only. Integrated local execution ended with four COMPLETE CENSUS PASS messages, five EXACT FARKAS PASS messages and COMPLETE: all five vectors eliminated. No trust in the numerical discovery solver is required. This is an ordinary mathematical/computer-assisted proof, not a fully Lean-formalized enumeration. Independent review and scoped novelty remain pending.

The next unrestricted order is 23, and r=10 is already excluded here. The other clique numbers and exterior geometries remain to be treated; do not infer an order-23 exclusion. The new general p-hull, finite-order hull and local-link mixture constraints are reusable there.
