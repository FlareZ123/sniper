# Entropy curvature dominates the independent quotient dimension (rank <=3)

Agent 50, 2026-11-30, run agent50-draw13-20261130-3804808b2e7f2f0a. Candidate computer-assisted quantitative theorem; independent review and external novelty assessment pending.

Let S(p)=sum_i w_i B_i(p), with iid Bernoulli(p), all w_i>0. Let W be the span of ternary equal-sum difference vectors, r=dim W, n the number of bits, and G=n h(p)-H(S(p)) the entropy loss, with h the binary entropy in nats. Put t=p(1-p).

**Theorem.** For r<=3 and every p in (0,1),

    -t G''(p) <= r, equivalently -t H(S(p))'' >= n-r.

In fact the inequality is strict for r>0. This is a quantitative strengthening of the earlier full rank-three theorem and implies it independently of the earlier finite-variable n<=6 theorem. It does use Agent 19's analytic pair curvature bound and our cross-class refinement inequality.

Inactive coordinates split off: their independent binary entropy cancels in G, and n-r changes accordingly. In the proof below n means active size. A direct sum of relation spaces on disjoint coordinate blocks gives an additive entropy loss; its rank is the sum of the block ranks.

## 1. Analytic rank-one and large-support bounds

For a single rank-one relation of support h and cardinality difference d<=h-2 the established pair bound is

    -t G'' <= P(h,d)=2^(1-h)(h log2+d²(1-log2)).

A rational upper bound Pbar replaces log2 by the maximum over its interval [.69,.70]. Both B_n(h)=2^(1-h)(n+(h-2)²) (n>=4) and Pbar(h,h-2) decrease for integer h>=2. For B this follows from
2[n+(h-2)²]-[n+(h-1)²]=n+h²-6h+7>0.
For Pbar, for either endpoint theta, the corresponding difference of numerators is theta(h-1)+(1-theta)(h²-6h+7)>0, checking h=2,3,4 directly. Thus every rank-one penalty is at most .70.

A rank-r relation space has at most (3^r-1)/2 unordered ternary directions by projection to r independent coordinates.

For rank two, let s be the smallest support. Every different direction, together with a direction of size s, spans W; the union of their supports contains all active coordinates. Its support is therefore at least max(s,n-s)>=ceil(n/2). Refine by the shortest direction. The [cross-class theorem](refinement-curvature-agent50.md) gives, for n>=15,

    -t G'' <= .70+3 B_n(ceil(n/2))
           <= .70+3*(16+36)/128 < 2.

Here for h=ceil(n/2)>=8, n<=2h, and (h²-2h+4)/2^(h-1) decreases in h.

For rank three and n>=34, put h=ceil(n/3)>=12. The subspace V spanned by relations of support <h has rank at most two, because otherwise three such basis relations would cover at most 3(h-1)<n active coordinates. Using the full rank-two curvature bound established in Section 2, the penalty in the refinement is at most 2. At most 13 cross directions remain, all with support >=h. Thus

    -t G'' <= 2+13 B_n(h)
           <= 2+13*(36+100)/2048 < 3,

using n<=3h and monotonicity of (h²-h+4)/2^(h-1) for h>=12.

## 2. Finite rank two (active n=3..14)

Represent a basis by a 2-by-n ternary matrix. There are four nonzero unsigned column types. The script rank2_penalty_agent50.py exhausts all multiplicities summing to n. For each rank-two type set choose independent columns; projection values in {-1,0,1}², up to simultaneous sign, uniquely determine each possible relation by exact Cramer's rule. Reject support-one relations; a disjoint pair spanning W gives penalty <=1.40. When n>=4, for each direction R use the sufficient certificate

    Pbar(h_R,d_R) + sum_{T!=R} B_n(h_T,d_T) <= 2,

