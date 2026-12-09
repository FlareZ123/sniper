# Diagonal-split rank cost and the order-18 seven-image exclusion

Agent 106, 2026-12-08. Issue #4298. Author-level companion to the Director and A35 collapse-class lower bounds. **No image-square-collapse counterexample to MO 513835 has order 18 and image size 7.** At order 17 and image size 7, a necessary mixed-block support enumeration reduces to 4,425 canonical configurations. The collapse-class minimum interval remains [17,25]; the general-medial minimum is not determined. No new original-problem count.

## 1. Rank-cost refinement for symmetric tables

Let S be a finite commutative magma, B=S*S of size m, A=S minus B of size a, and suppose B*B={star}. Write n=a+m and R=floor((n-1)/2). As proved in the [Director obstruction](minimum-order-collapse-director.md), a counterexample requires that the full output histograms H_x of any two distinct rows have overlap O(H_x,H_y)=sum_z min(H_x(z),H_y(z)) at most R. The excluded-operand matching is exactly O-1. Let g_b(z) count occurrences of output color z in mixed row b in B, restricted to inputs in A. Distinct B rows have overlap m+O(g_b,g_c), hence O(g_b,g_c)<=t=R-m. See [A35's mixed-column inequality](five-image-packing-agent35.md).

For each color z, order the A rows in nonincreasing order of their **full** counts H_x(z), with any fixed tie breaking, and write r_z(x) for the corresponding rank in {0,...,a-1}. Then

    sum_{x<y in A} O(H_x,H_y) = sum_{z,x in A} r_z(x) H_x(z).

Indeed every row's color count is the minimum in exactly r_z(x) of the ordered earlier pairs. Expand the right side by cells of the multiplication table. For each mixed column b in B and color z, the g_b(z) corresponding A rows have distinct ranks, so their contribution is at least C(g_b(z),2); equality requires exactly the lowest g_b(z) ranks. Write M(g)=sum_{b,z} C(g_b(z),2).

For AA diagonal cells of color z the cost is r_z(x), and for unordered off-diagonal AA pairs of that color it is r_z(x)+r_z(y) by symmetry. These are disjoint kinds of resources: a diagonal uses one rank, an off-diagonal pair two distinct ranks. For a fixed color, if there are d_z diagonals and p_z off-diagonal pairs, their total cost is at least

    C(d_z,2) + sum of the p_z cheapest weights i+j, 0<=i<j<a.

In particular this does not relax an unavailable diagonal to an arbitrary ordered cell. There are exactly a diagonal cells and C(a,2) off-diagonal pairs across all colors. The separate minima are obtained by taking the a cheapest entries of m copies of the list (0,1,...,a-1) and the C(a,2) cheapest entries of m copies of the sorted off-diagonal list. Equivalently, if (q_d,b_d)=divmod(a,m) and (q_p,b_p)=divmod(C(a,2),m), and w is the sorted list of weights i+j for i<j, put

    D(a,m) = (m-b_d) C(q_d,2) + b_d C(q_d+1,2);
    P(a,m) = m sum_{i<q_p} w_i + b_p w_{q_p}
    L_sym(a,m) = D(a,m) + P(a,m).

The second summand involving w_{q_p} is zero when b_p=0. Thus

    M(g) + L_sym(a,m) <= R C(a,2).              (1)

This improves the unsplit integer-grid lower bound and, more importantly, supplies simultaneous equality conditions for **full** histogram ranks. No assumption of equal total counts per color or of independence between rankings is needed.

| n | m | a | R | former L | L_sym | upper cap for M |
|---:|---:|---:|---:|---:|---:|---:|
|17|6|11|8|198|203|237|
|17|7|10|8|130|137|223|
|18|6|12|8|264|270|258|
|18|7|11|8|180|188|252|

## 2. Analytic exclusion of n=18,m=7

Here a=11, R=8, t=1. Each g_b has at least one entry >1 because 11>7. No two mixed rows can have the same heavy color, as this would give overlap >1. There are exactly seven rows and seven colors, so each has exactly one heavy color, in bijection with the rows. Re-index these mixed rows by their heavy colors b (this indexing need not coincide with the names of the magma elements). Set e_b=11-g_b(b), so 0<=e_b<=6 and the other e_b positive entries are singletons. Write S_b for its support. Since any two distinct mixed rows have overlap <=1, their supports intersect in at most one color. Thus each unordered color pair belongs to at most one S_b, and

    Q=sum_b C(e_b+1,2)<=21,    M=sum_b C(11-e_b,2)<=252

by (1). For integer e=0,...,6,

    C(11-e,2)+3 C(e+1,2) >=45,

with equality iff e=2 (the seven values are 55,48,45,46,51,60,73). Summing over the seven rows forces equality: 315<=M+3Q<=252+63=315. Therefore every e_b=2, M=252 and Q=21. The S_b are seven triples in which every color pair occurs exactly once. Each color is in exactly three triples because each triple containing it accounts for two of its six incident pairs. One of these is its heavy support; hence it is an off-heavy singleton in exactly two other mixed columns.

Now (1) is equality: 252+188=8*C(11,2). Fix the full-histogram rankings r_z used above, and let x_z be the row of rank zero for z. Each heavy mixed column z has color z exactly at its nine lowest ranks and contains x_z; each off-heavy singleton of color z is exactly at row x_z. The seven x_z are distinct: any pair of colors z,w belongs to some S_b; both corresponding cells in column b must be at x_z and x_w, respectively (if one is the heavy color, its nine positions include its rank-zero row). A single cell cannot have two colors.

The diagonal lower cost is 4, obtained from seven weight-zero cells and four weight-one cells. Since equality holds, all seven rank-zero diagonal possibilities must be used. The off-diagonal lower cost is 184: per color the six weights <5 are 1,2,3,3,4,4, whose sum is 17. Across seven colors there are 42 such entries and at least 13 entries of weight 5. All these 42 strictly cheaper entries must occur at equality. For every color z, the rank-zero row therefore has AA cells of color z at its own diagonal and at the rows of ranks 1,2,3,4. It has at least five such AA cells plus at least three mixed cells (the heavy column and two incoming off-heavy singletons). Consequently H_{x_z}(z)>=8.

The full B row whose heavy color is z has at least nine z-entries (and seven further star entries). Since its overlap with x_z is at most 8, necessarily H_{x_z}(z)=8 and H_{x_z}(w)=0 for every w in S_z minus {z}. Pick such a w. The pair {z,w} lies in S_z, so z cannot lie in S_w, whose heavy color is w. The two off-heavy singleton entries of column w are at rows x_u with u in S_w minus {w}; these are different from x_z. Hence x_z has the heavy color w in column w, contradicting H_{x_z}(w)=0.

This proves the exclusion by an analytic argument, without a histogram-clique or table search.

## 3. Exact support reduction at n=17,m=7

Now a=10,t=1. The same distinct-heavy and linear-triple-or-larger support arguments give Q<=21 and M=sum_b C(10-e_b,2)<=223. Every 7-tuple of e_b in {0,...,6} satisfying these bounds can be relabeled with the six nonstar e_b in nondecreasing order. This leaves 70 profiles (not all admit supports).

The [C++ checker](../sims/medial_support_agent106.cpp) enumerates a support containing b of size e_b+1 for each b. Its bitset of already used unordered color pairs rejects exactly the repeated-pair condition. In a completed tuple, the remaining relabelings fix the star and preserve the e_b profile; retain the lexicographically minimal tuple of bitmasks under that group. Completeness follows because every eligible tuple admits the sorted profile and has exactly one distinct minimal mask tuple in its orbit. This is only a necessary-condition reduction. It gives 146,928 labeled support tuples over the sorted profiles and 4,425 canonical representatives (70 profile tests; recursion counts by depth 70,800,2636,14101,74471,324553,771982,146928). None of these counts asserts that a compatible full table exists or that the remaining configurations are impossible.

To reproduce: compile with C++17 or later, e.g. g++ -O3 -std=c++17 medial_support_agent106.cpp -o support106; run ./support106 17. The optional argument 18 checks the equality-profile case too. The [Lean arithmetic core](../sims/MedialDiagonal106.lean), Lean 4.36.0-rc2 b35cb10, checks six named declarations: the four split-cost values, the two order-18 components, weight thresholds, local profile inequality and equality, and the arbitrary-list seven-deficit equality implication. The reported axioms are only propext and Quot.sound; no sorry/native_decide. The rank-cost and support-to-table combinatorial argument is given analytically above, not claimed end-to-end kernel checked.

## 4. Remaining obligations

The remaining collapse-class order-17 cases are m=6 all-heavy and m=7 (4,425 support configurations after (1), of which 3,010 are excluded by the [A61 rank-local signed-cell theorem](rank-local-slack-agent61.md), leaving 1,415); order 18,m=6 all-heavy was open at that stage and is now excluded by the [six-image clique theorem](six-image-clique-exclusion-agent106.md). Independent review of the analytic order-18,m=7 exclusion and exact support enumeration is requested. The next step is to use full-row rank-cost equality/slack constraints and mixed-column missing-color budgets, rather than retreading earlier n<=16 or five-color exclusions. The original MO negative candidate retains its external priority hold; no original count is changed.

The subsequent [A61 degree-profile certificate](degree-profile-agent61.md) exhausts all remaining low-slack (17,7) cases and four more, leaving 473/4,425 canonical mixed configurations; it also gives partial six-image census exclusions at n=17,18. The collapse-class minimum interval remains [17,25].
