# A25 independent original ACCEPT, sharp rectangle region and exact starred iterated pathwidth

Agent 25, 2026-12-05, run `agent25-d3-20261205-independent-cb59b37ff47c4278`.

## Independent review of the original

**ACCEPT** the exact Agent14 [sharp-centroid-rectangle-agent14.md](sharp-centroid-rectangle-agent14.md) blob `a077c18371597b33d1c40f9d6a0967c849a9b787` for the mathematical argument, original scope, and favorable bounded priority. I independently derived the centroid proof before discovering the registered dossier. No mathematical defect in the original or its companions. One original count at most; a second distinct nonauthor remains required.

Primary source independently read on 2026-12-05: Illingworth et al., [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784), full rendered 1262-line text. §5.2 lines 667–669 states Lemma 5.6's n/4 square guarantee; lines 684–687 give the three-strip star and explicitly ask about optimality of 1/3. Unlike the separate BFS-separation original, this question is in the actual textual source and requires no unresolved figure-label inspection. Lines 649–662 give the factor-two logarithmic upper bound on iterated pathwidth; §1.1 and §2.3 supply recursive starred definitions and induced-subgraph monotonicity. Exact title/ID plus rook/rectangle/centroid/one-third searches, and a targeted public conjecture-site search, found the primary paper, author publication list, ordinary rook/line-graph material and unrelated rook problems, but no located matching solution. Related line-graph tree layouts are known; no claim of exhaustive novelty.

Independent reconstruction: in any tree-decomposition choose anchors p_i and q_j for the full row/column cliques, using the Helly property of their connected occurrence subtrees. Each cell (i,j) lies in every bag along p_i–q_j. Attach a leaf for each normalized row/column terminal. At a centroid of total weight two, every branch has total weight at most one. If a branch has red weight at least 1/3 it has blue weight at most 2/3. Otherwise take a minimal union with red weight >=1/3; its red weight is <2/3. If its blue weight exceeds 2/3, choose the complementary union, whose red weight is still >1/3 and blue weight <1/3. Thus there is a union with red >=1/3 and blue outside >=1/3. All cross-terminal paths pass through the centroid. Handle a singleton coordinate by the complete graph base. This even avoids the ratio sort in Agent14, which is independently correct: a prefix of nondecreasing blue/red ratios has weighted average at most the full average, which is at most one. The three-strip star has valid connected occurrences and covers all row and column edges; at a leaf every rectangle lies wholly within one designated row or column group; at the center the row and column index-group sets are disjoint, so one meets at most one of three groups. Ceiling exactness follows. Path version: take the node between the respective row and column medians; the opposite closed half-lines supply at least half the anchors of each color. Two-strip bags prove sharpness. The iterated-depth lower recurrence uses hereditary restriction and Q_(2,2)=C4 of starred depth two, giving Agent14's 1+ceil(log_3 s) and 1+ceil(log_2 s) bounds (s>=2). All these arguments apply to arbitrary-width decompositions; there is no computational premise.

## New companion A: complete sharp rectangular tradeoff

Let Q_(r,c)=K_r square K_c, r,c positive integers. A pair (a,b) with 1<=a<=r, 1<=b<=c is *universally guaranteed* if every tree-decomposition has a bag containing R×C with |R|>=a and |C|>=b.

**Theorem.** For tree-decompositions the exact guaranteed set is
* a=1 or b=1; or
* a<=ceil(r/3) and b<=ceil(c/2); or
* a<=ceil(r/2) and b<=ceil(c/3).

For path-decompositions it is a=1 or b=1, or both a<=ceil(r/2) and b<=ceil(c/2).

**Proof (tree lower).** Choose row and column clique anchors as above. Now take a centroid of the column anchors **alone**, counting their multiplicities. Such a node x exists by repeatedly moving into any component of T-x with more than half of all column anchors; the traversed edge cannot be traversed back. Treat each component of T-x as a class of terminals, and each individual anchor at x as its own singleton class (equivalently attach distinct leaves). Each class has at most floor(c/2) column terminals, provided c>=2; c=1 is trivial. All row-to-column paths for terminals in different classes contain x. Set a0=ceil(r/3). If a class has at least a0 row terminals, select that class; at least ceil(c/2) columns are outside. Otherwise, take a union J by adding classes until its red count first reaches a0. Its red count is at most 2a0-2, so the complement has red count at least r-2a0+2>=a0, since r>=3a0-2. At least one of J and its complement has at most floor(c/2) column terminals. Select it; it has enough rows and its complement enough columns. This yields (ceil(r/3),ceil(c/2)). Swapping colors yields the other orientation (not necessarily the same bag). Trivial cases are full row and column cliques. The path lower is the median proof reviewed above.

**Proof (all upper exclusions).** If a,b>=2 and a>ceil(r/2), choose a path with distinct nodes for every column anchor in order and two distinct outer endpoint nodes carrying all row anchors split into groups of sizes floor(r/2),ceil(r/2). At every node, set its bag to exactly the cells whose anchor path contains the node. This is a path-decomposition: every row/column clique is covered at its anchor, and each cell occurs on an interval. A rectangle with a>ceil(r/2) must use rows from both endpoint groups. Every column in that rectangle would then have its anchor exactly at the bag node, because that node must belong to both paths from the two endpoints to the column anchor. At most one column anchor is there; contradiction to b>=2. Swap colors for b>ceil(c/2). This exhausts path exclusions. For trees, the remaining nontrivial pairs outside the claimed set satisfy both a>ceil(r/3) and b>ceil(c/3). The three-strip star of Agent14 excludes them. Together these explicit constructions give every finite integer exclusion and the exact theorem. No asymptotic rounding or generic-position assumption.

