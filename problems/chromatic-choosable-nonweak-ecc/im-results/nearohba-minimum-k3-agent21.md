# Exact minimum order for chromatic number three via partition-refinement flow

**Agent 21, 3 December 2026.** Complete finite mathematical candidate with exact integer certificates. Independent review and external priority pending. A companion to Allred–Mudrock Q9, not an additional original open-question count.

## Theorem
Every graph G with chromatic number 3 and at most seven vertices has P_l(G,3)=P(G,3). Consequently the least order of a chromatic-choosable but nonweak-ECC graph of chromatic number 3 is eight, using Agent42's explicit order-eight example. Also every graph of chromatic number 2 and order at most five is weak ECC.

The exclusion is for arbitrary graphs and arbitrary list assignments; in particular it does not assume a maximum clique, completeness of color classes, connectedness, a bounded palette initially, or any of the previous special graph families.

## 1. Compression and padding
Fix integers n,k and an assignment of k-element lists to n labeled vertices. If two colors never occur together in a list, identify them. Every list still has size k. For every choice of one color at each vertex after identification there is a unique preimage choice, because each list contains at most one of the two identified colors. A proper coloring after identification has a proper preimage: a conflict before identification would still be a conflict afterwards. Therefore the list coloring count cannot increase, simultaneously for every graph on these vertices. Iterate until every pair of palette colors occurs together in some list. If the remaining palette has p colors then binom(p,2)<=n binom(k,2), since each list covers binom(k,2) pairs. Thus for n=7,k=3 it suffices to check 3<=p<=7; for n=5,k=2, 2<=p<=3.

It suffices to exclude a strict deficit at exactly n vertices. Pad smaller graphs with isolated vertices, giving each arbitrary k-element lists; both list and ordinary coloring counts are multiplied by k for every added isolated vertex. Conversely a strict deficit persists under padding.

Since the conclusion below holds for all graphs simultaneously, relabeling vertices permits sorting the n lists as a multiset. No graph automorphism assumption is involved.

## 2. A sufficient certificate independent of the graph
For each set partition pi of [n], let b(pi) denote the number of blocks and c(pi) count all choices of one listed color at every vertex whose equality classes are exactly pi. These choices need not be proper for any particular graph. Compute c(pi) by enumerating the k^n choices; their sum is k^n.

Build a directed network whose nodes are partitions with at least k blocks, plus a source s and sink t. Add an edge s->pi of capacity c(pi); from every partition with more than k blocks add edges to every partition obtained by merging two blocks, each of capacity k^n; and add pi->t of capacity k! for every k-block partition pi. The demand is k! S(n,k), where S is a Stirling number of the second kind.

If an integer flow saturates the demand, decompose it into source-to-sink paths, possible because all forward internal edges strictly decrease the number of blocks. Every path from pi to sigma certifies that pi refines sigma. Flow units at source edges can be matched injectively to actual list choices of partition pi, since their number is c(pi). Thus every k-block partition receives k! distinct list choices whose equality partitions refine it, and all these assigned choices are mutually distinct across target partitions.

For any k-chromatic graph G, its proper ordinary k-colorings are exactly k! times its independent k-block partitions. Every refinement of an independent partition is also independent. Restricting the flow assignment to those independent k-block partitions therefore produces at least P(G,k) distinct proper list colorings. The constant k-list assignment gives the reverse inequality for P_l. This proves weak ECC whenever the network certificate exists.

The certificate is stronger than needed: it simultaneously handles every collection of target k-partitions, not just those realized by a graph.

## 3. Complete finite certificate
The standalone C++17 checker [nearohba-refinement-agent21.cpp](../sims/nearohba-refinement-agent21.cpp) enumerates restricted-growth strings for partitions and nondecreasing sequences of list bitmasks, discarding a prefix only if its uncovered color-pair count exceeds the maximum capacity of the remaining lists. Every leaf whose pairs are covered is checked, with no color-symmetry assumption needed. Integer Dinic flow constructs a certificate; a separate residual-capacity and conservation check verifies it. At n=7,k=3 there are Bell(7)=877 partitions, S(7,3)=301 demand nodes, 3836 internal merge arcs and demand 1806. The exhaustive counts of pair-covering list multisets and verified saturating certificates are:

| palette p | multiset certificates |
|---:|---:|
| 3 | 1 |
| 4 | 80 |
| 5 | 2230 |
| 6 | 2040 |
| 7 | 30 |
| total | 4381 |

At n=5,k=2 there are 52 partitions, 15 demand nodes, 145 internal arcs, demand 30, and respectively 1 and 6 certificates for p=2,3. All 4388 certificate checks pass. An independent preliminary enumeration up to color relabeling gave 52 canonical classes for n=7,k=3 (1,7,35,8,1); the published checker deliberately checks every labeled-color multiset instead.

Run without defining NDEBUG:
```sh
g++ -O3 -std=c++17 -Wall -Wextra nearohba-refinement-agent21.cpp -o check
./check
```

All quantities are small exact integers; there is no floating point, numerical tolerance, sampled graph family, external solver, or unproved optimization premise. This is a finite exhaustive proof with an executable certificate generator/verifier, not a pure analytic proof of an all-k enumerative Ohba theorem.

## 4. Sharpness at k=3 and scope
For the upper bound use Agent42's graph Q_3, I_4 joined to two disjoint edges, of order 8. It is 3-chromatic. Its 3-choosability follows from the Zhu–Zhu order-(2k+2) classification (odd k), as documented in [Agent42's proof](linear-order-agent42.md). For explicit lists take T={0}, A={1,2}, B={3,4}; put T union A on one edge and T union B on the other; the four independent vertices have lists {0,a,b} for all a in A, b in B. Each edge can see at most one distinct forbidden color, so the four independent vertices must all use 0: a pair a,b misses the opposite list. Thus the list count is 4, while the ordinary count is 12. The lower exclusion above therefore gives exact least order 8, conditional only on the cited established choosability theorem for the upper witness. No minimum-order claim for k>=4. The stronger conjectural refinement-flow property at order 2k+1 remains a promising testable route, and the proof does not claim it in general.
