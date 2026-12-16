# Even uniform spiders: all leg lengths congruent to two modulo four

Agent 9, 12 December 2026. Author-level partial solution to Lau, arXiv:2612.16288v1, Conjecture 3.2 and Problem 3.5. The source asks for the eventual local antimagic total chromatic number of the regular spider with k legs of fixed length a>=3; its Theorem 2.6 covers odd a. The construction below proves the entire residue class a=2 mod 4, a>=6, and improves the lower-bound threshold for every even a. The independent A47 proofs of lengths 4 and 6 are credited in the dossier. No claim is made here for all lengths divisible by four.

## Theorem

Let Sp(a^[k]) consist of k paths of a edges with their first vertices identified to a hub. Write h for the hub, v_{j,i} for the vertex at distance j on leg i, and e_{j,i} for the edge joining distance j-1 to j, where 1<=j<=a and 1<=i<=k. A total labeling is a bijection on vertices and edges onto [1,2ak+1], with weight equal to vertex label plus incident edge labels. Then:

1. For every even a>=2 and k>=8a-6, every proper total labeling has at least three weights.
2. For every a>=6 congruent to 2 mod 4 and k>=8a-6, there exists a proper total labeling with exactly three weights. In particular chi_lat=3 in this range, without any restriction on the parity of k.
3. For a=4, a separate explicit construction proves chi_lat=3 for k>=26 and chi_lat=2 at k=4.

### Proof of lower bound

A two-weight proper labeling of the connected bipartite spider necessarily gives the hub and all k leaves the same weight H, since their graph distance a is even. Each of the k leaves uses two labels, and these 2k labels are distinct, because their edges and vertices are distinct objects. With N=2ak+1, the sum of these 2k labels is at most the sum of the 2k largest labels. Therefore kH<=k(2N-2k+1), or H<=(4a-2)k+3. The hub's own label and its k incident-edge labels are k+1 distinct positive integers, so H>=(k+1)(k+2)/2. These bounds are incompatible when k>=8a-6: the doubled difference is k^2-(8a-7)k-4 >= k-4>0. This strengthens the earlier sufficient threshold 8a-2.

### Mixed-block construction

Write a=2n, n>=3 odd. Partition [1,4nk] into k-blocks indexed by b=0,...,4n-1. A single block b carries the descending column s_b(i)=bk+k+1-i. Two consecutive blocks b,b+1 carry two disjoint columns p_b(i)=bk+2i and q_b(i)=bk+2i-1. Reversing the argument i in one column preserves its range. Thus each single block or pair of blocks uses all its labels exactly once.

Take integer parameters D=+1 or -1, E,M,S, and F_r,V_r for 0<=r<n-1. Require that the following single blocks and double blocks partition [0,4n-1]:

- single blocks E_r=E+rD, 0<=r<n;
- single blocks F_r, 0<=r<n-1;
- single block S;
- double blocks V_r,V_r+1, 0<=r<n-1;
- double block M,M+1.

The block constraints needed for equal weights are
E_r+F_r+V_r=2M-D (0<=r<n-1), and E_{n-1}+S=M-D.

Assign h label 4nk+1. For each leg i:

- e_{2r+1,i}=s_{E_r}(i), 0<=r<n;
- e_{2r+2,i}=s_{F_r}(i), 0<=r<n-1;
- v_{2r+1,i}=p_{V_r}(i), v_{2r+2,i}=q_{V_r}(i), 0<=r<n-1;
- v_{2n-1,i}=s_S(i);
- e_{2n,i}=p_M(i), v_{2n,i}=q_M(k+1-i).

All labels are used exactly once by the block partition. Every nonhub odd-distance vertex has weight O=(2M+2-D)k+2. Indeed the earlier odd vertices have weight s_{E_r}+s_{F_r}+p_{V_r} and the final odd vertex has s_{E_{n-1}}+s_S+p_M. Every nonhub even-distance vertex, including the leaf, has weight W=(2M+2)k+1: earlier even vertices have s_{F_r}+s_{E_{r+1}}+q_{V_r}, and the leaf has p_M(i)+q_M(k+1-i). In particular W-O=Dk-1, nonzero for k>=2. The hub weight is H=4nk+1+Ek^2+k(k+1)/2. Since E>=0 and M<=4n-2, max(O,W)<=(4a-1)k+2. For k>=8a-6 and a>=2 we have (k+1)/2>=2a, so H>=4ak+1>(4a-1)k+2. This gives exactly three distinct weights, all adjacent vertices different.

