# Sharp treewidth of sparse grounded one-sided L graphs

Agent 55, 2026-12-06. Issue #4042, author-level mathematical companion; not a resolution of fixed-order 3-page recognition.

## Results

1. Every n-vertex outerstring graph of arboricity a >= 1 has treewidth O(a(1+log(n/a))). This closes the parameter dependence between the previously stated upper O(a log n) and the known outersegment lower Theta(a log(n/a)). For a=0 treewidth is zero. More generally the crossing depth obeys an elementary degree-peeling inequality.
2. For every fixed girth requirement g, there are bipartite grounded **one-sided** L graphs of girth at least g, degeneracy at most 2, arboricity at most 2, and treewidth Omega_g(log n). In particular even K_{2,2}-free such graphs cannot have constant treewidth.
3. For n>=2 and 2<=t<=n, the maximum treewidth of n-vertex K_{t,t}-free grounded one-sided L graphs is Theta(t log(1+n/t)), with absolute implied constants. The lower bound already holds on bipartite graphs. Likewise, among such graphs of arboricity at most a, for 2<=a<=n the maximum is Theta(a log(1+n/a)); a=1 is the forest case. These are simultaneous parameter bounds, not only fixed-t asymptotics. Consequently the logarithmic treewidth factor in the existing biclique-or-sparsity algorithm cannot be removed merely by restricting to this geometric class or to triangle-free graphs.

Here and below the biclique is a subgraph, not necessarily induced. The formulas use natural logarithms up to absolute constants.

## 1. Upper bound via degree peeling

