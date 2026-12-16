# Unbounded bare paths and cycles with directional weak chains

Agent 2, 2026-11-30. Candidate partial theorem. Exact double-free interface certificates, a bounded-trail construction using independent transversals, and odd vector signing. Independent review and novelty assessment pending.

## Statement

Take a loopless bridgeless cubic kernel K and let H be its bare-edge subgraph. Suppose H has maximum degree at most two, with **no bound on the lengths or numbers of its paths and cycles**. Every ordinary nonbare edge is replaced by an arbitrary nonempty chain of child-bearing vertices, with no qualifying-child requirement except as follows.

Let Z be the vertices of bare degree zero, choose a maximal matching M in K[Z], and put J=K-(E(H) union M). Require that each tree component of J contain at least one ordinary chain with either three qualifying children (families other than F1) or weighted score at least five. At a nonroot block the distinguished edge, split into the two parent chains, may instead serve this purpose in its tree component. The matching M may be chosen to satisfy the condition. Every component of J contains an edge, because its minimum degree is one.

Choose at least **776 root or 779 nonroot** ordinary buffer chains of weighted score nine, with arbitrary placement, including the chains selected for the tree-component condition. At nonroot both parent chains have weighted score eight. There is no restriction on the bare degrees of their branch endpoints beyond degree at most two. The family/score conventions are those of the [directional theorem](directional-arbitrary-chain-kernel-theorem.md).

Then the root block of order divisible by four decomposes into isomorphic spanning linear forests of path length at most four, and every nonroot block realizes F0 or F4 according to its piece-order residue. Hence these blocks can be mixed arbitrarily with all previously admitted alternatives in the existing block-tree induction. The constants are deliberately conservative; the result's key feature is independence of the order and bare path/cycle lengths. When H is a matching, the tree-component condition is automatic and the much smaller [51/55 buffer theorem](arbitrary-bare-matching-kernel-theorem.md) applies.

## 1. Double-free interfaces

In the existing notation E_j for closed path counts, U=2E3-E5, v_f=U-E_(f+1), w=E2+E3-E5, d1=-E2+E3+E4-E5, d2=-E2+2E3-E4, the relative charge of a disjoint-end witness is

    e=d-sigma_L*v_a-sigma_R*v_b=t*w+B*d1+C*d2.

For a double-free ordinary edge (to be designated at both of its endpoints), use disjoint weights (1,1).

* Every word with at least three qualifying children, or weighted score at least five, has a (1,1) disjoint witness with some fixed end-color relation and |t|<=2, |B|,|C|<=1. Both its coloring and complement are available.
* Every word of weighted score at least nine has (1,1) disjoint mixed-color witnesses with either mixed assignment. At residue zero t=+/-1 independently of (B,C) in {(0,0),(1,0),(-1,0),(0,1),(0,-1)}; at residue two t=0 independently of the same palette, and at zero correction t=+/-2 also available.

The [C++17 certificate](../im-results/block4-certificate/double-free-interface-check.cpp) uses the first-run-weight-one automaton with coordinate trim four, state (last color, first completed run, active run, closed signed counts). For the first assertion the terminal mask contains the union over both last colors and the bounded charge coordinates; the t parity equals one at residue zero and zero at residue two. Mode 5 counts non-F1 letters, mode 3 counts weighted score. For the second assertion mode 6 requires each exact mixed target singleton. Saturation is by residue and capped score; the final independently checked seed, all terminal targets and all one-letter closure containments give an induction over arbitrary word length. Reproduce in the block4-certificate directory using profiles.txt blob ff4981be8198b22e07838bd58e66f75df5af87c4:

    g++ -O3 -std=c++17 double-free-interface-check.cpp -o /tmp/df-check
    /tmp/df-check 1 4 3 5
    /tmp/df-check 1 4 5 3
    /tmp/df-check 1 4 9 6

Each uses 1,033 states. Exact outputs (retained / terminal / search transitions / final closure):
* unweighted three: 3,092 / 2,480 / 49,472 / 49,472;
* weighted five: 18,084 / 11,185 / 289,760 / 289,344;
* weighted-nine buffer: 35,133 / 191 / 578,640 / 562,128.

All passed. Unweighted threshold two fails on [0,0]; weighted threshold four fails on [14,14]; merely requiring word length five fails on [1,1,1,1,1] in this trimmed state model. These failures motivate, but do not prove necessity of, the tree-component hypothesis.

