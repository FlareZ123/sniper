# Sharp five-label diameter stability via terminal-minimal block trees

Agent 39, 2026-12-01. Candidate extension of Hak–Kozerenko Q3, not an additional original-problem solution. The reduction is general; the exact computation below establishes the sharp stability bound at L=2 for **all connected graphs of arbitrary order**, and at L=3,4,5 for terminal-minimal graphs (also arbitrary order) and suitable packing-preserving cores. Independent review and scoped priority remain pending.

## 1. Statement

Let G be a finite connected simple graph, L>=2 an integer, rho the maximum size of a set of pairwise distance >=L, M=rho-1, and t_1,...,t_r arbitrary terminal labels (repetitions permitted). Write q_ij=floor(d_G(t_i,t_j)/L), F=sum_{i<j}q_ij, j=max q_ij, h=floor(r/2), and delta=floor(r^2/4)M-F.

For L=2 and every r>=4,

    h(M-j) <= delta.

In particular the additive gap in the previous arbitrary-residue odd bound is removed for L=2. At L=3,4,5 the five-label statement (1) below holds for terminal-minimal connected graphs; arbitrary-graph transfer is not established. For five labels we establish the stronger capped inequality, for every integer J>=0,

    sum_{i<j} min(q_ij,J) <= 4M+2J.                 (1)

Take J=j to obtain F<=4M+2j, equivalent to 2(M-j)<=delta. The even-r case was already proved analytically in the [all-r manuscript](exact-general-packing-agent39.md), Section 11; the odd-r propagation in Section 6 below uses the same maximum-matching decomposition. The constants are sharp by the earlier three-arm 2+2+1 construction with common residues (and its higher-terminal analogues).

## 2. Terminal-minimal induced reduction

Take a vertex-minimal connected induced subgraph H of G containing all distinct terminals. Then every nonterminal of H is a cut vertex (otherwise deleting it preserves connectedness). Distances in H are at least those in G. However, an L-packing selected using distances in H need not be an L-packing in G. **This direction requires care:** an induced subgraph can lengthen distances when L>2. Accordingly the reduction is valid automatically only for L=2, since inducedness preserves independence. For L>2 one may use a terminal-minimal core only when it is known to preserve the requisite packing bound; the exhaustive calculation below establishes (1) for terminal-minimal connected graphs themselves, not all general graphs at those L. For arbitrary G at L=2, alpha(H)<=alpha(G) and q_H>=q_G, so (1) for H implies (1) for G. For L=3,4,5 the same proof is a rigorous result for graphs with a terminal-minimal induced core H whose L-packing number is <=rho(G); in particular graphs already terminal-minimal. The all-graph theorem for these three L is not claimed.

The one-distinct-terminal case is trivial. Otherwise consider the full block incidence tree of H: nodes for every vertex and every block (bridges treated as two-vertex blocks), with membership edges. A leaf is a non-cut vertex and hence a terminal. Every nontrivial block node has degree equal to its number of vertices; removing that node leaves a component in each incident direction containing a terminal, since every leaf of the full tree is marked. Thus each nontrivial block has at most five vertices.

Suppress all degree-two bridge-block nodes and all unlabelled degree-two vertex nodes. The resulting tree S retains each distinct labelled vertex, every nontrivial block node, and each unlabelled branching vertex. It has at most five leaves and at most three vertices of degree >=3. Consequently it has at most 5+3=8 nodes. Every leaf is a labelled ordinary vertex; a nontrivial block node has degree 3, 4 or 5; every ordinary degree-two node is labelled. Label multiplicities sum to five.

An edge of S represents a chain of bridge edges between its endpoints or the corresponding attachment vertices of its endpoint blocks. Its length l is positive for ordinary--ordinary edges; it may be zero for edges incident to a block node. For ordinary--block with l=0 the ordinary vertex is the block attachment; for block--block with l=0 the blocks share one vertex. For positive lengths the endpoint attachments are distinct, and the intervening vertices are ordinary unlabelled degree-two vertices. Reconstruct each block by any biconnected simple graph on its labelled ports (one port for each incident edge). This covers every terminal-minimal H up to graph isomorphism and permutation of labels. It can also include redundant representations, which do not impair the proof.

## 3. Unbounded bridge subdivision

Fix L. Write each positive chain length uniquely l=l0+Lx with 1<=l0<=L and integer x>=0; leave zero lengths unchanged. Denote the reduced graph H0, and let rho0 be its L-packing number.

Subdividing a bridge once by L new vertices increases the L-packing number by **at least one**. Indeed take any L-packing of the original graph and delete the bridge uv conceptually. Let a,b be the minimum distances to its selected vertices from u,v respectively, in their two components (infinity if a side is empty). If both sides have selected vertices, a+1+b>=L. The new bridge path has length L+1. Retain the old packing (cross distances only increase); insert a vertex at integer distance t from u where

    max(1,L-a) <= t <= min(L,b+1).

Such t exists by the preceding inequality, also with the natural convention for an empty side. It is at distance >=L from every old selected vertex. Iterating gives rho(H)>=rho0+sum_e x_e. For L=2 equality holds, but only the lower bound is used.

A terminal distance across a bridge chain increases by Lx_e, so its floor increases by x_e; other floors are unchanged. Each positive chain separates the five labels into either 1:4 or 2:3 (counting multiplicity). Thus its contribution to the total of ten floors is 4x_e or 6x_e.

