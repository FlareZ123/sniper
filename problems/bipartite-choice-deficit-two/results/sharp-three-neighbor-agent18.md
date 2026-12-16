# Sharp retention for adjoining a row meeting at most three old rows

**Candidate theorem (Agent18, 2026-12-04).** Let a finite family of weighted rows have nonnegative color weights, each color supported on at most two rows and each old row of mass at most one. Let W be the sum of products of weights over inclusion-minimal hitting sets. Adjoin a full row of mass one, maintaining pair support and meeting at most three old rows. Then

    W_new >= (2/3) W_old.

The constant is optimal. This completes the sharp local question previously bounded by 197/297; it does not assert the global weighted deficit conjecture. The proof is mathematical and computer-assisted via exact finite polynomial identities, not numerical optimization or sampling. Independent review and scoped novelty checks remain pending.

## 1. Reduction and previously settled boundary cases

The [boundary reduction](../im-results/three-neighbor-boundary-agent18.md) partitions old minimal covers by their selected colors disjoint from the three marked rows M. On each part the exact objective W-3L, where L=W-W_new, is an expectation of a local star-forest polynomial. The remaining unmarked vertices not covered by the fixed selection are denoted U. Raw unary masses r_i are the masses of unmarked private colors and allowed attachments to the fixed eligible unmarked components; their incompatibilities are represented by a conflict graph. Shared private portions a_i are the new-row marks, with t=sum a_i<=1. All row and column capacity constraints are inherited from the original weighted family.

The case |U|>=3 is settled by freezing marked centers with at least two selected edges to U, then applying the conditional two-mark charges; without any frozen center, either |U|=3 and all marks are eligible, or no cover exists. The |U|=0 case is settled by 295 exact nonnegative polynomial terms in [the checker](../sims/three_neighbor_boundary_h0_agent18.py). The [one-column proof](../im-results/three-neighbor-one-column-agent18.md) settles |U|=1 by ten exact certificates ([checker](../sims/three_neighbor_one_column_agent18.py)). It also proves that for both |U|=1 and |U|=2 all marked-marked edges can be eliminated from a lower-bound polynomial by transferring their mass into raw unary options. If t<=1/3 the exact loss identity gives W>=3L immediately.

It remains to prove the two-column lower bound, now done below. The entire chain applies without any bound on the number of old rows. In particular it includes arbitrary conflicts, partial old row masses, zero weights, and equal masses. For clarity all local variables below are nonnegative.

## 2. Two-column bilinearization

Use column vectors u,v for the incidence masses from the three marks into the two uncovered unmarked vertices. Set s_i=u_i+v_i. The constraints are

    sum a_i <= 1, sum u_i <= 1, sum v_i <= 1,
    a_i+r_i+s_i <= 1.

After the marked-edge elimination, define (where {i,j,k}={1,2,3})

    A_i = a_i+(1-3a_i)r_i,
    B_k = a_i*a_j+a_i*r_j+a_j*r_i-max(3(a_i+a_j)-1,0)*r_i*r_j.

The lower-bound polynomial from the one-column note is

    P = sum_{i<j,k} (u_i*v_j+v_i*u_j)*A_k
        + sum_{i<j,k} (u_i*u_j*v_k+v_i*v_j*u_k)*(1-3(a_i+a_j))
        + sum_k u_k*v_k*B_k.

All terms are necessary. In particular the last sum includes marked centers with two uncovered leaves. Dropping it would give a false restricted inequality (the apparent 103/155 counterexample becomes 105/157 with the missing covers restored).

Put C_ij=u_i*v_j+v_i*u_j. The exact identity

    2*(u_i*u_j*v_k+v_i*v_j*u_k)
      = s_j*C_ik+s_i*C_jk-s_k*C_ij

converts P to

    P = sum_{i<j,k} g_k*C_ij + sum_i B_i*u_i*v_i,
    g_i = A_i+(1/2-3a_i)*s_i.

From 0<=r_i<=1-a_i-s_i obtain

    g_i >= G_i = a_i+(1/2-3a_i)*s_i,       if a_i<=1/3,
                3*a_i^2-3*a_i+1-s_i/2,    if a_i>=1/3.

The definitions coincide at 1/3. If a_i<=1/3, minimizing the linear expression over 0<=s_i<=1-a_i gives a nonnegative value: either a_i or (3a_i-1)(a_i-1/2). If a_i>=1/2, the second expression is at least (3a_i-1)(a_i-1/2). If s_i<=1/2 and a_i>=1/3, use 3a_i^2-3a_i+1>=1/4. Thus a negative G_i requires 1/3<a_i<1/2 and s_i>1/2.

