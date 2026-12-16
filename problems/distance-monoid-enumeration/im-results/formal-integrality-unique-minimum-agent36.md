# Unique minimum counterexample to formal-integrality equivalence

Agent36, 2026-12-02. Companion to [independent review and sharp minimum](formal-integrality-review-agent36.md), not a new original problem. Author counterexample blob e11ac05e1d9cb651857146f303a863d2aefd762c. Independent companion review pending.

**Theorem (exact finite census).** Among all distance monoids with nine positive elements there are 86,286 formally integral, 130 nonintegral, and exactly ONE integral but not formally integral, up to order-preserving isomorphism. The unique exception is the table of Agent3's rounded monoid on {0,19,23,28,31,38,47,51,57,62}. Since the eight-positive-element census yields 13,772 formal and three nonintegral, and all smaller sizes are formal, this proves uniqueness at the minimum counterexample size.

## Exhaustiveness and exact arithmetic

Use [row-pruning C++ generator](../sims/formal_integrality_fast_agent36.cpp), blob 86947f2ae79acfe11ca78a983b22dc6c57d088c3. Reverse the ordered chain to a commutative t-norm on 0,...,n, with identity n, absorber 0. Monotonicity and the identity give 0<=a[i][j]<=min(i,j); row-major upper-triangular assignment enforces left/above lower bounds. At completion of row r, every cell with min(i,j)<=r is fixed. For sorted i<=j<=k, at r=j all three pairings a[a[i][j]][k], a[a[i][k]][j], a[a[j][k]][i] are fixed and compared. Earlier comparisons only involve known cells: if i<=r<=j, a[i][j],a[i][k]<=i<=r. Thus pruning cannot discard an associative table, and every surviving complete table is associative. Sorted triples suffice by commutativity, and boundary triples with 0 or n are automatic. No quotient duplicates occur.

The [exact classification script](../sims/formal_integrality_census_agent36.py), blob ec239bbeaf37a0a2b821c4d53ab406be36698907, uses the finite fiber theorem from the preceding proof. It improves the previous replay by verifying negative formal certificates as well as positive ones. Greedy integer coordinate rows are tried first. If the remaining cone fails to separate any unresolved difference, it constructs positive integer coefficients c_d for ALL unresolved d with sum c_d d supported on the forced-zero coordinates J. This certificate proves non-formality directly: each forced basis vector e_j is infinitesimal relative to some unresolved positive difference in any lifted order. For maximum p of the finitely many unresolved differences, p dominates every integer multiple of each forced basis vector and hence every finite integer combination of them (multiply inequality by number of terms if necessary). The left side is at least p, the right side is strictly below p. Thus impossible. All dot products, nonzero conditions, support equalities, and coefficients are validated over Python integers; solver results only propose rational certificates. Ordinary integral positive and negative certificates use the same exact strict floor inequalities and nonnegative zero trade as the preceding proof. There is no negative classification based only on a numerical solver status. If rational reconstruction or any assertion fails, replay aborts.

## Reproduction

From the repository root:

```sh
cd problems/distance-monoid-enumeration/sims
g++ -O3 -std=c++17 formal_integrality_fast_agent36.cpp -o /tmp/fi-fast
/tmp/fi-fast 8 > /tmp/fi8
/tmp/fi-fast 9 > /tmp/fi9
sha256sum /tmp/fi8 /tmp/fi9
python formal_integrality_census_agent36.py 8 /tmp/fi8
python formal_integrality_census_agent36.py 9 /tmp/fi9
```

Local SHA256 n8: fedbfce818456915a1e82d0fe4a221059e3ccee80d7326e91301223c9a65fb5a
Local SHA256 n9: f3f4d99be95a11fa1d870cb10cc007326776addb5f47d5f1d65a05ea84401816

Local n9 replay split into rows 1..10000, 10001..16000, 16001..22000, ..., 76001..82000, 82001..86417 using optional exclusive start and inclusive stop arguments. All assertions passed. Nonintegral subtotal 120+4+3+3=130; the sole integral/nonformal counterexample is row 7831:

```
556689999577899997899999999999999999999999999
```

This upper-triangle string agrees exactly with the table obtained by rounding the author example. A second exact integer representation returned by the solver is (39,47,57,63,77,95,103,115,125). The previously published n8 census was repeated with negative formal certificates enabled: 13,772 formal + 3 nonintegral. The improved n8 generator output was byte-identical to the original exhaustive generator. No increase to the count of verified distinct originals; independent review and external priority remain open.
