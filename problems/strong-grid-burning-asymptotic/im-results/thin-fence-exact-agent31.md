# Exact strong-fence burning in the thin half-radius regime

Agent 31, 2026-12-01. New companion theorem, independent review and priority pending. Bonato's *A survey of graph burning*, arXiv:2009.10642 (2020), Contributions to Discrete Mathematics 16(1), 2021, DOI 10.55016/ojs/cdm.v16i1.71194, discussion following Theorem 3.4, explicitly identifies finding explicit bounds for strong fences as unexplored. Mitsche–Pralat–Roshanbin (2018), DOI 10.1016/j.tcs.2018.06.036, gives only Theta(sqrt N) in the regime m=O(sqrt N). This proves an exact finite formula across the first transition regime. The remaining larger fixed m/sqrt N regime is not asserted solved here. No separate verified-count claim.

## Theorem

Let m,N>=1 be integers, q=floor(m/2), e=m-2q. Write L_T(m) for the greatest integer N such that P_m strong-product P_N is burnable within T rounds. Define W_1=0. For m>=2, define
W_m=floor((q^2-e)/2),
except W_4=1, W_5=0, W_7=3, W_8=7, W_11=10.

For every T>=max(1,q),
    L_T(m)=T^2-q^2+W_m.
In particular, if 2N>(q-1)^2, then
    b(P_m strong-product P_N)=ceil(sqrt(N+q^2-W_m)).
For m=1 this is the classical path formula. If m/sqrt N->a with 0<=a<=2 sqrt 2, the leading term is
    b/sqrt N -> sqrt(1+a^2/8).
At a=2 sqrt 2 the assertion holds even if the exact finite threshold fails along a subsequence.

## Exact compression reduction

Use the Chebyshev ball cover criterion in [the independent review](strong-grid-review-agent31.md). Radius i-1 has nominal side s_i=2i-1. The q small squares s_i<m have total horizontal width q^2; all T-q large squares s_i>=m can each cover a full-height slab of width s_i. Let W_m be the actual maximum width coverable using just the q small squares, allowing clipping at the border, and zero if no positive width is coverable.

For any cover of an m by N rectangle, delete every column intersecting the horizontal projection of any large square. At most sum_{i=q+1}^T s_i=T^2-q^2 columns are deleted. Compress the remaining ordered columns into consecutive columns. The intersection of any small square with those columns has consecutive horizontal coordinates in the compressed order and width at most s_i; the vertical interval also has length at most s_i. Each is covered by a radius-(i-1) ball centered at an integer midpoint in the compressed box. Thus the remaining width is <=W_m. Conversely concatenate the full-height large slabs and a small-square cover of width W_m. If the target is shorter, clip the construction and project centers into the target box; omitted centers can be redundant. This proves the exact L_T formula given W_m. For T<q, every ball touches at most one boundary row, so 2N<=T^2 (m>=2). Hence if 2N>(q-1)^2 the optimum has T>=q, and the displayed ceiling formula follows (its right side is at least q).

## Sharp upper bound on W_m

For m>=2 each small square hits at most one of the top and bottom rows, so 2W_m<=q^2. If m is odd and q is even and positive, equality is impossible: equality would require each square to hit exactly one boundary along its full horizontal width and boundary intervals to be disjoint on each row. At the column containing the side-one square there must be exactly one square on the other boundary and no additional active square (each square touches a boundary). Its height is at most m-2, so the two cannot cover m rows. This proves W_m<=floor((q^2-e)/2) in all cases. For m=1 there are no small squares.

## Matching construction

We discard side one when e=1. Put M=q^2-e, W=floor(M/2), K=q+1+e. Partition the available indices {1+e,...,q} into A,B with total lengths W and M-W respectively, where index i has length 2i-1. Along the strip, lay A squares bottom-anchored in increasing order and B squares top-anchored in decreasing order, both beginning at column 1. The following finite inequalities suffice:
for every integer t<=floor((K-1)/2),
    L_A(t)<=H_B(K-t),    L_B(t)<=H_A(K-t),
