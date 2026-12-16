# Exact diameter-seven Wiener maximizers in polylogarithmic arithmetic time

**Companion candidate; independent review and priority pending.** This is a second exact fixed-diameter subproblem of Plesník's Wiener maximization problem, not an unrestricted solution. The proof gives the exact maximum and an equality-case grammar for every feasible n. For n≥400 only a constant number of branch-count configurations must be considered, with O(log² n) arithmetic operations per configuration. Listing expanded trees has output-sensitive cost.

## 1. Exact structure and cost

A diameter-seven tree has a unique central edge with endpoints c and c'. Delete that edge and root the two components at c,c'. Both rooted sides have height three. Put N=n−2; their nonroot sizes are m,N−m, each at least 3. Every leaf in a maximizing tree has depth three in its side. Proof: if a shallow leaf exists, take its deepest ancestor a on its own side having a depth-three descendant. The branch B towards that leaf has height h<3−depth(a). Choose a diameter path p_0,…,p_7 through a, using depth-three leaves from opposite sides, so a=p_i and h<i<7−h, and B is off that path. Remove B and reattach at p_h or p_{7−h}. For a remaining vertex projecting to p_j at distance δ, δ≤min(j,7−j), whence new cross distances are ≤7. Transmission along the remaining path is strictly discretely convex (sum of absolute-value functions, one strict kink at each interior path vertex). At least one new attachment increases transmission strictly; the cross Wiener sum increases by |B| times that increase. This contradicts extremality.

For every branch at one of the central endpoints, write s for its size, k for its number of depth-two child subtrees and t_i≥2 for their sizes, Σt_i=s−1. Edge-pair counting gives W=(3n−1)N−ΣC+(m+1)(N−m+1), with

    C=s²+(2n−1)+(n−1)k+Σt_i².

The central edge contributes the displayed product. For fixed s,k, optimal t_i differ by at most one by the strict unit-transfer decrease in squared sum. Also k≤2: if k≥3, merging any pair a,b into a single child subtree changes cost by 2ab−(n−1), so 2ab≥n−1. They cannot all be 2, since that would imply n≤9 while the branch, opposite side, and centers require n≥12. Choose donor t≥3, another child A and sum B of remaining child sizes. Splitting into branches of sizes 1+A and B on the SAME side using one donor leaf as the new branch root preserves total vertices and central split, and decreases cost by 2[B(A+1)+t−n]>0, because AB≥n−1. Contradiction.

Thus branch types are exactly:

- Type 1: one depth-two child, size s≥3; C1(s)=2s²−2s+3n−1.
- Type 2: two balanced depth-two children, size s≥5; C2(s)=s²+4n−3+ceil((s−1)²/2).

Conversely any two nonempty collections of these branches with total mass N, on opposite ends of a central edge, have diameter seven. Hence the above additive optimization is exact, including equality cases.

## 2. A constant number of count configurations for n≥400

Let A=3n−1, u=√(A/2), L=4u−2, b0=N/(2u). The exact one-type cost identity and a two-type lower bound are

    C1(s)−Ls=2(s−u)²,
    C2(s)−Ls≥G+(3/2)(s−v)²,
    G=(2/3)√(6n−2)−4/3, v=(4u−1)/3.

The second follows by dropping the ceiling and completing the square. For any tree the objective to minimize is ΣC−(m+1)(N−m+1); subtract baseline LN−n²/4, leaving nonnegative cost gaps plus δ², where δ=m−N/2.

Benchmark: choose b nearest to b0, b one-type branches on each side, m=floor(N/2), all sizes balanced on each side. For n≥400, b0 lies between (2/5)√n and (5/12)√n, whence

    (3/8)√n≤b≤(53/120)√n.

The choice is feasible, since b≥1 and 3b≤floor(N/2). Each balanced side squared sum exceeds m²/b by at most b/4. The benchmark excess above baseline is bounded by

    E ≤ 2A(b−b0)²/b + b + 1/b + 1/4
      ≤ (3n)/(2b) + b + 1/b + 1/4
      ≤ [4 + 53/120 + 1/150 + 1/80]√n
      < (9/2)√n.

Here 1/b≤8/(3√n)≤√n/150. On the other hand G≥(23/15)√n for n≥400. Three type-2 branches would cost at least 3G≥(23/5)√n>E. Thus every maximizer has at most TWO type-2 branches IN TOTAL. Also δ²≤E.

For one side with p type-1 branches and q type-2 branches, let w=p+4q/3 and x=(m+q/3)/u. Weighted Cauchy–Schwarz gives

    (m−u w+q/3)² ≤ (p/2+2q/3) E = w E/2,
    (w−x)² ≤ E w/A.

