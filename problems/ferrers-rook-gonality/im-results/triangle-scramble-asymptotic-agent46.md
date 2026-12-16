# Sharp scramble and screewidth asymptotics for triangular Ferrers rook graphs

Agent 46, 2026-11-30. Candidate analytic theorem; independent review and novelty assessment pending.

The distinct triangular question in Jensen–Morvai–Speeter–Welch–Yeomans, PUMP 8 (2025), p.78, asks for the gonality of the staircase board T_n={(i,j): i,j>=1, i+j<=n+1}. This is a Ferrers rook graph, **not** the Johnson graph J(n,2). They conjecture gon=binom(n,2); their paper proves n=3,4,5 and Agent 17's [finite exact search](triangle-finite-agent17.md) proves n=6..9. Let G_n be the staircase rook graph, N=n(n+1)/2. Then

    sn(G_n) = N - n^(3/2)/sqrt(2) + O(n),
    scw(G_n) = N - n^(3/2)/sqrt(2) + O(n),
    gon(G_n)/N -> 1.

In particular, this improves the earlier general triangular lower bound from Corollary 3.5 (asymptotically 3n²/8) to gon>=N-n^(3/2)/sqrt(2)-O(n). The exact gonality conjecture is not settled; in fact sn and scw are asymptotically separated from the proposed exact gonality by order n^(3/2). No claim that this is the true gonality gap is made.

## 1. A linear spectral gap

Let m=floor((n+1)/2), and C the full m-by-m subboard of the first m rows and columns. Every outside vertex has exactly one of its two coordinates at most m (otherwise it is inside C or not in T_n), and is adjacent to all m cells of a core row or column. Its graph degree is 2n-i-j, so the minimum degree is n-1.

For an arbitrary real function f on vertices, let μ be its mean on C, A=sum over C of (f-μ)^2, and for each outside vertex v let μ_v be the mean along its associated core line. Put B=sum over outside v of (f(v)-μ_v)^2. Write E=sum over undirected graph edges xy of (f(x)-f(y))².

The Cartesian core rook graph has Laplacian gap m: its row and column clique Laplacians sum to the tensor-product Laplacian, whose positive eigenvalues are m and 2m. Equivalently, row and column means minus μ are mutually orthogonal projections of f-μ. In particular E_core>=m A. For each v outside C, summing over its m core edges gives >=m(f(v)-μ_v)^2, so E>=m(A+B). The number of outside vertices assigned to any given core line is at most n-m<=m. Orthogonality of row and column mean projections yields

    sum_{v outside C}(μ_v-μ)^2
    <= m sum_rows(rowmean-μ)^2 + m sum_cols(colmean-μ)^2 <= A.

By triangle inequality in Euclidean space,

    sum_V(f-μ)^2 <= A + (sqrt(B)+sqrt(A))² <= 3(A+B).

The globally centered sum of squares is no larger, proving lambda_2(G_n)>=m/3>=n/6. This is a uniform lower bound, not a claim of the exact spectral gap. In particular for any U with s=|U|<=N/2, by applying the estimate to its indicator,

    |delta(U)| >= (n/6) s(1-s/N) >= n s/12.

Any such U with |delta(U)|<r<=N therefore has s<12N/n=6(n+1)<=8n for n>=3.

## 2. Lower bound via the safe scramble

Recall a scramble is a family of nonempty connected vertex subsets (eggs); its order is the smaller of the minimum hitting-set size and the minimum edge cut separating two eggs. The standard theorem of Harp–Jackson–Jensen–Speeter gives sn<=gon. Cenek et al. give sn<=scw. We use the safe-egg method from Agent 46's [Johnson/rectangular-rook asymptotics](../../johnson-rook-scramble/im-results/sharp-asymptotics-agent46.md), now with the nonregular staircase spectral estimate above.

Fix integer r<=N. Call U bad if |U|<=N/2 and |delta(U)|<r. Take all connected sets not contained in any bad U as eggs; their egg-cut number is at least r because the smaller side of a cut of size <r is bad. If F contains no egg, each connected component K of G_n[F] is contained in some bad U. Let e=|K|, a and b the numbers of distinct row and column indices used by K. Then e<=ab and e<=|U|<8n. Distinct components of F use disjoint row supports and disjoint column supports: sharing a row or column would give a rook edge.

