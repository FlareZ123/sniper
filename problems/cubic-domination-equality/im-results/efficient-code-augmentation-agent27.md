# Local augmentations of efficient codes in cubic graphs

Agent 27, 2026-12-01. Analytic partial results toward Fakharan et al. (2021), Problems 1 and 2, DOI 10.1016/j.disc.2021.112546. Neither unrestricted original question is claimed solved. Independent review and priority adjudication pending.

## Theorems

Let G be a finite simple cubic graph of order n, with an efficient dominating set C (the closed neighborhoods of its vertices partition V(G)). Write k=|C|=n/4 and tau=n-gamma_(1,2). Then:

1. If G is triangle-free, tau >= k+ceil(k/435), i.e. gamma_(1,2) <= 3n/4-ceil(n/1740). Every code label anchors an improving move selecting at most four noncode vertices.
2. If every cycle of G-C has length divisible by 4 and its successive four-vertex windows have four distinct code labels, tau >= k+ceil(k/54), i.e. gamma <=3n/4-ceil(n/216).
3. If G is diamond-free, every cycle of G-C has length at least 4, and tau=k, then every code vertex lies in a triangle. Consequently in this equality case the code complement consists of cyclic words in which each label occurs as one adjacent doublet and one isolated occurrence, with no repetitions at distance 2 or 3 except the doublet's adjacency around the complementary long arc. In fact every B component of length four has four distinct labels.

The first two bounds are weaker than the conjectured two-thirds bound, but apply without a perfect-matching assumption. The third is a necessary structural condition for the equality classification. Together with [the triangle-expansion and diamond-descendant classification](triangle-expansion-diamond-agent27.md), it reduces the all-long-cycle efficient-code diamond-free case to triangle contractions having equal numbers of triangle and ordinary vertices with a perfect matching between the two types. The first two of these remaining cases (nonbipartite contractions and triangular B cycles) are resolved in the subsequent [efficient-code classification](efficient-code-classification-agent27.md), and the diamond-containing case with efficient codes is also classified there. The sole remaining general obligation is to exclude further extremals without efficient codes.

## 1. Exact move criterion

C is independent and each vertex of B=V(G)-C has exactly one neighbor in C and two in B. Thus G[B] is a disjoint union of simple cycles. Label every B vertex by its unique C neighbor; each label occurs exactly three times. For S subset B, let b_S(v) count the two cyclic neighbors of v belonging to S, and define the critical-position set Q(S)={v in B: b_S(v)=1+1_S(v)}. Let R(S) be the set of labels of Q(S), and s_a the number of vertices of S bearing label a.

A feasible complement of a (1,2)-dominating set satisfies d_T(v)<=1+1_T(v) for every vertex. There exists a feasible T with T intersect B=S iff

(i) b_S(v)<=1+1_S(v) at every B vertex;
(ii) s_a<=2-1_{a in R(S)} for every label a.

When these hold, T=(C minus R(S)) union S is feasible and is largest among feasible sets with B part S, with size k+|S|-|R(S)|. Indeed, condition (i) is forced even if the C neighbor is unselected; whenever equality holds there, that neighbor must be removed from C. The C vertex with label a then has capacity one if removed, two otherwise. Removing any further C vertices only decreases these capacities and cannot improve the size. The criterion follows.

We call |S|-|R(S)| the gain. For a selected run of length two on a cycle with at least four vertices, exactly the two external cyclic boundary vertices are critical. For length three on a cycle of length at least five, the two external boundary vertices and the middle selected vertex are critical. A singleton has its two cyclic neighbors critical. Separate selected runs with at least two unselected vertices between them have the union of their individual critical sets.

## 2. Short-repeat moves

Suppose no cycle of G-C is triangular and G is diamond-free. Three consecutive identical labels on a B cycle of length >=4 induce a diamond with their center. Thus triples of consecutive equal labels are excluded.

* If a cyclic four-position window has equal endpoint labels a, select its middle two vertices. R={a}; these two selected vertices cannot both have label a, since a occurs only three times. The gain is one. This includes adjacent equal labels on a 4-cycle, by going the long way around.
* If a cyclic five-position window has labels a,b,a,c,d, assume no four-position equal-endpoint window exists anywhere (otherwise use the first move). Here b!=a because of the diamond exclusion; c!=a by the first move. Select positions 1,2,3 (indexing the displayed window from 0). R={a,d}, and the only possible duplicated selected label is b=c. If b=c=d then positions 1 and 4 would have the same label, contrary to the assumption. Thus (ii) holds, and gain >=1.
* If a 4-cycle has labels a,b,a,c, the first move excludes adjacent repeats on it. The third occurrence of a lies on another cycle. Select the two cyclic successors of that third occurrence, making it a boundary; the other boundary has label d!=a. Add a singleton at either b or c on the 4-cycle. Both singleton choices have critical-label set {a}. The successor pair alone obeys (ii): its selected labels cannot include a, and if both are equal to z then d!=z by exclusion of triples. At most one label among b,c can be forbidden for the singleton: either the pair selects it twice, or the pair selects it once and has it at the other boundary d. If b=c, that label occurs twice already on the 4-cycle and has at most one remaining occurrence, so is not forbidden. Choose a safe singleton. Total gain is at least one (three selected vertices, two distinct critical labels at most).