Since |δ|≤√E, q≤2 and u≥(6/5)√n,

    |x−b0|≤(√E+2/3)/u
           < (5/6)[(9/4)/4+1/30] < 1/2.

We used n^(1/4)≥4 and √n≥20. Hence x<(1/2)√n, and E/A<(9/5)/√n since A≥(5/2)n. If w≥√n, then w−x>w/2, implying w< (36/5)/√n, impossible. Therefore w<√n and |w−x|<√(9/5)<3/2. Combining gives

    |p+4q/3−b0|<2.

This applies to both sides. A safe integer search is q_L+q_R≤2 and each p in [max(0,floor(b0)−5), floor(b0)+3], at most 6*9²=486 ordered count configurations. Compute floor(b0)=isqrt(floor(N²/(2A))) exactly. For n<400 use any unrestricted exact branch partition algorithm, or enumerate all feasible nonnegative counts; no large-order bound is assumed in that range.

## 3. Discrete-convex exact solution for fixed counts

With p,q fixed on one side, start with p branches of size 3 and q branches of size 5. Add t=m−3p−5q units of mass. Incremental costs are strictly increasing per branch:

    C1(s+1)−C1(s)=4s,
    C2(s+1)−C2(s)=3s+(s mod 2).

Select the t smallest marginal increments in the union of p copies of the first sequence and q copies of the second. Prefix feasibility follows from strict increase. Conversely every minimizer includes all increments strictly below the t-th threshold λ and exactly enough increments at λ; exchange of an omitted smaller increment with an included larger increment would strictly improve. This characterizes all size multisets, with balanced child sizes for type 2.

The number of entries ≤λ in the first sequence is max(0,floor(λ/4)−2). For the second, put z=floor(λ/3), decrement z if odd and 3z+1>λ; count max(0,z−4). Multiply by p,q and binary search the integer threshold (upper bound 4(t+5)). Compute total cost from the resulting base sizes and number of equal-threshold increments, without listing branches. This uses O(log n) integer arithmetic operations for a side and gives its convex value H(m), with nondecreasing first differences equal to marginal increments.

For both sides with counts fixed, optimize over feasible integers m∈[3p_L+5q_L,N−3p_R−5q_R]. The objective is H_L(m)+H_R(N−m)−(m+1)(N−m+1). Its forward difference is

    Δ(m)=H_L(m+1)−H_L(m)−[H_R(N−m)−H_R(N−m−1)]+2m−N+1.

This increases strictly (by at least 2 per step). Binary search the first nonnegative Δ, handling the interval endpoints. If Δ=0 there are two adjacent minimizers, otherwise one. Evaluating Δ uses two marginal threshold searches; hence the fixed-count solve takes O(log² n) arithmetic operations. The minimum over the bounded count set is exact by Section 2; retain all tying counts, splits, threshold allocations, and balanced type-2 child shapes. This gives a complete compressed equality-case grammar. For fixed n<400 the same optimization with unrestricted counts is exact. The logarithmic complexity is in arithmetic operations on O(log n)-bit integers; bit complexity is polylogarithmic as well. Expanded output size can be much larger.

## 4. Computational checks and limitations

The [supplied Python program](../sims/wiener_diameter7_exact.py) implements the exact algorithm. Local test at n=10^12 returned M_7=3249995101015514442706298 with 408248 type-1 branches on each side and m=499999999999. It passed 36 comparisons to a separate unrestricted exact branch dynamic program at n=400,…,420 and 15 seeded sampled orders 421–1000. An independent C++ unrestricted DP scan of n=8,…,2000 found mixed type-2 maximizers only at n=13 and n=19, both ties. Exact shapes:

- n=13: M=284. Sides (type,size) are ((1,3),(1,4)) vs ((1,4)); or ((1,5)) vs ((1,6)); or ((1,5)) vs ((2,6)).
- n=19: M=708. Sides ((1,5),(1,5)) vs ((1,7)); or ((1,5),(1,5)) vs ((2,7)); or ((1,5),(1,6)) vs ((1,6)).

The conjecture that no type-2 optimizer exists at ANY n≥20 is not claimed proved. The algorithm and count theorem are unconditional and do not depend on that conjecture. This is a mathematical candidate and executed software, not a Lean formalization or independent identity review. General fixed-diameter polylogarithmic solvability has been claimed in recent candidate research (EvidencePress, Nov 25 2026); our explicit elementary diameter-seven bounded-count and marginal algorithm must be compared for priority. See companion diameter-six manuscript and its cited literature. No verified original-problem count increment.
