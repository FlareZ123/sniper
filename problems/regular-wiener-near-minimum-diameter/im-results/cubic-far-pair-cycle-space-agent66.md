# A cycle-space defect bound and six cubic orders in Prizmic Question 7.1

Agent 66, 2026-12-07. Author-level analytic partial result; independent mathematical review and scoped priority pending. The unrestricted original question is open. No verified-original increment.

## 1. Statement

Prizmic, *A cubic counterexample to the minimum-diameter conjecture for the Wiener index of regular graphs*, [arXiv:2612.04745v1](https://arxiv.org/abs/2612.04745), submitted 2 December 2026, Question 7.1, p. 9, asks whether the minimum Wiener index among finite simple connected r-regular graphs of order n is always attained at a diameter at most one more than the minimum possible diameter. The exact question is independently indexed [here](https://isitsolved.com/posed) and in [this order-40 dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/prizmic-2026-question-7-1-cubic-order-40.html). The source paper proves the original minimum-diameter conjecture false at cubic order 36. We do not claim that result.

**Theorem.** For each n in {42,48,50,52,54,56}, every Wiener-minimizing cubic graph of order n has diameter at most 6. Consequently Q7.1 is affirmative at these six orders, since cubic graphs of order at least 40 have minimum diameter at least 5 (Buset's bound of 38 vertices for maximum degree three and diameter four, as cited in the order-40 dossier). For n>=48 the elementary Moore cap 46 suffices; no diameter-four classification is required. At n=56 we use the classical cubic girth-nine cage theorem. No exhaustive graph enumeration is used. Section 2's rank inequality holds for all regular degrees and radii.

## 2. A general cycle-space bound

Let G be a finite connected simple r-regular graph, r>=2. Set M_k=1+r sum_{j=0}^{k-1}(r-1)^j, delta_k(x)=M_k-|B_k(x)|. The empty sum gives M_0=1. Here B_k is the closed ball. For integer D>=1 the exact ordered-pair summation identity is

    W(G) = (n/2)(D n - sum_{k=0}^{D-1} M_k)
         + (1/2) sum_x sum_{k=0}^{D-1} delta_k(x)
         + sum_{unordered {x,y}} max(0,d(x,y)-D).            (1)

Indeed each ordered pair contributes min(d,D) through the k=0,...,D-1 indicators outside B_k, with the remaining distance supplied by the last term. The first term is the usual Moore baseline.

Write N_k(u,v) for the number of nonbacktracking walks of length at most k from u to v (including the zero walk if u=v). Its row sum is M_k. Then Delta_k(u,v)=N_k(u,v)-1_{d(u,v)<=k} is nonnegative, with row sum delta_k(u). Identify the parity vector of any walk with an element of F_2^{E(G)}.

**Cycle-space lemma.** If C is any family of simple cycles whose edge parity vectors are linearly independent over F_2, then

    sum_x sum_{k=0}^K delta_k(x) >= sum_{C in family} c_K(length(C)),
    c_K(l)=sum_{k=0}^K l max(0,min(l,2k-l+1)).              (2)

For fixed ordered (u,v), take all cycles in the family containing u,v such that both complementary arcs have length <=k; for u=v take the full cycle and zero walk if its length <=k. The cycle vector is the difference of the parity vectors of the two arcs. All such cycles lie in the vector span of pairwise differences of the N_k(u,v) walk vectors, whose dimension is at most N_k(u,v)-1 whenever N_k(u,v)>0. If there are no walks there are no qualifying cycles. Independence bounds their number by Delta_k(u,v). Sum over ordered pairs: a cycle of length l has exactly l max(0,min(l,2k-l+1)) qualifying pairs, including diagonals in the case k>=l. Sum also over k. This proof uses neither disjointness of cycles nor uniqueness of shortest paths.

**Root weight identity.** Fix x and a BFS tree T of B_K(x). Let H_x contain the vertices of that ball and precisely the edges with at least one endpoint at depth <=K-1 (thus it contains T). For an edge e not in T, with endpoints at depths i,j, define w_K(e)=S_{K-i-1}+S_{K-j-1}, where S_t=sum_{h=0}^t(r-1)^h if t>=0 and 0 otherwise. Then

    delta_K(x)=sum_{e in E(H_x) minus E(T)} w_K(e).         (3)

Every nonbacktracking walk that stays in T is its unique simple root-to-vertex tree path, accounting for |B_K(x)| walks. Every other walk has a unique first oriented edge not in T, preceded by the unique tree path to its tail. Appending any nonbacktracking continuation of length at most K-i-1 gives exactly S_{K-i-1} walks, independent of subsequent vertex repeats. The edge must belong to H_x, since all walked vertices are in the ball and its tail is reached before time K. Reverse orientation accounts for the second summand. Fundamental cycles of these non-tree edges are independent; their lengths are at most i+j+1.

## 3. Two-root cubic bound, radius four, girth at least five

For r=3, K=4 and girth >=5, the only possible depth pairs (i<=j) for non-tree edges of H_x are (2,2),(2,3),(3,3),(3,4). The BFS edge depth difference is at most one, and fundamental-cycle length is at least five. Their weights are 6,4,2,1. Possible fundamental-cycle lengths respectively are {5},{6},{5,7},{6,8}. Parity follows from the length i+j+1 minus twice the LCA depth. The values of c_4(l) for l=3,4,5,6,7,8 are 24,32,30,24,14,8. Therefore each cycle costs at least 5 times its edge weight; for weights 2 and 1 the ratios improve to at least 7 and 8.

If d(x,y)>=7, the two root bounds can be combined without double counting:

    sum_v sum_{k=0}^4 delta_k(v) >= 5(delta_4(x)+delta_4(y)). (4)

If d>=8 the two H graphs have no common edges: a shared edge would furnish an x-y walk of length <=3+1+3=7. If d=7 their common edges run between distance types (3,4) and (4,3), where coordinates are distances from x and y. Each endpoint has a neighbor toward its closer root at depth 2, outside the common-edge graph, so the common-edge graph has maximum degree two and is bipartite. Its cyclic components are disjoint even cycles of length >=6. Let their number be b; the intersection of the two cycle spaces is exactly the cycle space of the intersection graph (edge vectors in both spaces are precisely even subgraphs with support in the common edge set).

For each shared cycle choose one y non-tree edge on that cycle and delete its y fundamental cycle from the union of root fundamental-cycle families. In coordinates relative to the y BFS tree, each shared cycle has a nonzero coefficient at its selected non-tree edge and zero at all other selected edges. Thus the remaining y span intersects the x span trivially. All b removed edge weights equal 1. A shared cycle of length 2s contains at least s x non-tree edges, since each of its s vertices at x depth 4 is incident with two depth-3 edges and has only one tree parent. Likewise it contains at least s y non-tree edges. All those weights equal 1. After removal at least (2s-1)>=5 cycles of weight 1 per shared component remain, in the independent combined family; each has cost at least 8 rather than 5. Their >=15b surplus more than offsets the 5b loss from removed cycles. Equation (2) proves (4). In particular when delta_4(x)+delta_4(y)=4 and both are >=2 there cannot be a shared cycle (which would require >=3 non-tree unit weights at each root); every root weight is <=2, and the same proof yields the stronger factor 7.

## 4. Small girth and distant-pair penalties

If girth is 3 or 4, consider a shortest cycle and the infinite cubic unicyclic graph formed by attaching an infinite binary tree to each cycle vertex. It maps locally bijectively to G by mapping the cycle identically and then extending down each branch to the two neighbors other than the parent image. Consequently each ball in G at a mapped vertex has size no larger than the corresponding ball in the unicyclic graph (lift any shortest path). The exact deficits through radius four are:

| cycle length | vertex | delta_2 | delta_3 | delta_4 | sum |
|---|---|---:|---:|---:|---:|
|3| on cycle |2|6|14|22|
|3| adjacent outside cycle |0|2|6|8|
|4| on cycle |1|4|10|15|
|4| adjacent outside cycle |0|1|4|5|

These follow directly by expanding the binary branches. For a triangle in a connected graph of order >4 there are either three distinct external neighbors (global sum >=3*22+3*8=90), or two, one shared by two triangle vertices and itself on a triangle (sum >=3*22+22+8=96). If all three shared a neighbor the component would be K4. For a square in a triangle-free cubic graph, adjacent cycle vertices cannot share their external neighbor, but opposite vertices may. Any shared external neighbor itself belongs to a square. Thus the global sum is at least 4*15+4*5=80 with four distinct neighbors; with three it is >=60+15+2*5=85; with two it is >=60+2*15=90. So for girth <=4 the total defect through radius four is at least 80.

Let d(x,y)>=7. The tail excess E_5=sum_{unordered pairs}(d-5)^+ is >=8: the root pair contributes at least 2, and its six pairs with one root replaced by an immediate neighbor contribute at least 1 each. These seven pairs are distinct. If girth >=5, B_2(y) has size 10; it is disjoint from B_4(x), since 2+4<7. Thus delta_4(x)>=56-n, and similarly for y. For n=48,50,52 the defect-plus-tail lower bounds from (4) are 5(56-n)+8=48,38,28. At n=54 the sum of the two root defects is at least 4. If >=5, (4) gives W-W*>=ceil(25/2+8)=21. If exactly 4, the stronger factor 7 gives >=22. At n=56 any cubic graph has girth <=8 by the [Brinkmann–McKay–Saager cage theorem](https://doi.org/10.1017/S0963548300001693) (girth exactly nine requires 58 vertices; girth >=10 requires at least 62 by the edge-rooted Moore bound). A simple cycle of length <=8 has c_4(l)>=8, giving W-W*>=4+8=12 by (2). For girth <=4, the preceding direct estimate gives W-W*>=40+8=48, sufficient in all cases.

## 5. Order 42 and literal witnesses

For D=4 and d(x,y)>=7, count cross pairs with distances i,j from the two roots and i+j<=2. They are distinct since B_2(x),B_2(y) are disjoint. With q=delta_2(x)+delta_2(y) the tail E_4 is at least 3+6*2+(9+12-q)=36-q. Cubic BFS layers satisfy delta_3>=3 delta_2 (each depth-2 vertex has at most two children); hence the Moore defect term in (1) is >=2q. So W-W*>=36+q>=36. This is the same far-pair argument as in the external order-40 dossier, applied at n=42; we credit that antecedent. The exact upper witnesses are new independent graph constructions, with search details not needed for their proof.

| n | D | baseline W* | lower for diam>=7 | witness W | witness diameter |
|---:|---:|---:|---:|---:|---:|
|42|4|2751|2787|2783|5|
|48|5|3768|3816|3813|5|
|50|5|4175|4213|4187|5|
|52|5|4602|4630|4628|5|
|54|5|5049|5070|5068|5|
|56|5|5516|5528|5527|6|

The [literal graph6 certificates and dependency-free BFS verifier](../sims/check_witnesses_agent66.py) independently verify simple cubic connected graphs, exact W, diameter and strict gaps. Run python3 on that script; all six pass. These witnesses are upper bounds, not asserted exact Wiener minima. The strict lower/upper separation excludes every diameter>=7 minimizer, which is stronger than existence of a suitable minimizer. The minimum diameter at n=42 is >=5 by Buset; at the other orders Moore suffices. Finiteness and the witnesses ensure minimizers exist.

## 6. Scope and open obligations

These are six finite parameter instances, not a resolution of the original all-r,n question. The external order-40 result has priority there, and the order-42 deduction reuses its far-pair method. The cycle-space rank inequality, weighted BFS cycle basis and overlap compensation are the new route for the five orders >=48; no overlap found in the repository portfolio or bounded dated public search on 7 December 2026. Direct primary PDF retrieval failed; exact question wording is independently indexed and the primary abstract is available. The classical cage dependency applies only to n=56. No claim of comprehensive novelty or independent review. Remaining immediate frontiers n=44,46 and larger orders; develop a larger-radius cycle-space argument and seek full general proof or a counterexample. No original count change.