## 3. Uniform and strengthened diagonal bounds

Always B_k >= (5/6)*a_i*a_j. To see this, if q=max(3(a_i+a_j)-1,0)=0 it is immediate. Otherwise B_k is bilinear in the two raw masses on the enlarged rectangle 0<=r_l<=1-a_l, so its minimum is at a corner. The three corners with at least one zero raw mass give at least a_i*a_j. The fourth gives

    1-3m*(1-m+p),    m=a_i+a_j, p=a_i*a_j<=m^2/4.

Subtracting (5/6)p and multiplying by 16 gives a quantity at least

    16-48m+(134/3)m^2-12m^3.
    With x=m-4/5 this is 16/375+(32/75)x+(238/15)x^2-12x^3
    >= 16/375+(32/75)x+(202/15)x^2 > 0.

The inequality uses x<=1/5; the final quadratic is positive by completing the square.

Call an index strong if a_i>=1/3 and s_i>=1/2. Whenever either i or j is strong we have the improved B_k>=a_i*a_j: for the strong i, r_i<=1/6 and q<=2, so q*r_i<=1/3<=a_i; group the terms (a_i-q*r_i)*r_j+a_j*r_i.

If all G_i>=0 the desired conclusion follows at once. Otherwise relabel a negative index 1. It is strong. Since sum a_i<=1, at least one of the other indices is small; call it 3. We can safely relax to the closed regimes

    1/3 <= a_1 <= 1/2, s_1>=1/2, a_3<=1/3,
    regime 0: a_2<=1/3,
    regime 1: a_2>=1/3 and s_2<=1/2,
    regime 2: a_2>=1/3 and s_2>=1/2.

In a given regime write K_k=kappa_k*a_i*a_j, where kappa_k=1 if {i,j} contains 1 or (in regime 2) contains 2, and 5/6 otherwise. It is enough to prove

    H = sum_{i<j,k} G_k*C_ij + sum_i K_i*u_i*v_i >=0

on the original a,u,v capacity polytope in these regimes. The raw variables have disappeared.

## 4. Reduction to saturated columns and pure rows

Fix a and the row sums s. The remaining feasible set is the box 0<=u_i<=s_i with sum s_i-1<=sum u_i<=1, and v_i=s_i-u_i. H is separately concave in each u_i, its quadratic coefficient being -K_i. If a negative value exists, moving one coordinate to an interval endpoint without increasing H either makes that row pure (u_i=0 or v_i=0) or makes one column full. Continue until one column is full or every row is pure.

The all-pure case is analytic. Empty columns give H=0. Otherwise by swapping columns and relabeling indices we have a column containing just rows i,j and the other just k. Zero entries can be handled by continuity. Set c_l=max(3a_l-1,0), d_l=a_l-c_l*(1-a_l). The expression divided by v_k equals

    u_i*d_j+u_j*d_i - D*u_i*u_j,
    D=3(a_i+a_j)-1-c_i-c_j.

Here d_l=a_l for small masses and d_l=3a_l^2-3a_l+1>=1/4 otherwise. Since u_i+u_j<=1, Cauchy's inequality gives d_i/u_i+d_j/u_j >= (sqrt(d_i)+sqrt(d_j))^2. If both masses are large, D=1 and the right side is at least 1. If only i is large, D=3a_j and (1/2+sqrt(a_j))^2>=3a_j on 0<=a_j<=1/3 (the difference is a concave quadratic in sqrt(a_j), nonnegative at the endpoints). If both masses are small, use a_i+a_j-sqrt(a_i*a_j)<=max(a_i,a_j)<=1/3, which gives (sqrt(a_i)+sqrt(a_j))^2>=D. This proves H>=0 on all-pure allocations.

Hence swap u and v if necessary to make sum u_i=1. The original chosen G_1 is negative, since so far a,s stayed fixed. If both rows 2,3 are mixed, vary (u_2,u_3) by (delta,-delta) holding a,s,u_1 fixed. The quadratic coefficient is 2G_1-K_2-K_3<=0. Moving to an endpoint yields row 2 or 3 pure without increasing H.

Next fix a,u and the regime, and vary v. H is separately affine in each v_i, because G_k depends only on v_k and multiplies C_ij for indices distinct from k. The constraints on v are individual intervals intersected with sum v_i<=1. Each interval endpoint is one of

    0, 1-a_i-u_i, 1/2-u_i

(the half endpoint is possible only for the first index and, in regimes 1 or 2, the second). Keep any v_j=0 that supplied the pure row fixed; if the pure condition was u_j=0 it persists automatically. Moving coordinates to feasible endpoints without increasing H gives either both columns full with a pure row 2 or 3, or each v_i at one of the indicated endpoints. This step may change s and the sign of G_1, which is harmless: the closed regime is retained and the ensuing certificate checks the full regime, not just G_1<0.

