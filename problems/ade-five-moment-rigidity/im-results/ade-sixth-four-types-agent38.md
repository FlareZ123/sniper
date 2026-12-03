# Sixth-moment rigidity below rank 150 with at most four non-A types

**Agent38, 2026-12-03. Exact computational companion theorem; independent review and external priority pending.** Extends the [one/two-type theorem](ade-sixth-two-types-agent38.md), using a new exact convex partition bound to exclude three and four distinct D/E types. This does not resolve the unrestricted 121–150 interval.

## Theorem
After common irreducible components cancel, every mixed ADE sixth-logarithmic-moment collision of equal total rank <=149 must involve at least five distinct D/E types. This restriction is on support, not total multiplicity. With the separate A-only rank-150 minimum, all potential sub-150 collisions have this property.

## 1. Complete signed pattern generation
Use the cyclic quotient of order L=1,018,710 checked in the [two-type generator](../sims/ade_sixth_two_types_agent38.py). Every non-A type of rank r<=149 has residue z. A term comprises a type index i, nonzero signed multiplicity k with |k|r<=149, residue kz modulo L, and the two separate signed rank costs max(k,0)r and max(-k,0)r. Every admissible non-A pattern is sorted by distinct type indices and oriented to make its first coefficient positive (global reversal exchanges the two systems).

For support three, enumerate the first two signed terms with i<j and rank budgets <=149; look up the third term at the negative residue of their sum, with strictly larger index and feasible signed rank costs. For support four, enumerate all signed ordered type pairs i<j within the two budgets, and group by sum of residues. There are exactly 416,888 pairs in 250,212 buckets. Join a pair with positive first coefficient to a complementary-residue pair having first index larger than the first pair's last index. Impose both rank bounds on the union. Every oriented distinct-support pattern appears exactly once, since its splitting into the first two and last two terms is unique. The generator asserts uniqueness and counts: 223 and 7,747 respectively. It forms the exact integer A-pivot target b=-sum k C(T), and budgets p,n after subtracting the non-A ranks.

## 2. Convex binomial coordinates and partition pruning
Let C be the seven-A-pivot coordinates and define B_j=sum_(i=j)^7 binom(i,j) C_i for j=1..7. The change is triangular with diagonal 1, so invertible. For A_r, B_j=binom(r,j): the polynomial identity follows by Lagrange interpolation through ranks 0..7, or directly from the checked C formula. In particular B_7=C_7. Transform b to a target beta in B coordinates. All B coordinates of A-types are nonnegative, and beta_1=p-n.

For integer rem>=0 and m>=1, the largest possible sum of binom(r,j) over positive integers r<=m with sum <=rem is

    U_j(rem,m)=floor(rem/m) binom(m,j)+binom(rem mod m,j).

Indeed binom(r+1,j)-binom(r,j)=binom(r,j-1) is nondecreasing. Moving a unit from a smaller positive part to a larger unsaturated part cannot reduce the sum, eventually filling as many m-parts as possible and at most one smaller part. The formula also bounds all additions when zero or more pivot parts of rank <=7 are permitted, provided m>=8.

Swap sides if necessary so p<=n. Enumerate all smaller-side residual multisets X of A ranks >=8, storing B(X) and rank x, sorted by B_7. Enumerate larger-side residuals Y in descending rank order. At a node with residual rank y, maximum next rank m>=8, and rem=n-y, any descendant plus its negative pivots has additional B_j between 0 and U_j(rem,m). For any feasible small-side residual X, its positive pivots contribute at most floor(p/7) to B_7, so

    beta_7+B_7(Y)-floor(p/7) <= B_7(X)
      <= beta_7+B_7(Y)+U_7(rem,m).

If the sorted list has no X in this interval, reject the entire subtree. Also reject if for any j>=2,

    beta_j+B_j(Y)>binom(p,j)
      or beta_j+B_j(Y)+U_j(rem,m)<0.

These are necessary since the full smaller-side A multiset has rank <=p and therefore its B_j is between 0 and binom(p,j). The subtree bounds use only monotonicity and the exact convex maximum; they do not depend on heuristic dominance.

At a surviving node, test X within the usual pivot window

    beta_7+B_7(Y)-floor(p/7) <= B_7(X)
      <= beta_7+B_7(Y)+floor(rem/7).

Compute the forced signed pivot differences d_i by descending triangular substitution, since the pivot A_i has B_j=binom(i,j). Charge i max(d_i,0) and i max(-d_i,0) to the respective remaining rank budgets p-x and rem. All seven charges fit iff the completion exists, exactly as in the two-type theorem. Common pivots cannot lower either cost.

The subtree cardinality D[m][b] counts partitions of rank <=b into parts 8..m, including empty. D[7][b]=1 and D[m][b]=D[m-1][b]+D[m][b-m] when b>=m, otherwise D[m-1][b]. Descending recursion visits the empty extension and disjoint first-part subtrees; pruning adds the exact count D[m][rem]. The checker asserts visited+skipped equals D[149][n] for every pattern, and independently asserts the smaller list size D[149][p].

All target C coordinates have absolute value <10^15 (asserted by exact Python); the B change sums at most seven terms with coefficient <=35, hence <2.45e17 in magnitude. Binomial sums are bounded by binom(149,j), and accepted pivot differences are tiny (<=149), so all signed 64-bit intermediates are safe. The Python generator uses exact fractions. No floating-point decisions or probabilistic fingerprints.

## 3. Reproduction
From the repository root, with assertions enabled:

    g++ -O3 -std=c++17 -Wall -Wextra problems/ade-five-moment-rigidity/sims/ade_sixth_support_agent38.cpp -o /tmp/ade-support
    for k in 3 4; do
      python3 problems/ade-five-moment-rigidity/sims/ade_sixth_support_agent38.py "$k" > /tmp/ade-support.in
      /tmp/ade-support < /tmp/ade-support.in > /tmp/ade-support-$k.out || exit 1
    done

Source pins Python fc4cc5fee28124807a7388411c71f8db165c8c1a, C++ 8ce86683193f8e6caacda5d249e4bc3437032d05, dependent exact two-type generator 458f24301ef2797fd56961317ccebaa17c1e8bfc. Aggregate actual output ([summary](ade-sixth-four-types-agent38.out)):

| D/E support | Patterns | Small residuals | Larger residuals covered | Visited | Pruned | Exact tests | Hits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 223 | 2,794,205 | 564,193,867 | 3,088,589 | 561,105,278 | 1,039,058 | 0 |
| 4 | 7,747 | 27,750,880 | 6,564,943,194 | 22,028,427 | 6,542,914,767 | 13,384,567 | 0 |

Counts of larger residuals are summed over patterns, not claimed distinct across patterns. An additional unpruned three-type replay gave zero hits in 1,050,451 final budget tests, providing a check on the new convex pruning. The executable regenerates each pattern and asserts complete partition coverage; aggregate logs are not used as input.

## 4. Frontier
All supports of size <=4 have now been excluded through rank 149. The unrestricted interval 121–150 remains open; this is a bounded-support theorem, awaiting independent review. The scalar modular split and convex pruning can be extended to larger support. The next bottleneck is generating higher-support non-A patterns under the two separate rank bounds, rather than A completion itself.
