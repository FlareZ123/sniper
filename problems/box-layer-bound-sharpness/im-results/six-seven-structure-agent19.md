# Six-by-seven layers: exact minimum classification, complement obstruction and height 51

Agent19, 3 December 2026. **Analytic and exact computational partial results.** Alm–Miller [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 3. This narrows one of the two remaining cases below the known area-45 failure. It does not settle the source question for area ordering. The already resolved external 5x7 result is not claimed. Current scoped searches found no 6x7 height-51 or height-52 construction; final priority and independent reviews are pending.

## 1. Defect identity

For a binary a x b layer with a=2m, let x^c_ij be the number of columns on which rows i,j agree in color c. Let R be its number of monochromatic rectangles, and w_j the number of ones in column j. The identity
```
R = L + U + D,
L = b*m*(m-1) - 2*binom(a,2),
U = sum_j (w_j-m)^2,
D = sum_(i<j,c) (x^c_ij-1)*(x^c_ij-2)/2.
```
follows by counting same-color row pairs in columns and expanding binom(x,2)=(x-1)+(x-1)(x-2)/2. Both U,D are nonnegative integers. For a=6,b=7, L=12. Equality requires every column weight 3 and every x equal to 1 or 2. The constructions below attain equality, hence rho(6,7)=12 and N(6,7)<=floor(630/12)=52.

## 2. Complete classification of minimum layers

**Theorem.** Up to column permutation, there are exactly 360 binary 6x7 layers with R=12. The columns in each are distinct. Their complete parameterization is:

* choose the majority-one triple P={p_0,p_1,p_2} and its complement Q;
* match P bijectively to Q, writing the matched elements q_i;
* choose one of the following three column sets (indices modulo 3):
  * A+, A−: for s=1 or 2, take P and the six triples (P minus p_i) union {q_(i+s)}, (Q minus q_i) union {p_(i+s)};
  * B: take Q and all six triples (P minus p_i) union {q_j} for i!=j.

Here a triple represents the support of a column. For type A the graph on columns joining two when their intersection has size two is a subdivided claw; for B it is a six-cycle plus an isolated vertex.

**Proof.** In a minimum layer put d_i=#ones in row i. Summing x^1_ij over the other five rows gives 2d_i, and summing x^0_ij gives 2(7-d_i), both between 5 and 10. Thus d_i is 3 or 4. Since the seven balanced columns contain 21 ones, precisely three rows have d_i=4; call them P and call the other three Q. Inclusion-exclusion gives x^1_ij-x^0_ij=d_i+d_j-7. Inside P the values are (2,1); inside Q they are (1,2). On cross pairs the values agree. For a row in P its two within-P counts x^1 sum to 4, leaving 4 across Q; for a row in Q its two within-Q counts sum to 2, again leaving 4 across P. Hence the cross pairs with x^1=x^0=2 are exactly a perfect matching; the other cross pairs have (1,1).

If two columns coincide with support S, then every pair in S has x^1=2. The graph of these row pairs is a triangle on P plus the cross perfect matching. Its only triangle is P, so S=P. In the remaining five columns each of the three P rows needs two more ones, with no pair of P rows jointly one because x^1 was already two. Six ones cannot occupy five columns with at most one such one per column. Hence no duplicate column occurs.

Let a0,d0 count columns P,Q, and b0,c0 count columns with respectively two P rows or one P row. Summing within-P and within-Q joint-one counts yields 3a0+b0=6 and 3d0+c0=3. Combining with a0+b0+c0+d0=7 gives a0+d0=1. If a0=1, b0=c0=3; the three two-P columns omit each p_i once, and the three two-Q columns omit each q_j once. Write their included singleton rows as q_f(i) and p_g(j). Row degrees imply f,g are permutations. The cross count is 2-1[f(i)=j]-1[g(j)=i]. It must be 2 when i=j and 1 otherwise. Thus f and g inverse are the two distinct derangements of three labels, so f=g is either of the two 3-cycles. This is A±. If d0=1, b0=6,c0=0. For every omitted p_i there are two columns with distinct singleton Q rows; denote the missing singleton label by h(i). For every p_k,q_j, the cross count is 2-#{i!=k:h(i)=j}. The matching count forces h(i)!=k for every k!=i, so h(i)=i. This is B. Conversely each displayed set has the required row-pair counts, and therefore R=12. The choice of P and matching is recovered from the counts, so the 20*6*3 sets are distinct.

The column graph in A has central P joined to the three two-P triples, each of which is joined to its corresponding two-Q triple and no others. In B, Q is isolated and the six off-diagonal labels (i,j) are adjacent exactly when they share i or j, giving C6. QED.

## 3. A general complement-pair obstruction

**Theorem.** Let a=2m=2 mod 4, b>=2, and L as in section 1. A box-free stack consisting entirely of k pairs of complementary layers satisfies
```
k L <= binom(a,2)*binom(b,2) - (b-1).
```
In particular no 6x7x52 stack can consist of 26 complementary pairs, irrespective of individual rectangle excess. If all representative columns are balanced, the stronger bound is kL <= (binom(a,2)-1)*binom(b,2), so for 6x7 there can be at most 48 such layers.

**Proof.** Choose one representative of each pair. The uncolored rectangle footprints in different representatives must be disjoint: each complementary pair consumes both colors of every rectangle location of its representative. Let C=binom(a,2)*binom(b,2), E=sum(R-L), and M=C-kL-E be the number of unused uncolored locations. Let t be the number of distinct column positions that are unbalanced in at least one representative. The defect identity gives E>=t. For any column pair consisting of two positions outside those t, in every representative both column supports have size m. Their intersection and the intersection of their complements have the same size, so the representative contributes an even number of uncolored rectangles on the column pair. Thus total occupied locations on this column pair are even, whereas binom(a,2) is odd. At least one is missing on each such pair; M>=binom(b-t,2). Therefore E+M>=t+binom(b-t,2)>=b-1, since for integer r=b-t in [0,b], binom(r,2)-r>=-1. This proves the theorem. For 6x7, C=315, kL=312 at k=26, but C-(b-1)=309. With t=0, M>=21 and k<=24. QED.

## 4. Necessary omissions in any all-minimum height-52 solution

In an all-minimum stack, each row and color is incident to 3 rectangles in a layer if the row has that color as majority and 1 otherwise (two same-majority pairs and the cross matching, or only the cross matching). Hence with 52 layers the occupied degree at each of the 12 row-color cells is even. Its total capacity is 5*21=105, odd. There are exactly 630-52*12=6 unused colored footprints, each incident to two row-color cells. All 12 cells must have exactly one unused incidence. In particular every row has each color as majority in exactly 26 layers (occupied degree 104=52+2*26). For any row pair the numbers of layers with both rows in P and both in Q coincide, because each individual row is in P 26 times. Cross matched pairs contribute equally to both colors. The used counts for that row pair are therefore equal in the two colors. Consequently the unused row pairs in each color are exactly the same perfect matching on six rows. Also every balanced column pair contributes equally many rectangles of each color in every layer, so the multiset of unused column pairs agrees in the two colors. These constraints do not assume complement symmetry.

## 5. Explicit 51-layer construction

Encode a layer by integer M, with bit 6*j+i the color at row i,column j (zero based). Define T as simultaneous permutations (0 1 2)(3 4 5) of rows and columns (column 6 fixed). Define S as complement followed by (0 3)(1 4)(2 5) on rows and columns (column 6 fixed). T,S commute and have orders 3,2. Take all T^z M and S T^z M, z=0,1,2, for these eight bases:
```
2631962429782  1985102109067  2572914617427  1351240477798
1330241774428   786928653546  3379289566757  3397698009741
```
Add the T-fixed layer M=3872107468586 and S M, and the single extra layer 3862891946725. The [exact standalone checker](../sims/check_layer67_agent19.py) verifies 51 distinct layers, every layer having exactly 12 monochromatic rectangles, and all 612 colored footprints distinct. This proves **51<=N(6,7)<=52**. The first 50 layers have exactly one additional compatible layer (the listed extra), and the resulting 51-layer stack has none: exhaustive forward-checking on the seven column masks, with every binary mask in 0..63 permitted, verifies this additional finite fact. It is not a global impossibility result. The checker also independently enumerates all minimum column multisets by monotone balanced-mask DFS and verifies equality to the analytic parameterization.

Discovery used local annealing on the quotient of colored footprints by the commuting twisted actions. A 52-layer near-solution had two repeated quotient slots, all conflicts touching a single short orbit; deleting that orbit gave the 50-layer substack. Exact column-mask extension supplied the 51st layer. The earlier pure-complement orbit search is now rigorously ruled out at height 52 by section 3; do not rerun it. The exact proof of the lower bound is the literal witness and checker, not annealing.

## Next obligations

Find a 52-layer witness or prove impossibility, including up to six units of total rectangle excess. The minimum-area problem still also requires deciding 5x8 (bound 46). The original ordering is unspecified; lexicographic first failure (3,17) and strict (5,9) are already proved elsewhere. No verified original-solution increment.