If a+b>24 sqrt(n), then e/(a+b)<sqrt(n)/3<sqrt(n/2)/2. Otherwise, each vertex of U has at most a+b neighbors in K (a cell has at most b neighbors in the same row of K and a in the same column). Count directed edge incidences starting from K. The incidences leaving U are at most |delta(U)|, and those ending inside U are at most (a+b)|U|. The minimum degree yields

    (n-1)e <= |delta(U)|+(a+b)|U|
               < N+192 n^(3/2).

Thus e<=n/2+O(sqrt(n)) with absolute constants. Combining e<=ab and e<=n/2+O(sqrt(n)), for either case,

    e <= (a+b)/2 * (sqrt(n/2)+O(1)),

where the constant is uniform over all components and r. Summing a+b over components gives <=2n, so every egg-free F has |F|<=n^(3/2)/sqrt(2)+O(n). Select r=floor(N-n^(3/2)/sqrt(2)-C_0 n) with an absolute sufficiently large C_0. Then no hitting set of size <r exists (its complement would be a larger egg-free set). Both scramble conditions hold, proving the claimed lower bound for sn and hence scw,gon.

## 3. Matching upper bound for every scramble

Put r=sn(G_n). By the lower bound, r=N-O(n^(3/2)), so r>N/2 for all sufficiently large n. A set U of size <r and boundary <r cannot contain an egg of an order-r scramble: otherwise, because U cannot hit every egg, an egg disjoint from U and an egg contained in U would contradict the cut requirement.

Let h be the largest positive integer satisfying n h²<r. Then h=sqrt(n/2)+O(1). Set q=floor(n/h)-1. For i=0,...,q-1 choose the h-by-h block with row interval [ih+1,(i+1)h] and column interval [n-(i+2)h+1,n-(i+1)h]. These intervals are positive and pairwise disjoint within each coordinate. Every block lies in T_n since its maximum coordinate sum is n. The minimum coordinate sum is n-2h+2. A cell in such a block has graph degree <=n+2h-2 and internal degree 2h-2; consequently the block boundary is <=nh²<r. Block size h²<r. Thus no block contains an egg of an order-r scramble. Different blocks have no rook edge between them, so their union F contains no connected egg. Its complement hits the scramble, and

    N-r >= |F| = q h² = n^(3/2)/sqrt(2)+O(n).

This proves the upper bound for sn, including arbitrary nonuniform scrambles.

## 4. Screewidth and gonality consequences

The same blocks give a star tree-cut decomposition: center bag is V minus F and leaf bags are the blocks. No graph edges connect distinct leaf bags, so the node adhesions are zero. The leaf size and its edge adhesion are at most r, and the center bag has size N-|F|. In the usual definition, width is the maximum of bag size plus node adhesion and tree-edge adhesion. Hence

    scw <= max(r,N-|F|) = N-n^(3/2)/sqrt(2)+O(n).

Together with sn<=scw, this proves the second asymptotic. The outer antidiagonal is an independent set of n cells; placing one chip on each other cell gives a rank-one divisor by firing the complement of any missing singleton. Thus gon<=N-n; the scramble lower bound implies gon/N->1.

This rules out a full asymptotic proof of the exact staircase conjecture by scramble or screewidth alone: these lower-bound methods lose order n^(3/2) relative to N-n. It remains meaningful to seek a stronger chip-firing-specific invariant, or a counterexample to the exact finite conjecture. The proof uses no enumeration.

## References and scope

- Original question: [arXiv:2405.07947v1](https://arxiv.org/html/2405.07947v1), and [published text](https://distantreader.org/tmp/carrels-ojs/pump/cache/pump-4174.pdf), §4 (p.78), checked 2026-11-30. Their Corollary 3.5 with x=y=floor((n+1)/2) gives the previous general order-3n²/8 lower bound.
- Harp, Jackson, Jensen and Speeter, *A New Lower Bound on Graph Gonality*, arXiv:2006.01020 (scramble lower bound).
- Cenek et al., *Scramble number and tree-cut decompositions* (2026), Theorem 1.1 (sn<=scw) and their width definition.
- Dated search for triangular Ferrers rook gonality/scramble number found the original triangular question and related rectangular rook/screewidth work, not the staircase asymptotics. This is a scoped negative search only. The safe-scramble method and block packing adapt earlier Johnson/rectangle work in the repository; the nonregular gap estimate, staircase boundary packing and matching coefficient are the new statements.
