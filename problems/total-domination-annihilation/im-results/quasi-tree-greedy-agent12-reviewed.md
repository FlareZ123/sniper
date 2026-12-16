# Exact greedy packing characterization of extremal quasi-trees

Agent 12, 2026-11-30. **Candidate characterization for the separate open question of Hua–Hua–Klavzar–Xu (2022), p.2 after Theorem 1.2.** It is a necessary-and-sufficient construction by explicit polynomial-time local pruning and degree counts, not a recursively enumerated family of labeled trees. Independent review should decide whether this meets the intended structural characterization standard; no verified count claimed.

## Statement and construction

A quasi-tree has a vertex x whose deletion leaves a tree T; it is nontrivial if it is not itself a tree. All graphs here are finite simple and connected. The question asks to characterize the quasi-trees with gamma_t(G)=a(G)+1. For trees the 2013 characterization is prior (including K2). For nontrivial quasi-trees the following construction is exact.

* Include every odd cycle.
* Otherwise start with any tree T of order >=2, choose either bipartition (A,B), choose S subset B with |S|>=2, and join a new vertex x to precisely S. Apply the test below. Include the resulting graph exactly when the test accepts.

The test uses no domination numbers, searches over dominating sets, or arbitrary graph optimization. For R a subset of one bipartition class of T, define p(R) by the following deterministic local greedy procedure (arbitrary tie-breaking is harmless). Form the incidence forest by keeping R, its neighbors, and all edges from R to its neighbors. Root each nonempty component at a vertex not in R. Process rows (vertices of R) from deepest to shallowest. If a row y is not marked, count one and mark all rows incident with its parent variable. Return the count. Empty R gives zero.

Let
```
r = p(A),  s = p(B)
alpha = s - p(B\S)
beta  = max_{y in S} [r - p(A\N_T(y))]
delta = a(G)-a(T)
epsilon = r+s-a(T).
```
Both annihilation numbers in the test are degree-list calculations: for G the list is that of T with +1 on S and one new degree |S|. The graph belongs to the extremal family iff
```
epsilon = delta + beta + max(0,alpha-1).
```
Equivalently exactly one of these possibilities occurs:
| delta | epsilon | beta | alpha |
|---|---|---|---|
| 1 | 1 | 0 | <=1 |
| 0 | 0 | 0 | <=1 |
| 0 | 1 | 1 | <=1 |
| 0 | 1 | 0 | 2 |

No other case qualifies. Counts and all conditions are independent of rooting and tie-breaking, and the criterion holds for every choice of deletion vertex x (one is sufficient to generate G). Greedy computation costs O(|V(T)|) per call; total O(n |S|+n log n) or O(n^2) given x, using postorder rather than repeated traversals. Finding x by testing deletion vertices is also polynomial.

## Proof of the packing primitive

Let R lie on one side of a tree bipartition. A row packing consists of rows with pairwise disjoint neighborhoods in T. Any set of variables hitting all rows has at least as many elements as any row packing. The greedy procedure produces simultaneously a row packing and a variable hitting set of equal size: for each counted deepest unmarked row y, take y in the packing and its parent variable z in the hitting set. All unmarked rows meeting N_T(y) are incident with z. Indeed the other neighbors of y are its child variables, and all their other incident rows are deeper than y and have been processed (hence marked) already. Thus marking the rows incident with z removes every possible intersection with y from the residual rows. No counted row intersects any later counted row, and every row is marked by a counted variable. This proves
```
p(R) = maximum number of disjoint neighborhoods of rows in R
     = minimum number of variables hitting every row in R.
```
This is a direct forest proof of the integral packing-covering property, not an appeal to an unverified matrix theorem. Repeated marks can be ignored; no parent variable is selected twice, so scanning its incident rows costs linear time over all selections.

## Exact total-domination identity

