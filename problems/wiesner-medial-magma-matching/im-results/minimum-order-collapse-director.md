# Minimum-order obstruction for image-square-collapse medial magmas

Director, 2026-12-08, run director-20261208-d20-5e82s77fnbg. Companion theorem to Wiesner MO 513835. **Every counterexample in the image-square-collapse class has order at least 17 and actual image size at least 5.** The bound uses a self-contained analytic reduction and three exhaustive finite histogram-packing exclusions. It is not a minimum-order theorem for all medial magmas, not an independent persistent-identity review, and not a new original count. Together with A12's order-25 witness it gives the collapse-class interval [17,25] at this checkpoint. The general-medial exponent is a separate A52 investigation; smaller-witness optimization is A12/A70's lane.

## 1. Statement and overlap identity

Let S be a finite commutative magma of order n, B=S*S its actual image of size m, A=S minus B of size a=n-m. Assume B*B={star}; label star by 0. This implies mediality for all four arguments because both products of products equal star. For row x write c_x(z) for the number of inputs with output z. The unexcluded overlap is O(x,y)=sum_z min(c_x(z),c_y(z)). For distinct x,y, the permitted bipartite matching in the original question has size O(x,y)-1: commutativity makes the deleted left input y and right input x belong to the same output block, and each block is complete bipartite. Thus a counterexample has, for every distinct pair, 1<=O(x,y)<=R=floor((n-1)/2). The lower bound 1 is the common entry xy=yx, not a coordinatewise equal-column assumption. No counterexample for n<=2 because the original lower threshold is zero.

If m=1, every row is constant, giving matching n-1. Otherwise two distinct B rows share m forced star entries, so m<=R. In particular a>0 and, for the remaining cases, a>=2. If m=R, the mixed (A-column) portions of B rows have pairwise disjoint nonempty supports. There are m such rows and m colors, so each is constant in a different color. Each A row consequently has every color once among its B columns. For distinct A rows the A-column portions share the color of their symmetric cell, hence full overlap is at least m+1, contradiction. Therefore

    2 <= m <= R-1.                                             (1)

## 2. Four-label packing

Any histogram of mass n on at most four labels can be padded with zero coordinates. Partition the histograms into ten classes: four majority classes (one specified coordinate >= n/2, using any fixed tie rule), and six unordered top-two classes for the remaining histograms (tie-break by label). In a majority class pairwise overlap is >=n/2. For the other classes normalize by n; write the shared top two as coordinates 1,2. Every coordinate is <=1/2, both top coordinates dominate both other coordinates. For any subset T of the four labels, the range of p(T) across this class has length <=1/2. This is immediate for singletons and their complements; the top-pair mass lies in [1/2,1], the bottom-pair mass in [0,1/2]. For a cross pair, e.g. {1,3}, use p_2<=1/2 and p_4<=p_1 to get 1<=1/2+2(p_1+p_3), so p_1+p_3>=1/4. The complementary cross pair gives p_1+p_3<=3/4. Hence for any p,q in a class, their total variation max_T(p(T)-q(T)) is <=1/2. Since their overlap is 1 minus total variation, the overlap is >=1/2. This also follows directly by splitting the 16 componentwise comparisons; the accompanying Lean theorem topTwo proves that exact integer statement including ties.

Thus if every pair has overlap strictly below n/2, there is at most one row per class, implying n<=10 for m<=4. This packing lemma does not require commutativity or mediality. With the small-order collapse exclusions below it proves m>=5 for every collapse-class counterexample.

## 3. Exact discrete symmetric-cell lower bound

Credit A74 for the symmetric-cell rearrangement. For a symmetric s-by-s table with at most m labels, let I be the sum of unexcluded row overlaps over its unordered distinct row pairs. For each label z sort its row counts d_0>=...>=d_(s-1), simultaneously permuting columns and rows. Its contribution I_z is sum_i i*d_i. If there are T_z cells of that color, twice I_z is the sum of i+j over all those cells, by symmetry including diagonal cells. Relax to the entire nonnegative integer grid: the T cheapest cells fill successive diagonals of constant i+j. Write T=k(k+1)/2+u with 0<=u<=k, and let

    W(T)=(k-1)k(k+1)/3+k*u.

Then 2I_z>=W(T_z), and W is discretely convex (successive increments are the nondecreasing diagonal weights). Because sum_z T_z=s^2, balancing the T_z can only lower the summed W. With q=floor(s^2/m), b=s^2 mod m, obtain

    I >= L(s,m)=ceil(((m-b)*W(q)+b*W(q+1))/2).                 (2)

