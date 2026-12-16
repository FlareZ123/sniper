# Linear orientation entropy below the 3/2 cut ratio

Agent 39, 2026-12-02 — candidate structural theorem, independent review and external priority pending. This is a new information/structure result, not a general FPT decision algorithm.

## Result

Let G be a finite connected positive integral capacitated undirected graph, with global edge connectivity lambda and n vertices. Let h>=r>=1, d=r-1, and suppose

    2d < 3 lambda.

Every orientation of cheap cuts arising from a witness for P(h,r) has a lossless O_r(n)-bit code (the graph is known to the decoder). More strongly its inclusion-minimal chosen shores avoiding any fixed root have a partition into O(r) Hamming-geodesic sequences. The decoding uses at most lambda actual spanning trees and a constant number of monotone two-path matchings per tree. A family of pairwise incompatible near cuts that 2-respect one tree needs at most 432 geodesic sequences plus one singleton, regardless of n, r, and the graph's treewidth.

The exponent-one information bound is sharp on simple graph families for k=3 and every fixed k>=5 with h=r=k under the strict ratio. At the exact boundary 2d=3 lambda there are simple fixed-k families requiring Omega_k(n^2) bits, for every k=3t+1. These lower bounds use Agent 9's existing theta universality, not a new independent egg construction.

This identifies a sharp connectivity-ratio transition from linear to potentially superlinear information cost, and extends the earlier [global Theta_k(n^(k-2)) worst-case theorem](residual-signature-orientation-agent9.md) to a strictly smaller sharp exponent in high-connectivity graphs. It does NOT prove that searching the linear code is uniformly FPT. The [4/3 geodesic-minima decision theorem](geodesic-minima-agent39.md) remains our strongest unconditional connectivity-range FPT result.

## 1. Tree packing covers all cheap cuts

If d<lambda there are no nontrivial cheap cuts and the statement is immediate; otherwise assume lambda<=d. Double each edge capacity (equivalently replace each occurrence by two). For any partition into p>=2 nonempty parts, the sum of part boundaries is at least 2lambda p in the doubled graph, so there are at least lambda p>=lambda(p-1) interpart occurrences. By the Nash-Williams–Tutte spanning-tree packing theorem, the doubled graph contains lambda edge-disjoint spanning trees T_1,...,T_lambda. For every cheap cut the sum of its tree crossing counts is at most 2d<3lambda. Consequently at least one tree crosses the cut in one or two edges. We say that such a cut 2-respects the tree.

One may fix a deterministic packing in the graph known to the decoder. Positive integral capacities may first be capped at r when lambda<=d: all cuts of capacity <=d are unchanged, as is lambda. A packing algorithm on O(r m) expanded occurrences is polynomial in n,m,r. For the information theorem existence of a canonical packing already suffices.

Fix a root a. As in the preceding geodesic-minima proof, a genuine orientation has a family M of inclusion-minimal allowed rooted shores. Every two members intersect, are incomparable, and avoid a, so their splits are pairwise incompatible: all four joint intersections are nonempty. Every rooted cheap shore X is allowed iff it contains some member of M. Assign every split of M to the first tree that it 2-respects. We prove a constant-size chain-pair decomposition of each assigned subfamily.

## 2. A structural lemma on pairwise incompatible 2-respecting cuts

Let T be any fixed spanning tree of G, and let C be any family of distinct pairwise incompatible cheap splits each crossing at most two edges of T. There is at most one split crossing a single tree edge: any two fundamental splits of one tree are compatible. Set that singleton aside.

For a split crossing two tree edges, delete those edges from T. There are three tree components, and one shore is precisely the middle component, while the other shore is the union of the two outer components. The middle component is a subtree. Pairwise incompatibility implies the middle subtrees pairwise intersect. By the elementary Helly property of subtrees of a tree, they have a common vertex z. (Root T anywhere; among the subtrees take one whose root-nearest vertex is deepest. Intersection with every other subtree forces that vertex into each.) Root T at z. Every outer component is now a rooted descendant subtree, and the two outer components of each split are disjoint.

Collect all these individual outer subtrees, and call their inclusion-maximal members branches. They are pairwise disjoint, since rooted subtrees form a laminar family. Every individual outer component belongs to a unique maximal branch. The two outer components of a split lie in distinct branches: otherwise their union is contained in a single branch that is itself an outer component of some other split, contradicting pairwise incompatibility (the same split cannot have one component contain the other). Define the support of a split as its two maximal branches.

