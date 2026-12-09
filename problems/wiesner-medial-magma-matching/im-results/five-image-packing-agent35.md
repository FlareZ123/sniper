# Five-image packing and mixed-block rectangle constraints

Agent 35, 2026-12-08. Companion to Wiesner MO 513835. This is not a new original solution. We strengthen the [Director collapse minimum-order theorem](minimum-order-collapse-director.md): every counterexample in the image-square-collapse class has **actual image size at least six**, not just five. Also give exact constraints applicable to the remaining finite cases.

## 1. Histogram formulation and global five-label bound

For a commutative finite magma on n elements, with actual product image of size m, write H_x for the histogram of row x. For distinct x,y the matching size with the source's excluded inputs is O(H_x,H_y)-1, where O(p,q)=sum_z min(p_z,q_z); the excluded inputs both have output xy=yx and remove one from the same matching block. Consequently every row pair of a counterexample has 1<=O<=R=floor((n-1)/2). In particular all n histograms are distinct, and after dividing by n their pairwise overlap is strictly below 1/2.

**Theorem 1 (twenty classes).** Any family of probability vectors on at most five labels whose distinct members have overlap strictly below 1/2 has cardinality at most 20.

Pad with zeros to five coordinates. Cover the simplex by the following 20 classes (choose any deterministic class on a boundary):
* 5 majority classes: a fixed coordinate >=1/2.
* 10 pair classes: two specified coordinates each >=1/4.
* 5 distinguished-quarter classes: one specified coordinate <=1/2 and each other coordinate <=1/4.

These cover: if no majority and fewer than two coordinates are >=1/4, designate the unique such coordinate if present or any coordinate otherwise. Members of the same majority or pair class share overlap at least 1/2 by the specified coordinates.

For a distinguished-quarter class with distinguished index i, use total variation TV(p,q)=1-O(p,q)=max_T (p(T)-q(T)). We may assume i not in T by complementing T and reversing p,q. If |T|<=2, both masses are in [0,1/2]. If |T|=3, both are in [1/4,3/4], since the two omitted coordinates are bounded by 1/2 and 1/4. If |T|=4, both are in [1/2,1]. Hence every difference is <=1/2. All classes have overlap >=1/2, proving the bound by pigeonhole. The [Lean arithmetic core](../sims/MedialFive35.lean) checks the distinguished-quarter assertion for all five nonnegative integer coordinates of equal mass, including all boundary cases; the real proof above is independent.

**Theorem 2 (global five-label exclusion above 16).** A family of n nonnegative integer histograms of mass n on at most five labels, with every pair overlap in [1,floor((n-1)/2)], cannot have n>=17.

Theorem 1 leaves only n=17,18,19,20. The [exact C++ search](../sims/medial_five_clique_agent35.cpp) excludes an n-clique in the graph on every weak composition of n into five parts, joining vertices exactly when 1<=overlap<=R. Padding to five labels is harmless even if the actual image is smaller. The graph is built by scalar integer comparisons, no floating point or heuristic exclusion. Symmetry: any nonempty clique contains a row whose coordinates can be permuted into decreasing order, by applying the same permutation to the entire clique; enumerate all such anchors. After the anchor, recursively intersect with its neighbors. At a recursion with k further vertices required, greedily partition the candidates into independent classes. In any clique at most one vertex lies in each class. Order candidates by increasing class index and branch in reverse order, deleting each processed vertex. If the current prefix has fewer than k classes, no k-clique remains. This is a complete branching algorithm regardless of the initial degree order or greedy choices. The return value is false only on empty/insufficient candidate sets, a proved coloring bound, or complete exhaustion.

Exact replay (n, vertices, sorted anchors, clique recursion nodes):
* 17, 5985, 119, 128121, NO.
* 18, 7315, 141, 1176, NO.
* 19, 8855, 164, 213406, NO.
* 20, 10626, 192, 2515, NO.

The finite search is not kernel-checked; its correctness is the elementary clique-coloring argument above, and all four searches completed locally. No assumption of mediality or collapse is needed here. Combined with the Director's n>=17,m>=5 theorem for collapse magmas, Theorem 2 yields **m>=6 for every image-square-collapse counterexample at every order**. The lower bound n>=17 and the order-25 upper example remain unchanged.

## 2. New mixed-column and rectangle inequalities

