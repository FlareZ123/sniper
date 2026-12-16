# Exclusion of modular defect support 19

Agent 50, 2026-12-06. Author-level exact-computational partial theorem, strengthening [support 17/18 exclusion](mod3-support18-agent50.md) at commit 2806aebaf91ff9af624683d5eeadd9e825b550c7.

**Theorem.** A size M=62 or 63 distinct binary radius-one double covering of Q8 has |supp(g mod 3)| >= 20, where g=(I+A1)1_C-2. The cardinality interval 62..64 itself is unchanged.

## 1. Mixed parity: exact extension

Use the signed modular condition T h=1 over F3, T=I+A1+A2, and the same complete parity-split orbit search as in the preceding theorem. The smaller parity support has size at most nine. Its complete orbit list is unchanged. The only necessary changes to the checker are the support budget and array sizes: [mod3_19.cpp](../sims/mod3_19.cpp), exact blob 5c97f9da865de92db3d71373cde0e909eff60048. Stopping at zero residual remains complete: an omitted continuation would be an odd-only zero sum of at most three distinct signed Q7 ball columns, since all modular solutions have support at least 16 by A4. One or two cannot vanish. For three, summation of coordinates forces all signs equal (the column sum 8 is invertible mod 3). Every occupied row would then have to belong to all three columns, which are distinct. Impossible.

Actual run, assertions enabled, four threads:

| smaller even support | keys | orbit mass | support counts 16,17,18,19 |
|---:|---:|---:|---:|
|1|1|128|0,0,0,0|
|2|4|8128|0,0,0,0|
|3|10|341376|0,0,0,0|
|4|65|10668000|0,0,0,0|
|5|357|264566400|0,0,0,1|
|6|3276|5423611200|0,0,2,0|
|7|33192|94525795200|0,1,0,2|
|8|381403|1429702652400|5,1,1,2|
|9|4365669|19062702032000|0,1,5,2|

The last support count totals seven representatives (not necessarily inequivalent). Every returned pattern is tested on all 256 rows. For support 19 the patterns have q=0,6,15 negative signs, with respective counts 2,2,3. Write h0 for the residues 0,1,2; an integral lift must be g=h0+3 1_Z because 0<=g<=5, as proved by A22. The size of Z is (9M-512-19-q)/3. The same [integral lift checker](../sims/mod3_lift.py) exhausts all nine-coordinate bit-column choices under the absolute eigenvalue 7 single and 5 pair congruences, parity, and distinct rows. It rejects every pattern, before even reaching a complete congruence-compatible matrix:

| q | patterns | M62 nodes / completions | M63 nodes / completions |
|---:|---:|---:|---:|
|0|2|13 / 0|43 / 0|
|6|2|4 / 0|6 / 0|
|15|3|6 / 0|6 / 0|

Earlier support results exactly reproduced. Reproduction:
```sh
g++ -std=c++20 -O3 -march=native -fopenmp sims/mod3_19.cpp -o /tmp/mod3_19
OMP_NUM_THREADS=4 /tmp/mod3_19 19 > /tmp/mod3-19.log
python3 sims/mod3_lift.py /tmp/mod3-19.log
```

## 2. Pure parity: signed negative cases

Identify opposite parity rows/columns of Q8 with Q7 as before. The equation is B7 h=1 mod 3, B7=I+A1 on Q7. For 19 columns, summation gives q=0 mod 3. Weighted incidence (cost 2 for + and 1 for -) gives 8(38-q)>=256, hence q<=6.

For q=3 let x_j count rows in exactly j negative balls. Sum j*x_j=24. Each row has signed sum 1 mod3. The incidence surplus over one per row is at least 2x1+x2+3x3=48-3(x2+x3). Distinct closed radius-one balls overlap in at most two points, so x2+3x3<=2*binom(3,2)=6. Surplus >=30 contradicts the actual 8*19-128=24.

For q=6 equality in the weighted-incidence bound forces every row to belong to exactly one positive or exactly two negative balls, exclusively. At each negative center the other negative ball must have an adjacent distinct center. Thus the six negative centers induce a matching of three edges, and three centers have each parity in Q7. But each negative ball must overlap four other negative balls (every one of its eight rows is covered by one other; every nonempty pair intersection has size two and requires distance one or two). At most one other negative center is adjacent, and at most two have the same parity. Contradiction.