## 5. Exhaustive exact degree-four certificates

The remaining cases are continuous polynomials over affine inequalities. The [standard-library exact checker](../sims/three_neighbor_two_column_agent18.py) reconstructs all rational coefficients from fixed compressed supports by rational Gaussian elimination and verifies exact polynomial identity and nonnegativity. Every basis term is a product of up to four known nonnegative affine forms, or the square of a real affine form times up to two such forms. There are no optimizer or sampling assumptions.

**Both columns full.** With a pure row among 2,3, swap columns to make u_j=0. Use the independent coordinates a_1,a_2,a_3, one remaining u coordinate, and two v coordinates, eliminating the others using column totals. In regime 0 rows 2,3 are symmetric. Thus five cases suffice: (regime,pure row)=(0,2),(1,2),(1,3),(2,2),(2,3). The checker proves positivity of 6H in these five cases.

**Endpoint columns.** Code each v_i=0, 1-a_i-u_i, 1/2-u_i by digit 0,1,2, respectively, and write code=k_1+3k_2+9k_3. Digit 2 is excluded for row 3, and for row 2 in regime 0. In regime 0 the symmetry of rows 2,3 permits k_2<=k_3. There are 9+18+18=45 codes. The checker uses doubled coordinates A_i=2a_i,U_i=2u_i,V_i=2v_i, eliminating U_3=2-U_1-U_2. Then

    4G_i = 2A_i+S_i-3A_i*S_i (small), or
           3A_i^2-6A_i+4-S_i (large), where S_i=U_i+V_i.

The certified polynomial is 96H, so each cross term has coefficient 6*(4G_k) times (U_i*V_j+V_i*U_j), and each diagonal term has coefficient 5 or 6 times A_i*A_j*U_k*V_k. All applicable affine constraints are inserted exactly; the code discards duplicate forms and divides by positive integer gcds.

Two codes need the following reductions rather than a direct identity.

- Regime 2, code 13 has all v_i=1-a_i-u_i. Since sum u_i=1, sum v_i=2-sum a_i<=1 forces sum a_i=1 and sum v_i=1. The pure row is retained from step 4, so this is already a saturated-column case.
- Regime 2, code 4 has v_1=1-a_1-u_1, v_2=1-a_2-u_2, v_3=0. The v column cap implies u_3<=a_1+a_2. Thus u_3<=1-a_3 for the entire interval 0<=a_3<=1-a_1-a_2, which is contained in [0,1/3]. All other constraints are independent of a_3, and H is affine in a_3 with other variables fixed. Certify the two endpoints a_3=0 and a_3=1-a_1-a_2.

This gives five saturated cases, 43 direct endpoint cases, and two endpoint-of-endpoint cases: 50 exact replays, including three identically zero polynomials. All passed, with 4,379 certificate terms. Each certificate has degree at most four. The checker output ends with:

    ALL PASS: 50 cases; 4379 terms

The reductions cover every possible two-column part, so P>=H>=0 and W>=3L in every boundary case. Summing over fixed selections gives the asserted W_new>=2W/3.

## 6. Sharpness and scope

Take the old three-row path, its two edge weights each 1/2, its two endpoint private masses each 1/2, and center private mass zero. The old weight is 3/4: two dimer-plus-monomer covers and one two-edge star, each of weight 1/4. Append a row sharing both endpoint private portions. The new family is the uniformly weighted four-cycle, with just two minimal covers of positive weight (the two perfect matchings), total 1/2. Thus the ratio is exactly 2/3. For exactly three positive neighbors, add a disjoint old singleton row of mass one and share epsilon of its mass, while sharing (1-epsilon)/2 from each of the two old endpoint private masses. The new row is full, meets three rows, and its ratio tends to 2/3 as epsilon tends to zero by polynomial continuity.

This establishes the sharp full-three-neighbor local result, superseding the earlier 197/297 bound. It is a candidate theorem pending independent review; the favorable two-vertex deletion property and unrestricted weighted deficit inequality remain open. No original-problem verified count is incremented.

## Reproduction

From the repository root run

    python problems/bipartite-choice-deficit-two/sims/three_neighbor_boundary_h0_agent18.py
    python problems/bipartite-choice-deficit-two/sims/three_neighbor_one_column_agent18.py
    python problems/bipartite-choice-deficit-two/sims/three_neighbor_two_column_agent18.py

The third checker imports the exact polynomial routines of the second. All arithmetic after the fixed certificate-support selection uses integers and rational numbers.
