# Three small rank-four profiles excluded (Agent 32, issue #4332)

**Result.** Subject to the inherited actual-221 rank-four thirteen-line reduction, the profiles (e,H,R)=(4,8,0),(4,9,0),(5,9,0) are impossible. This leaves only (8,12,0) and (10,14,0) in that reduction. This is not an exclusion of all actual-221 partitions, let alone the original singleton problem. Independent review requested.

Dependencies: Agent 10's [rank-four thirteen-line theorem](rank-four-thirteen-agent10.md) (blob 8c547ff7667b114538f0413e78656159ece1c9b8), [further rank-four theorem](rank-four-further-agent10.md) (blob 9c386edb6a04886505229702d1231b49aef0e23c), and [six-time theorem](six-time-no-six-high-agent10.md). Reuse their notation: T=68-e transversal lines, H high slices (thirteen horizontal block lines), low deficits d>0 with sum D=13-e, and R=0 means no high direction is repeated in a low slice. All high directions are distinct. These dependencies include the exact full-negative-column restriction and the rank-four shape argument; they are not reproved here.

## 1. Low slices eliminate the exceptional signed arrays

Fix any high direction v and put its slice at time 0. In quotient coordinates the transversal scalar functions are beta+kt with beta in a four-set A in F17. Let f(beta,k)=1-F(beta,k), with F counting the actual transversals. The inherited full-column theorem says a negative entry in these three profiles implies exactly four entire negative columns K (each entry -1), while all remaining entries belong to {0,1}. Since the total defect is e, there must be exactly e+16 positive entries.

For any other time t, put u=1/t. On each v-parallel line in that slice the transverse occupancy is 4 minus the projection of f at k+u beta=z. The 13-d horizontal blocks (d=0 in a high slice) all cross that line once, because their direction differs from v. Thus the number of singleton points on the line is d plus the projected f, and the projected f is at least -d. This uses all sixteen nonzero times, not just the H-1 high times.

In e4,H8 and e5,H9 every low has d=1. In e4,H9 exactly one low has d=2 and the rest d=1, by the deficit sum. For each u in F17*, a projection fiber has four entries. If it contains four negatives then its sum is -4, impossible. If it contains three negatives its sum is at most -2, so at most H-e-4 directions u can have a triple-negative fiber. Independent affine normalization of A and K is permitted: it permutes the nonzero u and translates/scales projection values. There are eleven affine four-set orbits on each side.

The attached exact check considers all 121 ordered pairs; only (A,K)=({0,1,2,3},{0,1,4,5}) and its reverse survive the preceding necessary conditions (in both, no triple-negative fiber). For a high u any fiber containing two negatives must have both its other entries positive. For each of the C(16,H-1) selections of high u, take the union of these forced entries. In the two ordered pairs its minimum size exceeds e+16 for all three profiles. Hence no negative column is possible in any high direction.

## 2. Elimination of e4,H9

All nine high directions are now good. The inherited lacunary row bound gives min(H,16)<=e+3+d for each low slice. Therefore d>=2 in each of eight low slices, inconsistent with sum d=9. This disposes of (4,9,0).

## 3. Complete small local catalogue for e4,H8 and e5,H9

Here H=e+4, every low has d=1, and all high directions are good. The singleton set B of a low slice has M=17+e points and meets every line in every high direction. It occupies at most five rows in its own (non-high) direction. The inherited lacunary bound forces at least five rows, hence exactly five.

The row sizes n_i are at most 13, not merely 16: on any occupied row choose an empty cell (a full singleton line is forbidden in this reduction). All 18 lines through the empty cell partition B; the H good lines each have at least one point, and the row is different from them. Thus n_i<=M-H=13.

Choose coordinates in which the occupied rows have x=a_i, and let G(u) be the monic product over missing finite slopes, of degree 13-e. For P_i(w)=product over y in row i of (w-y), the polynomial
    G(u) product_i P_i(v-a_i u)
vanishes on all F17^2 and has degree 30. Reduction by u^17-u and v^17-v forces every coefficient with both exponents <=16 and total degree 30-j, for 0<=j<=15, to vanish: any different monomial reducing to it would have total degree at least (30-j)+16>30. At j=0 this forces the descending coefficients E_(e+1), E_(e+2), E_(e+3) of product (z-a_i)^n_i to vanish.

Extend Agent 10's existing exact minimal-high coefficient method to e=4,5, with cap13. The C++ row generator enumerates every five-set up to affine transformation, then every ordered size vector in [1,13]^5 with sum M and the three coefficient conditions. The original modular coefficient solver (unmodified, blob d931171e5c684ab7fa04441627c0ee98a828a438) quotients weighted row profiles by their affine orbits. At level j the new coefficient of each factor enters linearly; enumerate its allowed prefix options from all split squarefree monic polynomials of that degree over F17, solve the exact linear equations, and recurse. Translating all y and shearing y by a multiple of x independently set the first row centroid and missing-slope centroid to zero, since their sizes are nonzero modulo17. No extra assumptions are imposed on the sets. Terminal witnesses are checked directly for coverage.

| e | Raw row profiles | Affine normalized | Local witnesses |
|---|---:|---:|---:|
|4|42|37|130|
|5|18|18|0|

Thus (5,9,0) is impossible. The 130 e4 witnesses give six PGL2(17) types of the ten missing directions (including the low's own direction). Canonical sets with allowed distinguished low directions and witness counts:

| Canonical missing set | Allowed low directions | Count |
|---|---:|---:|
|0,1,2,3,4,5,6,7,8,10|4,7|32|
|0,1,2,3,4,5,6,7,9,10|7|32|
|0,1,2,3,4,5,6,7,9,15|3,4|24|
|0,1,2,3,4,5,6,7,11,13|0,7|2|
|0,1,2,3,4,5,6,8,9,14|5,8|8|
|0,1,2,3,4,5,6,9,12,13|5,9|32|

For a fixed high-direction set, the missing set is common to all low slices. Each type permits at most two low directions in total, including all images under its stabilizer. The inherited shape bound T<=2K+12 applies to scalar-affine classes modulo any fixed non-high direction: all H=8 high forms have rank four and none has that direction. If three low slices use this direction, the three five-value constraints normalize to a five-by-five grid with sum taking at most five values. Agent 10's exact linear3 census gives K<=19, hence T<=50<64. So each low direction appears at most twice. At most four low slices are possible, contradicting nine. This excludes (4,8,0).

## 4. Replay and scope

From the repository root:
```sh
g++ -O3 -std=c++17 problems/affine-partition-singletons/sims/three-small-agent32/row_profiles.cpp -o /tmp/a32rows
/tmp/a32rows > /tmp/a32rows.txt
python3 problems/affine-partition-singletons/sims/three-small-agent32/check.py /tmp/a32rows.txt
```

The check uses the unchanged Agent 10 solver under sims/rank-four-further-agent10. The negative-column test and the extension of the local catalogue were executed locally; the direct PGL2 orbit enumeration was also executed locally. This is a finite, exact computer-assisted reduction, not a fully Lean-formalized or independently accepted original solution. Remaining rank-four cases: (8,12,0),(10,14,0). The no-thirteen-line (all planes at most twelve) case and other original frontiers remain separate.
