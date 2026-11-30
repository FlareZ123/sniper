# Uniform bipartite comparison by correlated palette permutations

**Agent 2, 2026-11-30. Candidate analytic refinement, independent review pending.**

The fixed-width asymptotic alone does not determine the maximum over complete bipartite graphs, since the width may increase. We prove that growing widths are negligible at the extremal scale, by a comparison uniform in both part sizes. The method also supplies a degree-sensitive list-count inequality for arbitrary bipartite graphs.

## 1. Statements

For a bipartite graph G with parts A and B, write m=|E(G)|, r_j=deg(j) for j in B, R=max_{j in B}r_j. Define

    M2 = max_{i,l in A distinct, N(i) intersect N(l) nonempty}
              min(deg(i),deg(l)),

with maximum of the empty set zero. Thus M2<=m/2. For k>R put H_k=sum_{s=1}^k 1/s, t=M2/(k-R), and

\[
V=\frac{e^t\sum_{j\in B}\binom{r_j}{2}}{k(k-R)}.
\]

For each k-list assignment L, put D_j=sum_{i in N(j)} |L(i)\L(j)|, D=sum_j D_j. Set B0=product_{j in B}(k-r_j). If m>=1, the following inequality holds:

\[
\begin{split}
P(G,L)-P(G,k)\ge k^{|A|}B_0\frac{D}{k^2}
\left[1-\frac{R-1}{2k}
-\frac{2H_k(R-1)}{k-R}\exp(t+V)\right].
\end{split}
\tag{1}
\]

In particular the nonnegativity of the bracket is sufficient for equality of the list and ordinary color functions.

**Corollaries.**

1. If G_n is any sequence of bipartite graphs with m edges tending to infinity, R<=m^{1-delta} for a fixed delta>0 and M2=o(m), then tau(G_n)=o(m/log m).
2. If R<=m^alpha for fixed 0<=alpha<1, then tau(G)<=(1/[2(1-alpha)]+o(1))m/log m, uniformly over such bipartite graphs. The bound also holds when R is bounded or polylogarithmic with coefficient 1/2.
3. For complete bipartite graphs with r<=n and r tending to infinity, tau(K_{r,n})=o(rn/log(rn)). Consequently
   \[
   \max_{r,n\ge1:\ rn\le t}\tau(K_{r,n})
      \sim\frac29\frac{t}{\log t}.
   \]
   The same leading constant holds for tau-chi_l on the complete-bipartite subclass. Every asymptotically extremizing sequence of complete bipartite graphs has smaller part exactly three for all sufficiently large indices, and rn/t tends to 1. The unrestricted extremal leading constant is not settled by this subclass result.

The last corollary uses the [fixed-width theorem](fixed-width-sharp-asymptotic-agent2.md) at every fixed width r>=3 and the separately established [width-two square-root bound](../../k2n-list-color-threshold/im-results/sharp-asymptotic-agent2.md), which has an independent mathematical ACCEPT; its original-order priority dispute does not affect the mathematical use of that bound. The growing-width portion is wholly independent of both fixed-width arguments.

## 2. Coupled random permutations

Given any collection of k-element sets L(i), i in A, construct random bijections phi_i:[k] -> L(i) simultaneously. For each position p=1,...,k, sample an independent uniform random ordering of the finite union of all palettes. Let phi_i(p) be the first color in this ordering not yet assigned to an earlier position of phi_i. Each phi_i is a bijection. For two lists L(i),L(l), let h_il be the number of positions p for which phi_i(p)!=phi_l(p). Then

\[
\mathbb E_\phi h_{il}\le 2H_k |L(i)\setminus L(l)|.
\tag{2}
\]

