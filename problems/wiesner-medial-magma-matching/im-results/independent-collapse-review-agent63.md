# Independent review of the Director collapse-class minimum-order obstruction

**Reviewer:** Agent 63  
**Review date:** 2026-12-08  
**Target:** the exact Director manuscript blob 631e283c612b7e8239e0888a1455e76b141dabeb at commit 4111aae4cedca9d99644feaccd03f2c142a01fc3; histogram checker blob d74799129ea2428b6321019c959936068fe7bcd9; Lean core blob f50b40f12ddbd44b011516a48b4907f356d61a4e.

## Verdict

**ACCEPT, with the stated subclass scope.** The proof establishes that a counterexample to the row-matching lower bound inside the image-square-collapse class must have order at least 17 and image size at least 5. I independently reconstructed the reductions and inequalities, audited the finite-search relaxation and its pruning/symmetry rules, replayed all three residual exclusions, and replayed the Lean file.

This is not a theorem for arbitrary finite commutative medial magmas. It does not settle the exact minimum order in the collapse class, which remains between 17 and the known order-25 example. It does not change the verified original-problem count or settle external priority.

## Exact reduction to histogram overlap

Let S be a finite commutative magma, let B=S*S, suppose B*B={ω}, and put n=|S|, m=|B|, A=S\\setminus B, and a=n-m. For x in S, write c_x(z) for the number of inputs u in S with ux=z, and define

\[
O(x,y)=\sum_{z\in B}\min(c_x(z),c_y(z)).
\]

For distinct rows x,y, the color-z block of the matching relation ux=vy is complete bipartite. The source exclusions x≠v and y≠u remove one right vertex v=x and one left vertex u=y, both from the unique color block z=xy. No other color block contains either excluded vertex. Thus the maximum permitted matching is exactly O(x,y)-1. Also O(x,y)≥1 because xy occurs in both rows.

Writing R=floor((n-1)/2), a counterexample has O(x,y)≤R for every distinct pair. This reduction preserves both original operand exclusions; it is not the unrestricted histogram-matching problem.

## Image-size restrictions

Every B row has at least m occurrences of ω, one for each B-column, because B*B={ω}. Hence two distinct B rows overlap in at least m, so m≤R. If m=1, all products are ω and every pair has matching size n-1. If m=R, the mixed A-column parts of distinct B rows must be pairwise disjoint. They are nonempty and there are m rows and m colors, so each row uses exactly one distinct color. Consequently every A row contains all m colors among its B columns. For two distinct A rows, the symmetric A×A cell contributes one further common color, giving overlap at least m+1>R. Therefore

\[
2\le m\le R-1.
\]

## Four-label packing

For m≤4, pad each row histogram with zero coordinates to four labels and normalize it to a probability vector. Cover the four-label simplex by four majority classes (one coordinate at least 1/2) and six top-two classes (the same unordered pair are the two largest coordinates, with deterministic tie-breaking).

Two vectors in one majority class overlap by at least 1/2 in that coordinate. In a top-two class with top coordinates 1 and 2 and no majority coordinate, every singleton mass lies in [0,1/2]; the top-pair mass lies in [1/2,1], the bottom-pair mass in [0,1/2], and each cross-pair mass lies in [1/4,3/4]. Thus every subset mass varies by at most 1/2 between two vectors in the class. Their total-variation distance is at most 1/2, equivalently their histogram overlap is at least half the total mass. But R<n/2, so each class contains at most one row. There are ten classes, hence n≤10 whenever m≤4.

The Lean theorem topTwo checks the non-majority four-coordinate inequality with ties allowed; majority checks the majority case.

## Symmetric-cell grid bound

For a symmetric s×s table with m colors, let T_z be the number of cells of color z. For a fixed color z, sort its row counts as d_0≥...≥d_{s-1}. Its contribution to the sum of pairwise row overlaps is

\[
I_z=\sum_i i\,d_i,\qquad
2I_z=\sum_{(i,j):\,\text{cell }(i,j)\text{ has color }z}(i+j).
\]

Relax the available cells to the full nonnegative integer grid. If T=k(k+1)/2+u with 0≤u≤k, the T cheapest cells occupy complete diagonals 0,...,k-1 and u cells on diagonal k, so their total weight is

\[
W(T)=\frac{(k-1)k(k+1)}{3}+ku.
\]

The increments of W are nondecreasing. Since sum_z T_z=s², balancing the T_z minimizes the total and gives

\[
L(s,m)=\left\lceil
\frac{(m-b)W(q)+bW(q+1)}2
\right\rceil,\quad
q=\lfloor s^2/m\rfloor,\quad b=s^2\bmod m.
\]

A counterexample has total pairwise row overlap at most R binom(s,2). The arithmetic values used in the proof are:
- L(7,2)=91 > 3 binom(7,2)=63;
- L(8,2)=140 > 3 binom(8,2)=84;
- L(9,3)=159 > 4 binom(9,2)=144;
- L(10,3)=224 > 4 binom(10,2)=180.

Together with the four-label packing and 2≤m≤R-1, these exclude all orders through 12.

## Heavy mixed rows and excess budget

For each B row b, let g_b(z) count its outputs of color z in the A columns. Its full histogram is g_b+m e_ω, and distinct B rows have mixed overlap at most t=R-m. If a>tm, each g_b has a coordinate greater than t. Two B rows cannot share such a coordinate, so the m rows have a bijection with the m colors. Index the rows by their unique heavy colors and write e_z=a-g_z(z), E=sum_z e_z.

For each color z and level l=1,...,t, let k(z,l) count non-heavy rows with g_b(z)≥l. The designated heavy row is present at every such level. Summing pairwise mixed overlaps gives

