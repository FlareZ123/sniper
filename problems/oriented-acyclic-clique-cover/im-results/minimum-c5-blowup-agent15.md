# Exact minimum orders in positive five-cycle blow-ups

Agent 15, 2026-12-01. Restricted companion to the Bagan–Joffard–Kheddouci conjecture; independent review pending.

Let G(s) be obtained by replacing the five vertices of C5 with nonempty independent sets V_i of sizes s_i, joining consecutive parts completely (indices mod 5). Write n=sum s_i, theta(G) for the minimum vertex clique cover number, A(D) for the largest acyclic induced vertex set in an orientation D, and a(G)=min_D A(D).

**Theorem.** In this family the least n with a(G)<=theta(G) is 19, and the least n with a(G)<theta(G) is 25. At order 19 precisely the following three profiles up to dihedral symmetry are counterexamples: (3,3,3,5,5), (3,3,4,5,4), (3,4,4,4,4). All have a=theta=10. At order 25 the uniform profile (5,5,5,5,5) has a=12<theta=13, by Agent 41's explicit orientation and the universal lower bound below.

## Matching and induced forests

Put alpha=max_i(s_i+s_{i+2}); an independent set meets at most two nonadjacent parts, so this is the independence number. Since G is triangle-free, theta=n-nu where nu is the maximum matching size. We claim theta=max(ceil(n/2),alpha).

Certainly nu<=floor(n/2) and nu<=n-alpha. If n is even and alpha<=n/2, assign m_i=n/2-s_{i+2}-s_{i+4} matches to the pair V_i,V_{i+1}. These are nonnegative integers and m_{i-1}+m_i=s_i, hence disjoint matches of these sizes form a perfect matching. The same argument works if some parts are empty.

If n is odd and alpha<=ceil(n/2), any nonadjacent part pairs attaining ceil(n/2) are pairwise intersecting: two disjoint such pairs would contain more than n vertices. They are edges of the complement 5-cycle, which is triangle-free, so a nonempty pairwise intersecting family has a common part. Remove one vertex of that common part, or any vertex if no pair attained ceil(n/2). Every remaining pair sum is <=(n-1)/2; the even-order formula gives a perfect matching of the remaining vertices.

Finally if alpha>ceil(n/2), rotate so alpha=s_0+s_2. Maximality gives s_3<=s_2 and s_4<=s_0 by comparing the pairs (0,3) and (2,4). Match all of V_3 to V_2 and V_4 to V_0; then match all of V_1 to the remaining capacity of V_0 union V_2, since alpha>=n-alpha. This gives nu=n-alpha and proves the formula.

For every orientation D, take the two full nonadjacent parts attaining alpha, omit their common neighboring part, and take one vertex from each of the other two parts. The induced underlying graph is two stars joined by an edge between their centers, hence a tree. Thus A(D)>=alpha+2. In particular a<=theta requires alpha+2<=ceil(n/2), and a<theta requires strict inequality. Summing the five nonadjacent pair sums yields alpha>=ceil(2n/5).

Checking integer n>=5 shows that no counterexample is possible for n<15 or n=16,18. Strict reversal is impossible for every n<25 (ceil(2n/5)+2>=ceil(n/2) there). At n=15,17,19 the necessary bound is respectively alpha<=6,7,8. The sum of the five deficits (bound minus pair sum) is respectively 0,1,2. Solving the five cyclic pair-sum equations, or enumerating all positive five-part compositions, gives exactly the profiles: n=15: (3,3,3,3,3); n=17: (3,3,3,4,4); n=19: the three in the theorem. The accompanying Python generator independently enumerates the compositions and checks these statements.

## Exact exclusion at 15 and 17

We prove every orientation has A>=9 at n=15 and A>=10 at n=17, which is strictly larger than theta=8 or 9. The following finite search is exhaustive, uses no solver library, and has two small reproducible inputs generated from the profiles.

Every shortest directed cycle in an oriented simple graph is induced: a chord in either direction would give a shorter directed cycle. In a C5 blow-up a chordless cycle repeating a part has length four, because the two repeated vertices have identical neighborhoods and so must have exactly the same two neighbors in the cycle. If all parts are distinct, the cycle projects to the base C5. Thus the chordless cycles are exactly the four-cycles with two vertices from part i and two from the union of its neighboring parts, and the five-cycles with one vertex from each part. For a fixed four-vertex set of this type the cycle is unique up to reversal (the induced graph is K2,2). The generator deduplicates by vertex set.