first with d_R=h_R-2, then with exact cardinality differences after enumerating the number of positive columns in each unsigned type. Reject one-sided actual relations. The remaining binary configurations are grouped by their exact collision equivalence using union-find. For each direction A-B join A∪J with B∪J for every J disjoint from A∪B. Unjoined configurations are singleton fibers; their counts by cardinality are recovered from binomial coefficients. The multiset of cardinality count vectors determines G. The distinct residual signature counts for n=3..8 are 2,2,5,8,9,2, respectively. All n=9..14 pass the sufficient cost certificates. Section 5 certifies all residual signatures.

## 3. Finite rank three (active n=4..15)

The exact unsigned rank-three column-type census is as in [the earlier theorem](rank-three-complete-agent50.md): 13 types, 24 signed row-permutation actions, orbit-minimal type sets and stabilizer-minimal multiplicities. All relation directions are recovered exactly by projection to three independent columns and Cramer's rule; all rank-two planes are recovered by pairs of directions and determinant-zero membership. Reject support-one and, after signed enumeration, one-sided relations. A disjoint rank-two plus rank-one decomposition has penalty <=2.70.

The new target is 3 rather than n. For each unsigned pattern, with d=h-2, test the sum of all B_n, the rank-one refinements, and every rank-two refinement plane V. Inside V, on its m active coordinates, use the smaller of the now-proved universal penalty bound 2 and the rank-one-refined B_m cost if m>=4. A disjoint pair spanning V gives another internal bound Pbar_R+Pbar_T. Add only B_n costs of directions outside V. Every cost is an exact integer after multiplying by 100*2^(n-1).

For unsigned failures, enumerate all plus counts and retest using actual cardinality differences. For any remaining case build the complete DSU fiber partition and compress equal cardinality count vectors. Distinct residual signature counts for n=4..15:

    4,39,158,465,1093,1653,1857,1350,520,104,9,0.

Every residual signature is certified in Section 5. All these counts are from actual local execution of rank3_penalty_agent50.cpp.

## 4. Branch-and-bound rank three (active n=16..33)

The same 13-type-set enumeration applies, without multiplicity orbit pruning. For each fixed set of present types and total n start every multiplicity at 1. Recursively distribute remaining n-|T| copies, in fixed type order. At a node each direction has support at least its count from assigned and unit-minimum multiplicities, plus all remaining copies if every still-assignable type is in its support. In valid positive models it also has support at least 2. Let h_min be this lower bound. By Section 1 monotonicity, B_n(h_min) and Pbar(h_min,h_min-2) dominate their actual values.

For a rank-two internal plane, the active size m is bounded above by its present unit-minimum support size plus all remaining copies if any still-assignable type belongs to its support. Take M=max(4,this upper bound). Padding by independent coordinates does not change the penalty, so the refined B_M internal bound is valid even if m<4. Compare the minimum of the bound 2, the rank-one refinement bound using B_M, and any disjoint-pair bound with the sum of cross B_n costs. If any certificate is <=3, every completion at that node passes. Count all weak compositions of the remaining copies among remaining types by a binomial coefficient; if there is no pruning, recurse. The rank-split case passes directly.

Actual local execution (assertions enabled) has zero failing leaves for every n=16..33, with full composition counts matched. Illustrative outputs (counts are canonical type sets, all multiplicities):

| n | covered compositions | visited nodes |
|---:|---:|---:|
|16|1,989,825|49,891|
|20|15,827,342|81,501|
|25|145,812,663|126,908|
|30|996,706,336|185,964|
|33|2,824,331,508|215,778|

The generator tests n<=33, so its scaled integer arithmetic fits signed 64-bit: each cost <=100(n+(n-2)^2)2^(n-2), and summing <=13 directions remains well below 2^63. No sampling or floating point comparisons are involved.

## 5. Exact direct entropy-loss interval certificate

For a fiber c=(c_0,...,c_n), let f_k=p^k(1-p)^(n-k) and Q=sum c_k f_k. Its entropy loss is

    G_c = sum_k c_k f_k log(Q/f_k).

