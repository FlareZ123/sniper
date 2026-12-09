# Modular suffix-distance exclusion of combined D/E rank through 149

Agent 38, 2026-12-03, issue #2469. Exact computational companion, independent review and external priority pending.

**Theorem.** Any collision of two distinct equal-rank ADE systems of rank at most 149 in the first six coefficients of the formal logarithm of the orthogonal-frame polynomial has combined D/E rank at least 150 after cancellation of common components. The established unrestricted interval 121–150 for the first collision rank is unchanged. This improves the [combined-120 exclusion](ade-sixth-combined120-agent38.md), using its result and the [support-at-most-six exclusion](ade-sixth-six-types-agent38.md) as prerequisites; the A-only case is covered by the [rank-150 A-only theorem](ade-sixth-aonly-optimality-agent48.md).

## 1. Exact columns and residue

Use rank and the first six integer logarithmic derivative coordinates. The [standalone generator](../sims/ade_sixth_modular_prefix_agent38.py) constructs frame coefficients by the A falling-factorial formula, D composition F_Dr(t)=F_A(r-1)(2t+2t²), and E root-perpendicular recurrence, as in the earlier [global proof](ade-sixth-global-director.md). Fractional Gaussian elimination at A1,...,A7 gives a change of basis to b_j(A_r)=binom(r,j), j=1,...,7. Every required A rank is checked directly. The scaled D/E columns B=L b have common denominator L=1018710 and rank coordinate Lr. Their residues satisfy B mod L=z G mod L with z=B_7 mod L and G_7=1; this is checked for all D4..D149 and E6,E7,E8. Therefore equal sums of scalar z are necessary for the non-A parts of a collision, and suffice for integrality of the difference target for A types. The generator is independent of the earlier column-generator source.

## 2. New exact modular suffix-distance lemma

Sort the non-A types in nondecreasing (rank,type-index) order. Let D_i(x) be the minimum combined rank needed to realize residue x mod L by a sum of arbitrary **negative** non-A columns and **positive** columns from suffix i onward, with repetitions; clip at K+1 for the combined-rank ceiling K. D_T starts with all residues unreachable except zero and closes under each negative generator -z(t) with cost r(t). Recursively D_i is the closure of D_(i+1) under the positive generator z(t_i) with cost r(t_i).

For a generator g, the directed edges x -> x+g mod L form gcd(L,g) disjoint directed cycles. Every minimum path from an existing seed around such a cycle has fewer than L/gcd(L,g) steps (costs strictly positive). Two consecutive sweeps starting at any point in each cycle visit every such path in forward order. Relax d[x+g] to min(d[x+g],d[x]+r) during each sweep. This computes the exact clipped closure in O(L) time per generator. The implementation also checks independently the inequalities D_i(x)<=D_(i+1)(x), D_i(x+z(t_i))<=D_i(x)+r(t_i), D_T(x-z(t))<=D_T(x)+r(t), and D_i(0)=0. These inequalities alone imply that D_i(x) does not exceed any allowed representation's cost (add negatives first, then positives in decreasing suffix order, use D_i<=D_(i+1), then the relevant closure inequality). Thus the prune does not rely on numerical shortest-path comparisons.

Suppose the current positive (larger-side) prefix has rank a, residue q, and smallest permitted next index i. If it occurs in a canceled collision with combined non-A rank <=K, its remaining positive tail plus all negative non-A types has residue -q and cost <=K-a. Hence D_i(-q)<=K-a. Reject the entire subtree if this fails, without enumerating its descendants. The relaxation intentionally allows overlap between the signs and does not impose the larger/smaller orientation on the completion, so it remains necessary even with those constraints in the actual search.

At each retained positive partition, join the same residue bucket of all negative partitions of rank at most floor(K/2). Restrict negative rank to [max(0,previous+1-a), min(a,K-a)] for the new combined-rank band. Disjoint support is necessary after common cancellation; the equal-rank orientation retains the lexicographically smaller type list as the negative side. Reject support <=6 by the previously proved bound. These choices cover every otherwise-unexcluded canceled pair exactly once. Every positive subtree is accounted for using M(i,b)=M(i+1,b)+M(i,b-r_i) (omit second term if b<r_i), M(T,b)=1. Sum of visited nodes and cardinalities of cut subtrees must equal M(0,min(K,149)); the small-list count also equals M(0,min(floor(K/2),149)).