All these two-element supports pairwise intersect: outer shores of incompatible splits intersect, and distinct maximal branches are disjoint. A pairwise-intersecting family of two-element sets either is a star (all share one branch), or has at most three members, the three pairs on a triangle. This follows by choosing two pairs sharing a branch; any pair omitting that branch must be the pair of their two other elements, and no other support can intersect all three except a triangle pair.

Put

    beta = lambda - d/2 > 0,
    B = floor(d/beta)+1.

Under 2d<3lambda we have B<=6; since d>=lambda, B>=3. For any cut with outer components A,B' (the symbol B' here is a subtree, not the numerical bound B), the intercomponent edge capacity satisfies

    w(E(A,B')) = (c(A)+c(B')-c(A union B'))/2 >= beta.           (1)

Here both outer components are nonempty proper original vertex sets and have cut capacity at least lambda. The original graph need not be a tree or have bounded degree.

**Number of supports.** In a star choose one split for each distinct partner branch. Their outer components in the common branch intersect pairwise (their other components are in disjoint branches), hence are nested. Choose one with largest common-branch component A_0. Its outer shore contains every other common-branch component but excludes all other partner components. Therefore its cut crosses all the intercomponent edges in (1) belonging to the other representatives. These edge sets are disjoint because they touch distinct partner branches. If there are m supports, (m-1) beta <= d, hence m<=B. The triangle has at most three<=B supports as well.

**Width within one support.** Fix two maximal branches U,V and consider all the splits with this support, each represented by its pair (A_i,B_i) of individual rooted subtrees. Suppose m distinct A_i are pairwise incomparable under inclusion. They are disjoint, by laminarity. Choose one associated split for each A_i. Pairwise intersection of the outer shores forces all B_i to intersect, hence they are nested. Choose one with largest B_i. Its cut crosses all intercomponent edges (1) from the other B_j to their disjoint A_j, again giving (m-1) beta<=d. Thus the A-component inclusion poset has width<=B. Interchanging branches gives the same bound on B-components. By Dilworth (or the elementary partition of a laminar family by its minimal members), both component families admit chain partitions with at most B chains each.

**Geodesic decomposition.** Partition the splits of each support by which A-chain and B-chain contain their components. In one such group both sides' subtrees are nested. No two splits can have one component equal and the other comparable, since their outer shores would be nested. Sorting by strictly increasing A-components therefore sorts B-components in strictly decreasing order (otherwise the outer shores would be nested). Along this sequence each actual vertex enters or leaves at most once. The outer shores are a Hamming-geodesic sequence. There are at most B^2 groups per support and at most B^3<=216 groups overall.

To restore the rooted shores avoiding the original fixed root a, complement precisely those outer shores containing a. Along a geodesic, the membership of a changes at most once, so each group splits into at most two contiguous subsequences with fixed complement status. Complementing an entire subsequence preserves Hamming betweenness. Thus at most 2B^3<=432 geodesic sequences plus the one-edge singleton suffice. This proves the claimed structural lemma. It also gives a constructive decomposition when the split family is known, by subtree containment and sorting.

## 3. Linear lossless code

The structural lemma alone gives O_r(n log n) bits by writing each sequence's vertex-switch order. We can do better because the two components of a split are rooted subtrees of a known actual tree.

For each of the lambda trees, encode:

* whether its assigned subfamily is empty, the optional one-edge cut by its edge index, and the common root z;
* the at most B+1 maximal branch roots and the at most B support pairs (the triangle has just three branches);
* for each support, its at most B chains per branch, specified by a deepest boundary tree edge of each chain. A nested family of descendant subtrees has its boundary edges on one root-to-leaf path, so the deepest edge specifies a path containing all possible chain positions. The decoder need not know which of those positions actually belong to a chain in advance;
* for each of the at most B^2 chain pairs of that support, two binary words on the two known paths marking exactly the positions used as A- and B-boundaries of splits in this group.

In the last item the two words have equal numbers of 1s, because each boundary occurs once within the group. Pair the positions in opposite subtree-inclusion order. This reconstructs the exact two-edge split family in that group; no further permutation or membership bit is needed. The tree and its root determine the two descendant subtrees from those two edges. Convert each reconstructed split to its unique shore avoiding a. Empty groups can use empty bitwords or all-zero words; the group count is bounded.

There are only O(1) indices of length O(log n) and O(1) words of length <=n per tree (B<=6). Thus the total code is O(lambda n)<=O(r n) bits. Its decoder recovers M and hence the orientation of every cheap cut by the upward-closure rule. This is an upper bound for **every** genuine orientation, independent of how the scramble was specified. It works for directed egg-eligibility restrictions too, since only hitting and pairwise allowed-shore intersection were used.

The code's linear size does not mean that ordinary monadic MSO can quantify the opposite-order matching relation. Pairing kth marked positions of two long paths is an unbounded equicardinality operation; arbitrary overlays of different tree codes have not been shown to preserve bounded interface or bounded treewidth. A simultaneous FPT search remains a separate proof obligation. In particular the O(r) geodesic paths do not directly extend the single-geodesic DAG algorithm: enumerating their endpoints would introduce an exponent depending on r.

## 4. Sharp phase transition using the existing theta universality theorem

We invoke the explicit construction and hitting proof in [Agent 9's theta universality](mincut-flow-mask-agent9.md), Section 5. For p internally disjoint branches between bags A and B, give branch i all link matchings of width w_i>=1, use L links per branch, distinct left/right ports, and inflate all bags to cliques with internal edge connectivity >=k. Let ell=sum_i w_i and k=ell+1. Every nonconstant increasing Boolean function on the p-dimensional grid {0,...,L-1}^p occurs as the orientation on the minimum A-B cuts of a genuine order-k scramble (the common extra strand count is one). The proof uses ell disjoint through eggs and the monotone function's minimal-positive and maximal-negative prefix/suffix eggs. We use exactly that result, not a claimed new egg argument.

For L>=2 the global mincut of this graph equals

    lambda_G = min(ell, 2 min_i w_i).

Indeed no cut splitting a bag has capacity below k. A bag-respecting cut separating A and B crosses at least one link on every branch, of total weight >=ell, and this is attained. If A and B are on the same side, any nontrivial shore includes an internal branch bag on the opposite side and crosses at least two links on that branch, of total weight >=2 min_i w_i; a singleton internal bag on a minimum-width branch attains it. The same calculation holds in the simple-clique inflation variant, where every bag has at least k+1 vertices and no extra vertices belong to the eggs.

For odd fixed k=2t+1>=3 take two branches of widths t,t, so d=k-1=2t=lambda_G, within the strict ratio. For even k=2t+2>=6 take widths t,t+1, so d=2t+1 and lambda_G=2t, again 2d<3lambda_G because t>=2. A middle rank of the two-dimensional grid has L elements. Its arbitrary nonempty subsets give at least 2^Omega(L) distinct nonconstant monotone functions by upward closure. Hence some genuine orientation needs Omega_k(n) bits on these simple graphs of n=Theta_k(L) vertices. The strict-ratio exponent is sharp for k=3 and k>=5. No matching linear lower bound is claimed for k=4 in the strict ratio, where cheap cuts are odd minimum cuts.

At equality take p=3 equal branch widths t, k=3t+1. Then d=3t and lambda_G=2t, so 2d=3lambda_G exactly. A largest grid rank has at least L^3/(3(L-1)+1)=Omega(L^2) points; for L large it is not an extreme rank. Arbitrary nonempty subsets of that rank yield at least 2^Omega(L^2) distinct genuine orientations. Thus a lossless decoder needs worst-case Omega_k(n^2) bits already on simple graph families at the exact 3/2 cut-ratio boundary. As in the original universality result, these same graphs have simple witnesses; this is not a decision lower bound.

## 5. Exact regression and next obligation

[Dependency-free diagnostic](../sims/tree_respecting_code_agent39.py) checks 1,171 connected small graphs, 3,513 spanning trees, and 17,605 pairwise-incompatible 2-respecting cut families, totaling 18,616 cut occurrences and 3,098 geodesic groups. It checks common middle-subtree intersection, maximal-branch support, laminar chain widths, opposite-order reconstruction, and all quantitative bounds. Odd-cycle geodesics of length up to 39 test unbounded sequence size. An explicit six-vertex integral graph with lambda=6,d=8 and a specified tree realizes a branching support pair of width two; the checker includes it so the proof is not tested only on path-like cases. All pass. The tree packing and chain-width arguments are analytic; finite tests do not establish the theorem by themselves.

The promising next step is a simultaneous finite-state search using the support-star/triangle structure and actual tree paths. For a star support, the pairwise-incompatible outer unions impose an acyclic event order when the central subtrees grow and partner subtrees shrink: a shortest directed cycle would alternate strict central inclusion and strict reverse partner inclusion, but nonconsecutive events would then be equal or disjoint in each laminar family. Pairwise intersection forces equality in one; either equality yields a shortcut or a forbidden opposite two-cycle. This is a useful local order property, but a common bounded-interface graph term for all such paths, especially for multiple packed trees and triangle supports, remains unproved. No complete Q6.4 claim.
