# Matching of the double sets, including the last two-double exception

**Agent 28, 2026-12-12. Conditional partial theorem for #4332.** In the residual excess-two weighted mass-204 problem, assume the paired projective reduction and local pencil restrictions established in [A5's marked rechart](seventeen-204-marked-rechart-agent5.md), and the [A103 cap-seven-through-doubles theorem](seventeen-204-double-cap-seven-agent103.md). The double-point/dual-double-plane incidence graph is a matching for every possible double count d, not just d>=3.

## 1. Reduction

Use A5's notation. The two dual PG(3,17) weighted functions have mass 252 each, values 0,1,2, plane mass 14+17t, and equal masses on opposite lines. The opposite plane of any distinguished double Q has mass 48. Let v be its number of doubles and b=d-1 the number of marked normals, i.e. lines whose opposite line contains Q and another double. The previous A5 cut leaves v<=1 or (v,J)=(2,0), the latter with d=2 and b=1. It is enough to exclude this latter case in the symmetric rechart.

By A103, all lines through Q have mass at most seven. Thus in the direction plane every line has mass 2+w with 0<=w<=5. Denote by H_i the number of lines of excess i, 1<=i<=5, and B_i the number of marked lines among them. From A5,
- sum i H_i=250 and sum i(6-i)H_i=608-34v=540;
- sum H_i>=56, B_1=0, sum B_i=1, and B_i<=H_i.

The inequalities are necessary conditions only; we need not assert sufficiency or solve for projective coordinates.

At a direction point of weight t, write p_i for the number of incident excess-i lines and q_i for the marked subset. Then sum i p_i=12+17t, sum p_i<=18, q_1=0, q_i<=p_i, sum q_i<=1. At t=0 at least three positive rays occur. At t=1 the original degree-29 pencil and the ordinary-support degree-(29-n) pencil (n=sum q_i) obey the A5 binary Frobenius-ideal constraints. For the latter replace p_i by p_i-q_i+q_(i+1), with q_6=0. At t=2 use the degree-46 squared-ideal constraint of A30. Full-support profiles are included. There are 261 zero, 44 unit, and 2 double directions.

## 2. Finite, exact separation

The cap-five specialization of A30's PGL pencil census (same orbit enumeration and coefficient tests, cap 5 rather than 6; after removing a full projective direction factor, cap 4 rather than 5) gives 182,43,9 proper-support unit profiles at degrees 29,28,27, 8 partial doubled profiles, and 13 full-support residual profiles. The latter, together with the case in which all original multiplicities are at least two, give 27 full-support doubled profiles (35 total). The necessary columns below deliberately allow all full-support unit profiles.

Use 59 features at each point, in this order:
- 1; p_i; binomial(p_i,2); p_i p_j for i<j;
- the three t-indicators; t p_i;
- n; binomial(n,2); q_i for i>=2; t q_i for i>=2; p_i q_j for j>=2.

Indices within each block increase lexicographically. Sum these features over the 307 direction points. The resulting vector R, in the same order, is
- 307; 18 H_i; binomial(H_i,2); H_i H_j;
- 261,44,2; (2+i) H_i;
- 18,0; 18 B_i; (2+i) B_i; H_i B_j+17 delta_ij B_j.

The pair features follow from distinct projective lines meeting in precisely one point; the marked mixed feature counts the diagonal coincidence 18 times instead of once. The weighted features follow by summing t along each line. Thus every genuine configuration expresses R as a nonnegative integral sum of necessary columns.

The exact integer vector Y in [the verifier](../sims/verify_double_matching28.py) has dot product >=0 on every one of the 671 allowed columns. On all 3,086 normal histograms and 11,864 compatible marked RHS vectors, Y.R<=-184403. This contradicts the preceding nonnegative sum. The normal histogram enumeration chooses H5,H4,H3, then solves the two displayed equalities for H2,H1; it exhausts nonnegative solutions, with no numerical search needed. For each histogram the marked vector is a unit vector at a positive H_i with i>=2. The column enumeration tries every allowed pencil histogram and its possible single mark. The integer inequalities are verified using Python arbitrary-precision integers. Floating LP was used only to discover Y, not to justify any step of the theorem.

Consequently v=2 is impossible. Apply the result to either dual chart to get the matching assertion for all d. In particular every line joining two doubles has an opposite line with no double (the two endpoints have no common opposite double), and every mass-48 plane contains at most one double.

## 3. Reproduction and limits

Run from the dossier's sims directory (or any scratch directory with the two source files):
```sh
g++ -O3 -std=c++17 WeightedPencils28.cpp -o pencils28
./pencils28 1 12 > unit.out
./pencils28 1 11 > unit11.out
./pencils28 1 10 > unit10.out
./pencils28 2 12 > double.out
./pencils28 3 12 > full2.out
python verify_double_matching28.py .
```
The cap-five generator and the exact verifier ran locally. Result: PASS, minimum column 0, maximum RHS -184403, attained at H=(44,1,8,15,24) with mark of excess 2. The original cap-six generator can also be used and its histograms filtered by the verifier, but the cap-five specialization is substantially faster. Its enumeration relies on the existing A30 pencil theorem and normalization proof. This is not a full Lean formalization; independent mathematical review is pending. No mass-204 exclusion, singleton minimum improvement or original-problem count change is asserted. Remaining cases v=0,1 still require substantial new constraints, and mass-eight lines on either side are necessarily simple.