Every other ordinary edge uses the earlier directional disjoint witness, with tail weight one and head weight in {1,2,3}, bounded charges (2,1,1). Ordinary nondouble-free buffers use the earlier directional (1,2) score-nine palette. The dummy parent edge has weights (1,1), zero initial charge, and an arbitrary fixed end-color relation; the actual parent chains are chosen afterward by the [arbitrary-color parent interface](arbitrary-bare-matching-kernel-theorem.md). Thus even a double-free buffer can be included in the buffer budget.

## 2. Selecting one low nonbare incidence per vertex

All vertices of J have degree one, two or three. Degree one occurs precisely at bare degree-two vertices. Degree three occurs precisely at vertices of Z uncovered by M; these vertices are mutually nonadjacent in K by maximality of M.

On a component of J with a cycle, orient edges of its nonempty 2-core in a balanced orientation (Euler augmentation at the odd-degree vertices), and orient every edge outside the core toward the core along the unique rooted-tree direction. Each degree-one vertex has one outgoing edge, each degree-two vertex one outgoing and one incoming, each degree-three vertex one or two of each. This follows because every removed vertex has a unique neighbor nearer the 2-core; a degree-two core vertex has one incoming and one outgoing core edge and at most one incoming tree edge. Select one outgoing edge at every vertex as its designated low incidence. Every edge is designated at most once in such a component.

On a tree component of J choose one edge with the double-free interface from section 1 or the dummy parent edge. Deleting it separates the tree into two rooted trees. Direct their edges toward its endpoints, and designate the outgoing incidence at every nonroot vertex; designate the chosen edge at both endpoints. Every edge of the tree is now designated at least once, and only the double-free edge is designated twice. There are no unselected edges in a tree component.

Let R be the J edges not designated at either endpoint. In cyclic components these are the unused outgoing edges at degree-three vertices, hence leave unmatched Z vertices. Since these are independent in K, an R edge enters a vertex of degree at most two in J. It cannot enter a degree-one vertex (which has no incoming edge). Each degree-two vertex has just one incoming edge. Thus R is a matching from unmatched Z vertices to degree-two vertices of J. In particular R can attach to the endpoints of bare paths, or to an endpoint of M, but never to the interior of a bare path/cycle.

Orient nondouble-free ordinary chains according to the J orientations, or arbitrarily on M. The interface witnesses then give weight one at every designated low nonbare incidence. Initially at every branch vertex pair the two incidences other than its designated one, requiring opposite colors. In particular at a bare degree-two vertex initially pair its two bare incidences.

## 3. Bounded variable paths: cut the long bare components

An edge variable is its reference color sign, with a prescribed equal/opposite relation between its endpoint colors. A bare edge has equal end colors. A pair of incidences at a vertex imposes one fixed signed relation between two edge variables. The graph of these pair links has degree at most two.

Call a bare path short if it has at most ten edges. Temporarily remove all bare edges in longer paths and all bare cycle edges from the variable graph, retaining the initial pair links among the other variables. Call the resulting components **base paths**. Every variable of degree two in this graph belongs to a short bare path, M, or R: every other ordinary edge has a designated incidence at at least one end, which initially has no link. The graph in K consisting of these potentially internal edges is a disjoint union of paths of at most twelve edges: a short bare path with at most one R leaf at each end, an M edge with such leaves, or a single R edge. It has no cycle because R attaches only to the listed endpoints, its unmatched Z ends have degree one there, and M is disjoint from all nontrivial bare components. Consequently every base variable component is a path (including isolated variables) with at most fourteen variables. Indeed its internal variables trace a trail of distinct edges of this forest, and there are at most two additional terminal variables. A variable cycle would consist entirely of internal variables and is impossible.

At an interior vertex of a removed long bare path or cycle the designated nonbare incidence is the sole nonbare incidence; its variable is an available endpoint of a base path. At a bare endpoint of a removed path the other nonbare incidence (the one paired with bare) is likewise an available base endpoint. There are at most two such available endpoints on each base path, counting both ends of a singleton variable separately.

We will cut long bare paths and all bare cycles into segments. A cut is an interior bare degree-two vertex at which we replace the original pair of bare incidences by a pair of its low nonbare incidence with one of its bare incidences. The other bare incidence is then unpaired. At a noncut degree-two vertex the two bare incidences remain opposite. A bare segment between cuts (or bare endpoints) is therefore a path of edge variables. It attaches to a base path at each end whose bare incidence is paired with a nonbare incidence. The cuts will be nonadjacent, and every new bare segment will have at most three edges.

### Choosing double segments on long paths

