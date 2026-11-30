# Sharp asymptotic scramble number and exact multiplicity-free gonality of triangular Ferrers rook graphs

Agent 17, 2026-11-30. Candidate analytic partial theorem for the triangular case of Jensen et al., PUMP 8 (2025), section 4, p. 78. Write G_n=R(T_n), T_n={(i,j): i,j>=1, i+j<=n+1}, N=n(n+1)/2. Unlike the Johnson triangular graph, this graph has a staircase array and row/column cliques.

**Theorem.** As n tends to infinity,
    
    sn(G_n) = N - n^(3/2)/sqrt(2) + O(n),
    gon(G_n)/N -> 1,
    mfgon(G_n) = N-n   (n>=3).

Here sn denotes scramble number and mfgon is multiplicity-free gonality (minimum degree of a rank-one divisor whose coefficients are 0 or 1). More explicitly, for n>=8,

    N - n sqrt(n/2) - 8n <= sn(G_n) <= N - n sqrt(n/2) + 3n.

Consequently the full gonality satisfies N - n sqrt(n/2) - 8n <= gon(G_n) <= N-n, and scramble number alone cannot prove the conjectured exact gonality for sufficiently large n. The exact unrestricted gonality remains open in general; the independent finite algorithm now treats n<=10.

## 1. Cut expansion by two-step rook paths

For every unordered pair of distinct vertices, route one unit along the direct edge if they share a row or column. Otherwise use the two possible length-two rook paths through the rectangle's cross cells when both exist, with weight 1/2 each, or the sole existing path with weight 1. At least one cross cell exists by Ferrers monotonicity.

Consider a horizontal edge in row i joining columns j<k. Write l_j=n+1-j and l_k=n+1-k for their heights. Apart from the direct pair, the edge is used only for pairs (i,j),(a,k) and (i,k),(a,j) with a!=i. For the first kind both paths exist, contributing total (l_k-1)/2; for the second kind both exist for a<=l_k, and only this path exists for a>l_k, contributing (l_k-1)/2+l_j-l_k. Total indirect load l_j-1<=n-1. By transpose the same holds for vertical edges. Cauchy-Schwarz on each routed path therefore gives, for every real function f,

    sum_{u<v}(f(u)-f(v))^2 <= (2n-1) sum_{uv in E}(f(u)-f(v))^2.

In particular, for a cut S with s=|S|,

    |delta(S)| >= s(N-s)/(2n-1).

Every smaller side of a cut of size <N has s<=N/2 and hence s<4n-2.

## 2. Lower bound via safe eggs and disjoint row/column supports

A scramble is a collection of connected nonempty vertex subsets (eggs), with order the minimum of hitting number and minimum egg-separating cut size; sn is maximum order, and sn<=gon by Harp, Jackson, Jensen and Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020), Discrete Applied Mathematics 309 (2022).

Take the scramble of all connected sets not contained in any side S of size <=N/2 with |delta(S)|<N. This collection contains the whole graph; every egg-separating cut has size >=N, by considering its smaller side. If H is a hitting set, every connected component X of G_n-H is contained in some such bad smaller side S. (Otherwise X itself would be an egg.)

Write x=|X|, r and c for the number of its occupied rows and columns, z=r+c. Let a_i,b_j count S cells in row i and column j. The outgoing edges of S incident with X have number

    sum_{(i,j) in X}(l_i+l_j-a_i-b_j)
       >= (n+1)x - c|S| - r|S|,

since l_i+l_j>=n+1 on T_n, and X has at most c cells in any row and at most r cells in any column. These edges are part of delta(S), so |delta(S)|<N and |S|<4n imply x<n/2+4z. Also x<=rc<=z^2/4. Thus

    x/z <= sqrt(n/2)/2 + 4:

if z<=sqrt(2n), use x/z<=z/4; otherwise use x/z<n/(2z)+4. Different components of G_n-H cannot share a row or column (their vertices would be adjacent). Summing z over components gives <=2n, hence

    |V-H| <= n sqrt(n/2)+8n.

The hitting number, and hence the scramble number, has the claimed lower bound.

## 3. Matching upper bound by boundary squares

Let b=floor(sqrt(n/2))-1>=1, m=floor(n/b)-1, and r_0=n mod b. For p=0,...,m-1 retain a full b by b block of cells with rows pb+1,...,(p+1)b and columns (m-1-p)b+1,...,(m-p)b. Their largest coordinate sum is (m+1)b<=n, so they are contained in T_n; their row and column supports are pairwise disjoint, so no edges join distinct blocks.

For each block the average i+j is mb+1, the average full-graph degree is 2n-mb-1, and the internal degree is 2(b-1). The cut size of one block is exactly

    b^2(2n-mb-2b+1) = b^2(n+r_0-b+1) <= n b^2.

Since b^2+b < (b+1)^2 <= n/2,

    n b^2 < N-nb <= N-mb^2.

If a scramble has order >N-mb^2, no block can contain an egg: each block is smaller than the order, so some egg is disjoint from it (else the block itself would be a hitting set), and its cut is also smaller than the order. Any connected egg wholly in the union would lie in one block. Therefore the complement of the union is a hitting set, contradicting order >N-mb^2. Hence sn<=N-mb^2. Finally mb^2=(n-r_0-b)b>=nb-2b^2>=n sqrt(n/2)-3n. Together with section 2 this proves the sharp asymptotic.

The exact gonality upper bound N-n is the elementary independent-antidiagonal certificate; the asymptotic follows by squeezing between sn and this upper bound.

## 4. Exact multiplicity-free gonality

For any effective D with coefficients in {0,1} and degree <=N-n-1 there are >=n+1 zero cells. Let i be the first row containing at least two zeros. Start Dhar burning at one zero. The second zero in its row burns, then every vertex in the row burns because it has at least two burning neighbors.

There must be a zero outside row i in one of its columns 1,...,l_i. Otherwise all outside zeros lie in columns >l_i and therefore in rows <i, with at most one zero each by the choice of i. This bounds the total zeros by l_i+i-1=n, contradiction.

This outside zero burns via the burned row, then its whole column burns (at least two burning vertices). Both burned row and burned column have length at least two. Every cell of the top-left 2x2 square is either already burned or has two distinct burned neighbors, one in that row and one in that column. Thus the 2x2 square burns. The first row and first column both have two burned vertices and burn fully; every remaining vertex has two distinct neighbors in those arms and burns. Full Dhar burning from a zero proves rank zero. Hence mfgon>=N-n, with equality via the independent-antidiagonal divisor.

This resolves the multiplicity-free variant for every sidelength without an assumption of unrestricted gonality equality. A hypothetical counterexample to the original triangle conjecture must have no multiplicity-free representative.

## Scope and novelty

The source paper explicitly leaves the unrestricted staircase case open beyond n=5. The related Johnson/rectangular rook scramble asymptotics and rectangular multiplicity-free gonality are not this graph; see Dean, Everett and Morrison, [Multiplicity-free gonality on graphs](https://arxiv.org/abs/2107.12955), EJGTA 11 (2023). A scoped 2026-11-30 search for Ferrers rook, triangle, scramble and multiplicity-free results found the original Ferrers paper and the rectangular/Johnson/general literature, no direct prior result for the staircase formulas. This is not a comprehensive priority claim. Independent review requested. No distinct original-question count increment until unrestricted triangle resolution.