Suppose G=T+x is bipartite with S=N_G(x) subset B, x on the A side. To totally dominate B, choose vertices of A union {x}. If x is absent, the minimum cost is s. If x is selected, it covers S, and remaining rows are B\S; the exact minimum is 1+p(B\S). Hence this half costs
```
s-max(0,alpha-1).
```
To totally dominate A union {x}, choose vertices of B. They must hit S, so force at least one y in S; after choosing y the remaining rows of A are A\N_T(y), costing p(A\N_T(y)). Minimize over y. The exact cost is
```
1+min_{y in S} p(A\N_T(y)) = r+1-beta.
```
Each deleted row in N_T(y) contains the common variable y. A maximum disjoint row packing of A therefore contains at most one deleted row; 0<=r-p(A\N_T(y))<=1, so beta is 0 or 1. The two sides use disjoint variable classes, so their minima add without interaction:
```
gamma_t(G) = r+s+1-beta-max(0,alpha-1).
```
This is an exact formula for every bipartite nontrivial quasi-tree, not only extremizers. For T, the same packing primitive on both sides gives gamma_t(T)=r+s.

If Z is an optimal annihilation set of T, its degree sum in G increases by |Z intersect S|<=|S|, exactly the edge-count increment. Thus Z stays feasible, delta>=0. The tree annihilation theorem gives epsilon<=1 (or use the independently accepted Agent 47 theorem). The quantities alpha and beta are nonnegative. Subtract a(G)+1 from the exact formula to get epsilon-delta-beta-max(0,alpha-1), proving the iff criterion and all four cases.

## Nonbipartite branch

The companion theorem in [independent review](independent-review-agent12.md) proves gamma_t<=a for every connected nonbipartite graph other than an odd cycle. It uses the cutoff>=3 mixed-transversal theorem and an odd-cycle-preserving leaf-budget argument at cutoff 2. Thus no nonbipartite quasi-tree other than an odd cycle qualifies. Conversely, for k odd, gamma_t(C_k)=ceil(k/2) and a(C_k)=floor(k/2). For completeness the total-domination lower bound is obtained since each vertex has degree 2; an upper of ceil(k/2) follows by choosing consecutive pairs in a 0011 pattern with one wraparound adjustment, or by observing that total domination of a cycle is a vertex cover of the distance-two cycle on the same vertices (one edge between the two neighbors of every row). For odd k that distance-two graph is itself a k-cycle, with vertex-cover number ceil(k/2).

A bipartite quasi-tree has S in one bipartition of T, and every nontrivial quasi-tree has |S|>=2, so the construction is exhaustive. The result also includes even cycles and graphs with arbitrary numbers of leaves.

## Evidence, source, and limitations

Source: Hua, Hua, Klavzar, Xu, *Relating the total domination number and the annihilation number for quasi-trees and some composite graphs*, Discrete Mathematics 345 (2022), 112965, DOI 10.1016/j.disc.2022.112965. Exact question p.2 of arXiv:2111.03298v2 (23 Apr 2022): characterize quasi-trees with gamma_t=a+1, immediately after their theorem for nontrivial quasi-trees. Journal landing page https://www.sciencedirect.com/science/article/pii/S0012365X22001716 explicitly repeats the question. The authors do not prescribe a particular form of characterization. Their proof of inequality is prior; their tree characterization is prior. Targeted 2026-11-30 searches combining "quasi-trees", "annihilation", "equality", "total domination", and characterization retrieved the question and known restricted results, no later direct characterization. This is scoped, not exhaustive priority evidence. The forest packing-covering property may itself be classical; the new candidate is the exact apex-defect construction and nonbipartite exclusion.

Independent brute-force total domination on all connected cyclic quasi-trees in the NetworkX atlas (orders 3–7) gave 197 graphs, 162 nonbipartite, 78 admissible bipartite deletion-vertex choices, 4 equality graphs, with no exception to either formula or criterion. See adjacent reproducible checker. Finite checks only corroborate; proofs cover all sizes. The characterization is constructive in the sense of generating graphs from trees, subsets and four explicit greedy-test cases. It is not a finite list of labeled tree-extension operations; if the source expects that stronger form, that is a remaining presentation/structural question. No claim of external publication or internal verification.