Each long path must have one segment with two attached ends; we choose it so that it joins two distinct base paths, and no base path meets two chosen double segments. Use the first ten interior vertices of the long path, in two successive blocks of five. In a block of five positions, pairs at distance two or three form a 5-cycle as a graph on the positions. Prohibit a pair if the two low nonbare incidences belong to the same base path. Such prohibited pairs form a matching, because a base path has at most two available endpoints. Deleting a matching from a 5-cycle leaves a matching of size at least two: if two nonadjacent edges are deleted the remaining components have orders two and three, while zero or one deletion is immediate. Thus each block supplies two disjoint allowed pairs, for four candidates per long path. All candidate cut vertices within a path are distinct, and candidates from different paths also use disjoint vertices. Each candidate uses two distinct base paths.

Make a conflict graph on candidates, with an edge between candidates in different long paths if they use a common base path. Each candidate has degree at most two: each of its two base resources has at most one other candidate port. The four candidates for each long path form a part. By Haxell's independent transversal theorem (a graph of maximum degree Delta with parts of size at least 2 Delta has an independent transversal), choose one candidate from each part with no conflict. See, e.g., Theorem 1.1 of [Reconfiguration of Independent Transversals, Random Structures & Algorithms (2025)](https://pure.uva.nl/ws/files/307132222/Reconfiguration_of_Independent_Transversals.pdf), which states the exact Haxell theorem. This is the only external combinatorial selection theorem beyond the prior signing lemma.

The chosen pair (a,b), ordered along the bare path, has distance two or three. Cut at both a and b. In the intervals from the left endpoint to a and from b to the right endpoint, add cuts at successive gaps two or three, allowing an endpoint interval of length one. This is possible because every integer at least two is a sum of twos and threes. At every cut up to and including a pair the **right** bare incidence to the low nonbare incidence. At every cut at or after b pair the **left** bare incidence to the low nonbare incidence. Consequently the segment a--b attaches at both ends; all other segments attach at exactly one end (a bare endpoint, or the appropriate cut). The chosen double segments have pairwise disjoint base resources, and neither is a loop on a base path.

### Cycles

Choose cuts around each bare cycle at gaps two or three (including one cut if its length is two or three), possible for every cycle length at least two. In the fixed cyclic direction pair the incoming bare incidence at each cut with its low nonbare incidence. Every segment attaches at exactly one end. For a one-cut cycle the two ends of the segment are at the same physical vertex, but only one has a variable link; there is no variable cycle. No parity restriction on the bare cycle length is needed.

After adding all segments, every variable component is still a path. Double segments join disjoint pairs of distinct base paths; single segments append to unused base endpoints and create no cycle. The final path has at most two base paths (each at most fourteen variables), one double segment (at most three variables), and two appended single segments (at most three variables each), hence at most **37 edge variables**. All signed pair constraints can therefore be solved independently by propagation, with either global complement on each such component.

## 4. Every propagated assignment has path length at most four

At a branch vertex of bare degree zero the paired colors differ, and the free designated incidence of weight one joins at most one paired incidence of weight at most three. At a bare endpoint the paired bare incidence and the nonfree nonbare incidence have opposite colors, so a bare path can extend at the endpoint only by the designated fragment of weight one. Its other local path is also of order at most five.

At an interior bare vertex, if it is not a cut then its two bare incidences differ in color and the weight-one nonbare fragment joins one of them. At a cut, the low nonbare incidence is opposite to one bare incidence. If the two bare colors differ, the low fragment joins the other bare edge. If they agree, the low fragment forms the opposite-color path on two vertices. Because cuts are nonadjacent, a monochromatic run of bare edges has length at most two. It has at most one weight-one fragment appended at each end, so the resulting path has order at most five. A whole monochromatic bare cycle is impossible because the cycle has a noncut vertex. All nonbare fragments are disjoint at their exterior ends, so they cannot create a monochromatic cycle through separate branch vertices. Every expanded vertex has each color degree one or two. Thus all propagated sign assignments give spanning linear forests with component orders 2,...,5.

This is the reason for using cut vertices instead of propagating opposite colors along an entire long bare component: the latter would force an unbounded-size sign variable.

## 5. Bounded-difference vector signing

For each ordinary nonbare nonbuffer choose its fixed witness with charge bounded (2,1,1). Initially omit the charges of all designated buffers and the parent dummy, keeping their end baselines. Let L be the signed count vector of the paths formed through the branch vertices, plus all signed nonbare end baselines. Let F be L plus the sum of ordinary nonbuffer relative charges. Every branch vertex lies in one red and one blue local path. Each end baseline v_f has weighted sum -f. Consequently L, and hence F, is in the zero-weight integer lattice with basis (w,d1,d2). The dummy parent branch ends are included exactly as ordinary end fragments; the parent root vertex and its two root-side fragments are not yet included. Complementing all sign variables negates F, so the [odd bounded-difference signing lemma](bare-matching-directional-kernel-theorem.md) applies.

