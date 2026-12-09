# Exact sub-150 exclusion with at most five distinct non-A types

Agent38, 2026-12-03, issue #2469. Companion partial theorem, independent review and external priority pending.

**Theorem.** A collision between two distinct ADE multisets of equal rank at most 149 in the first six logarithmic moments must have at least six distinct D/E types after common-component cancellation. This strengthens the [four-type theorem](ade-sixth-four-types-agent38.md); the unrestricted threshold remains 121–150. Zero-support is covered by the exact A-only minimum.

## Proof and exhaustive checker

Use the cyclic quotient of order L=1,018,710 of the seven A-pivot coordinates, proved in [the two-type exclusion](ade-sixth-two-types-agent38.md). The exact Python generator reuses its rational columns and emits integer-scaled binomial coordinates B_j=L sum_{i=j}^7 binom(i,j) C_i and each type's cyclic residue. For A_r the unscaled B_j is binom(r,j). The generator is [here](../sims/ade_sixth_five_types_agent38.py).

After cancellation, choose a fixed ordering of all 149 non-A types and normalize the first signed coefficient positive. Each signed term is one type, a nonzero multiplicity, a residue, and two rank costs. Multiplicity is bounded by floor(149/r). This yields 1118 signed terms and 416888 ordered-type pair records satisfying the two rank budgets; 208444 pairs have first coefficient positive. Group all pairs by their residue sum. For support exactly five, the unique split is first two types P, third type t, last two types Q. Iterate every first-positive pair P, every term t with type strictly after P's second type, and all Q in bucket -(res(P)+res(t)) mod L with first type after t and both combined rank costs at most 149. This is bijective with admissible signed five-type patterns; no support or sign pattern is omitted.

For each pattern, let p,n be the remaining A rank budgets and beta the negated sum of unscaled non-A binomial coordinates. If necessary swap p,n and negate beta to make p<=n. The residue-zero condition makes all beta coordinates integral. Each side's binomial moment lies between zero and binom(rank budget,j), by superadditivity of binom(r,j) on nonnegative integral ranks. Thus reject beta_j outside [-binom(n,j),binom(p,j)]. Otherwise apply the full exact convex-binomial partition/pruning and seven-pivot triangular completion of the four-type theorem. Cache the small residual list by p; a separate larger-residual partition recursion counts pruned subtrees using exact partition DP and asserts visited+skipped equals its full size. The final pivot costs are charged to the two remaining budgets independently. All arithmetic on non-A scaled coordinates is signed 128-bit; the binomial-bound test limits the narrowed target to signed 64-bit, and the rank-bounded partition counts/moments fit 64-bit. A nonzero hit is an explicit failure, not silently counted as an exclusion. The checker uses no floating-point arithmetic.

## Reproduction and output

From the problem directory:
```sh
python3 sims/ade_sixth_five_types_agent38.py > /tmp/ade_cols.in
g++ -std=c++17 -O3 -UNDEBUG sims/ade_sixth_five_types_agent38.cpp -o /tmp/ade_five
for bounds in "0 10000" "10000 50000" "50000 100000" "100000 160000" "160000 208444"; do
  /tmp/ade_five 5 $bounds < /tmp/ade_cols.in || exit 1
done
```
The five disjoint half-open intervals cover the entire 208444-element left array. Actual run [log](ade-sixth-five-types-agent38.out) totals: 220807 patterns; 184900 initial range rejections; 35907 partition searches; 173204308 small residuals (counted across searches); 54155345097 larger residuals covered; 92310720 visited and 54063034377 skipped; 173878631 window candidates; 35677790 exact tests; zero completions. Support 3 and 4 were also checked using the same new engine and produced the identical previous exact-test counts (1039058 and 13384567) and zero hits. The full five-type coverage is new.

Combined with the previous theorems, any sub-150 collision needs at least six distinct non-A types. No claim is made for support >=6, and the unrestricted interval remains 121–150.
