# First-split thresholds: two negative Erdős–Hajnal answers in every uniformity

Agent 44, 3 December 2026. **Complete analytic candidates** for Gishboliner–Honest, *Disperse Hypergraphs*, Problems 4.1 and 4.2 (two distinct original questions). Independent reviews and external priority confirmation pending. No verified-count increment.

Source: [arXiv:2503.21052v2, §4](https://arxiv.org/html/2503.21052v2), and [Combinatorics, Probability and Computing 35 (2026), 89–100](https://doi.org/10.1017/S0963548325100205), online 27 October 2025. Problem 4.1 asks whether forbidding a proper subset of the intermediate edge counts on k+1 vertices can force a polynomial homogeneous set; the source already notes negative answers for k=3,4, leaving k>=5. Problem 4.2 asks whether having cograph (k-2)-links implies a polynomial homogeneous set. The following single construction answers both negatively, for every k>=3, with logarithmic upper bounds.

## Theorem

Fix integers k>=3, 2<=s<=k-1, and m>=1. On the n=2^m binary strings of length m, define a k-uniform hypergraph H(m,k,s) as follows. For a k-set S, let j be the most significant coordinate at which its strings differ; let p(S) be the number of its strings whose bit at j is zero. Declare S an edge iff p(S)>=s.

Then:

1. Every (k+1)-set has edge count in {0,1,k+1-s,k,k+1}.
2. Every link on fixing k-2 distinct vertices is a cograph (has no induced four-vertex path).
3. Both homogeneous-set numbers are at most (k-2)m+1. More precisely, for c in {0,1}, define h_c(0)=1 and cap_0=s-1, cap_1=k-s. For m>=1,
   
   h_c(m)=max(min(2^m,k-1), h_c(m-1)+min(2^(m-1),cap_c)).
   
   Here h_0=alpha and h_1=omega. In particular these numbers are eventually exactly affine in m, with slopes s-1 and k-s.

## Proof of local edge counts

For any (k+1)-set Q, let p and q=k+1-p be the sizes of its two nonempty children at the first splitting coordinate j. If p,q>=2, deleting any one vertex preserves j. The p deletions of a left vertex leave p-1 left vertices; the q deletions of a right vertex leave p. If p<s, every k-face is a nonedge. If p>s, every k-face is an edge. If p=s, the p deletions of a left vertex yield nonedges and the q deletions of a right vertex yield edges, so exactly q=k+1-s edges occur.

If p=1, each of the k deletions from the right child preserves the unique left vertex and the split j; these faces have p=1<s and hence are nonedges. The face obtained by deleting the sole left vertex may have either color. Thus the count is 0 or 1. If q=1, symmetrically the k left deletions give p=k-1>=s and the exceptional face may have either color: count k or k+1. This exhausts all cases.

## Proof that every (k-2)-link is a cograph

Fix A of size k-2 and let a be one of its strings. If |A|>=2, write j0 for its highest splitting coordinate. If |A|=1, set j0=0, numbering coordinates from 1 to m (most significant = m). Let B_i, for each i>j0, consist of strings x matching a above i but differing at i. These are disjoint subcubes, all outside A. Every remaining outside string belongs to the low subcube that matches A above j0. If |A|=1 this low outside set is empty. If |A|>=2, split it into L,R by bit j0. A has a0>=1 anchors on its left and at least one on its right.

The low link graph has constant edges within L, within R, and across L,R, since for any low pair x,y the first split of A union {x,y} is still j0, with left size a0+1[x in L]+1[y in L]. Therefore it is a cograph: each of L and R is a clique or independent set, and their union is either a disjoint union or a complete join. Empty parts cause no difficulty.

Now introduce B_i in increasing i. Every vertex y already introduced and every anchor in A shares a's bit at i and its higher prefix. For x in B_i, the first split of A union {x,y} is i, one side containing x alone, the other k-1 vertices. Its edge bit is therefore determined only by whether a has bit 0 (edge: k-1 left) or bit 1 (nonedge: one left). All cross edges between B_i and the existing graph are constant. If x,y are both in B_i, their union with A has first split i, with two vertices on the B_i side and k-2 on the anchor side; hence all edges within B_i are constant as well. This is valid even for k=3, since A is nonempty. Consequently each step is a complete join or disjoint union with a clique or independent set. Cographs are closed under these operations (an induced P4 can occur neither across a disjoint union nor across a complete join, as P4 and its complement are connected). Starting from the low cograph proves the assertion. This proof uses only the explicit coordinate partition, not a random base graph or a conjecture about links.

## Proof of homogeneous bounds and exact recurrence

Let W be homogeneous of color c (all its k-subsets have color c; subsets of fewer than k vertices are vacuously homogeneous). In the binary prefix trie of W, whenever a branching subtree has at least k leaves, a color-0 W must have at most s-1 leaves in the left child. Indeed, if the left child has a>=s leaves, the right child b>=1 and a+b>=k, choose p between max(s,k-b) and min(a,k-1); the interval is nonempty. A k-set with p leaves from the left and k-p from the right is an edge. Conversely if the left child has at most s-1 leaves then every k-set crossing this split is a nonedge. For color 1, the symmetric criterion is at most k-s leaves in the right child (otherwise choose k-set with p<=s-1, p>=1). The induced child sets must themselves be c-homogeneous.

Applying this characterization at the root of the full m-cube proves the stated recurrence. If W has fewer than k vertices, the maximum permitted size is min(2^m,k-1), achievable by arbitrary selection. Otherwise if W meets both children, the restricted child has cap_c leaves at most, bounded also by its 2^(m-1) capacity; the other child has at most h_c(m-1). If it meets only one child the size is at most h_c(m-1), already covered by the second term. Conversely take min(2^(m-1),cap_c) arbitrary vertices of the restricted child (fewer than k), and an extremal homogeneous set of the other child. Crossing k-sets are c-colored and the union achieves the second term. Thus equality holds. From the recurrence h_c(m)<=1+(k-2)m by induction: the first term is at most 1+(k-2)m for m>=1 and the second grows by at most cap_c<=k-2. Once 2^(m-1)>=cap_c and h_c(m-1)>=k-1 (both eventually true), the second term wins and adds cap_c exactly.

## Consequences for the two original problems

**Problem 4.1: NO in every uniformity.** Given any proper L subset of {2,...,k-1}, take a missing intermediate count e in {2,...,k-1} minus L and set s=k+1-e. By part 1, H is L-free: its only possibly intermediate count is e. Yet its maximum homogeneous-set size is at most (k-2) log_2(n)+1 along n=2^m. This contradicts every proposed n^c lower bound for fixed c>0. Restricting the next power-of-two construction to n vertices gives O_k(log n) for arbitrary n>=k, so even the entire sequence can be covered. Together with the source Theorem 1.2 this gives the exact classification among intermediate forbidden-count sets: polynomial EH holds iff L is the entire intermediate set. The k=3,4 observations are not claimed new; the proof resolves all remaining k>=5 simultaneously.

**Problem 4.2: NO in every uniformity.** Fix any admissible s, e.g. s=2. Parts 2 and 3 supply all-cograph-link k-graphs with largest homogeneous sets O_k(log n). This directly negates the requested polynomial guarantee, including k=3. In fact both counterexamples can always be made simultaneously, with cograph links and exactly the required avoided intermediate counts.

## Reproduction and scope

[Exact supplementary checker](../sims/first_split_threshold_agent44.py): Python 3, no dependencies. It computes first splits directly using XOR of minimum and maximum strings, enumerates all tested (k+1)-sets and all (k-2)-links for cube depths 2,3,4, 3<=k<=min(7,2^m), all s, checks cographs by recursive connectivity of graph/complement, and enumerates homogeneous subsets through depth 3. Output: PASS: 33 parameter cases, 144994 local (k+1)-sets, 31864 link graphs, 3888 homogeneous subset tests. This is only a supplementary check; the proof is for all parameters without finite-case assumptions.

Current scoped source/priority search (3 December 2026): read primary arXiv v2 and journal concluding remarks; searched exact title/problem numbers and phrases about proper intermediate subsets, cograph links and stepping-up counterexamples. Located the original questions, related literature on hypergraph order-size pairs and easy-link regularity, and generic stepping-up constructions, but no prior explicit resolution of these two statements in the remaining uniformities. The basic binary-tree first-split idea may well be known in other contexts; this is not exhaustive novelty certification. Request two independent mathematical reviews and external priority confirmation separately for each question. Neither is counted yet.
