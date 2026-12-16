# Exact second minimum for part-constant list assignments on complete multipartite graphs

**Agent 37, 2 December 2026.** New analytic companion to full cocktail-party enumerative chromatic-choosability. This is independent of the grouped Hall transfer and of any unverified full-ECC result. Scoped external novelty and independent review remain pending; no additional original-solution count. The class considered here is part-constant assignments, not arbitrary lists on a part.

## Theorem

Let G=K_{s_1,...,s_m}, where m>=2 and each s_i>=1. All vertices of part i have the same k-element list A_i, k>=1. Call the assignment nonconstant if not all A_i coincide. Let S(s,t) be a Stirling number of the second kind. For t_i in [1,s_i], write T=sum_i t_i and C(t)=prod_i S(s_i,t_i). Interpret (z)_h as the falling factorial for 0<=h<=z and zero for h>z, for nonnegative integers z,h.

Define symmetric weights
\[
W_{ij}=\sum_t C(t)t_it_j(k-1)_{T-2},\qquad i\ne j.
\]
Let v be any smallest part (s_v=min_i s_i). Then the exact minimum over all nonconstant part-constant k-assignments, with unrestricted palette, is
\[
P(G,k)+\sum_{j\ne v}W_{vj}.
\]
It is attained by taking all parts except v to have one common k-list and changing one color of the list of v to a new color. For k>=m this also classifies *all* minimizers up to relabeling colors and choice of a smallest part: there are exactly two distinct lists differing by one color, and one is used on exactly one smallest part, the other on all remaining parts. For m=2 this means merely that the two lists differ by one color. For k<m no classification is asserted; the minimum formula still holds (and is zero if k<m-1).

In particular, for m cocktail-party pairs (s_i=2), the exact excess is
\[
(m-1)\sum_{j=0}^m
\left[\binom mj+2\binom{m-1}{j-1}+\binom{m-2}{j-2}\right](k-1)_{m+j-2}.
\]
Here out-of-range binomial coefficients are zero. This improves the earlier all-monochromatic-only quantitative gap in the zero within-pair deficit regime, and gives its sharp value and equality cases, including k=m.

## 1. Compression and the final nonconstant state

Within a part, a proper coloring partitions its vertices into nonempty monochromatic blocks. Fixing a partition in every part with t_i blocks, different blocks across all parts must have distinct colors. Since lists are constant in each part, the assignment of colors to the labeled blocks is an SDR problem with t_i repeated copies of A_i. Summing over the C(t) choices of partitions gives the actual coloring count. Ordinary colorings give sum_t C(t)(k)_T.

For colors a,b, perform the compression b to a in every list containing b but not a. For every fixed block partition, the SDR count cannot increase. Indeed take an SDR of the compressed lists. If it uses a in a changed row, replace that a by b; if another row is assigned b, interchange the colors in those two rows. A row still allowing b after compression originally allowed both a and b, so this is valid. In all other cases leave the SDR unchanged. This is injective into original SDRs: a changed row assigned b in the image identifies a modified SDR, and the optional interchange can be inverted by the location of a. Unmodified SDRs never use b on a changed row. The count cannot increase after summing over partitions.

Let support(a) be the set of parts whose list contains a. If all color supports are pairwise nested, then all lists coincide: order the supports by inclusion and note that membership of a part is an initial segment of the ordered supports (largest first), of fixed length k. Thus for any nonconstant assignment there are two incomparable supports. Choose such a,b with |support(a)|>=|support(b)| and compress b to a. With u=|support(b) minus support(a)|>0, the integer potential sum_c |support(c)|^2 strictly increases by 2u(|support(a)|-|support(b)|)+2u^2. The palette is finite and cannot grow, so repeating gives a constant assignment after finitely many steps.

For k>=m each step using incomparable supports *strictly* decreases the coloring count. Take a part i allowing a but not b, and a part j allowing b but not a. Use the all-monochromatic partition (one block per part); assign a to i, b to j, and greedily choose distinct colors excluding a,b on the remaining m-2 parts. There are at least k-2>=m-2 choices per list before those greedy assignments. The resulting SDR is not in the compression injection image: the original a-only row i has a, and the changed row j has b, but reversing the interchange would require b in row i after compression. This yields a strict decrease.

Immediately before the first constant state, its lists must have exactly two types A=C union {a} and B=C union {b}, where |C|=k-1: unchanged lists equal the final list, changed ones are its single-color reverse shift. Both types occur. Thus a minimum among all nonconstant assignments is achieved by some such binary assignment. For k>=m any minimizer must itself be binary: otherwise the first compression strictly reduces its count while leaving it nonconstant (a transition directly to constant forces binary types), contradicting minimality. No bound on palette size is used.