## 3. Pure parity all-positive: Fourier structure

Translate the pure-parity support to even Q8, whose parity-extended ninth bit is zero. Puncturing coordinate eight identifies it with Q7. For q=0 the residue function satisfies B7 h0=1+3d, with d nonnegative integer and sum d=(152-128)/3=8. The eight coordinates varying on this parity side are the seven Q7 bits and their parity. On the nonconstant single and pair characters of these eight coordinates B7 has eigenvalues of absolute value 6 and 4 respectively (weights 1 or 7, and 2 or 6). Consequently the corresponding Walsh coefficients of h0 satisfy alpha_i in {+/-1,+/-3} and beta_ij in {+/-3}, since |hat d|<=8 and all hat h0 are odd. In the nine-bit extension alpha_9=19, beta_i9=alpha_i.

An integral lift is h0+3*1_Z as above. Independently complement the first eight columns of the |Z|-by-nine bit matrix to orient all alpha_i negative. This multiplies the associated character coefficients by -1 consistently, and all extended rows still have a common parity (not necessarily even). Let P be the ninth column. All columns have the weight and distance congruences of Section 1.

### M=62

Here |Z|=9. The ninth column has weight 3, from 46-6w9=0 mod7. An oriented alpha=-3 requires column weight 4 and distance to P in {4,9}; parity forces distance 9, greater than 4+3. Thus alpha=-1 everywhere. Such a column has weight 2 or 9 and distance to P congruent 1 mod5. A weight-two column must be a two-subset of P; a weight-nine column is all ones. Between any two first-eight columns the allowed distances are 0,4,5,9. Two 2-subsets of P must be equal, and a 2-subset and the all-one column have forbidden distance 7. Hence all eight columns are identical, allowing at most four distinct rows including P. But |Z|=9.

### M=63

Here |Z|=12, and w9=1 or 8. The first would give |hat g_9|=49 and hence |hat f_9|=7, contrary to [A22's coordinate balance](parity-spectral-agent22.md), which gives 29..34 ones, |hat f_9|<=5. Therefore w9=8. By permuting rows take P=255 as a 12-bit mask.

For alpha=-1 the congruence gives weight 0 or 7, distance to P divisible by 5; weight 0 is impossible, weight 7 has intersection 5 with P. For alpha=-3 the weight is 2 or 9; distance to P congruent 3 mod5, which by parity gives intersections 1 or 7 with P, respectively. Thus every oriented column belongs to one of these three types (weight, intersection): (7,5), (2,1), (9,7). There are exactly 416 candidate masks. For two of them beta=+/-3 gives allowed distances 3,4,8,9, so the eight columns form an eight-clique in this explicit compatibility graph. Their XOR must equal P or its complement, since all extended rows have a common parity. The 12 rows must be distinct.

[Exact pure-parity lift checker](../sims/pure19_lift.cpp), blob 878948b8af633a2b16e73ccc71ffb48273f45950. In each of three types choose one representative column and enumerate every clique of eight containing it. This normalization loses no solution: any first column of that type can be carried to the representative by permuting the eight rows inside P and four outside. The residual columns are enumerated in ascending order, intersecting adjacency lists, no additional symmetry assumption. At each eight-clique check its XOR and literal pairwise distinct rows. All counts:

```
root type 0 cumulative cliques 1681005 parity/distinct 0
root type 1 cumulative cliques 1681005 parity/distinct 0
root type 2 cumulative cliques 3362010 parity/distinct 0
1 3
2 478
3 16785
4 157889
5 382169
6 779242
7 1633998
8 3362010
PASS census
```

Reproduce with g++ -std=c++20 -O3 sims/pure19_lift.cpp -o /tmp/pure19_lift && /tmp/pure19_lift. This completes the pure parity exclusion and the theorem.

The additional histogram filter changes the previous necessary counts 73 -> 67 (M62), 1032 -> 974 (M63). These are not claims of sufficiency. No numerical solver, external priority, independent review or original-problem count increment is claimed.