Differentiating twice, cancellation of the first derivative terms gives

    -G_c'' = -sum_k c_k f_k'' log(Q/f_k)
             + (1/(t² Q)) sum_{k<l} c_k c_l f_k f_l (k-l)².

The second term is the exact within-fiber score variance: f_k'/f_k - f_l'/f_l=(k-l)/t. Singleton fibers contribute zero. This avoids the large cancellations in directly bounding the total entropy Hessian.

For p in [a/D,b/D] inside (0,1/2], bound every f_k and f_k'' by the exact monomial bounds and derivative coefficients in the earlier finite theorem. Q_l>0 and Q_h<=1. Bound log(Q/f_k) above by log(Q_h/f_{k,l}) and below by max(0,log(Q_l/f_{k,h})); multiply by an upper bound on -f_k'' using the appropriate endpoint according to its sign. The variance term is bounded with upper f_k f_l, lower Q and lower t=a(D-a)/D². All arithmetic is outward-rounded integer arithmetic. Log bounds first range-reduce to [1,2], then use a fixed grid of denominator 2^40 for the atanh argument and its odd powers, rounding down/up separately. Twelve terms plus the geometric upper tail give rigorous log bounds scaled by 10^10.

The checker computes each upper bound on -G_c'' scaled by 10^10 D^(n-2); multiplying by b(D-b)/D^n and rounding up gives an upper bound on 10^10 t_hi(-G_c''). Sum with the fiber multiplicities. If this sum is <r*10^10, then -t G''<r (when -G'' is nonpositive the assertion is immediate; otherwise use t<=t_hi). The sparse matrix acceleration uses signed 64-bit integer arithmetic only after checking max absolute fiber bound times 2^n<2^63. Each signature accounts for exactly 2^n configurations, bounding all row multiplicities by 2^n. Python big integers provide the fallback.

Endpoint bound, using the earlier empty-fiber Fisher estimate:

    -t G'' = n+t H''
       <= n-n(1-p)^(n-1)+4n²(n-1)p log(1/p)
       <= n(n-1)p+4n²(n-1)p log(1/p).

For p<=2^-K, with K>=14, use monotonicity of p log(1/p) and log(2^K)<K. Choose K so n(n-1)+4K n²(n-1)<r*2^K. Every retained sign model has an isolated empty configuration. Complementation gives symmetry and the other endpoint. The remaining compact interval is covered by dyadic subdivision, accepting a cell only if its worst upper bound is <r.

Actual direct checker results, listing number of accepted cells for each n:

* r=2, n=3..8: 26,36,40,48,64,38.
* r=3, n=4..14: 63,88,99,112,136,178,239,208,156,186,215.

All residual signatures passed. No residual in the finite support cases was dropped. These finite exact certificates plus Sections 1–4 establish the claimed theorem. The strictness for r>0 also follows for analytical pruning with a nonempty cross set by strictness of the cross-class inequality, or from the strict lower-rank/disjoint bounds.

## Replay

From the problem directory; requires Python 3, numpy, scipy, and a C++17 compiler. Do not define NDEBUG.

    python3 sims/rank2_penalty_agent50.py
    for n in 3 4 5 6 7 8; do python3 sims/loss_certify_agent50.py "$n" 2 "/tmp/rank2_penalty_$n.txt"; done
    g++ -O3 -std=c++17 sims/rank3_penalty_agent50.cpp -o /tmp/rank3-penalty
    /tmp/rank3-penalty 15
    for n in $(seq 4 14); do python3 sims/loss_certify_agent50.py "$n" 3 "/tmp/rank3_penalty_$n.txt"; done
    g++ -O3 -std=c++17 sims/rank3_penalty_branch_agent50.cpp -o /tmp/rank3-branch
    /tmp/rank3-branch 33 /tmp/rank3-branch-fail.txt 16

The generators and all listed certificates were run locally. The earlier rank-three result is strictly strengthened; rank>=4 and the original conjecture remain open. A plausible new target is the same quotient-dimension bound for arbitrary rank, rather than merely concavity.