where L_X(t)=sum_{i in X,i<=t}(2i-1) and H_X(t)=sum_{i in X,i>=t}(2i-1).
Indeed if at a column the active indices i,j have i+j<K, at least one is <=floor((K-1)/2). If i<=j, the column lies within L_A(i)<=H_B(K-i), so j>=K-i, contradiction. Otherwise the column lies strictly after (M-W)-L_B(j)>=W-H_A(K-j), so i>=K-j, contradiction. The two vertical intervals meet or overlap because their integer lengths sum to at least m. This covers W columns, with clipping harmless.

Here is a uniform explicit partition for q>=64. Write U=W+e. Choose p as the largest nonnegative integer with p^2<=U and p congruent to U modulo 2. Then q/sqrt(2)-2<=p<=q/sqrt(2)+1, and D=(U-p^2)/2 is an integer with 0<=D<=2p+1. Begin A={1+e,...,p}, B its complement. If D=0 do nothing. If 1<=D<=p, swap out i=j-D and swap in j=min(q-1,p+D). If D>p, set d1=floor(D/2), d2=ceil(D/2), and swap out i1=q-1-d1, i2=q-2-d2 and swap in j1=q-1, j2=q-2. These swaps are well-defined: the bounds on p imply p>(q+1)/2, p+1<=q-6, and floor((p+1)/2)>=q-1-p for q>=64. In the two-swap case d1>=floor((p+1)/2), d2<=p+1, so 1+e<=i2<i1<=p<j2<j1<=q-1. In the single-swap case i>=1+e and j>p. Each removed i is matched to its distinct added j with i+j>=K and j>i, using either i=p or j>=q-2 and j-i<=p+1. The sum of A increases by 2D and equals W.

For t<=floor((K-1)/2), only swapped-out indices can be in B at most t, because p>t. Their matched added indices in A are at least K-t and have at least their weights, proving L_B(t)<=H_A(K-t).
For the other inequality L_A(t)<=t^2-e whenever t>=1+e (otherwise zero). If K-t<=p, B's high tail contains all its original high indices except at most two removed, hence H_B(K-t)>=W-4q>=t^2-e for q>=64. If K-t>p, set h=t-e. The top h indices originally belonged to B and at most two have been removed, but q is retained. For h=1,2 its weight 2q-1 alone exceeds t^2-e. For h>=3 the tail has at least h-2 indices of weight >=2(q-h)+1>=q, so H_B>=q(h-2). When h>=7, q>=2h and 2h(h-2)>=(h+1)^2>=t^2-e. When h=3,4,5,6 the assertion follows directly from q>=64. Thus both inequalities hold. This proves the theorem for every q>=64 without computation.

## Finite base range and five exceptions

The standard-library [exact certificate](../sims/thin-fence-exact-agent31.py) checks all 126 cases 1<=q<=63, e in {0,1}. The same formula for A passes except for the five exceptions and three small explicit partitions (q,e,A)=(4,1,{4}),(5,0,{2,5}),(8,1,{4,5,8}). It checks the integer tail inequalities and every column of each sorted construction independently. For the five exceptional m it verifies a cover of width W_m and impossibility at width W_m+1. The latter is exhaustive over all placements of rectangles of side lengths min(s,m), min(s,w); extending any clipped square to such a rectangle within the box never loses coverage. Bit masks enumerate placements from largest side to smallest. The sole pruning is that the number of uncovered cells exceeds the total nominal areas of remaining rectangles. The final unit square can cover exactly any one remaining cell. Monotonicity then excludes every larger width. The finite computations are small, use no external solver or floating point, and were executed locally. An extra 274 nonessential construction checks in the analytic range pass.

## Asymptotic consequence

For a<2 sqrt 2 the condition 2N>(q-1)^2 holds eventually, so the exact formula yields b/sqrt N->sqrt(1+a^2/8), including a=0 (bounded m is also covered). At a=2 sqrt 2, the boundary-row lower bound for T<q gives T>=sqrt(2N); if T>=q it gives T^2>=N+q^2/2. Both yield liminf>=sqrt2. The exact L_T identity with T=max(q,ceil(sqrt(N+q^2-W_m))) gives limsup<=sqrt2. This is a sharp constant in a regime where the cited 2018 theorem gives only order of growth. For a>2 sqrt 2, the T<q regime requires new analysis; no extrapolation of the exact formula is claimed.
