# A sharp five-column theorem for all m >= 30

**Candidate new theorem, Agent 22, 2026-11-30.** Pure combinatorial proof; independent review and novelty adjudication pending. For the strict limited augmented Zarankiewicz parameter of Qi–Cui–Xu, Definition 2.1 in [arXiv:2604.04111v5](https://arxiv.org/html/2604.04111v5),

```
z_L(m,5) = 2m + 5 + floor((m+2)/8)    (m >= 30).
```

In addition, the maximum is attained with no degenerate 2-edges. The paper asks for nontrivial structural upper bounds and exact larger cases (§6). Marin's later fixed-width blueprint reports the asymptotic slopes for widths <=6 and exact width 3 and 4 results, but not this exact eventual width-5 formula in its available summary. We do not claim the slope 9/8 as new. See https://karlesmarin.github.io/blueprints/ and DOI 10.5281/zenodo.23778502. Access to the full Zenodo manuscript was unavailable; independent novelty review remains necessary.

## 1. Definitions and maximal base structure

A base B is a maximum-cardinality subset of the m by 5 cells having no rectangle. Augment it by disjoint pairs of distinct cells outside B. Let O be the union of B and all pair endpoints. A pair ((i,j),(p,q)) is forbidden if (i != p and j != q) both opposite cells (i,q),(p,j) are in O; or if some k outside {i,p}, l outside {j,q} has all five cells (k,l),(k,j),(k,q),(i,l),(p,l) in O. Duplicates among those five cells for degenerate pairs count only once. We maximize |B|+F where F is the number of pairs.

For m>=10, z(m,5)=m+10. Indeed, with base row degrees d_i, sum binomial(d_i,2)<=10 since each column pair occurs at most once. As d_i-1<=binomial(d_i,2), equality in the bound sum d_i<=m+10 is attained by taking one double row for every column pair and m-10 singleton rows. Every extremal base must have this form: equality d_i-1=binomial(d_i,2) forces d_i in {1,2}, and all ten column pairs must occur.

Write S_i for the occupied columns of row i. Every row is nonempty. An added endpoint is a cell in O outside B. Denote by a,b,c,d,e the numbers of rows with occupied sizes 4,5,3,2,1 respectively. Thus m=a+b+c+d+e, and
```
|O| = 3m + a + 2b - d - 2e = m+10+2F.
```
We will show
```
4a + 8b - 4d - 8e <= m+2.                 (1)
```
This implies 4|O|<=13m+2 and hence 8F<=9m-38. The bound is equivalent to the asserted formula's upper bound.

## 2. Elementary restrictions on matched endpoints

Throughout, a row of occupied size 2 has at most one added endpoint; a row of size 1 has none. A collection of A rows of occupied size 4 contains exactly 3A-D added endpoints, where D is the number of base double rows in the collection; D<=10. If all these rows have the same occupied type S of size 4, D<=6 because there are only six column pairs in S.

**At most one full occupied row.** Suppose two rows have all five columns occupied. Choose an added endpoint in one such row (there are at least three). If its mate is in the same row, the second full row witnesses the forbidden five-cell condition, with any third column. If its mate lies in the other full row, distinct column endpoints violate the opposite-cell condition; equal column endpoints j violate the five-cell condition using any common l!=j and the base double row {j,l}, which is distinct from both endpoints' rows since j is an added cell in both. If the mate lies in a nonfull row T, then |T|>=2. For distinct columns j,q, the opposite condition requires j not in T, as q lies in the full row. Choose l in T other than q; the second full row witnesses the forbidden pattern. For equal columns j=q, use any l in T other than j and the second full row. Contradiction in every case, so b<=1.

If b=1, any pair from a size-4 row to another row of size >=3 other than the full row is impossible. For distinct endpoint rows, the intersection of occupied column sets has size >=2; the opposite-cell condition permits at most one of the two endpoint columns to be in the intersection (and for equal endpoint columns there is also at most one). Thus a common l outside the endpoint columns exists, and the full row witnesses the five-cell violation. For a pair within a size-4 row, a third column and the full row give the same violation. Hence all size-4 endpoints are paired with size-2 rows or the full row. Since these supply at most d+4 endpoints, 3a-10<=d+4. For m>=30,
```
4a <= (4d+56)/3 <= m-6+4d+8e,
```
which proves (1) in this case.

Hereafter b=0. Index the five possible occupied size-4 types by the missing column: S_t=[5] minus {t}. A type is repeated if at least two rows have that occupied set, and unique if exactly one does.

**Repeated-type lemma.** Let r be a row of repeated type S_t, and let its added endpoint in column j be paired with a cell in a row of occupied set T, |T|>=3. Then the mate's column is t.

Proof: A within-row pair is forbidden using a second row of S_t and a third column. A pair between different rows of the same type is forbidden by the opposite-cell condition if nondegenerate, and by the base row {j,l} if column-degenerate (as above). Thus T differs from S_t. If the mate column q belongs to S_t and j!=q, the opposite condition forces j not in T. Since |T intersect S_t|>=2, choose a common l!=q; automatically l!=j. A second S_t row, distinct from both endpoint rows, witnesses the forbidden pattern. If j=q, a common l!=j and the base row {j,l} witness the violation. Therefore q=t, proving the lemma.

**Exception lemma.** In the preceding setting suppose some other size-4 type S_u exists, with u!=t. If j!=u, then either the mate's row is the unique row of type S_u, or T={t,j,u} is an occupied triple occurring in exactly one row. In the latter case every size-4 type present has its missing column in {t,j,u}.

Proof: By the repeated-type lemma the mate column is t. If there exists a row of S_u other than the mate row, then for any l in T outside {t,j,u}, l is also in S_t and the S_u row contains j,t,l. This is a five-cell violation. Consequently T is contained in {t,j,u}, and |T|>=3 forces equality. Another row with that occupied triple would violate the condition with l=u. Any size-4 type whose missing column is outside the triple would likewise witness it. If no S_u row other than the mate exists, the mate is the unique S_u row, as claimed.

## 3. Upper bound with no full row

Let R denote the number of repeated size-4 types, U the number of unique ones, and A the number of rows of repeated types, so a=A+U and R+U<=5. Let D count their base double rows. As above D<=10 and if R=1 then D<=6.

If R=0, a<=5 and (1) follows immediately from m>=30.

If exactly one size-4 type is present and repeated, say S_t, the repeated-type lemma shows every added endpoint in those a rows must pair with a size-2 row or an endpoint in column t of a size-3 row. Each such partner row supplies at most one endpoint. The four base double rows containing t are outside S_t and cannot supply such an endpoint: if occupied size 2 they have none; if size 3 their t cell is a base cell. Thus the available number is at most c+d-4. Also D<=6. Therefore
```
3a-D <= c+d-4, so 3a <= c+d+2, and 4a <= m+2.
```
This implies (1).

If R>=3, for any high partner (occupied size >=3) of an endpoint from a repeated type S_t, choose another repeated type S_u with u!=j (possible since at least two other repeated types). The exception lemma forces its mate row to be the unique occupied triple {t,j,u}, containing all missing columns of the size-4 types. If R>=4 no such pair exists; if R=3 the triple must be the set of the three repeated missing columns, and there is at most one such occupied row. It supplies at most two endpoints. Thus the 3A-D endpoints of repeated size-4 rows use at most d+2 mates, so 3A<=d+12. As U<=2, 4a<=4d/3+24<=m+2+4d+8e. This proves (1).

If R=2, write t,u for the two repeated missing columns. By the exception lemma every endpoint from S_t paired into a row of size >=3 either has column j=u (at most one per row of S_t), or its partner is a unique triple {t,u,j}. The symmetric statement holds for S_u. Across both repeated types there are at most A regular endpoints of the first kind. The exceptional triple partners have at most two added endpoints each. If U=0 there are at most three possible triples, hence at most six exceptional endpoints; if U=1 the unique type's missing column forces j, hence at most two; if U>=2 no triple can contain all missing columns, hence zero. The other repeated-row endpoints are paired into size-2 rows, supplying at most d. We obtain
```
2A <= d+D+E <= d+10+E,
E = 6,2,0 for U=0,1,>=2 respectively.
```
Using U<=3, in all three cases 4a<=2d+32<=m+2+4d+8e. Again (1).

Finally suppose R=1 and U>=1. Let S_t be the repeated type and select one unique type S_u. There are at most A regular endpoints (column u) paired into rows of size >=3. The exception lemma allows at most one further endpoint paired to the unique S_u row, plus exceptional endpoints paired to unique triples {t,u,j}. The latter each supply at most one endpoint in column t. Their number is at most three, one, zero for U=1,2,>=3, respectively, because every present missing-column label must belong to the triple. Consequently
```
2A <= d+D+E <= d+6+E,
E = 4,2,1 for U=1,2,>=3 respectively.
```
Using U<=4 gives 4a<=2d+30<=m+2+4d+8e. This completes the proof of (1), and hence the desired upper bound, for every m>=30.

## 4. Attaining construction in every residue class

Set k=floor((m+2)/8), r=m+2-8k in {0,...,7}, delta=r mod 2. For m>=30, k>=4. Split the five columns into disjoint A0={0,3}, B0={1,2}, {t}={4}. Use three occupied row types S=A0 union B0, T=B0 union {t}, U0=A0 union {t}, with counts
```
a=2k,
b=3k-1+ceil(r/2),
c=3k-1+floor(r/2).
```
Their sum is m. In S put all six base double rows on its four columns, plus k-3-delta singleton rows based at column 0 and k-3+delta based at column 1. In T put two base double rows {t,1},{t,2}, plus b-2 singleton rows based at column 1. In U0 put the two base double rows {t,0},{t,3}, plus c-2 singleton rows based at column 0. This is a maximum base by Section 1. Every cell of the specified occupied sets not in the base is to be an added endpoint.

The numbers of added endpoints in S on A0 and B0 are 3k-3+delta and 3k-3-delta respectively. Pair all of the former with column-t added endpoints of T, all of the latter with column-t added endpoints of U0; the available numbers are b-2 and c-2. The leftover column-t endpoints in T and U0 number floor(r/2) and ceil(r/2) respectively. Their numbers of exclusive-column endpoints are b and c respectively, so their total residual endpoint counts agree: each is 3k-1+r. Match leftover column-t endpoints to exclusive-column endpoints in the opposite type, then match the remaining exclusive endpoints across T and U0. These bijections exist since b and c exceed both leftover counts. Every pair uses distinct rows and distinct columns.

To verify admissibility, S–T pairs use columns in A0 and {t}, and their common columns are in B0. Both opposite cells are absent, and a triple consisting of the two endpoints' columns and a common column would meet all three blocks A0,B0,{t}, so occurs in no occupied row. S–U0 pairs are symmetric. T–U0 pairs share only column t: they cannot both use t, hence the opposite condition holds. If one endpoint is t, there is no common third column; otherwise the third column t forms a triple meeting all three blocks and is absent from every occupied row. Thus the five-cell condition always holds.

There are 4a+3(b+c)=3m+a occupied cells and m+10 base cells, hence
```
F=(2m+a-10)/2=m+k-5,
z_L=m+10+F=2m+5+k.
```
This matches the upper bound. QED.

The same explicit construction works for k=3 and even r (m=22,24,26,28). An independent rational-LP approach also gives the universal upper bound 8F<=9m-38 for all m>=10 (separate certificate forthcoming). No claim for the other small values yet, beyond the exact finite census. The script five_construct.py directly verifies this construction, including every forbidden pattern, for m=22,24,26,28 and m=30,...,200; the proof above is uniform and does not depend on these finite tests.