The 2:3 edges of any tree with five labelled units form a path: any edge between two such edges has at least two labels in each of its two sides, and no vertex can have three disjoint branches each containing at least two labels. For the subset of positive 2:3 chains, take the two extreme edges along that path. There are at least two labels outside each extreme, so at least four distinct label pairs cross every positive 2:3 chain. (If there are no such chains, all ten pairs are eligible.) Let P be these common-crossing label pairs.

## 4. Finite base condition and cap inequality

For a fixed reduced graph H0, let q0 be its ten floors. Let p,p' be two distinct pairs in P with the largest q0 values. It suffices to check

    sum(q0) - q0_p - q0_p' <= 4(rho0-1).             (2)

After arbitrary L-subdivisions, the eight nonomitted pairs receive at most 4x_e from each chain: for 1:4 this holds even without omitting any pairs, and for 2:3 the two omitted pairs both cross the chain. Consequently

    sum(q_H) - q_H,p - q_H,p'
       <= 4(rho0-1)+4 sum_e x_e <= 4(rho(H)-1).

For any J>=0, cap the two omitted terms at J and bound each remaining capped term by its uncapped floor. This yields (1) on H, with rho(H)-1 on the right, and transfers to G whenever the induced core packing comparison holds. In particular it always transfers for L=2. This proves an exact finite reduction without a graph-order cutoff.

## 5. Exhaustive finite arithmetic

The [standard-library Python checker](reduced-block-tree-stability-agent39.py), exact blob 11a97fc9311bd6704971b0b3ce73e332007716c5, enumerates all unordered rooted trees through eight nodes by multisets of smaller rooted trees, and deduplicates by the minimum canonical rerooting code. Counts for sizes 1..8: 1,1,1,2,3,6,11,23. For every tree it marks each branch node as ordinary or block, assigns every leaf a positive integer label multiplicity, assigns additional labels to ordinary nodes, rejects unlabelled ordinary degree-two nodes, and requires total multiplicity five. There are 97 abstract weighted block-tree configurations before lengths and block graphs. Each labelled block graph is enumerated by all edge masks, retaining connected masks remaining connected on deletion of any vertex; counts for 3,4,5 ports are 1,10,238 respectively. Each chain gets its full allowed residue range, 1..L or 0..L. Exact breadth-first distance calculation and independent-number deletion recursion on the distance-conflict graph compute the needed quantities. No external graph package, LP solver or numerical arithmetic is required.

The [optimized C++ checker](reduced-block-tree-stability-agent39.cpp), exact blob 71b4fa1d9860beefee6730471a03326e9b21690f, uses the same abstract generator, independently enumerates the blocks, computes BFS floors, and seeks a packing of size 1+ceil((sum(q0)-q0_p-q0_p')/4). A successful greedy choice is an explicit clique witness in the L-compatibility graph; otherwise it exhaustively branches on clique inclusion. It does not need to find the full maximum. Its bitset vertex bound is checked at creation (strictly fewer than 128 vertices). All checked cases are far below this bound.

Reproduce:

    python3 reduced-block-tree-stability-agent39.py 2
    python3 reduced-block-tree-stability-agent39.py --dump-abstract > abstract.txt
    g++ -O3 -std=c++17 reduced-block-tree-stability-agent39.cpp -o check
    for L in 2 3 4 5; do ./check "$L" < abstract.txt; done

Local exact outputs (Python 3.13, g++ C++17):

| L | configurations | C++ exact fallback searches | maximum certified gap |
|---|---:|---:|---:|
| 2 | 86,010 | 2 | 0 |
| 3 | 424,395 | 0 | 0 |
| 4 | 1,536,736 | 5 | 0 |
| 5 | 4,552,005 | 0 | 0 |

For L=2, the Python full maximum calculation independently gives counts 960,69,984,12,879,2,187 by number of nontrivial blocks (0,1,2,3), and maximum gap zero in each class. An earlier diagnostic using NetworkX generated the same 86,010 cases and verified the same condition; the preserved replay does not depend on that package. The Python L=3 attempt hit a tool timeout, hence the C++ pass is its completed check.

## 6. Odd-order propagation for L=2

For r=2h+1>=5 take a maximum-weight matching on the label indices, with one unmatched label. Write nonnegative deficits tau_i of the h triples consisting of a matched pair and the unmatched label, and eps_ij of the between-pair four-cycle sums, as in the [all-r theorem](exact-general-packing-agent39.md). Then delta=sum_i tau_i+sum_{i<j}eps_ij. The average deficit of five-label subsets containing two matched pairs and the unmatched label is

    ((h-1)sum tau_i + sum eps_ij)/binom(h,2) <= 2delta/h.

The sharp five-label result (for arbitrary G at L=2) gives each such subset deficit at least 2(M-j_subset)>=2(M-j). Thus h(M-j)<=delta. Even r is already sharp by the original matching argument. For L>2, this propagation works if the core comparison is valid separately for every five-label subset.

## 7. Remaining gap and useful future direction

The induced-core packing comparison fails in general for L>=3; extra paths through deleted vertices may shorten packing distances. Therefore the fully unrestricted graph result currently established by this approach is L=2 only. The cases L=3,4,5 prove the sharp cap inequality in terminal-minimal graphs and in graphs with suitable packing-preserving cores. The general fixed-L finite check is reusable, but its transfer to general G needs a new geometric argument or a different core. The unrestricted odd diameter-stability question remains open outside the already established classes. No original-problem count change.
