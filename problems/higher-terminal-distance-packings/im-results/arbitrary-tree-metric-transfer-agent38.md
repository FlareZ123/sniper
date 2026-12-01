# Exact tree-metric transfer for every terminal-component profile

Agent 38, 2026-12-01. Candidate analytic theorem removing both the equal-weight hypothesis and the minimum-component-size hypothesis from the exact tree-metric maximum in [bundled-tree-extrema-agent38.md](bundled-tree-extrema-agent38.md). The new proof retains actual component port distances instead of replacing all intermediate-component contributions by their separate diameters. It proves domination in the aggregate terminal distance sum, not a simultaneous pairwise majorant.

## 1. Statements

Let G be finite connected simple, with terminal set T and induced component sizes x_1,...,x_p>=1. Let s be the disjoint terminal-free separator packing number, r=sum x_i, and S the sum of all unordered terminal-pair distances. Contract each terminal component to its marked vertex as usual. Suppose its positive integral component-cost metric c on the p marks is an additive tree metric.

**Theorem A (exact transfer, arbitrary profile).** There exists an ordinary finite tree with exactly r terminal vertices and s nonterminal vertices, the same prescribed component sizes, the same separator packing number s, and terminal distance sum at least S.

This includes every p<=3 (all metrics on at most three points are tree metrics). For p=1 the assertion is the ordinary spanning-tree bound and s=0. For every p>=2 the transfer holds without any assumption that G is itself a tree, that its terminal-distance matrix is a tree metric, or that its component sizes are equal or at least two.

**Theorem B (all positive profiles).** For every x_i>=1 and every s>=1, the exact maximum over graphs with additive component-cost tree metrics equals the bundled-spine formula

    A_r + max [sum_{j=1}^{m+1} P(U_j) + (s-m-1) max_j P(U_j)
               + E(A)+E(B)],                                      (1)

with precisely the feasible templates of the earlier bundled-tree theorem. Here A_r=(r^3-r)/6, P(U)=x(U)(r-x(U)), E(U)=(1-r+x(U)) P2(U)-P3(U), and P2,P3 are the pair/triple elementary symmetric sums of the component sizes in U. Choose disjoint nonempty endpoint sets A,B; order the remaining m=p-|A|-|B| singleton clusters between them; U_j is the union of the first j clusters. Require s>=m+1 and, if m=0 and both endpoint sets have at least two labels, s>=2. Each expression is attained by an actual tree. The same subset DP evaluates (1) in O(p^2 2^p) operations.

For profiles containing singleton components, this asserts that a bundled-spine maximizer exists, not that every extremizing ordinary tree must have that form. For all x_i>=2, the earlier strict-graft structural theorem remains valid.

In particular, for p>=2 equal sizes t>=1 and s>=p-1, the exact tree-metric-class maximum is

    A_(pt)+t^2[A_p+(s-p+1)M+2 max_{1<=k<=floor(p/2)} D(k)],          (2)
    M=floor(p^2/4),
    D(k)=(k-1)M-(t+1)[binom(k,2)(p-k)+binom(k,3)].

Thus the bundled-tree exact formula and its threshold M<=(t+1)(p-2) for p>=3 extend even to t=1 as value statements. No assertion of singleton-case extremizer rigidity is made here. The previously proved rigidity for equal t>=2 under the strict threshold is unchanged.

## 2. A half-grid tree with a budget of at most s odd nodes