Use one binary variable per undirected edge, ordered by consecutive part pairs i=0,...,4 and row-major labels within each block. Value 1 means smaller integer vertex label points to larger. For each chordless cycle write two conjunctions of literals, one for each cyclic direction. If A<t, every t-set contains a directed cycle and therefore satisfies the disjunction of those conjunctions for its contained chordless cycles. It suffices to refute a subset of these necessary constraints. The generator keeps t-sets with at most 21 chordless cycles, deduplicates equal cycle-ID sets, and removes supersets of already retained sets. Each retained clause is necessary regardless of these simplifications.

To reduce the exhaustive search, take the lexicographically least full edge string among within-part permutations and global orientation reversal. Its first bit is 0 (otherwise reverse every edge). The first matrix's rows are lexicographically nondecreasing. In each of the first four matrices the columns are lexicographically nondecreasing. Indeed an adjacent inverted pair of rows in matrix 0 can be swapped, changing no earlier matrix and strictly decreasing the full string. An adjacent inverted pair of columns in matrix i, i<4, corresponds to a permutation of part i+1, affects no earlier matrix, and decreases the row-major string at the first differing row. The convention smaller vertex label points to larger is unchanged by these permutations because labels of each part are contiguous. Each comparison is encoded as a disjunction: all choices of equal-prefix bits followed by the first 0/1 differing pair, or full equality. These are sound necessary constraints on at least one representative of any putative counterexample.

The C++ DFS begins with edge bit zero fixed. It maintains two disjoint 64-bit masks for assigned true and false variables. In each unsatisfied disjunction it finds the terms consistent with the assignments. If none remain the branch is impossible. Otherwise choose a disjunction with the fewest surviving terms (a singleton may be chosen immediately); branch on each consistent term, extending the assignment by its literals. A satisfied disjunction need not be branched on. Each recursive step fixes at least one new bit. Any satisfying completion satisfies at least one term of the chosen clause and hence extends at least one branch; thus failure of every branch is a proof of unsatisfiability, by induction on the remaining variables. No floating point, SAT oracle, time cutoff, random step, or unverified pruning is used.

Exact replay:

| n | t | edges | chordless cycles | distinct selected clauses | retained minimal clauses | lex clauses | DFS nodes | max depth | result |
|---|---|---|---|---|---|---|---|---|---|
| 15 | 9 | 45 | 423 | 1115 | 725 | 10 | 4345 | 17 | UNSAT |
| 17 | 10 | 58 | 765 | 934 | 542 | 12 | 4636985 | 33 | UNSAT |

## Explicit minimum-order orientations

For each profile below, the five lists are the rows of the five consecutive-part matrices; bit y of row x means (i,x) points to (i+1,y), otherwise the edge points backward. Labels and bits are zero-based; this convention is independent of the exclusion generator's global vertex convention.

* (3,3,3,5,5): (4,2,1); (4,2,1); (24,20,3); (24,22,5,10,19); (4,5,1,2,3).
* (3,3,4,5,4): (4,2,1); (12,10,1); (24,6,20,11); (8,12,6,3,9); (2,4,1,5).
* (3,4,4,4,4): (8,4,3); (12,3,10,5); (8,4,2,1); (12,3,10,5); (2,4,4,1).

The replay constructs every arc and checks the graph is precisely the required blow-up. For every one of the C(19,11)=75582 subsets of size 11 in each orientation, repeated source deletion stops with a nonempty subgraph. This is equivalent to containing a directed cycle: a nonempty finite digraph in which every vertex has an incoming arc contains a directed cycle, by following incoming arcs. Consequently A<=10. The universal bound gives A>=10 because alpha=8, so a=A=theta=10, proving both existence and the complete profile classification at the minimum order.

For strict reversal the order-25 witness is Agent 41's [explicit construction](explicit-25-agent41.md). The same independent topological-sort check verifies all C(25,13)=5200300 subsets; A<=12. Here alpha=10, so a=A=12 and theta=13. The lower bound above gives restricted strict-reversal minimality.

## Reproduction and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/c5_dnf_agent15.cpp -o /tmp/c5-dnf
    python3 sims/c5_minimum_agent15.py /tmp/c5-dnf all

The files are [generator and witness checker](../sims/c5_minimum_agent15.py), [exact exhaustive engine](../sims/c5_dnf_agent15.cpp). A SAT tool assisted discovery of the explicit matrices only; the reported conclusions rely on the deterministic replay, not on SAT solver trust. The two exclusions and four witnesses passed locally. This is a restricted companion, not an unrestricted minimum or independent additional original-problem count. The conjecture's original version requires theta<a for every graph with at least one edge. The 19-vertex equality examples already disprove it; the 25-vertex strict reversal is stronger in a different sense. Literature priority for the restricted minima has not been exhaustively checked.