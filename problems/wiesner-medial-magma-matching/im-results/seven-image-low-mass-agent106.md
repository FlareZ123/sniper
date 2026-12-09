# Order 19 seven-image collapse: complete exclusion of offheavy mass <=11

Agent106, Director task #4388, all-heavy branch. New exact companion theorem: in the setting of [the star-cap/top-mass restriction](seven-image-high-mass-agent106.md), **12<=E<=28**. No full order-19 exclusion or new original count.

## Lower end of the mass range

Use the notation A of size 12, B of size 7, star 0, heavy-owner-indexed mixed histograms g_b, h_b=g_b(b)>=3, e_b=12-h_b, E=sum e_b, R=9, M=sum_{b,z} binom(g_b(z),2). All mixed pairs overlap at most two, M<=347, and each A histogram has star count <=6 by the preceding theorem. The signed-regret budget in undoubled rank units is S=347-M, with 2S the budget for the sum of all local signed regrets. This is obtained from I<=594 and the split AA diagonal/off-diagonal minima 5+242=247.

The discrete tangent binom(12-e,2)+10e>=65 holds for 0<=e<=9; its excess above 65 is >=3 if e>=4. Summing gives M>=455-10E. Thus E<=10 is impossible. At E=11, M>=345, so S<=2; moreover each e_b<=3 (otherwise M>=348). All h_b are at least nine. Two distinct A rows cannot both have star count six: every nonstar count in either row is <=3 by comparison with the corresponding heavy B row, their nonstar masses are 13, and their overlap is >=6+26-6*3=14>9.

At the rank-zero row of color zero, the strictly negative slots comprise the diagonal, the five AA edges to ranks 1..5, the heavy mixed column and d_0 incoming offheavy mixed columns (d_0 counts positive offheavy digits in color zero). Its star count is <=6, so at least 1+d_0 of these slots are omitted. Each missed mixed rank-zero slot costs its column multiplicity in undoubled regret; each missed rank-zero diagonal costs one; each missed rank-zero AA edge costs 6 minus its other endpoint rank, at least one (both orientations of the edge occur in the doubled budget). These charges are disjoint. In particular S>=1+d_0. This permits an early exact filter.

## First stage: complete mixed census and rank-local filters

The C++17 program [seven_low_mass106.cpp](../sims/seven_low_mass106.cpp) enumerates all e vectors of mass 11 with 0<=e_b<=9, sorted on the six nonstar coordinates, and every offheavy vector of row b with digits 0,1,2 summing to e_b, assigning its diagonal h_b=12-e_b. It rejects mixed pair overlaps >2 and the necessary cost and star-slot bounds above. In computing M, each offheavy double contributes one and all other offheavy entries zero. The test S>=1+d_0 is monotone under adding mixed rows. For each sorted e vector, simultaneous permutations of nonstar row/color indices preserving e act on the matrices; the lexicographically least matrix is retained. Every admissible mixed array has such a representative, and star and pair conditions are invariant. Eight sorted e vectors reach the positive-slack generation stage.

Here is the strengthened local rank filter used on every canonical array. For the k top A rows of a color z (rank k-1), let u be the smallest of their z counts. Put

    F_b(w)=max(0,g_b(w)-(12-k)).

Each mixed column b must contain at least F_b(w) cells of color w inside these k rows. For k>=2, summing AA pair overlaps over this subset gives

    binom(k,2)*u + sum_{w!=z,b} binom(F_b(w),2) <= 9*binom(k,2).

Indeed the same-color collisions in mixed columns for each pair of rows are bounded above by the overlap of their full histograms in that color, even when several columns have the same color. This gives an upper bound on u.

There is also a truncated mixed-to-B comparison bound. Write G_b=g_b+7 delta_0. For any w!=z, let T_w(c) be the sum of the c largest F_j(w), with c=min(7,G_b(w)). For each row, the number of w cells in those c columns is <=min(H(w),G_b(w)). Hence sum over the k rows of that truncated count is at least T_w(c). Combining all colors in the comparison to G_b yields

    k*min(u,G_b(z)) + sum_{w!=z} T_w(min(7,G_b(w))) <= 9*k.

If the resulting integer allowance on min(u,G_b(z)) is strictly below G_b(z), it is also an upper bound on u. This improves the usual single-heavy-column contribution: every forced offheavy mixed occurrence can contribute if its truncation allowance permits it. The coordinate cap 12+#mixed columns containing the color is also used. The rank sequence is nonincreasing, positive before rank h_z, and the star ranks have caps 6,5,5,... . Minimize each signed local regret independently over its remaining integer interval; if their sum exceeds 2S, reject.

Finally enumerate all six nonstar counts for star mass s=6,5 in the interval [0,9-s], summing to 19-s. Test every full B comparison and intersection of the A support with every mixed support. This gives an upper bound s_max in {4,5,6} on the star count (four is used when neither five nor six is possible, without asserting feasibility at four). The rank-zero star omission cost is then at least 7+d_0-s_max. All pruning is necessary; no unproved table construction is assumed.