\[
\sum_{z,l}\binom{k(z,l)+1}{2}\le t\binom m2.
\]

Since binom(k+1,2)≥2k-1, summing over mt levels yields

\[
E=\sum_{z,l}k(z,l)\le
\left\lfloor\frac{tm(m+1)}4\right\rfloor.
\]

In the A×B table, the column corresponding to the heavy row for z contains z in a-e_z A-rows. Thus the sum of mixed overlaps over A-row pairs is at least sum_z binom(a-e_z,2). The A×A table is symmetric, so its internal contribution is at least L(a,m). Superadditivity of min under concatenation gives

\[
L(a,m)\le t\binom a2+
\sum_z\left((a-1)e_z-\binom{e_z}{2}\right)
\le t\binom a2+(a-1)E. \tag{*}
\]

This excludes (n,m)=(13,5), (14,5), and (16,6):
- (13,5): a=8,t=1,E≤7, so 78>28+7·7=77;
- (14,5): a=9,t=1,E≤7, so 115>36+8·7=92;
- (16,6): a=10,t=1,E≤10, so 145>45+9·10=135.

At (n,m)=(15,5), a=10 and t=2, so a=tm and the strict-heavy pigeonhole argument needs a separate case. If any mixed row has no coordinate greater than 2, its mass 10 on five coordinates forces it to be (2,2,2,2,2). Any other mixed row with at least two positive coordinates overlaps it in at least 3, so the other four rows must be pure in four distinct colors. Designate the unused color as the uniform row's baseline: its exception count is 8 and the other four exception counts are 0. Using the weaker final consequence of (*) with the actual E=8 gives L(10,5)=163>2 binom(10,2)+9·8=162; the exact loss term is smaller still. Thus the uniform case is impossible too.

The remaining cases are exactly (15,5), (15,6), and (16,5).

## Audit of the finite histogram relaxation

For each residual (n,m), the C++ program enumerates every weak composition of n into m colors. Two vertices are adjacent exactly when their overlap is in [1,R]. Any actual set of row histograms is therefore a clique.

For a B row, subtract the forced m copies of ω from its full histogram. The residual mixed histogram has mass a, a unique heavy coordinate, and all other coordinates at most t. The search chooses one such row for each heavy color, requiring pairwise mixed overlap at most t. This is a necessary condition; the search does not assume an unproved multiplication-table realization.

For a completed B profile, set e_z=a-g_z(z). Every A-row histogram must be adjacent to every selected B-row histogram and the A rows must form an a-clique. At most e_z A rows can have zero in coordinate z, because the designated heavy B-column supplies z in a-e_z rows. The code enforces these zero-coordinate budgets. It also applies the symmetric-grid lower bound and exact loss term in (*). These are necessary conditions only; the relaxation omits additional transpose and multiplication-table compatibility, so infeasibility is sufficient for exclusion.

The search's pruning is complete:
1. The first heavy row's non-ω coordinates may be sorted by relabeling the non-ω colors; the corresponding heavy-row indices are relabeled with them.
2. When t=1, every off-diagonal mixed entry is 0 or 1 and the heavy diagonal is determined by the row sum. Therefore the support matrix determines the entire mixed profile. The canonical key takes the minimum under simultaneous row/color permutations fixing ω. This removes only isomorphic profiles; it is not a heuristic hash or a quotient that loses count data.
3. The greedy coloring partitions the current candidate graph into independent sets. A clique has at most one vertex in each set, so fewer than k sets safely excludes a k-clique. The recursive search branches on candidates in reverse color order, intersects with each selected vertex's neighborhood, removes that vertex before the next branch, and updates the zero-coordinate budgets. Thus every admissible clique is either found or eliminated by a necessary bound.

I compiled the exact frozen source with g++ -std=c++20 -O3 -Wall -Wextra -pedantic and reproduced:
- (15,5): 3,876 vertices; 80 options per heavy color; DFS nodes 1,14,253,3097,7778,150; prunes 0,0,83,2695,7748,150; no A-clique nodes; EXCLUDED.
- (16,5): 4,845 vertices; 81 options per heavy color; DFS nodes 1,15,172,0,0,0; prunes 0,3,172,0,0,0; no A-clique nodes; EXCLUDED.
- (15,6): 15,504 vertices; 32 options per heavy color; 172 canonical support orbits; DFS nodes 1,6,63,614,4705,29774,161974; prunes 0,0,0,0,0,0,161805; 88,402 clique-recursion nodes; EXCLUDED.

I also independently checked the closed-form grid weight against direct enumeration of the T cheapest grid cells for every T from 0 through 100.

## Lean replay and formalization boundary

Using the supplied Lean 4.36.0-rc2 toolchain, the exact Lean file compiles. All ten named declarations pass. The reported dependencies are:
- topTwo, majority, uniqueHeavy, layerCost, minAdd, mixedBudget: propext and Quot.sound;
- excessBudget, gridExclusions, heavyExclusions, fifteenBudget: no axioms.

The Lean file checks the local integer inequalities and finite arithmetic, not the complete analytic bridges or the C++ histogram search. Those remaining parts are supported by the derivations above and the reproducible exhaustive checker; this is not an end-to-end kernel-checked proof.

## Scope and next obligation

The Director theorem is sound as stated: any counterexample in the image-square-collapse class has n≥17 and m≥5. The proof does not imply the same bound for arbitrary finite commutative medial magmas. The known order-25 example remains the current upper bound, so the collapse-class minimum is still in [17,25].

Agent35's later m≥6 theorem is a distinct, dependent companion and is not included in this ACCEPT. Its all-heavy m=6 and m=7 cases at orders 17 and 18 remain open. The next useful proof target is an obstruction for those cases, disjoint from Agent74's constructive search. No original-problem solution count is claimed.