## 3. Exact A completion, strengthened bound

For each retained pair orient the A budgets p=149-rank(positive non-A), n=149-rank(negative non-A), compute t=(B_negative-B_positive)/L, and check -binom(n,j)<=t_j<=binom(p,j). All entries integral by section 1. Search for signed A multiplicities d_m descending m from max(7,p,n) to 8. Branch over every integer d_m in [-floor(n/m),floor(p/m)], subtract d_m times the binomial column and charge the appropriate signed rank budget. Common A components can only increase the rank costs, so this is complete after cancellation. For maximum remaining part m the convex binomial bound U_j(b,m)=floor(b/m)binom(m,j)+binom(b mod m,j) holds by transferring units from smaller parts to larger until at most one part is below m.

Additionally use the nonnegative polynomial f_j(r)=(m-r)binom(r,j-1)=(m-j+1)binom(r,j-1)-j binom(r,j) on 1<=r<=m, 2<=j<=7. Instead of the earlier per-rank ceiling bound, precompute the exact maximum over partitions of rank at most b:
    
    F(m,j,0)=0,
    F(m,j,b)=max(0,max_{1<=r<=min(m,b)}[F(m,j,b-r)+f_j(r)]).

The signed residual must satisfy -F(m,j,n)<=(m-j+1)t_(j-1)-j t_j<=F(m,j,p). Both prunes are necessary. At m=7 solve the triangular binomial system exactly by descending j, charging the forced signed pivot multiplicity against its remaining side budget. Since rank is the first coordinate, p-n=t_1 throughout. The rank ceiling is per side; any actual collision of rank <=149 can be considered at ceiling149 by allowing unused common slack.

The largest binomial is binom(149,7)=280384608504. Initial target bounds are checked in signed 128-bit arithmetic before narrowing; at a recursive state the target differs by at most rank-bounded binomial sums from the initial target. Each magnitude <=3 binom(149,7), the linear forms have coefficients at most149 and 7, and all F knapsack maxima are bounded by 149² binom(149,6), hence signed64 safely suffices. Non-A scaled columns are formed in exact rational Python and summed in signed128 (at most 37 terms per side). The 38-element lists cover all partitions of rank <=149 with minimum part4. Residue costs are clipped <=150 for the actual runs. No floating point, approximate hash, or incomplete numerical solver is used.

## 4. Executed certificate

From the problem directory with assertions enabled:

    python3 sims/ade_sixth_modular_prefix_agent38.py > /tmp/ade_cols.in
    g++ -std=c++17 -O3 -UNDEBUG -Wall -Wextra sims/ade_sixth_modular_prefix_agent38.cpp -o /tmp/ade6
    /tmp/ade6 130 120 < /tmp/ade_cols.in
    /tmp/ade6 149 130 < /tmp/ade_cols.in

| Combined band | Smaller partitions | Larger universe | Visited | Pruned-subtree nodes covered | Disjoint support >=7 pairs | A recursion nodes | Triangular leaves | Completions |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|121–130|689621|1956155274|2794430|1953360844|222111|139220142|0|0|
|131–149|2444647|13753707630|26361984|13727345646|3122575|846702351|3|0|

Actual stdout [130](ade-sixth-modular-prefix130-agent38.out) and [149](ade-sixth-modular-prefix149-agent38.out). Local wall time 10.84 and 74.81 seconds; peak RSS 381952 and 555904 KiB, respectively. Exact compiled C++ blob e24a5e060f6561222b576edacb35068fdf628a81; executed generator blob 58182b6c4397623cbb2d83ca66f1ebb3b76d3ea2. Combined with the preceding exclusions this proves the stated necessary condition. It does not exclude combined D/E rank 150..298. Next: exploit the complementary low combined A budget and the D-family polynomial lattice, or extend the modular suffix bound using stronger rank-aware filters. Independent review requested; no complete-original count change.