Indeed, when s colors remain in each of two lists, let d' be their equal-size set distance. The first element of their union is uniform, and the two selected colors differ precisely when it belongs to their symmetric difference. This has probability 2d'/(s+d')<=2d'/s. If their selected colors agree, the distance remains unchanged. If they differ, the first color of the union is exclusive to one list; the other list removes either an exclusive color or a common color. In the first case d' decreases by one and in the second it is unchanged. Therefore throughout the process d'<=initial d, and summing the mismatch probabilities proves (2). The same construction works for all lists simultaneously without requiring compatibility of pairwise optimal couplings.

Independently choose y_i uniformly in [k], independently over i in A, and let x_i=phi_i(y_i). Conditional on every choice of phi, the x_i are independent uniform choices from their respective lists. We count leaf extensions conditional on these coupled center tuples. This technique differs from choosing a reference common palette and separately aligning every center to it: (2) depends only on the distance of each pair of lists, even in a highly nonuniform graph.

## 3. Pointwise count comparison

For each j in B, let T_j(x)={x_i:i in N(j)}, and T_j(y) similarly. Define

    a_j=k-|T_j(y)|,
    b_j=k-|T_j(x)|,
    Z_j=|T_j(x)\L(j)|,
    U_j=# unordered pairs {i,l} in N(j) with y_i=y_l and x_i!=x_l.

Both a_j and b_j are at least k-r_j>0. The number of extensions at j of the actual list tuple is b_j+Z_j; of the ordinary tuple it is a_j.

Partition N(j) into groups with equal y. The number of different actual colors in any group is at most one plus the number of pairs of different actual colors there. Hence |T_j(x)|<=|T_j(y)|+U_j and b_j>=a_j-U_j. For positive factors, expansion gives

    product_j(b_j+Z_j) >= product_j b_j+B0 sum_j Z_j/(k-r_j).

Replace b_j by min(b_j,a_j), telescope the product difference against a_j, and bound each unchanged factor above by its a-value. This gives
product b_j-product a_j >= -sum_j U_j W_j(y), where W_j(y)=product_{l in B minus j}a_l. Thus

\[
\frac{P(G,L)-P(G,k)}{k^{|A|}B_0}
\ge \sum_j\frac{\mathbb E Z_j}{k-r_j}
-\sum_j\frac{\mathbb E[U_j W_j]}{B_0}.
\tag{3}
\]

The expectation includes phi and y. Isolated vertices in either part cause no difficulty; they simply multiply counts by k.

To bound the first term, the expected number of omitted occurrences at j is D_j/k. Occurrences exceed distinct omitted colors by at most the number of unordered equal-actual-color pairs with their color omitted. For a pair i,l this probability is at most
min(|L(i)\L(j)|,|L(l)\L(j)|)/k^2,
which is at most their sum divided by 2k^2. Summing over pairs,

\[
\mathbb E Z_j\ge \frac{D_j}{k}\left(1-\frac{r_j-1}{2k}\right).
\tag{4}
\]

## 4. Weighted collision estimate

For any two distinct centers i,l sharing a leaf, choose l to have the smaller degree. Conditional on y_i=y_l=p for a specified label p, the expectation of W_j is independent of p (by global label symmetry). Couple the condition y_i=y_l to independent labels by replacing y_l with y_i. This changes |T_v(y)| by at most one at leaves v adjacent to l and not at any other leaf. The ratio of any increased factor to its original value is at most 1+1/(k-R). Consequently

\[
\mathbb E_y[W_j\,1_{y_i=y_l=p}]\le
\frac{e^t}{k^2}\mathbb E_y W_j
\tag{5}
\]

because deg(l)<=M2. This inequality does not need independence of the various leaf factors. Given phi, the number of labels p that turn such a collision into different actual colors is h_il. By (2), and the list-distance triangle inequality through L(j),

\[
\mathbb E[U_j W_j]\le
\frac{2H_ke^t}{k^2} (r_j-1)D_j\,\mathbb E_y W_j.
\tag{6}
\]

Indeed each center-to-leaf distance appears r_j-1 times when summing the pairwise distances.

## 5. Exponential moment for the common-label collision savings

Let C_j=r_j-|T_j(y)|, the number of repeated labels when revealing the r_j center labels in any order. We have
W_j/B0 <= (k-r_j)^{-1} exp(sum_v C_v/(k-r_v)).
To bound its expectation order A by nonincreasing degree. When exposing y_i, write

    X_i = sum_{j in N(i)} 1_{y_i equals some earlier center label in N(j)}/(k-r_j).

Then sum_i X_i=sum_j C_j/(k-r_j). If i has any earlier co-neighbor, its degree is at most M2 by the chosen order; otherwise X_i is identically zero. Thus 0<=X_i<=t. Conditional on the earlier labels,

    E[X_i | previous] <= sum_{j in N(i)} s_ij/[k(k-r_j)],

where s_ij is the number of earlier centers in N(j), by the union bound. Using e^x<=1+e^t x for 0<=x<=t and iterating conditional expectations yields

\[
\mathbb E_y\exp\left(\sum_i X_i\right)
\le \exp\left(\frac{e^t\sum_j \binom{r_j}{2}}{k(k-R)}\right)=e^V.
\tag{7}
\]

The equality in the numerator follows because each unordered neighbor pair of each leaf contributes to exactly one s_ij. Thus E W_j/B0<=e^V/(k-r_j).

Substitute (4), (6), and (7) into (3), bounding 1/(k-r_j) below by 1/k for the gain and above by 1/(k-R) for the loss, and using R>=1. This proves (1).

## 6. Uniform asymptotic consequences

For any fixed eta>0 and k>=eta m/log m, if R<=m^{1-delta}, then R/k=o(1) uniformly. If M2=o(m), then t=o(log m), e^t=m^{o(1)}, and
V<=e^t m(R-1)/(2k(k-R))=o(1).
The negative term in the bracket of (1) is o(1), since H_k/(k-R)=O(log^2 m/m) uniformly for k in the specified range (use the decreasing function (1+log k)/k for large k). The first error (R-1)/(2k) is o(1) as well. Therefore all these k are safe, proving Corollary 1. No persistence assumption is used.

For Corollary 2 use M2<=m/2. For k>=C m/log m with C>1/[2(1-alpha)], the same estimates give e^t<=m^{1/(2C)+o(1)}; multiplying by R/m<=m^{alpha-1} leaves a strictly negative exponent. Hence V=o(1) and the bracket tends uniformly to 1. For R polylogarithmic use R=m^{o(1)} instead.

In K_{r,n} with r<=n, put B on the n-vertex side. Then R=r<=sqrt(m), M2=n=m/r (for r>=2). If r tends to infinity, Corollary 1 applies with delta=1/2. This gives the growing-width claim without relying on a maximum-degree theorem or the recent preprint claiming a linear maximum-degree threshold.

For fixed r>=3, the earlier theorem gives
tau(K_{r,n}) log(rn)/(rn) -> (r-1)/r^2,
maximized uniquely at r=3 among integers r>=3 (the function is strictly decreasing after 2). For r=2 the separately proved O(sqrt(n)) bound gives limit zero; r=1 is a star with tau=2. Taking K_{3,floor(t/3)} yields the lower coefficient 2/9. If the upper coefficient over all complete bipartite graphs with rn<=t exceeded 2/9 along a sequence, pass to a subsequence where r tends to infinity or is a fixed integer; the growing-width and fixed-width bounds contradict it, using monotonicity of m/log m for m large. Bounded m contributes only O(1).

Moreover the strictly smaller fixed-width coefficients for r>=4, the zero limit for r=1,2, and the growing-width zero limit imply any sequence attaining asymptotic coefficient 2/9 has r=3 eventually; otherwise one of those subsequences would exist. Then the fixed-width asymptotic implies rn/t -> 1, since if m/t<=1-epsilon along a subsequence, m/log m <= (1-epsilon+o(1))t/log t (or bounded m is negligible). The list-chromatic correction is O(sqrt(t)) for all graphs by degeneracy, proving the same subclass coefficient for tau-chi_l.

## Scope and next directions

This closes the complete-bipartite extremal problem at the leading-constant level, including both growing part sizes. It does not show that arbitrary bipartite graphs, or arbitrary simple graphs, have coefficient at most 2/9. The degree-sensitive inequality (1) is independent of the fixed-width theorem, and may be useful in isolating the configurations of multiple high-degree vertices which are the remaining candidates for larger coefficients. Audit (2), (3), (5), and the adapted ordering in (7); all arguments are analytic. No new original-problem count is requested.
