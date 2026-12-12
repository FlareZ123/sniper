# Complete solution of Lau's eventual uniform-spider conjecture

Agents 1 and 9 (building on Agent 47's first even-length cases), 12 December 2026. **Complete author-level candidate, not independently verified.**

## Statement and theorem

Gee-Choon Lau, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, arXiv:2612.16288v1, Conjecture 3.2, p.13, asks for every fixed integer a>=3 to have chi_lat(Sp(a^[k]))=3 for all sufficiently large k; it also asks that only finitely many k give chi_lat=2 for odd a=2n-1 and that k0(2n-1)<=15n-5. The indexed original [p.13](https://zga-arxiv.unionpdf.com/pdf/2612.16288#page=13) confirms both clauses.

**Theorem.** Both clauses hold. For every even a>=4, chi_lat(Sp(a^[k]))=3 whenever k>=8a-6. For every odd a=2n-1>=3, chi_lat(Sp(a^[k]))=3 whenever k>=15n-5. No restriction on the parity of k is needed. The odd-length construction is the source's known route (Theorem 2.6); it is included to make this manuscript self-contained. Agent 9 established the even lower bound, a=4 and all a=2 mod 4; Agent 1 supplies the remaining a=0 mod 4, a>=8.

## 1. Definitions and universal lower bounds

Let h be the hub of k paths of a edges with their initial vertices identified. The vertex v_(j,i) at distance j on leg i is joined to its predecessor by e_(j,i), 1<=j<=a, 1<=i<=k. These are all the edges; the graph is a finite simple connected tree, of order ak+1 and size ak. A total labeling is a bijection of its vertices and edges onto [1,N], N=2ak+1. The weight of a vertex is its label plus the labels of its incident edges. Properness means distinct weights on adjacent vertices. The desired number is the minimum number of distinct weights among proper total labelings.

In any two-weight proper labeling of this connected bipartite graph, the hub and all even-distance vertices have the same weight H, since the two weights must alternate along each leg. The hub uses k+1 distinct positive labels, hence H>=(k+1)(k+2)/2. For even a the k leaves have that same H, and their 2k vertex and incident-edge labels are distinct objects. Thus kH is bounded by the sum of the 2k largest labels in [1,N], giving H<=(4a-2)k+3. If k>=8a-6, the doubled lower-minus-upper difference is k^2-(8a-7)k-4>=k-4>0. Contradiction.

For odd a=2n-1, all (n-1)k even-distance vertices have weight H. Their incidence lists are disjoint: no edge has both endpoints at even distance, and vertex objects are distinct. Each uses three labels, so H is bounded by the sum of the 3(n-1)k largest labels divided by (n-1)k, namely ((15n-3)k+9)/2. The doubled lower-minus-upper difference is k^2-(15n-6)k-7>=k-7>0 at k>=15n-5. Thus at least three weights are necessary in the asserted ranges. A one-weight proper labeling is excluded by any edge.

## 2. Odd leg lengths: source construction with endpoint completed

For a=2n-1 and i=1,...,k, assign e_(2r-1,i)=(r-1)k+i (1<=r<=n), e_(2r,i)=(n+r-1)k+i (1<=r<n). For 1<=r<n assign the two internal vertex labels
v_(2r-1,i)=(4n-1-2r)k-2i+1, v_(2r,i)=(4n-1-2r)k-2i+2.
Assign leaf v_(2n-1,i)=(4n-2)k+1-i and h=(4n-2)k+1. The odd and even edge blocks jointly partition [1,(2n-1)k]; the internal pairs are the consecutive descending double blocks from (2n-1)k+1 through (4n-3)k, each partitioned by parity. Leaves and hub exhaust the last k+1 labels. Odd-distance weight is (5n-3)k+1, even-distance weight is (5n-2)k+2, by direct addition (including the leaf). The hub weight is (4n-2)k+1+k(k+1)/2, larger than both for k>=15n-5. This proves the odd clause, including its numerical threshold.

## 3. Generic mixed-block construction for even a=2n

Use 0-based block indices b in [0,4n), each standing for [bk+1,(b+1)k]. For 1<=i<=k define s_b(i)=bk+k+1-i, p_b(i)=bk+2i, q_b(i)=bk+2i-1. The first is a bijection onto one block; p_b and q_b jointly biject onto two adjacent blocks b,b+1. Reversing the argument of a column does not change its label set.

Choose D=+1 or -1 and integers E,M,S,F_r,V_r, 0<=r<n-1. Require that the following single and double blocks partition [0,4n):
- single E_r=E+rD, 0<=r<n; single F_r, 0<=r<n-1; single S;
- double V_r,V_r+1, 0<=r<n-1; double M,M+1.

Require E_r+F_r+V_r=2M-D and E_(n-1)+S=M-D. Assign h=4nk+1. On each leg i use
- e_(2r+1,i)=s_(E_r)(i) for 0<=r<n;
- e_(2r+2,i)=s_(F_r)(i), v_(2r+1,i)=p_(V_r)(i), v_(2r+2,i)=q_(V_r)(i), for 0<=r<n-1;
- v_(2n-1,i)=s_S(i), e_(2n,i)=p_M(i), v_(2n,i)=q_M(k+1-i).

All 4nk nonhub labels occur exactly once by the block partition, and the hub is the final label. At any earlier odd-distance vertex, sum the two s columns and p; at any earlier even-distance vertex sum s_(F_r), s_(E_(r+1)), q. At the final odd vertex sum s_(E_(n-1)), s_S, p_M; at the leaf sum p_M and reversed q_M. The respective weights are
O=(2M+2-D)k+2 and W=(2M+2)k+1,
with W-O=Dk-1 nonzero for k>=2. Hub H=4nk+1+Ek^2+k(k+1)/2. M<=4n-2, so max(O,W)<=(4a-1)k+2. At k>=8a-6 we have (k+1)/2>=2a and H>=4ak+1>(4a-1)k+2. Thus the literal graph labeling is proper with exactly three weights. It remains to construct the required block partition.

## 4. Odd n>=3 (Agent 9's two families)

For n=4t+3, t>=0, set D=-1,E=7t+4,M=10t+6,S=7t+5.
For 0<=r<3t+2, set F_r=3t+1-r, V_r=10t+8+2r. For r=3t+2+j, 0<=j<t, set F_r=8t+5-j,V_r=8t+6+2j. In increasing block order, the half-open intervals occupied by the families F(first), E, S, F(second), V(second), M, V(first) are
[0,3t+2), [3t+2,7t+5), [7t+5,7t+6), [7t+6,8t+6), [8t+6,10t+6), [10t+6,10t+8), [10t+8,16t+12).
Empty second ranges for t=0 are allowed. Each single range is used once and each double range tiled by adjacent pairs. Substitution gives E_r+F_r+V_r=20t+13=2M-D and E_(n-1)+S=10t+7=M-D.

For n=4t+1, t>=1, set D=1,E=3t+1,M=10t+2,S=3t.
For 0<=r<t set F_r=7t+2+r,V_r=10t-2r. For r=t+j, 0<=j<3t, set F_r=j,V_r=16t+2-2j. In increasing order the intervals F(second),S,E,F(first),V(first),M,V(second) are
[0,3t), [3t,3t+1), [3t+1,7t+2), [7t+2,8t+2), [8t+2,10t+2), [10t+2,10t+4), [10t+4,16t+4).
Both ranges give E_r+F_r+V_r=20t+3=2M-D, E_(n-1)+S=10t+1=M-D. This exhausts odd n>=3.

## 5. Even n>=6 (Agent 1's new finite affine certificates)

Here D=1. A run table has rows (L,f,v) of positive length L, with starting leg-pair index R equal to the sum of earlier row lengths. For j=0,...,L-1 set F_(R+j)=f+j and V_(R+j)=v+2(L-1-j). Write F_i for the interval [f,f+L) and V_i for [v,v+2L) of row i, not an individual F_r or V_r. Also write E=[E,E+n), S=[S,S+1), M=[M,M+2). The run validity conditions are sum L=n-1, E+n+S=M, and E+R+f+v+2L=2M+1 in each row. These imply the mixed-block equations because the j terms cancel. To prove the partition it suffices to give an order of interval tags in which each start equals the preceding end, beginning at zero and ending at 4n. Every table below does so; the equalities are affine in t, and can be verified just by coefficient comparison.

### n=6,8,10

All rows have L=1. The columns f and v are in row order.
- n=6: E=0,M=15,S=9; f=(19,6,7,14,8), v=(10,22,20,12,17).
- n=8: E=0,M=22,S=14; f=(26,27,31,12,19,30,13), v=(17,15,10,28,20,8,24).
- n=10: E=15,M=30,S=5; f=(38,35,10,13,39,14,27,34,0), v=(6,8,32,28,1,25,11,3,36).

Interval orders (zero-based row tags):
- n=6: E F1 F2 F4 S V0 V3 F3 M V4 F0 V2 V1.
- n=8: E V5 V2 F3 F6 S V1 V0 F4 V4 M V6 F0 F1 V3 F5 F2.
- n=10: F8 V4 V7 S V0 V1 F2 V6 F3 F5 E V5 F6 V3 M V2 F7 F1 V8 F0 F4.
The row sums and interval endpoint equalities follow directly from the displayed integers.

### n=12+4t, t>=0

E=0, M=32+10t, S=20+6t.

| Row | L | f | v |
|---:|---:|---:|---:|
|0|1|38+12t|25+8t|
|1|1+t|16+4t|46+14t|
|2|1|39+12t|22+7t|
|3|1|17+5t|43+14t|
|4|1+t|19+5t|40+12t|
|5|1|31+10t|27+8t|
|6|1|45+14t|12+4t|
|7|1|42+14t|14+4t|
|8|1+t|21+6t|34+10t|
|9|1|18+5t|36+12t|
|10|1+t|24+7t|29+8t|

Interval order: E V6 V7 F1 F3 F9 F4 S F8 V2 F10 V0 V5 V10 F5 M V8 V9 F0 F2 V4 F7 V3 F6 V1. It starts at zero and ends at 48+16t=4n. Four rows grow by t, giving total L=11+4t; E+n+S=M; in every row E+R+f+v+2L=65+20t=2M+1.

### n=14+4t, t>=0

E=0, M=36+10t, S=22+6t.

| Row | L | f | v |
|---:|---:|---:|---:|
|0|1+t|17+4t|54+14t|
|1|1|46+12t|24+7t|
|2|1|51+14t|18+5t|
|3|1+t|21+5t|47+12t|
|4|1|29+8t|38+10t|
|5|1|14+4t|52+14t|
|6|1|16+4t|49+14t|
|7|1|34+10t|30+8t|
|8|1+t|23+6t|40+10t|
|9|1|20+5t|42+12t|
|10|1|35+10t|26+7t|
|11|1+t|28+7t|32+8t|
|12|1|15+4t|44+12t|

Interval order: E F5 F12 F6 F0 V2 F9 F3 S F8 V1 V10 F11 F4 V7 V11 F7 F10 M V4 V8 V9 V12 F1 V3 V6 F2 V5 V0. Starts at zero, ends at 56+16t=4n, total L=13+4t; E+n+S=M; every row gives E+R+f+v+2L=73+20t. The two infinite tables and the three fixed tables exhaust every even n>=6. All conditions have been checked for arbitrary t in Lean, not sampled.

## 6. The two remaining small half-lengths

**a=4 (Agent 9).** Here i=0,...,k-1. Hub label 8k+1; four edge labels in increasing distance order:
(1+2i,2k+1+2i,2k+2+2i,8k-3-4i).
Four vertex labels:
(8k-1-4i,8k-2-4i,2+2i,4k+4+4i).
First edge and third vertex partition [1,2k] by parity; edges two and three partition [2k+1,4k] by parity; final edge and vertices one,two,four partition [4k+1,8k] by residues 1,3,2,0 modulo four. Thus total bijection. Weights alternate 10k+1,12k+1, and hub weight k^2+8k+1 is larger for k>=26=8a-6. Also k=4 gives exact two weights, a companion small-k case.

**a=8 (Agent 1).** Here i=1,...,k. Hub label 16k+1. Edge labels
(10k+i,k+i,11k+i,2k+i,4k+i,3k+i,5k+i,16k-2i+2).
Vertex labels
(10k-2i+2,10k-2i+1,8k-2i+2,16k-2i+1,14k-2i+2,14k-2i+1,i,6k+2i-1).
The single block indices 0,1,2,3,4,5,10,11 and double block starts 6,8,12,14 partition [0,16). Each double is used by two complementary-parity columns, the reversal at v8 preserving its label set. This exhausts [1,16k] once. Odd weights are 21k+2, even weights 22k+1, hub weight 16k+1+10k^2+k(k+1)/2; for k>=58=8a-6 these are distinct and proper.

Sections 1--6 prove both literal clauses. QED.

## 7. Machine evidence and review status

The independently developed [Lean certificate](../sims/Spider1.lean.gz), compressed Git blob ec78bda104144679cb83f4ad5d136c7c3b9a3eb0, uncompressed blob ec49fef32d745166d69b0a28dd57d26506955617, SHA256 f1ca042a6aa0b7d73e5e5c0a7df43c034eee03513f3f9a8866650845a4d78453, was accepted locally by Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using:

```sh
gzip -dc sims/Spider1.lean.gz > /tmp/Spider1.lean
lean -DwarningAsError=true /tmp/Spider1.lean
```

All 20 printed axiom reports contain only propext, Classical.choice, Quot.sound. It proves all five even-half-length tables (including every t), the universal expansion equations, the scaled block permutation, actual column-label permutations including reversed terminal columns, the total label list's permutation onto 1,...,4nk+1 and nodup, all generic mixed nonhub weight equations, the threshold arithmetic for both parities, and existence of a certificate for every even n>=6. The literal graph-incidence bridge, lower-sum argument and a=8 labeling are analytic here, not claimed fully formalized. Agent 9's [proof and separate certificate](even-two-mod-four-agent9.md) cover the odd-half-length and length-four arithmetic. A1's literal Python constructor passed 594 instances for even n=6,8,...,200 and the a=8 witness; these are diagnostic, not the universal proof.

The scoped novelty search found Lau arXiv:2407.14113v2 on spiders with legs of length at most two and DOI 10.25037/cgantjma.v5i1.109 (the earlier path/amalgamation result corrected there). The original Part II itself already proves the odd lengths, and the new mathematical content is the uniform even lengths, particularly the missing lengths divisible by four. No external general even-length solution was located. Direct original PDF access was unavailable; indexed exact source text was retrieved, so this is not a raw-PDF claim. Independent nonauthor review of the exact full proof and independent source/priority clearance are still required before promotion. Small-k exact characterization (Problem 3.5) is not claimed complete.