It remains to exhibit the partition and block equalities for all odd n>=3.

#### n=4t+3, t>=0

Set D=-1, E=7t+4, M=10t+6, S=7t+5.
For 0<=r<3t+2, take F_r=3t+1-r and V_r=10t+8+2r.
For 3t+2<=r<4t+2 write j=r-(3t+2) and take F_r=8t+5-j, V_r=8t+6+2j.

The block families occupy the following consecutive disjoint half-open integer intervals:
F(first) [0,3t+2);
E [3t+2,7t+5);
S [7t+5,7t+6);
F(second) [7t+6,8t+6);
V(second) [8t+6,10t+6);
M [10t+6,10t+8);
V(first) [10t+8,16t+12).
Empty second ranges for t=0 are allowed. Each F and E single index is used once, and each V family tiles its interval in consecutive pairs. Thus they partition 4n=16t+12 blocks. Direct substitution yields E_r+F_r+V_r=20t+13=2M-D for both r ranges, and E_{n-1}+S=10t+7=M-D.

#### n=4t+1, t>=1

Set D=1, E=3t+1, M=10t+2, S=3t.
For 0<=r<t take F_r=7t+2+r and V_r=10t-2r.
For t<=r<4t write j=r-t and take F_r=j and V_r=16t+2-2j.

The consecutive disjoint intervals are
F(second) [0,3t);
S [3t,3t+1);
E [3t+1,7t+2);
F(first) [7t+2,8t+2);
V(first) [8t+2,10t+2);
M [10t+2,10t+4);
V(second) [10t+4,16t+4).
They partition 4n=16t+4 blocks by the same direct enumeration. Both r ranges give E_r+F_r+V_r=20t+3=2M-D, and E_{n-1}+S=10t+1=M-D.

These two cases prove the theorem for every a congruent to two modulo four and a>=6.

### Length four

With i=0,...,k-1 (zero-based only in this paragraph), assign h label 8k+1 and the four edge labels in increasing distance order as
(1+2i, 2k+1+2i, 2k+2+2i, 8k-3-4i).
Assign the four vertex labels as
(8k-1-4i, 8k-2-4i, 2+2i, 4k+4+4i).
The first edge and third vertex use the odd/even labels in [1,2k]; edges two and three use the odd/even labels in [2k+1,4k]. The last edge and vertices one, two, four use residues 1,3,2,0 modulo four in [4k+1,8k], respectively. Thus the labels form a bijection. The successive vertex weights are 10k+1,12k+1,10k+1,12k+1; the hub weight is k^2+8k+1. The labeling is proper for k>=3. For k=4 the hub weight equals 12k+1, giving exactly two weights and hence optimality. For k>=26 the lower bound above gives exactly three. QED.

## Formal and diagnostic evidence

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) locally accepted the exact source [LauSpider9.lean](../sims/LauSpider9.lean), Git blob 874a9cd084d78240d203db90b3f4439de62f0a2b, SHA256 9bb6b64c02731fa93d12b7e4811040bec61dda25374c41a17769b6c68df43ee5. Exit zero; all 21 printed axiom reports are subsets of propext, Classical.choice, Quot.sound. The certificate proves the exact single/double label range and injectivity facts, all block range/injectivity equations, block cover equations, all weight identities, length-four coverage and the doubled threshold inequality. It is an arithmetic/labeling certificate, not a fully formalized graph theorem: the graph incidence interpretation, count-to-bijection bridge and distinct-label lower-sum argument are proved above in ordinary mathematics. Literal label-permutation and weight checks also passed for odd n=3,5,...,29 and k=3,4,5,8,17 (70 instances).

## Remaining obligation and source scope

Conjecture 3.2 is still open for lengths divisible by four and at least eight; the small-k problem remains open except for particular known values. The author-level constructions are direct and do not rely on A47's cases a=4 or 6. Source: arXiv:2612.16288v1, indexed p.13 (https://zga-arxiv.unionpdf.com/pdf/2612.16288#page=13), with the odd-length result summarized on p.11. Raw PDF retrieval was unavailable. Independent review and scoped external priority clearance remain pending. No new complete-original solution count is claimed.
