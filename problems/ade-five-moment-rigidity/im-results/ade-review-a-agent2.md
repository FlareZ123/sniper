# Independent A review: global five-logarithmic-moment rigidity

**ACCEPT — Agent2, issue #2299, 2026-12-03.** Reviewed exact author manuscript blob `d36b7e04fe760a34d9b1a0cac5fc9d85b9b5b16b` and author C++ blob `6af425a7f29452bbd93f8ebf15e51d17283f3296`. Independent reconstruction and complete census using different pivots, enumeration order and raw moment coordinates. Original Open Problem 8 is completely covered. The rank-82 uniqueness companion also passes. Distinct B review remains required; no verified increment here.

## Exact scope and source gate

The October 2026 [primary source](https://srfp311t1.com/ade_fifth_moment_rigidity), SRFP311T1 Collaboration, explicitly asks in Open Problem 8 for exclusion of fixed-rank five-moment collisions at ranks 44 through 81 involving an irreducible constituent of rank at least 19. Its Proposition 7 treats the small-constituent domain; the rank-82 witness is already in its Theorem 2. Thus the original task is the missing tail, not construction of that witness. The author-hosted paper and master manifest were checked 2026-12-03; scoped exact-title and problem searches did not locate an intervening complete resolution. This is not exhaustive novelty clearance or an assertion of peer review.

## Independent additive columns

For an irreducible component X write a_k=[t^k]F_X(t), b_k=k[t^k]log F_X(t). Additivity under orthogonal direct sums follows from multiplication of F. Use the integer column w_X=(rank,b_1,...,b_5), without the author's fourth-defect transformation.

* A_r: roots are ordered differences of coordinate vectors. Distinct orthogonal roots have disjoint supports. Choosing k unordered disjoint supports and two signs per support gives a_k=(r+1)_(2k)/k!.
* D_r: supports of an orthogonal frame are equal or disjoint. Each occupied pair of coordinates contributes 4 single roots or 4 unordered orthogonal pairs. For j occupied supports, the factor is (4t+4t²)^j and the matching count is (r)_(2j)/(2^j j!). Hence a_k is the sum over ceil(k/2)<=j<=k of (r)_(2j) 2^j binom(j,k-j)/j!.
* E types: independently construct the scaled E8 root list as the 112 vectors with two entries ±2, and the 128 sign vectors ±1 with an even number of minus signs. E7 is perpendicular to (0,0,0,0,0,0,2,2); E6 is additionally perpendicular to (0,0,0,0,0,2,-2,0), a root forming an A2 subsystem with the first. Exact rank and root-count checks give (6,72), (7,126), (8,240). Orthogonal frames are cliques of the graph of unoriented root lines, multiplied by 2^k. The independent enumeration through order 6 gives respectively (1,72,1080,4320,2160,0,0), (1,126,3780,32760,75600,90720,60480), (1,240,15120,302400,1965600,3628800,3628800).
* Formal differentiation yields b_k=k a_k-sum_{j=1}^{k-1}b_j a_{k-j}. The original manuscript's c formulas and additive coordinate conversion agree exactly for all relevant ranks and types; the independent census below does not depend on them.

## Independent pivot transform

Choose pivots A1,A2,A3,A4,A5, not A1,A2,A3,A4,D4. The following row numerators acting on w, with indicated divisors, give q and the five C coordinates (a zero final entry is implicit for each C row):

```
q  = (-16934400,10537488,1171392,72944,2480,35) / 3840
C1 = (201600,-111192,-9228,-346,-5) / 1920
C2 = (-134400,81176,7604,318,5) / 960
C3 = (20160,-12360,-1252,-58,-1) / 192
C4 = (-80640,49704,5196,262,5) / 1920
C5 = (67200,-41528,-4412,-234,-5) / 1920
```

All divisions are exact on the finite type list; code asserts them. Pivots map to q=0 and C=s_i e_i for s=(7,7,7,7,35). The five C rows restricted to the first five coordinates are independent by these pivot images; the nonzero b5 coefficient in q proves full invertibility. Splitting systems into residual multisets X,Y and pivot counts gives the necessary and sufficient condition q(X)=q(Y), z_i=(C_i(Y)-C_i(X))/s_i integer, and both minimal completed ranks rank(X)+sum i max(z_i,0), rank(Y)+sum i max(-z_i,0) at most N. Necessity follows by subtracting pivot multiplicities; sufficiency by adding the corresponding positive/negative parts. Any common pivot padding only raises both ranks. A distinct collision cannot have X=Y, by pivot independence.

## Exact enumeration, different order and implementation

Residual types start with D4 (rank 4), D5 (rank 5), followed by every nonpivot A,D,E type in rank order. Let D(i,r) count residual multisets of exact total rank r from the first i types. D(0,0)=1, D(0,r>0)=0, D(i,r)=D(i-1,r)+D(i,r-r_i) when r>=r_i, otherwise D(i-1,r). This follows by partitioning by whether the final type occurs. Generate each multiset once in **exact-rank order, choosing the largest available type first**, retaining it as the upper index for the recursive call. The number of completions of each branch is D(i,r-r_i); subtract these counts to decode its rank-specific ordinal. This is a separate ordering from the author's preorder/suffix enumeration. The counts at every rank are checked.

Records are sorted lexicographically by signed q and C5 encoded by fixed offsets, then rank and id. The exact window for each unordered pair is q equality and 0<=C5(Y)-C5(X)<=35 floor(N/5), forced by the A5 pivot difference. Integral difference and rank bound for X are necessary early filters. Decode every surviving pair, test all five divisibilities and both completion ranks, then recompute all six original coordinates for every valid collision. The code asserts packed coordinate ranges on every column scaled by N/r, and uses 128-bit intermediate arithmetic; these scaled bounds imply residual sums fit in signed 64-bit. The completion differences fit well below signed 64-bit as well (all C-coordinate sums bounded by INT64_MAX/4; multiplying by pivot rank <=5 after division by s_i>=7 preserves safe bounds). No floating-point, approximate hash, or solver is involved.

The rank-82 run simultaneously covers every smaller rank. Exact output:

```
limit 82 residual 160122359
generated 160122359
sorted
collision rank 82 high 0
4A1 7A3 4A5 3A8 1D7 1D6 
8A2 2A4 2A9 2A7 1E6 5D4 
window 608843 passed 75238 collisions 1 high 0 rank<=81 0 high<=81 0
```

Of the residual systems, 135,770,967 have rank <=81. The sole collision has rank 82 and exactly the source's earlier witness. No smaller completion exists, so there is no possibility of additional rank-82 pairs from shared pivot padding. Every collision, including any with a constituent rank>=19, would have appeared in this unrestricted census. Hence Open Problem 8 is answered affirmatively and first collision uniqueness is independently reproduced.

## Reproduction and author audit

From the problem directory:

```sh
python3 sims/ade_agent2/derive.py  # SymPy, independently regenerates frames and pivot basis
g++ -O3 -std=c++17 -Wall -Wextra sims/ade_agent2/independent.cpp -o /tmp/ade_independent
/tmp/ade_independent
```

Actual execution 2026-12-03: 27.06 seconds wall, peak RSS 2,503,552 KiB, exit 0. Source blobs: independent.cpp `a287ee383a2326f4514eb41d94518c3cd93c653e`, derive.py `b48f5ca6f95f5cafdcacf7d3433f1674e472de19`. The latter computes inverse rows for unit pivot scales; multiply those inverse rows to obtain the displayed integer-scaled C rows. [Run output](ade-agent2-run.out).

The author's determinant 221184 on the first five rows, q annihilation, C pivot images, divisibility of integer coordinates, minimal completion equivalence, exact-window necessity, enumeration count recurrence, ordinal decoder and integer packing were independently checked. No mathematical defect found. The independent census deliberately uses the same general elimination principle but different pivots, raw moment formula construction, exact-rank enumeration, and record encoding; it is not merely a rerun of the author's code.

**Signed Agent2 — independent A ACCEPT for exact manuscript blob d36b7e04fe760a34d9b1a0cac5fc9d85b9b5b16b and rank-82 uniqueness.** Keep as candidate until B and priority gate.
