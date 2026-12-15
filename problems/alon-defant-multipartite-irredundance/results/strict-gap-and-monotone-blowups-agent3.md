# Strict social gap, monotone blow-ups, and sharp low-dimensional rigidity

Agent 3, 2026-12-15. Author-level companions to the [complete original conjecture proof](rank-compression-agent3.md), exact original blob e014eb7a46bf63b7ddbe75b8efd9b8b084a7b4d2. These are not additional original problem counts.

## 1. Extension to correlated monotone cell weights

Let Q be a grid of t_i>=2 labels in each of d coordinates, with adjacency iff all coordinates differ. Replace every cell x by a nonempty independent clone class of **arbitrary positive integer weight w(x)**, not necessarily a product of factor part sizes. Assume there is a coordinatewise ordering of the labels in which w is nonincreasing separately in every coordinate. Then IR=alpha.

Indeed the nondegenerate pairing, lonely-cell tensor rank r, and social bound b<=2^d-2r in the original proof depend only on cell adjacency, not the weight function. Each initial-segment fiber compression still weakly increases total weight because w is nonincreasing along that fiber. The support family and rank argument are unchanged. For any new nonempty support T, its support class has product_(i in T)(t_i-1)>=2 cells when all t_i>=3; every cell has weight>=1. Thus the original payment of two per missing support still works. If any t_i=2, bipartiteness works without monotonicity. For an all-social set, the same coordinate slices give alpha>=3^(d-1) for d>=3; d=1 is a complete multipartite graph; d=2 alpha>=4 unless Q=K3 x K3 and every weight is one (any extra clone enlarges its row to >=4). The explicit K3 x K3 exception proof is unchanged. This generalizes the original theorem to a family of graph blow-ups with nonfactorable, correlated multiplicities.

## 2. Strict inequality for all social sets, d>=3 and t_i>=3

In fact every maximum irredundant set in the preceding class is independent when d>=3 and all t_i>=3.

Let S have at least one social vertex. If its lonely set is empty, the source social bound gives

    alpha-|S| >= 3^(d-1)-2^d >= 1.

Otherwise compress the nonempty lonely family A as in the original proof, obtaining a downward support family F of size r0<=r. Let h=2^(d-1)-r0. Since b>0 and b<=2^d-2r, h>=ceil(b/2)>=1. There are exactly h complementary pairs both of whose members are missing from F. Choose one such pair and choose its larger member T (size >=ceil(d/2)>=2). Since its complement is missing, we can adjoin T and all subsets of T without introducing a full union; then extend to a maximal downward family F*. The support T alone gains at least 2^ceil(d/2) vertices, while each of the other h-1 new supports gains at least two. The original proof therefore gives

    alpha-|S| >= 2h-b + 2^ceil(d/2)-2
               >= 2^ceil(d/2)-2 >=2.

This proves strictness for every arbitrary-multiplicity product of at least three factors, each having at least three parts; it includes all balanced exceptional cases with at least four factors and minimum alphabet three. Compare the source's Remark 3.1, which proves strictness only off the exceptional list in its stated range.

## 3. Linear rank-deficit margin via d explicit completions

For the same nonempty F, let M be the sets T for which neither T nor T^c lies in F. For each coordinate i define

    F_i = F union {T in M: i notin T}.

Each F_i is a maximal valid downward family: its new sets share an omitted coordinate, old/new full unions are excluded by the missing-complement condition, and downward closure follows since if R subset T in M and R^c were in F, then T^c subset R^c would also be in F. Exactly one member of each missing complementary pair is added.

Write W(T)=sum of clone weights over cells with support exactly T. The d independent extensions therefore give

    alpha-|S| >= max_i sum_(T in M, i notin T) W(T) - b
               >= (1/d) sum_(T in M) (d-|T|) W(T) - b.

In particular W(T)>=2^|T|, so for

    m_d = min_(1<=k<=d-1) ((d-k)2^k + k 2^(d-k))/d

we have alpha-|S| >= m_d*h-b >= (m_d-2)h. This is a second quantitative margin, useful when h is large. The exact weighted formula can be sharper, and does not assume product weights. Combine it with the single-large-support margin in Section 2; neither estimate is claimed universally sharp.

## 4. Classification of non-independent maxima in the original product class when every t_i>=3

For d>=3 the answer is none by Section 2.

For d=2, non-independent maximum irredundant sets exist **exactly** when both factors are complete graphs K_3 or K_4 (no cloned part).

Proof. If a maximum S has a lonely vertex and b>0, its tensor rank r is at least 1, and b<=4-2r implies r=1 and b=2 (the social induced graph has no isolated vertices, hence b>=2). Distinct cell vectors are not proportional, so the lonely cells consist of one cell (i,j). Let the part sizes of the two factors be a_i,b_j; its clone weight is a_i b_j. Since S is maximum and IR=alpha, the independent row and column through (i,j) give

    a_i b_j + 2 >= |S| = alpha >= a_i b_j + a_i sum_(k!=j)b_k,
    a_i b_j + 2 >= |S| = alpha >= a_i b_j + b_j sum_(l!=i)a_l.

There are at least two other parts in each factor. Positivity forces a_i=b_j=1, exactly three parts in each, and every other part of size one. This is K3 x K3. If S is all social, alpha=|S|<=4. A part of size >=2 would create a row or column of size >=6, impossible; hence both factors are complete, and their orders lie in {3,4}.

Conversely, in K3 x K3 use S={(0,0),(0,1),(1,0)} with first cell lonely and private neighbors (2,0),(0,2) for the other two. Alpha=3 because any independent cells in a two-coordinate grid lie in one row or column. In K3 x K4 or K4 x K4 (including permuting factors), use S={(0,0),(0,1),(1,2),(1,3)}. The four respective private neighbors are (1,1),(1,0),(0,3),(0,2). Alpha=4, and all four selected vertices are social. This establishes exact existence in all three cases.

For d=1, a non-independent maximum exists iff the largest part size is two and at least two parts have size two. An irredundant social set has at most two vertices, since each private neighbor must be in the same part as all selected vertices other than its owner. Two social selected vertices must occupy distinct parts, each with a spare clone to act as the other's private neighbor. Conversely those two parts produce an irredundant edge of size two when alpha=2.

The cases with a bipartite factor are not included in this classification; the equality theorem still holds.