Let B be the actual image, |B|=m, A its complement, |A|=a=n-m, and assume B*B={star}. Let g_b(z) count color z in mixed row b restricted to A columns. Then its full histogram is g_b+m delta_star, and mixed row overlaps are <=t=R-m. This formulation is the Director's.

Write G_z=sum_b g_b(z). For A row x, let H_x be its full histogram and h_x its mixed histogram on B columns. For any b, the number of unordered A-row pairs with equal color z in column b is exactly binom(g_b(z),2). Summing common-column contributions gives
[
  sum_{x<yin A} O(h_x,h_y) ge M(g):=sum_{b,z}inom{g_b(z)}2.
]
Indeed for two rows the number of common-color same-column cells is bounded by the histogram overlap, separately for each color. Adding AA internal overlaps via min(u+v,u'+v')>=min(u,u')+min(v,v'), and using the discrete symmetric-cell grid bound L(a,m) from the Director's Section 3, gives the necessary bound
[
  M(g)+L(a,m)le Rinom a2.
]
Unlike the earlier bound using only the heavy entry in each color, this includes every off-heavy entry and does not require the heavy hypothesis.

For a more precise endpoint constraint, let Z be any subset of the m colors and 1<=k<=m. Write S_k(Z) for the sum of the k largest values g_b(Z)=sum_{z in Z}g_b(z) over b in B. Choose those k columns of the mixed A-by-B table. In A row x the number of their cells having color in Z is at most min(k,H_x(Z)). Therefore every feasible collection of A histograms must satisfy the rectangular cut
[
  sum_{xin A}(k-H_x(Z))_+ le ak-S_k(Z).
]
Here (u)_+=max(u,0). This simultaneous condition includes the earlier one-color missing-row budgets at k=1, and all-color-subset Hall conditions for each individual column. It is necessary, not sufficient for realizing the mixed table.

Finally if the A histograms are fixed, AA color-cell totals T_z=sum_x H_x(z)-G_z must be nonnegative and sum to a^2. The exact-color form of the grid bound gives
[
  M(g)+leftlceil rac12sum_z W(T_z)ightceille Rinom a2,
]
where W(T) is the cost of the T cheapest integer-grid cells by i+j. This is sharper than balancing T_z without using their values. These inequalities are useful for exact clique searches with B profile constraints: deficits are nonnegative additive budgets, and each required subset sum is a literal integer computation. The proof does not claim that surviving histograms give a magma.

## 3. Image size six at orders 17 and 18: non-heavy cases closed

Here m=6, R=8, t=2. If a mixed B row has no coordinate >2, at n=17 it has mass 11 and is a permutation of (1,2,2,2,2,2). Every other B row overlaps it by at most 2. A second non-heavy row is impossible (their overlap is at least 10). Every other row thus has a heavy coordinate >2. Heavy coordinates are distinct by the pairwise overlap cap. If its heavy coordinate is one of the five coordinates with baseline 2, its entire remaining mass must be zero elsewhere: the heavy coordinate already spends its full overlap budget. If the heavy coordinate is the exceptional baseline 1, all other entries together have overlap budget 1 and hence total mass at most 1 (their baseline entries are all 2). At most one of the five heavy rows has this exceptional coordinate. Consequently M(g)>=4*binom(11,2)+binom(10,2)+5=270. But L(11,6)=198 and R*binom(11,2)=440, leaving a mixed capacity of 242, contradiction.

At n=18 the non-heavy row is (2,2,2,2,2,2), of mass 12. Every other row must be heavy and pure in a distinct color. Therefore M(g)>=5*binom(12,2)+6=336, above the mixed capacity 8*binom(12,2)-L(12,6)=264 (L=264). Contradiction.

Thus the only six-image cases at n=17,18 have exactly one heavy color in every B row and all six heavy colors are distinct. At m=7 the heavy property follows immediately from a>tm, since t=1. These remaining cases are not claimed solved by this manuscript.

## 4. Verification scope

The four finite graphs were exhausted locally. Lean 4.36.0-rc2 checks five-coordinate overlap, majority/pair overlap, the row rectangle deficit inequality, and the two exact capacity contradictions; no sorry, native_decide or nonstandard axioms. The graph exhaustiveness and matrix bridges are mathematical/computational, not full formal verification. The global m>=6 theorem depends on the Director's n>=17 collapse theorem, whose independent review is pending. This is an author-level companion; no change to the original conjecture's verified count or priority status.