For p>=2 take a minimal finite real tree R realizing c isometrically on its marks. Root at a mark; by the parity argument and Helly extension in [Agent 3's projection theorem](component-cost-tree-separators-agent3.md#2-parity-preserving-projection-for-tree-metrics), subdivide R into half-unit edges with every mark at integer depth. Call integer-depth vertices even and strict half-integer-depth vertices odd. Every odd vertex is unmarked and there are h<=s such vertices. Every unmarked vertex has degree at least two because the marked spanning tree is minimal.

Call two distinct marks visible to one another if the unique R segment between them contains no other mark in its interior. For each unordered visible pair i,j, choose and fix one shortest path between the corresponding contracted vertices in the component-cost graph H, and lift its incident edges to G. No intermediate marked vertex can be on that shortest path: otherwise a third mark would be metrically between i,j in c, hence on the R segment, contradicting visibility. The path thus lifts to a walk from a specific port vertex in C_i to a specific port in C_j, with only nonterminal vertices in its interior, of ordinary edge length c_ij+1. Both ports are fixed for the pair; choose them once and use the reversed walk in the opposite direction.

For every pair of labels i,j, the ordered marks on its R segment give a chain of visible pairs. Concatenate their chosen walks, connecting their ports by shortest internal paths in each component encountered. The sum of the c costs of the visible-pair segments equals c_ij by tree additivity. This supplies a valid walk in G between any terminal endpoints, even if some nonterminal vertices repeat. The ordinary graph distance is at most its length.

For a marked vertex v and an outside label i, let p_v(i) be the port of the fixed walk from v toward the first other mark on the R segment v--i. It is well-defined and depends only on i, not on the other endpoint of a later concatenation. For a terminal pair whose R segment traverses v internally, its two ports at v are p_v(i) and p_v(j) with i,j in distinct branches of R-v. For a terminal pair starting or ending in C_v, the corresponding internal contribution is the distance from that terminal to p_v(i). There is no separate port-distance contribution at v if both outside labels are in the same branch.

## 3. Port averaging: aggregate preservation without a consistency assumption

Let d_v be ordinary shortest-path distance within G[C_v]. Denote the branches of R-v by B, viewed as sets of other marked labels; each has positive mass b_B=sum_{i in B}x_i. Summing the upper bounds just constructed over all unordered terminal pairs gives the sum of a constant exterior term and one internal term for each marked component.

The exterior term is

    E_ext=sum_{i<j} x_i x_j [c_ij+1+(number of internal marks on R_ij)].

This is the weighted cut sum of the half-grid R in which each edge incident to a mark has length one and every other edge has length 1/2. Indeed the original total length is c_ij; the two endpoint marks each add 1/2, and every internal mark adds 1.

The internal term at v is exactly

    I_v = sum_{a<b in C_v} d_v(a,b)
        + sum_B sum_{i in B} x_i sum_{a in C_v} d_v(a,p_v(i))
        + sum_{B<D} sum_{i in B,j in D} x_i x_j d_v(p_v(i),p_v(j)).   (3)

The first term also upper-bounds all within-component terminal distances in G (external shortcuts only reduce them).

For each branch B independently choose a random label i in B with probability x_i/b_B, and set its single branch port P_B=p_v(i). Then the expected value of

    J_v(P) = sum_{a<b in C_v} d_v(a,b)
        + sum_B b_B sum_{a in C_v} d_v(a,P_B)
        + sum_{B<D} b_B b_D d_v(P_B,P_D)                            (4)

is exactly I_v. This follows by linearity in the one-port terms and independence in the two-port terms. Hence there exists a deterministic choice of one port per branch such that J_v(P)>=I_v. Choices at different marks can be made separately: all external lengths are fixed, and each internal sum is local to one component. This is the essential new step. It does NOT assume that the original graph has a consistent single exit per tree branch, which in general is false.

Replace G[C_v] by any spanning tree on its terminal vertices, preserving the selected port vertices. Its internal distances are at least d_v, so (4) cannot decrease. Expand R by replacing each mark v by this terminal spanning tree and attaching each incident half-edge to the selected port for the corresponding branch. Give all internal terminal-tree edges length one, all half-edges incident to a terminal port length one, and all other half-edges length 1/2. The resulting connected graph is acyclic (a tree of trees), and has all original terminal components as distinct connected terminal blocks.

Call this weighted expanded tree R*. Its exact aggregate terminal-distance sum is E_ext plus the internal terms (4) measured in the spanning trees. The unique tree path between two terminals crosses the same exterior half-grid edges as the original R segment, and traverses the chosen ports at intermediate marks. Thus

    S(G,T) <= E_ext + sum_v I_v <= S(R*,T).                          (5)

The only extra nonterminal vertices beyond the h odd budget nodes are the even unmarked Steiner vertices. They will now be removed without any loss.

## 4. Remove all even Steiner vertices without adding budget nodes

Every nonterminal vertex of R* is either an odd vertex of R (there are exactly h) or an even unmarked vertex of R (a zero vertex). No nonterminal is a leaf. Each zero vertex is adjacent only to odd vertices by half-unit edges.

Suppose a zero vertex v has degree at least three. Choose one branch C of v with a>0 terminal vertices, beginning with an odd neighbor u. In the remaining tree with R0=r-a terminals, choose another branch B of v with terminal mass b<=R0/2; such a branch exists since at least two remain. Choose any terminal vertex w in B.

Delete edge vu of length 1/2 and reattach u directly to w with a unit-length edge. This preserves the terminal-induced component partition, all odd vertices and all remaining zero vertices. It keeps a tree with no nonterminal leaves, because v retains degree at least two and u retains its degree. The only modified distances are between C terminals and outside terminals. For edges f along the old path v--w let l_f be their lengths and b_f the terminal mass on the side farther from v in the remaining tree. Then b_f<=b. The exact change in aggregate terminal distance sum is

    a [ R0/2 + sum_f l_f(R0-2b_f) ] > 0.                            (6)

The R0/2 term comes from increasing the cut edge vu from 1/2 to 1; the path sum comes from moving its attachment point. Each summand is nonnegative, and R0>0. This is the ordinary weighted-tree graft identity and uses actual terminal mass, not component-count parity or equal weights.

Repeat for each zero vertex of degree>=3. Each graft reduces the total excess-degree sum over zero vertices by one, and creates no new zero branching. Every zero vertex is therefore eventually of degree two. Suppress it, replacing its two incident half-unit edges by a single unit edge between two odd nodes; terminal distances do not change. There are no loops or multiple edges because the graph is a tree.

The result is an ordinary unweighted tree with exactly r terminal vertices and h nonterminal vertices, the same induced terminal components, and distance sum at least S(G,T) by (5)-(6). All its leaves are terminal. Since p>=2 it has at least one nonterminal and an edge incident to one. If h<s, subdivide such an edge by s-h new nonterminal vertices. This preserves the terminal components, increases the terminal sum, and gives exactly s nonterminal vertices. Each nonterminal lies in the minimal terminal spanning subtree and is individually a separator; there can be no disjoint family larger than their number. The new tree thus has separator packing number s exactly. This proves Theorem A.

The proof also establishes a broader sufficient tree-domination condition: it suffices to have a half-grid marked tree with at most s odd nodes, all marks at even depth, and, for every visible pair, a terminal-clean walk of ordinary length at most its tree distance plus one. Equality of the complete component-cost metric with that tree is sufficient but not logically necessary. This condition may be useful for nonadditive metrics; no general construction of such a skeleton is asserted.

## 5. Singleton components and the exact bundled formula

The ordinary-tree structural proof in [the bundled-tree theorem](bundled-tree-extrema-agent38.md#2-structural-optimization-in-ordinary-trees) applies unchanged to terminal branching for all x_i>=1: the presence of the terminal branching vertex itself makes the branch graft strictly increase S. Thus no maximizing minimal terminal tree has a terminal vertex of degree>=3.

The earlier exclusion of an unmarked branching vertex adjacent to an unmarked neighbor was strict for x_i>=2. With singleton components, choose among the finitely many maximizing minimal terminal trees one minimizing

    sum_{unmarked v} max(deg(v)-2,0).

If unmarked branching v is adjacent to unmarked u, take the branch C beginning at u, choose the smaller of two other branches B, and move C to any terminal vertex w in B. The graft does not decrease S: equation (5) of the bundled-tree proof has b_f<=b<=R0/2. It preserves all components and the separator number. If it creates a branching terminal at w, then the resulting maximizing tree has terminal branching, already shown impossible. Thus w was a leaf. The graft reduces the chosen unmarked excess-degree sum by one (u retains its degree and no unmarked vertex gains degree), contradicting minimality. Therefore this chosen maximizer has no unmarked branching adjacent to an unmarked vertex.

The subsequent end-hub argument is still strict for singleton components: when two branches of an unmarked branching vertex contain further unmarked vertices, the chosen path to an unmarked reattachment vertex in the smaller branch passes through a terminal before reaching it. Hence the second cut along that path has strictly smaller terminal mass and the graft strictly improves S. This excludes internal hubs exactly as before. The chosen maximizer is consequently a spine with at most two endpoint bundles. All bundled templates in the earlier formula are still feasible constructions with singleton components, and the lift and cut identities for their values do not require x_i>=2. This proves (1) and the subset-DP evaluation.

For equal t=1, the proof of (2) also carries over. The only strict inequality used to restrict bundle sizes to <=floor(p/2) becomes E_k-E_(k-1)=(k-1)[1-t(p-k)]<=0, with equality possible at t=1 and k=p-1. Reducing the large bundle then does not decrease the value, which suffices for existence of an optimizer in the stated range. The rest of the closed formula and threshold calculation is unchanged. For p=1 the trivial s=0 maximum is A_r; p=2 always has the ordinary path value.

Combining this ordinary-tree optimum with Theorem A establishes Theorem B over the full additive component-cost tree-metric class. It supersedes the equal-profile-only transfer argument in Section 5 of the previous bundled-tree manuscript. The earlier more restrictive proof remains a valid alternate approach when weights are equal.

## 6. Independent finite diagnostics and status

The [exact replay](../sims/arbitrary-tree-metric-check-agent38.cpp), built with the prior bundled-tree checker in the same directory, exhausts 337,966 admissible ordinary contracted tree skeletons for small singleton/mixed profiles, enumerating all port assignments on terminal paths of lengths one and two. Every exact maximum agrees with (1). It also checks 4,348 admissible half-grid skeletons for profiles with sizes one and three: the exact maximum of the weighted expanded tree objective (including all branch-port assignments on each terminal path) is at most twice the ordinary-tree formula in doubled length units. The closed uniform formula, including t=1, is independently compared with the subset DP through p=12. All 221 aggregate comparisons pass. These are diagnostics, not the proof of the unbounded theorem.

The proof is analytic and uses only the prior parity-preserving tree projection, elementary walk lifting and independent port averaging, followed by explicit grafts. In particular it avoids attempting to optimize the coarser W-Q expression with unequal weights at marked branch vertices. The exact non-tree-metric all-graph problem remains open outside the large-size and small-support regimes already established. Independent review and scoped novelty pending; no additional verified-original-problem count.