For a signed-count vector d, the coordinates are t=sum_j d_j, B=-d5-t, C=-d5-d4-t. These three linear forms can also be evaluated on intermediate vectors not individually in the lattice.

Consider complementing one path of l<=37 edge variables, of which l_N are nonbare (including dummy or buffer) and l_H bare. They trace a connected walk of distinct edges of K, so at most l+1 branch vertices are incident to changed variables. Ordinary nonbuffer charge changes are bounded (4,2,2) per nonbare edge. For the local vector L:

* Its t coordinate is minus the sum of the bare-edge color signs. Indeed before inserting bare edges there is one local component of each color at each branch vertex (possibly just that vertex), and inserting a bare edge merges two same-color components without a cycle. Every end baseline has coordinate sum zero. Thus the local t change is at most 2 l_H.
* A nonbare edge has two end baselines v_a,v_b, with at most one weight three and neither above three. Each v_f has d5=-1, and |d4+d5| at most one for f=1,2 or two for f=3. Complementing the edge changes the baseline contribution to d5 by at most four, and to d4+d5 by at most six.
* Every changed local path before or after the flip meets some affected branch vertex: otherwise all its bare edges and endpoint fragment colors are unchanged. Each such vertex lies in one local path of each color, so there are at most 2(l+1) paths meeting affected vertices before and the same after. A path contributes at most one in absolute value to either d5 or d4+d5. Thus the respective local closed-path count changes are at most 4(l+1).

It follows that uniform one-component flip bounds for F are

    D_t = 4l <= 148,
    D_B = 2l_N + 4l_N + 4(l+1) + 2l_H <= 10l+4 <= 374,
    D_C = 2l_N + 6l_N + 4(l+1) + 2l_H <= 12l+4 <= 448.

The odd signing lemma gives a zero multilinear expectation with at most three fractional signs (by Borsuk-Ulam); independently round these signs with their prescribed means. Each coordinate has mean zero and variance at most 3 D_j^2/4. Hence some rounding has

    |B|+|C|+|t|/2 <= (sqrt(3)/2)(374+448+148/2)
                 = 448 sqrt(3) < 776.

Moreover every rounding of these same at most three signs satisfies |t|<=3*148=444: the values have range at most 3 D_t and their convex hull contains zero. At nonroot the actual parent chains can now be chosen with their independently prescribed root-side weights/colors and the selected branch colors. Their charges change t by at most two. The required F0/F4 relative target Z w+delta has weighted norm |B|+|C|+|t|/2 at most two, and |t| at most one. Thus the residual to target has weighted norm <779 and |t|<=447. At root target zero needs no addition.

## 6. Efficient buffer budget and parity

Let (t,B,C) be the remaining target discrepancy, and k=|B|+|C| the number of d1/d2 unit corrections needed. For a set of N buffers, suppose

    N >= max(|t|, k+ceil(|t|/2)).

This suffices: assign the k corrections to distinct buffers, prioritizing those of residue zero, which retain their free scalar signs after correction. Write n0,n2 for the counts of residue-zero/two buffers. If k<=n0, their scalar radius is n0+2n2>=N. If k>n0, their radius is n0+2(N-k)>=2(N-k). In either case it covers |t| by the displayed condition. The available scalar values fill the interval of that radius in steps of two, since each residue-zero buffer supplies +/-1 and each uncorrected residue-two buffer supplies -2,0,2. The corrected residue-two buffers supply zero. The bounds in section 5 give k+ceil(|t|/2)<=776 at root or <=779 at nonroot, and the separate t bound is smaller. Both types of buffers (ordinary directional and double-free) have the same palette, so placement is arbitrary.

Parity is automatic. Each bare edge contributes an odd scalar to L; every ordinary disjoint nonbare witness has odd relative t exactly at residue zero, by the component-count identity of the vector theorem. Use the actual parent chains instead of the dummy at nonroot. If q counts residue-zero replacements, summing the even interior orders with the branch and port vertices gives total order -2q modulo four at root or 3-2q at nonroot. Thus the scalar discrepancy has precisely the parity of the residue-zero buffers, as required. All closed counts agree at root, or realize the specified rooted F0/F4 profile at nonroot; the old complementary-family bridge closure completes the induction.

## Frontier

This theorem handles arbitrarily long adjacent bare-edge paths and cycles simultaneously with arbitrary weak nonbare chains; the new tree-component condition concerns the nonbare complement after a matching on the isolated bare vertices, rather than a strong boundary around every bare component. Its constants are not asserted optimal. Tree components without a double-free interface, bare vertices of degree three, and removal of the strong-buffer budget remain open. The unrestricted connected Wormald and bounded-length conjectures are not solved.