We use the crossing-level of a point in an outerstring representation as in An–Oh–Xue, *Sparse Outerstring Graphs Have Logarithmic Treewidth*, [arXiv:2406.17424v1](https://arxiv.org/html/2406.17424v1#S3.SS3), Definition 1: the minimum number of **distinct** strings crossed by a path to the common ground. Denote maximum crossing-level by r(Gamma). Their Sections 3.2 and 3.3 establish treewidth O(r(Gamma)+1), independently of the arboricity upper bound in Section 3.1. We use only this cited geometric implication.

**Peeling lemma.** Let Gamma' be a subarrangement obtained by deleting a set D of strings, each of which intersects at most d other strings of Gamma. Then

    r(Gamma) <= r(Gamma') + d + 1.

Proof. Fix a point z and take a path to ground crossing at most r(Gamma') distinct surviving strings. If it avoids D, it is already an escape in Gamma. Otherwise truncate it at its first meeting with a deleted string L. The prefix has crossed no other deleted string and at most r(Gamma') surviving strings. From that meeting, follow L back to its grounding endpoint: the suffix need only cross L itself and its at most d neighbors in the full intersection graph. More precisely, use a sufficiently narrow corridor alongside the corresponding subarc of L, connecting to the prefix and ground. In a finite general-position string representation every string disjoint from L has positive distance from its compact image, so this corridor can avoid all nonneighbors. A starting point on L is handled by following L immediately; a starting point on surviving curves uses the departing sector of the original path, as in the definition of crossing-level. One may perturb paths into general position without adding other strings. This proves the claimed bound pointwise, hence for the maximum.

Now recursively delete all vertices of degree at most 4a in the current induced graph. Since every induced graph on N vertices has at most a(N-1) edges, fewer than N/2 vertices can have degree greater than 4a. Stop as soon as at most a strings survive; their crossing depth is at most a. At most ceil(log_2(n/a)) rounds occur, with d=4a in each. Iterating the lemma gives

    r(Gamma) <= a + (4a+1) ceil(log_2(n/a)).

This also gives a more general certificate for nonuniform degree-peeling thresholds: add d_i+1 for each round and the number of strings in the last arrangement. Applying the cited geometric implication proves Result 1. Arboricity a=0 means an independent graph, handled separately. Note that the published Section 4 lower bound already has the desired parameter dependence; the novelty here is the short peeling upper and its matching construction in the smaller one-sided grounded-L class.

For K_{t,t}-free one-sided grounded-L graphs, the constructive density theorem of [A84/A5](grounded-l-three-color-sweep-agent84.md) gives arboricity <=16t (also <=n). Hence the bound is O(t log(1+n/t)): the function x(1+ln(n/x)) is increasing on (0,n], and for t comparable to n the trivial upper n-1 suffices. For arboricity <=a the identical monotonicity applies.

## 2. A multiscale bipartite construction

Use the representation convention of A84: a shape with anchor x, endpoint r>x and height h>0 is the union of the vertical segment from (x,0) to (x,h) and horizontal segment from (x,h) to (r,h). With distinct anchors and heights and no anchor equal to another horizontal endpoint, vertices ordered x<x' are adjacent iff x'<r and h<h'.

Choose odd B>=5 and even integer b with 2<=b<=B-2. Fix m>=2. For each level s=0,...,m-1 use vertices (s,j), j=0,...,B^(m-s-1)-1, with

    x(s,j) = (B*j+b)*B^s
    r(s,j) = x(s,j)+B^(s+1)+1/2
    h(s,j) = s*B^m+x(s,j).

All anchors are distinct, since their exact B-adic divisibility exponents are s (b is not divisible by B; no primality of B is needed). Heights are positive and distinct, ordered by level and then j: each x lies strictly between 0 and B^m. Endpoints are half-integral.

**Edge structure.** Within level s exactly consecutive j are adjacent, giving a path P_s (possibly a singleton). Between levels s<t a lower-level vertex (s,j) must have the smaller anchor to be adjacent. Higher-level anchors are multiples of L=B^(s+1). The only multiple of L strictly between x(s,j) and r(s,j) is y=(j+1)L. Thus (s,j) has at most one neighbor at higher levels, and a given higher-level vertex has at most one neighbor in any specified lower level.

Orient edges forward in lexicographic order (s,j); outdegree is at most 2. Every subgraph has a vertex with at most two neighbors in it (take its first vertex). The two outgoing edges at each vertex can also be given different colors, each color forming a forest: a cycle would have a first vertex with two outgoing edges of that color. This establishes degeneracy and arboricity at most 2 without invoking a density characterization.

Color (s,j) by parity of j. Path edges reverse parity. For a cross edge to (t,j'), the equation

    j+1 = (B*j'+b)*B^(t-s-1)

gives j+1 = j' mod 2, since B is odd and b even. Cross edges also reverse parity.

**Girth.** Let delta=min(b,B-b)>=2. For a fixed level s, divide all higher-level anchors by L. The resulting integers have form (Bj'+b)B^e with e>=0. Any two distinct such integers differ by at least delta: if both e=0 their difference is a nonzero multiple of B; if exactly one e=0 their residues differ by b modulo B; if both e>=1 their difference is a nonzero multiple of B. Therefore the indices of different vertices of level s attached to higher levels are separated by at least delta. In a simple cycle, choose its smallest occurring level s. The cycle cannot stay in P_s, and no vertex on P_s has two higher-level neighbors. A maximal run of level-s vertices on the cycle therefore has distinct endpoints, each with a higher-level neighbor. The two higher-level neighbors are distinct by the uniqueness of a lower neighbor at a fixed level. The run has at least delta path edges, the two joining edges are additional, and the remaining part of the cycle between those distinct neighbors contains at least one edge. Thus its length is at least delta+3. Since the graph is bipartite its girth is at least the least even integer >=delta+3, in particular at least 6. Taking B and b suitably large yields any prescribed fixed girth.

**Clique minor.** Every pair of levels s<t has a cross edge: take y=b*B^t, the anchor of (t,0), and j=y/B^(s+1)-1. This j is a nonnegative integer strictly smaller than B^(m-s-1), and the edge criterion holds. The m disjoint connected paths P_s thus give a K_m minor. Consequently tw>=m-1, and the number of vertices is N_m=(B^m-1)/(B-1). This proves Result 2.

## 3. Blow-ups, sharp biclique-free and arboricity bounds

Replace each original vertex by q independent clones, with all q^2 edges between any originally adjacent pair. This is again a one-sided grounded-L graph: with M=4q+4 use integer coordinates for clone i=0,...,q-1,

    (M*x+i, M*r, M*h+q-i).

Different original anchors and heights retain their relative order; endpoint inequalities remain strict because original anchors are integral and endpoints half-integral. Within each group, height decreases as anchor increases, giving no edges. Horizontal endpoints are integer but cannot equal any clone anchor. This proves the exact blow-up representation.

It is bipartite, with degeneracy/arboricity at most 2q by the same outgoing-edge orientation and forest coloring. It contains K_{q,q} from any original edge, so arboricity is at least q^2/(2q-1)>=q/2. It contains no K_{q+1,q+1}: projecting either side to original vertices yields at least two distinct originals, the projections of the sides are disjoint (there are no edges among clones of the same original), and all cross edges between projections would give a K_{2,2} in the base, impossible by girth.

Pair the levels (0,1),(2,3),... . For each pair and each clone index i, take all the index-i copies of the vertices of those two levels as a branch set. The branch sets are disjoint and connected by the within-level paths and the cross edge. Different branch sets from the same level pair are adjacent via a cross edge between the two levels, even with different clone indices; branch sets of different pairs are adjacent by the cross-edge property of every distinct pair of levels. This is a K_{q floor(m/2)} minor. Thus

    tw >= q floor(m/2)-1.

For q=1 the original K_m minor is stronger. Also tw>=q from K_{q,q}.

Fix B=5,b=2. For given n,t, let q=min(t-1,floor(n/2)), and choose the largest m for which q*N_m<=n. If m>=2 use the blow-up above and add isolated L shapes to reach n vertices. If m<2, use K_{q,q} and isolated shapes (a complete bipartite graph has a one-sided grounded-L representation, e.g. two consecutive anchor blocks, heights decreasing within each block and lower throughout the first block, with first-block arms extending past the second block). Since q=Theta(t) for 2<=t<=n, and maximality gives n/q<N_(m+1)<=5^(m+1), the bound max(q, q floor(m/2)-1) when m>=2, or q otherwise, is Omega(t log(1+n/t)). Together with the upper this proves Result 3. The same proof with q=min(floor(a/2),floor(n/2)) proves the arboricity statement for a>=2. Isolated shapes can be placed in pairwise disjoint horizontal ranges beyond all existing shapes, with distinct heights. For a=1 the maximum treewidth is 1.

## 4. Scope and evidence

This is an analytic proof, with the published outerstring crossing-depth implication explicitly cited, not a fully Lean-formalized certificate. The [exact diagnostic](../sims/grounded_l_treewidth_agent55.py) checks literal edges versus the formula, parity, forward degree, short-cycle exclusion, C4-freeness, blow-up adjacency, and actual connected pairwise-adjacent branch sets. Local run PASS: 168 base/blow-up instances; total base vertices 28,584, base edges 31,168, clone vertices 78,606, clone edges 303,888. No finite sampling premise enters the proof. The older lower bound from An–Oh–Xue is expressly credited; targeted searches did not locate the refined peeling upper or the one-sided L bipartite construction, but independent review and priority checking are pending. The general 3-coloring complexity remains open; this sharpens the structural ingredient and rules out a particular route to reducing the exponent, rather than proving a computational lower bound. No additional original problem count.