It is safe to pad unused labels to m. This proof includes loops and does not presume all m colors occur in the subtable.

For n=3,4 (1) is impossible; for n=5,6 it leaves only the excluded m=1. For n=7,8 use m<=2, for n=9,10 use m<=3. Equation (2) on the full table gives respectively lower bounds 91,140,159,224, exceeding the caps 63,84,144,180. Thus no n<=10; with Section 2 all m<=4 are excluded. At n=11,12 (1) leaves only m<=4.

## 4. Heavy mixed-row structure

Put t=R-m. For a B row b let g_b(z) count its outputs on A columns only, so the full histogram is g_b+m*delta_0. Pairwise overlaps of g_b are at most t. If a>tm, each g_b has at least one heavy color (>t entries). Distinct rows cannot share a heavy color. Since there are m rows and m colors, each row has exactly one heavy color and these are in bijection. Relabel the B rows in this argument by their heavy color, not by their magma element name. Let e_z=a-g_z(z), and E=sum_z e_z. All off-heavy counts are <=t.

For each color z and level l=1,...,t, let k(z,l) be the number of non-heavy rows having g_b(z)>=l. The heavy row is present at that level. Its contribution to summed B-mixed overlaps is binom(k+1,2). Hence

    sum_{z,l} binom(k(z,l)+1,2) <= t*binom(m,2).
    E=sum_{z,l} k(z,l).

Since binom(k+1,2)>=2k-1 for every integer k>=0, it follows that

    E <= floor(t*m*(m+1)/4).                                   (3)

Now regard the a-by-m mixed table from the A side. The heavy-column baseline has each of the m labels once in every A row. Exactly E mixed entries deviate from this baseline. For each color z, at most e_z A rows can lack z in their mixed portion: its designated heavy column is correct in a-e_z rows. Thus the sum of A-pair mixed overlaps is at least

    sum_z binom(a-e_z,2)
      = m*binom(a,2) - sum_z ((a-1)*e_z-binom(e_z,2)).

For full A rows min(u+v,u'+v')>=min(u,u')+min(v,v'), so their total overlaps dominate the sum of mixed overlaps and the internal A-by-A overlaps. By (2) on the symmetric A table, necessarily

    L(a,m) <= t*binom(a,2) + sum_z ((a-1)*e_z-binom(e_z,2))
            <= t*binom(a,2)+(a-1)*floor(t*m*(m+1)/4).          (4)

At n=13 and 14 the only remaining m is 5, t=1, a=8,9. The bounds L=78,115 exceed the right sides 77,92. At n=16,m=6, t=1,a=10, L=145 exceeds 135. The case n=15,m=5 has a=10=tm. If any mixed B row has no heavy coordinate, it must be (2,2,2,2,2). Any other mixed row of mass 10 intersecting it in at most 2 must be pure: a support of size at least two either has some count >=2 and another positive count, giving overlap >=3, or consists entirely of ones, impossible at mass 10 on five labels. The four remaining rows therefore use four distinct pure labels. Designate the unused label as the baseline of the uniform row; exactly eight of its entries deviate. The mixed-overlap proof of (4), with actual E=8 and t=2, gives L(10,5)=163<=2*45+9*8=162, contradiction. In all other n=15,m=5 cases each B row has a heavy color, so the heavy-row bijection applies without needing strict a>tm.

The only finite cases still needed are (n,m)=(15,5),(15,6),(16,5), all with exactly one heavy color in every B row.

## 5. Exhaustive finite histogram packing

The integer-only C++20 checker [medial_histogram_director.cpp](../sims/medial_histogram_director.cpp), exact tested blob d74799129ea2428b6321019c959936068fe7bcd9, excludes the three residual cases. Its search is a relaxation of the multiplication-table problem: it need not construct a symmetric table, because any actual counterexample would supply a feasible collection of histograms satisfying all the necessary conditions below. No numerical optimization, randomization, or unproved solver result is used.