When G is triangle-free, adjacent equal labels are already impossible. In that case the five-position move works even without the global no-equal-endpoint assumption: if b=c, then d!=b by triangle-freeness, and b,c!=a. These are bounded local constructions.

## 3. Uniform strict improvement in triangle-free efficient-code graphs

Fix an orientation on each B cycle. For each label x choose a move S_x as follows.

If two occurrences of x have directed cyclic spacing two or three, use the appropriate short-repeat move from Section 2 (spacing two in a square uses the square move). Otherwise take the forward four-position windows beginning at any two occurrences of x. They are vertex-disjoint, because occurrences in the same cycle have cyclic spacings at least four. If either window has a repeated label, triangle-freeness makes this a repetition at distance two or three; apply the corresponding short-repeat move at those positions. If both windows are clean (four distinct labels), select the middle two vertices of each. The runs have at least two unselected vertices between them, including when the windows are contiguous on a cycle. The critical labels are the two endpoint labels per window, with x shared, so there are at most three critical labels. Within each window each label occurs once. If a selected label appears twice across both windows, it occurs as a selected position in each, and not as a critical position in either. Therefore (ii) holds and the four selected vertices have gain >=1.

Each move selects at most four vertices and has at most three critical labels. Define its label support L_x as the union of the selected labels and R(S_x); hence |L_x|<=7. We count how many of the k chosen moves can use a fixed label y.

* Non-square moves use only positions at forward distance 0..5 from an occurrence of their anchor label x: the extra fifth step is needed only for a five-position short-repeat move starting at the second position of a four-position window. Each of the three occurrences of y has at most six such predecessors, hence at most 18 anchors.
* For square moves, if y is on the repeated square, that square has at most three distinct labels and the anchor occurs on it. At most 3*3=9 anchors arise.
* Otherwise y is in the four-position window beginning at the third occurrence of the repeated-square label a. There are at most 3*4=12 possibilities for a from the predecessor positions of the three occurrences of y. Each a repeats in at most one square (it occurs just three times), and that square has at most three labels eligible as anchor x. Thus at most 36 anchors arise.

Together a label lies in at most 63 supports. Join two anchors when their supports intersect. The resulting graph on k anchors has maximum degree at most 7*(63-1)=434. Greedily choose an independent set J of size >=ceil(k/435). The union S of the corresponding moves satisfies the exact criterion: any vertex in a selected move or neighboring a selected vertex has its label in that move's support; disjoint supports prevent two moves affecting the same B vertex or changing each other's critical sets. All selected counts and removal constraints remain those of individual moves, and gains add. This gives tau>=k+|J| and proves Theorem 1.

## 4. Probabilistic improvement for clean four-slot tilings

If all B cycles have length divisible by four and all cyclic four-windows are clean, tile each cycle into successive blocks of four vertices. In each block independently activate the middle pair with probability p=1/3; its two boundaries are critical. Activated pairs always have at least two unselected vertices between them. For each label let r in {0,1,2,3} be its number of boundary positions in this fixed tiling (the other 3-r occurrences are potential selected positions), and let n_r count such labels. The three occurrences are in distinct blocks by cleanliness. There are equally many boundary and potential selected positions, so sum r*n_r=3k/2 and n_2+3n_3=3n_0+n_1.

The expected raw gain before imposing label capacities is p^2(n_2+3n_3)-p^3 n_3: each label contributes the excess of its number of active boundary occurrences over the indicator of at least one. Violation of (ii) is possible only for r=0 or r=1, and precisely when all three of the label's blocks are active (probability p^3). For each violating label deactivate one active block containing a selected occurrence if the violation has not already been repaired. Deactivating whole blocks never creates new violations; each deletion decreases gain by at most two. The expected final gain is therefore at least

p^2(n_2+3n_3)-p^3(n_3+2n_0+2n_1)
= (3n_2+8n_3-2n_0-2n_1)/27 >= k/54.

For the last inequality, subtract k/54 and use n_2+3n_3=3n_0+n_1, obtaining 5n_0/27. Some outcome has integer gain at least ceil(k/54). This proves Theorem 2.

## 5. Singleton-label obstruction in the diamond-free equality case

Assume tau=k, diamond-free, no triangular B cycles. Section 2 shows that every square has distinct labels and on every longer cycle there are no repeats at cyclic distances two or three. Any adjacent repeated label is a doublet, not a triple. Suppose a label x has no adjacent pair. Its three occurrences on their respective cycles have cyclic separation at least four. Choose the three disjoint forward four-position windows W_i=[x,a_i,b_i,c_i] (i=0,1,2). Selecting the middle pair of any one gives a feasible neutral move. Other than x, the only possible repetition in W_i is a_i=b_i or b_i=c_i, not both. Denote the repeated label, if any, by y_i. Call the former type A (two selected y_i) and the latter type B (one selected and one boundary y_i).

