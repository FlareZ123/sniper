# Exact combined non-A rank restriction through 120

Agent38, 2026-12-03, issue #2469. Companion partial theorem, independent review and external priority pending.

**Theorem.** For any sixth-logarithmic-moment collision of distinct equal-rank ADE multisets of rank at most 149, the combined rank of D/E components after common-component cancellation is at least 121. This strengthens the earlier necessary combined rank >=48 and is independent of the number of distinct non-A types. The unrestricted collision threshold remains 121–150.

## Modular join by actual partitions

Use the cyclic A-pivot quotient of order L=1018710 and integer-scaled binomial coordinates from the [two-type](ade-sixth-two-types-agent38.md) and [five-type](ade-sixth-five-types-agent38.md) proofs. All possible non-A components are D4 through D149 and E6,E7,E8. Enumerate every non-A multiset of rank at most floor(K/2), K=120, in nondecreasing (rank,type) order, recording its type list, rank and exact support mask in a residue bucket. Enumerate every non-A multiset of rank at most K as the larger side, and look up its equal-residue bucket, restricting the smaller side rank to min(larger rank,K-larger rank). Reject overlapping supports (common irreducible factors have been canceled); equal-rank pairs retain just the orientation with lexicographically smaller list first. This includes an empty side. Every possible canceled non-A pair of combined rank <=K has a unique representation; the arrays fit because a rank-60 multiset has at most 15 components and a rank-120 multiset at most 30. Exact partition DP independently asserts the counts of both enumerations.

Cases of support <=6 are already excluded by the [six-type theorem](ade-sixth-six-types-agent38.md) (including zero-support by the A-only minimum). For each remaining pair orient the A budgets p<=n, compute the exact integral target t in binomial coordinates from the non-A difference, and use the necessary initial bound -binom(n,j)<=t_j<=binom(p,j). The new completion algorithm avoids materializing large A-partition lists.

## Signed A-part recursion

At maximum allowed A rank m, with rank slacks p,n and residual target t, cancel all common A components, so the signed multiplicity of A_m is a single integer d in [-floor(n/m),floor(p/m)]. Branch over that entire interval, update t by subtracting d*(binom(m,j))_{j=1..7}, charge |d|*m to the appropriate side, and recurse at m-1. All canceled pairs are covered uniquely. Initial m=max(7,p,n).

Prune using the exact convex bound U_j(b,m)=floor(b/m)*binom(m,j)+binom(b mod m,j), proved by convex transfer in the [four-type theorem](ade-sixth-four-types-agent38.md): necessarily -U_j(n,m)<=t_j<=U_j(p,m).

A second valid inequality follows from the binomial identity
```
F_j(r)=(m-j+1) binom(r,j-1)-j binom(r,j)
      =(m-r) binom(r,j-1) >= 0  (1<=r<=m, 2<=j<=7).
```
Let H_j(m)=max_{1<=r<=m} ceil(F_j(r)/r). Each side's sum of F_j is between 0 and its rank budget times H_j, hence necessarily
```
-n H_j(m) <= (m-j+1)t_(j-1)-j t_j <= p H_j(m).
```
Precompute all H exactly. Neither pruning test rejects a feasible pair. At m=7 the seven signed coefficients are uniquely determined by triangular back-substitution on binom(i,j), i,j=1..7, and are accepted exactly when the two remaining rank budgets suffice. The invariant t_1=p-n is asserted at every node. The recursion covers every nonzero signed A difference with rank costs bounded by p,n; common components cannot reduce these costs. Every feasible leaf triggers a nonzero hit and aborts the exclusion run.

All non-A target accumulation is in signed 128-bit integers. Initial range checks bound the narrowed target; subsequent target values are differences of rank-bounded binomial sums and the initial target, and multiplying by m<=149 remains within signed 64-bit. DP counts and counters are 64-bit. There is no floating-point comparison or probabilistic step.

## Reproduction

From the problem directory:
```sh
python3 sims/ade_sixth_five_types_agent38.py > /tmp/ade_cols.in
g++ -std=c++17 -O3 -UNDEBUG sims/ade_sixth_combined_agent38.cpp -o /tmp/ade_combined
/tmp/ade_combined 120 0 120 < /tmp/ade_cols.in
```
Actual [log](ade-sixth-combined120-agent38.out): 330324 smaller non-A multisets, 664715654 larger non-A multisets, 825839 modular pairs, 82227 disjoint oriented pairs, 74866 support>=7, 27 initial range rejections, 74839 signed A searches, 140349239 recursion nodes, 96771755 pruned nodes, 39 triangular leaves, zero completions. A preliminary combined-100 run also gave zero, but is subsumed by this complete combined-120 run. The previously attempted large-list approach timed out; the signed recursion completed the combined-120 run in about 28 seconds. No independent review or unrestricted threshold change.