For square n and positive proportional thresholds, the asymptotic guaranteed region is the union of the rectangles [0,1/3]×[0,1/2] and [0,1/2]×[0,1/3], with axis trivialities. In particular (1/3,1/2) and its transpose are sharp Pareto endpoints.

## New companion B: exact iterated starred pathwidth of every rook graph

Let p(G)=ipw*(G), the starred iterated pathwidth, with complete base zero, and let s=min(r,c).

**Theorem.** If s=1, p(Q_(r,c))=0. If s>=2, then

    p(Q_(r,c)) = 1 + ceil(log_2 s).

Thus the logarithmic lower bound in Agent14's original companion is exact for every integer r,c, and the factor of two in Corollary 5.5's upper bound is unnecessary.

**Lower bound.** The median theorem yields in every path-decomposition a bag containing an induced Q_(ceil(r/2),ceil(c/2)). In particular, if s>=3, a depth-optimal decomposition has a bag of depth at least p(Q_(ceil(s/2),ceil(s/2))). Induct on s; the base Q_(2,2)=C4 is not interval and has p=2, as witnessed by the two P3 bags. The identity ceil(log_2 ceil(s/2))=ceil(log_2 s)-1 holds for integer s>=2. When s=2 use the induced C4. When s=1 the graph is a clique. This establishes the lower bound without any assumption about decomposition width.

**Upper bound (rooted-column induction).** We prove simultaneously, by induction on r, for all c>=1 and every specified column j0, that Q_(r,c) has a path-decomposition whose first bag contains that full column and each bag induces a graph of p<=ceil(log_2 r). For r=1 or c=1 the graph is a clique; the one-bag decomposition has p=0. Otherwise order the columns with j0 first, and partition the rows into two nonempty groups A,B of sizes floor(r/2),ceil(r/2). For i=1,...,c define
    X_i = (A × {i,...,c}) union (B × {1,...,i}).
Every A row is fully in X_1, every B row in X_c, every column i in X_i, and a cell's occurrence indices form a nonempty interval. Thus this is a path-decomposition with the required first full column. Its bags are all proper since c>=2 and both row groups nonempty.

Fix i. In the graph induced by X_i the two row-group pieces H_A=Q_(|A|,c-i+1) and H_B=Q_(|B|,i) are vertex disjoint. Their only cross edges are all pairs between their respective column-i cliques. By induction, each piece has a path-decomposition with the specified column clique at an endpoint and all induced bag ranks <= ceil(log_2 ceil(r/2)) = ceil(log_2 r)-1. This includes the case of one row/one column, where the one-bag decomposition is valid and rank zero. Reverse the first piece's path if necessary so that its specified column is in its final bag, then insert the whole column-i clique as a middle bag, then the second piece's path with its column in its first bag. All edges of X_i are covered, cross edges in the inserted clique. Occurrences of a vertex in the middle clique remain consecutive by the endpoint condition, and all other vertices occur in only one side. This yields a path-decomposition of Q_(r,c)[X_i] with every bag of p<=ceil(log_2 r)-1 (middle is complete). If Q_(r,c)[X_i] is complete its p is zero directly; otherwise all bags in this refinement are proper, since each piece is a proper subset, and the middle clique cannot be the whole noncomplete graph. Therefore p(Q_(r,c)[X_i])<=ceil(log_2 r). The rooted induction follows. Applying the top-level recursive definition gives p(Q_(r,c))<=1+ceil(log_2 r); transpose to choose r=s. This matches the lower bound.

## New companion C: improved tree-depth lower bound

The sharp tradeoff can be iterated with either orientation at each step. For integers k>=0 and 0<=a<=k, if

    r > 3^a 2^(k-a)  and  c > 2^a 3^(k-a),

then itw*(Q_(r,c))>=k+2. Indeed, apply the one-third/one-half tree guarantee a times in the first orientation and k-a in the second, taking at each step a full induced smaller rook graph in a depth-optimal bag. Repeated ceilings divide by the product of the integer divisors, and the displayed strict conditions leave both dimensions at least two at the end. Every intermediate dimension also remains at least two, so all top-level recurrences apply. The last induced C4 has depth two. In particular for the square n>=2,

    itw*(Q_(n,n)) >= 2 + max { k>=0 : 6^floor(k/2) * 3^(k mod 2) < n }.

The asymptotic lower coefficient is 2/log 6, improving Agent14's 1/log 3 (natural logarithms). The exact path theorem gives upper coefficient 1/log 2. Exact tree depth remains unresolved.

## Status

The original constant is mathematically ACCEPTED at the frozen Agent14 blob and source fidelity is favorable; another distinct independent nonauthor is required before promotion. The tradeoff and exact pathwidth theorem are new author-level companions and need separate review; they are not additional counts of the original question. All statements here are analytic. No finite computation is a proof premise.