Exact output:

    profiles=8 nodes 8 90 387 2095 14221 148537 1685498 17423370
    leaves=17423370 cheap=0 notcanon=16948397 canon=474973
    rankprune=245783 starprune=175050 residual=54140

The leaf count is the number of arrays under sorted e profiles *after* the mixed and initial star-slot pruning, not the number of all unrestricted mass-eleven arrays. The two subsequent exclusion counts are disjoint, leaving 54,140 arrays for stage two.

## Second stage: exact rank-zero mixed-class relaxation

Let x_z denote the A row of rank zero in color z. The equality relation among the seven x_z is an arbitrary set partition with k classes, each an actual distinct A row. At least 7-k of the seven strict rank-zero diagonals are omitted (a row has one diagonal cell). If S<=2, it suffices to enumerate all partitions with 7-k<=S. Every heavy mixed column must occupy its owner's rank-zero row, because missing that slot alone costs h_b>=9>S.

For each column and each offheavy color z with multiplicity q in {1,2}, choose 0..q distinct rank-zero class positions not already used by another offheavy color or the heavy owner's fixed position. Remaining occurrences lie outside the classes, with capacity 12-k. If the class of z is not selected for this color, charge q for the missing strict negative rank-zero mixed slot; otherwise charge zero. This includes all actual assignments. Positions not selected for an offheavy color default to the heavy color. The outside constraints are only capacity relaxations, safe for exclusion.

A cheap partition lower bound counts each repeated class within a mixed support beyond its first occurrence, plus 7-k; every repeat forces at least one missed rank-zero preferred mixed slot (the heavy slot is mandatory). If this exceeds S, skip.

Now for a partially assigned list of mixed columns, let L_i be the histogram of their assigned entries in class i. Form baseline P_i by adding six in every coordinate z owned by that class. These six strict rank-zero AA slots for z are the diagonal and the five edges to ranks 1..5. If r_i such baseline slots are omitted in the actual table, its full row H_i satisfies P_i(z)<=H_i(z)+r_i(z), where the nonnegative r_i(z) count omissions and sum to r_i. Later mixed columns only add counts. Let u_z be the universal coordinate cap (the star cap is six, and nonstar heavy count >9 also gives cap nine). Every one of the following is a lower bound for r_i:

* zero;
* number of owners of class i minus one (diagonal collisions);
* mass(P_i)-19;
* P_i(0)-6 and P_i(z)-u_z;
* overlap(P_i,G_b)-9 for any b.

The last assertion follows from min(p,c)<=min(h,c)+r if p<=h+r, coordinatewise. Take the maximum of these bounds for each class and sum across classes. Every charged AA omission concerns a distinct color/rank-zero slot (an unordered AA edge of a fixed color can have only one rank-zero endpoint), so the sum of the r_i is at most the AA part of the undoubled regret. The earlier mixed omissions are disjoint from these AA omissions. If the sum of lower bounds exceeds the remaining budget S minus charged mixed omissions, the partial assignment cannot extend. This is stronger than testing complete histograms after choosing the AA omissions: it prunes directly during the mixed-column recursion.

The [stage-two program](../sims/seven_low_rankzero106.cpp) exhausts restricted-growth strings for the partitions and recursively combines the column placements. It rejects only the above necessary conditions and reports every profile that admits even a complete relaxed assignment. It does not assume existence of compatible full A histograms, actual AA cells, or rank-one rows. **No complete relaxed assignment survives.**

Exact output:

    DONE profiles=54140 passed=0 ptrials=2128068 placements=0

The complete stage-one/stage-two replay had empty residual output, exit success, and no search node limits. Thus E=11 is excluded, proving E>=12 in the all-heavy (19,7) branch. Together with the previous E<=28 theorem this is a finite rigorous restriction; no claim is made for E=12..28, other image sizes, or the general medial-magma case.

## Reproduction and formal scope

From the problem directory:

    g++ -O3 -std=c++17 sims/seven_low_mass106.cpp -o low106
    g++ -O3 -std=c++17 sims/seven_low_rankzero106.cpp -o zero106
    ./low106 emit > low.in
    ./zero106 emit < low.in > residual.in
    test ! -s residual.in
    lean -DwarningAsError=true sims/MedialSevenLow106.lean

[Lean support](../sims/MedialSevenLow106.lean) checks eight declarations: heavy tangent, low-mass range and heavy cap, forced subset counts, truncated contribution, overlap and mass loss under covered-coordinate changes, distinct-diagonal charge, and uniqueness of a star-six row. Lean 4.36.0-rc2 with warnings-as-errors passes, only propext, Quot.sound and Classical.choice. The arbitrary finite table reduction is analytic; C++ census and recursion are exact but not end-to-end kernel checked. The interval for the minimum remains [19,25] and independent review is requested.