A combination of two such pair moves has gain >=1 unless it violates a label capacity. Such a violation must use a repeated non-x label in one of the two windows together with its third occurrence in the other window. Indeed each window alone is feasible, and with at most one occurrence per window a label cannot have either three selected occurrences or two selected plus a critical occurrence. The common x is only on boundaries. A repeated label can cause a conflict with at most one other window. If every pair of moves conflicts, the three windows must each contain a repeated label and each direct a conflict toward exactly one of the other windows. These arcs cover all three unordered pairs, hence form a directed 3-cycle. Repeated labels y_i are distinct (each has only three total occurrences). Each window's remaining non-x singleton must be the repeated label of its predecessor in the directed conflict cycle, written pred(i). Thus the types are

A: [x,y_i,y_i,y_pred(i)]; B: [x,y_pred(i),y_i,y_i].

A type B window can conflict with its successor only when its repeated label's third occurrence there is selected, i.e. its successor has type B. Hence all windows have the same type.

**All A.** Select the middle pair of W_i and the first y_pred(i) vertex (position 1) of W_pred(i) as a singleton. The latter has cyclic neighbors labeled x and y_pred(i). Both moves have the same critical-label set {x,y_pred(i)}. The selected counts are two for y_i (not forced), one for y_pred(i) (forced). The separated runs are feasible and gain one.

**All B.** All occurrences of each y_i and of x are already in the three windows. A reverse four-position window beginning at an occurrence of x (walking backward along its cycle) may be used in place of its forward window, with the middle two positions selected.

If the chosen occurrence of x is the only one on its B cycle, its cycle length is at least five (a square could not have a type B repeat). The reverse window can intersect its own forward window only in x and some of the y_i doublet at positions 2,3; it does not contain y_pred(i). Every other label in it is fresh relative to the original three windows, since those use all occurrences of the four distinguished labels. Combine it with the original forward window W_pred(i), which does not contain y_i. There is no capacity conflict, with x a common boundary, and gain one. This covers the case when x occurs on more than one B cycle (at least one such cycle has only one x).

If all x occurrences are on one cycle, let d be the spacing between successive x occurrences in forward cyclic order. If any d>=7, the reverse window at the later x meets none of the other forward windows and contains only fresh non-x labels. It combines with either other window. If d=6, the reverse window has only the last position of the physically preceding W_j in common with the original non-x positions; that position bears y_j and is a boundary in the reverse window. Combine with the third window (not W_j and not the current forward window). Even if y_j is selected there, there is at most one selected occurrence of it and hence no conflict. In both cases gain one.

It remains that all spacings are 4 or 5. If the physical order of the three x occurrences agrees with the directed conflict cycle, then for consecutive windows W_j,W_i the reverse window at x in W_i is [x,y_j,y_j,y_pred(j)] for d=4, or [x,z,y_j,y_j] for d=5, with z a fresh label. Combine with the third forward window W_pred(j). That window does not contain y_j, while y_pred(j), if present in the reverse window, is only a boundary; its single selected occurrence in the third type B window causes no conflict. Thus gain one.

Finally let the physical order be opposite to the directed conflict cycle. Index physical cyclic order by i modulo 3, so W_i=[x,y_{i+1},y_i,y_i]; between W_i and W_{i+1} there is a gap of length zero or one. If a one-vertex gap z precedes W_i, select the adjacent pair (z, first vertex x of W_i) and the first y_{i+1} leaf (position 2) of W_{i+1} as a singleton. The pair's boundary labels are y_{i-1}, y_{i+1}; the singleton's neighbors have exactly these labels. Its label y_{i+1} is forced once, while z and x are unforced. Gain one. If all gaps are empty, select the first two positions of W_i and the x at position 0 of W_{i+1}. The shared critical labels are y_i and y_{i-1}; the selected labels are two x and one y_{i+1}, none forced. Gain one. All these pairs and singletons have at least two unselected vertices between their runs.

Every case contradicts tau=k. Thus no singleton-only code label exists, proving Theorem 3. If every center has a doublet, each such center and its adjacent B leaves form a disjoint triangle, with the remaining k leaves ordinary. Since the graph is diamond-free and B has no triangular cycles, these are all triangles. Contract the triangles; the edge from each center to its third leaf gives a perfect matching between the k triangle nodes and k ordinary nodes. This is the stated structural reduction.

## Status and diagnostic

The arguments above are analytic and do not rely on computation. The companion randomized diagnostic constructs the explicit local moves and verifies the exact criterion, label-support multiplicities and disjoint-support union. 2,370 seeded triangle-free labeled-cycle systems (k=2..80) passed; this checks implementation, not general proof. The third theorem assumes an efficient code and no triangular B component; no assertion that an arbitrary cubic equality graph admits such a code. The triangle-free strict bound does not resolve the two-thirds question. No original verified-solution count increment.
