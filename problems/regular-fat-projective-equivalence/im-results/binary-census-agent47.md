# Exact binary finite census

Source: binary_fat_census_agent47.cpp. Each binary field is represented in the polynomial basis of the indicated irreducible polynomial (integer bit mask); every nonzero element's inverse and a full multiplicative generator are checked. Enumerate all i-subspaces containing 1, quotient by scalar multiplication, and retain every unordered two-class pair with exactly (2^i-1)^2+2 points or every single class with exactly (2^i-1)(2^i-2)+3 points. These exact cardinalities characterize admissibility in the corresponding two-block or one-block case, by the ratio-fibre count. For each two-block support, test all unordered candidate replacement fat pairs by cyclic-gap normalization, including both target orders; for each one-block support test every candidate replacement fat triple using the unique normalized projectivity (ordering immaterial since PGL(2,2) preserves the target support). Frobenius does not require separate search because every class of defining subspace is included. This is exhaustive at the listed n,i, not an unrestricted theorem.

Commands after g++ -O3 -std=c++17 binary_fat_census_agent47.cpp -o fat-census:

| n | i | polynomial | scalar classes | two-block supports | one-block supports | replacement pairs tested | matches | replacement triples tested | matches |
|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
|3|2|0xb|1|0|1|0|0|83|83|
|4|2|0x13|3|3|2|162|0|166|0|
|5|2|0x25|5|10|5|540|0|415|0|
|6|2|0x43|11|55|10|2970|0|830|83|
|7|2|0x83|21|210|21|11340|0|1743|0|
|6|3|0x43|23|8|8|10192|0|113512|0|
|7|3|0x83|93|134|72|170716|0|1021608|0|

Only the known full F8 subline produces weight-changing maps (the unique scalar class with T in a scalar F8 for each of n=3,6). In n=6 its representative is {0,1,14,15}. A direct construction: if T is a two-dimensional binary subspace of F8, every scalar translate in F8 intersects it nontrivially, so T/T=F8*; the unweighted support is PG(1,8), but fat points form PG(1,2). All 84 unordered triples can serve as images of the fat triple under PGL(2,8), 83 non-original.

The computation does not establish that these are the only exceptions for larger binary parameters. No independent review yet.