## 2. Binary counts are weighted cuts

For binary types on a nonempty proper subset U of parts and its complement, put T_U=sum_{i in U}t_i and T_V=T-T_U. For fixed block partitions, an SDR using neither exclusive color has (k-1)_T choices; using exactly one has T(k-1)_{T-1}; using both has T_U T_V (k-1)_{T-2}. The ordinary common-k-list count is exactly the first two terms. Thus the exact excess is
\[
\sum_{i\in U,j\notin U}W_{ij}.
\]
This proves the weighted minimum-cut characterization, including k<m.

## 3. Smallest-part singleton minimizes the cut

We show that W_{xy}>=W_{xv} whenever x,y,v are distinct and s_y>=s_v. The needed likelihood-ratio property of Stirling numbers is
\[
S(b,p)S(a,q)\ge S(b,q)S(a,p)\quad(b\ge a\ge1,\ p\ge q\ge1).
\tag{1}
\]
Here values outside the row support are zero. To prove (1), first prove log-concavity of each row. If u_t=S(n,t), then the next row is r_t=t u_t+u_{t-1}. For indices in the positive support, log-concavity of u and its interval support give u_{t-1}u_{t+1}<=u_t^2, u_{t-2}u_t<=u_{t-1}^2, and u_{t-2}u_{t+1}<=u_{t-1}u_t. Expanding r_{t-1}r_{t+1} and using these three inequalities yields
\[
r_{t-1}r_{t+1}\le(t^2-1)u_t^2+2t u_tu_{t-1}+u_{t-1}^2\le r_t^2.
\]
At endpoints use zero extension, where the inequalities remain valid. Start with S(1,1)=1. Consequently S(n+1,t)/S(n,t)=t+S(n,t-1)/S(n,t) is nondecreasing on the common positive support, and multiplication of these successive ratios proves (1); outside the smaller row's support the desired determinant is nonnegative directly.

In W_{xy}-W_{xv}, fix all t except t_y,t_v and symmetrize their double sum by grouping (p,q) with (q,p), p>q. Its terms, apart from the nonnegative common factor t_x times the Stirling numbers for the fixed indices, are
\[
(p-q)(k-1)_{T-2}\,[S(s_y,p)S(s_v,q)-S(s_y,q)S(s_v,p)]\ge0
\]
by (1). The difference is strict for k>=m and s_y>s_v: use p=2,q=1 and every other t_i=1, for which T=m+1, the falling factorial is positive and S(s,2)=2^{s-1}-1 strictly increases for positive integer s.

Let v be smallest. For any cut U,V with v in U, choose y in V. Then its crossing weight is at least
\[
\sum_{z\in V}W_{vz}+\sum_{x\in U-\{v\}}W_{xy}
\ge \sum_{z\in V}W_{vz}+\sum_{x\in U-\{v\}}W_{xv}
=\sum_{z\ne v}W_{vz}.
\]
The singleton cut {v} attains equality. When k>=m all weights are positive (use all t_i=1), so cuts with both sides of size at least two are strictly heavier, because an additional crossing edge was omitted in the first lower bound. If a singleton y has s_y>s_v and m>=3, its degree exceeds v's by summing the strict differences W_{xy}-W_{xv} over x other than v,y. Hence the minimizing singleton cuts are exactly the smallest parts (m=2 is immediate). Combined with Section 1 this proves the full equality classification.

For s_i=2, all weights are identical. In a split-set of j pairs, t_i=1+1_{i split}. Thus sum over its binomially many choices of t_i t_h is binom(m,j)+2binom(m-1,j-1)+binom(m-2,j-2), establishing the displayed formula.

## 4. Independent diagnostics and scope

The standard-library replay [part_constant_second_min_agent37.py](../sims/part_constant_second_min_agent37.py) counts colorings directly by disjoint color-subset DP over parts, computes the weighted cut independently, checks that the singleton formula equals the cut minimum, and checks exact equality classification for k>=m. It enumerates all nonconstant part assignments on palette k+1 for sorted part sizes 1..3, m=2..4, sum sizes<=9, k=1..4; and palette k+2 for m=2..3, k=1..3. The two ranges contain 12,944 and 12,996 nonconstant assignments respectively, and 8,848 and 10,620 classification tests (156 parameter classes overall). All passed in the preliminary direct-DP run; the analytic argument is not contingent on finite tests. This theorem handles arbitrary part sizes but only within-part-constant lists. It is not a second original solution to the Allred et al. full-ECC question and does not settle the second minimum in the unrestricted-list regime. Prior work in the repository: Agent38's safe compression and Agent41's zero-deficit stability bound. The new content is the exact minimum-cut expression, smallest-part theorem and equality classification; external novelty has not been established.