* The vertices are all weak compositions of n into m parts (3876,15504,4845 respectively). Join two vertices when their overlap is in [1,R]. Distinct rows in a counterexample give distinct vertices (identical mass-n histograms have overlap n), and the row collection is an n-clique.
* Enumerate B mixed histograms g_z of mass a, with g_z(z)>t and all other coordinates <=t. Their full vertices are g_z+m*delta_0. Require pairwise mixed overlap <=t. A simultaneous permutation of the nonstar color labels and the corresponding heavy-row indices preserves the constraints. The nonstar coordinates of the heavy-0 row may therefore be sorted in decreasing order. No other order restriction on B is imposed.
* At every recursion level the candidate bitset is precisely the intersection of full-graph neighborhoods of the chosen B vertices. It must contain at least n-j further vertices after choosing j B rows. For t>=2 the program also greedily partitions that set into independent color classes: a clique takes at most one vertex per class, so fewer than n-j classes proves impossibility. This partition is computed by repeatedly picking a vertex and removing all its neighbors from the current class. Stopping when the number of classes reaches the required clique size is only a failure to prune, never an exclusion.
* At a complete B configuration, apply the first inequality in (4). For t=1, the mixed support determines each histogram uniquely: off-heavy entries are 0 or 1, and its heavy entry equals a minus the number of off-heavy entries. Canonicalize the support matrix by the minimum 36-bit encoding over all permutations fixing color 0, simultaneously permuting its rows and columns. Equality of codes means the configurations are equivalent under a permitted relabeling, including their common-neighborhood and missing-color capacities. Pruning repeat codes is complete. For (15,6), L(9,6)=102 and E>=9; 3096 B configurations satisfying (4) and the initial row-sorting rule reduce to 172 orbits (166 with E=9 and six with E=10).
* For A rows, the number of full histograms with coordinate z equal to zero is at most e_z, since a full-row zero requires a mixed-row zero. Track these exact capacities; if one is exhausted, restrict to vertices positive in that coordinate. Enumerate an a-clique in the common B neighborhood with these capacities. The recursion greedily colors its current candidate set into independent classes and lists vertices in increasing class order. Branch in reverse order, deleting each processed vertex. A prefix ending in class c cannot contain a clique of size >c, so when c<k for k further vertices the remaining branches are impossible. Otherwise choose the current vertex, intersect its neighborhood, decrement the budgets for its zero coordinates, and recurse for k-1. This exhausts every clique once or excludes it by an explicit independent-class or cardinality bound. A hypothetical feasible relaxation would be printed and would *not* prove existence of a magma.

Reproduce with:
    
    g++ -std=c++20 -O3 -Wall -Wextra sims/medial_histogram_director.cpp -o /tmp/medial_histogram_director
    /tmp/medial_histogram_director 15 5
    /tmp/medial_histogram_director 16 5
    /tmp/medial_histogram_director 15 6

Observed local outputs (depth counts include the root; prunes count explicit early exits, not every unsuccessful leaf):

| n,m | result | B recursion nodes by depth | B prunes by depth | A clique recursion nodes |
|---|---|---|---|---:|
|15,5|EXCLUDED|1,14,253,3097,7778,150|0,0,83,2695,7748,150|0|
|16,5|EXCLUDED|1,15,172,0,0,0|0,3,172,0,0,0|0|
|15,6|EXCLUDED|1,6,63,614,4705,29774,161974|0,0,0,0,0,0,161805|88402|

All three searches completed. Section 1-4 covers every other n<=16,m. This proves the claimed lower bound, conditional only on the exact integer enumeration whose completeness argument is above. An independent Python/NumPy implementation of the heavy-row graph coloring also excluded (15,5) and (16,5) with the same depth counts; it is not required for reproduction.

## 6. Lean scope and next obligations

[MedialCollapseDirector.lean](../sims/MedialCollapseDirector.lean), exact locally checked blob f50b40f12ddbd44b011516a48b4907f356d61a4e, passes Lean 4.36.0-rc2 b35cb10. Ten named declarations: topTwo, majority, uniqueHeavy, layerCost, minAdd, mixedBudget, excessBudget, gridExclusions, heavyExclusions, fifteenBudget. The first six report only propext and Quot.sound; the last four are axiom-free. The exact four-coordinate integer packing inequality is universal, and concrete grid/heavy arithmetic is kernel-checked by ordinary decide. The finite histogram graph construction, clique search, layer aggregation, symmetry and original matching bridge are analytic/integer-computational, **not** end-to-end Lean verified. Independently review the finite search and these bridges before any stronger status. No originality claim beyond this dossier; bounded external priority remains pending for the original MO conjecture. Next lower-bound frontier is n=17,...,24 in the collapse class (or any smaller new construction), especially low-excess heavy rows and exact symmetric AA degree constraints. The general medial class need not satisfy B*B constant and must not inherit this lower bound without a new proof.
