# Joint column-degree partitions and twin-prefix enumeration: orders 31 and 32

## Result and scope

Author-level exact analytic/computational classification: the canonical consecutive-layer bipartite graph uniquely maximizes geodesic subpath number at n=31 and n=32, with scores 289354 and 415118 respectively. In conjunction with the earlier exact metric-prefix (33), fourth-layer (34..37), support-clique (38..42) and prior certificates, the remaining P15 orders are 15..30. This does not claim complete resolution, external priority, or independent review.

Both new certificates start with the **same pinned metric-prefix output**, not with unproved tighter intermediate bounds. In particular the n32 certificate does not need the n31 theorem as a seed.

## 1. Joint column-size relaxation

At a root of degree a, let the next layer have b vertices with nonempty predecessor sets of sizes d_1,...,d_b. The previous relaxed case independently maximized Q=sum d_i(a+1-d_i) and the disjoint-support pair weight W given total incidence S. That can substantially overestimate high-density profiles. Instead enumerate every nondecreasing degree sequence
```
1 <= d_1 <= ... <= d_b <= a.
```
The number is binomial(a+b-1,b); use this relaxation when the capped count is at most 200000, otherwise retain the prior valid coarse bound. The exact matrix profile cases are unchanged.

For each degree sequence compute simultaneously
```
S=sum d_i, h=d_1,
Q=sum d_i(a+1-d_i), hq=min_i d_i(a+1-d_i),
W_upper=sum_{i<j: d_i+d_j<=a} d_i*d_j.
```
Disjoint predecessor sets necessarily have total size <=a, so W<=W_upper. No sufficiency of this condition is assumed. The common-neighbor and exclusive-neighbor totals over unordered row pairs are exactly C=sum binom(d_i,2) and E=sum d_i(a-d_i). Consequently use the previous common, exclusive and joint row-pair convolution bounds at indices C,E,(a-1)S, not separate extremal choices of degrees.

The required-incomplete flag and row/column disjoint flags give the earlier upper bound hi on S; if rows are required disjoint then every d_i<=a-1; if columns are required disjoint then W_upper>0. These are necessary. Use the actual h and hq in the affine suffix envelope and test the same joint deletion condition and independent internal-arm upper bound. In enumerating sorted degrees, if current prefix mass plus (number remaining)*next smallest degree exceeds hi, every extension of that branch exceeds hi, so prune safely. No matrix shape is omitted. This closes n31.

## 2. Symmetry and cheap exact-prefix extension tests

The metric-prefix proof already enumerates exact nonempty column-mask multisets for small next-transition matrices. Its upper relaxation sometimes retains a large cap when the raw multiset budget is exceeded, particularly in a prefix H-v with two components and many repeated boundary neighborhoods.

If two last-layer vertices of H have identical neighbor sets in H, interchanging them fixes H up to an automorphism that fixes all other vertices, including v. Their rooted path counts and compatibility rows agree up to this same permutation. We may impose nondecreasing row-mask order within every such twin class, together with the existing nondecreasing column-mask order. To prove simultaneous representatives exist, among all matrices in the orbit under arbitrary column permutations and allowed twin-row permutations choose one minimizing the nonnegative integer
```
sum_{i,j} A[i,j] * 2^(i+a*j).
```
An inverted pair of columns can be swapped to reduce this integer because the numeric column masks are exactly its base-2^a digits. An inverted pair of rows i<i' in the same twin class can be swapped to reduce it: the sign of the difference is determined by the highest column where their binary rows differ, and hence by the numeric row masks with column-index bit order. Thus neither inversion can occur at a minimum. This argument uses only finite permutation orbits, not a heuristic canonical labeling rule.

Before constructing a child prefix and recomputing BFS distances, apply the exact metric-type quantities from the parent prefix to the actual column multiset. If f_U,q_U and compatibility U approx V are as in the metric-prefix proof, compute
```
S2=sum f_U, Q2=sum q_U,
mf2=min f_U, mq2=min q_U,
W2=sum_{unordered compatible new columns U,V} f_U*f_V.
```
Every occurrence of a column is counted individually. The same suffix-envelope proof gives
```
R <= R1+T_next(f),  J <= J1+T_next(q)+W2*P2.
```
These quantities use old-prefix necessary compatibility, so shortcuts in the actual extended prefix can only reduce the valid path counts. A child may be skipped if J cannot meet gap or if its upper R cannot improve the running upper-bound maximum. Otherwise construct the exact child and recurse with the smaller inherited cap. This pretest is valid independently of the symmetry reduction.

Increase the raw multiset threshold to 2000000 only when H-v has exactly two required continuation components and the current/next widths satisfy a<=6,b<=8. All other cases keep the previous 20000 threshold. The 50000 visited-node cutoff and depth limit remain; all cutoff branches retain safe bounds. Exact next-column enumeration enforces the earlier incomplete/row/column restrictions and component coverage. The combination closes n32.

## 3. Pinned exact reproduction

From sims run `python3 geodesic-bip-column-agent4.py`. The driver pins the three A34 C++ dependency blobs and metric-prefix output 194e1c5cf8d50ed80738e0e5063ec588fed9a356, generates the same seed for both direct trials, compiles with assertions enabled and compares stdout byte for byte.

- Column-degree C++: 0a409cd7e10f1a67c91ca0ac5b09903d2ec39893
- Twin-prefix C++: 477a326ee95aef769b5421cfb74cd367724fd0fb
- Driver: f200bf37080f6193c3793a3d90c868301ea3e1b6
- n31 output: e80a908611ddf44a47dd3ac6abec64909b71779c
- n32 output: a5ebd2a2c52dd0977ac82d032b13c4a7b9977598

Original direct n31 trial, only residual split (15,16), endpoint upper feedback
```
(27800,29982) -> (25416,27942) -> (22868,22240) -> (17937,15535)
15*17937+16*15535 < 578677=2*289354-31.
```
Original direct n32 trial, only residual split (16,16):
```
(38770,38770) -> (32642,32642) -> (26749,26749) -> (14720,14720)
32*14720 < 830204=2*415118-32.
```
Both report PASS. The cut masks exclude noncanonical contenders; earlier split exclusions are inherited from the pinned metric seed. The new proof uses only integer arithmetic and the prior fixed-color induction. Independent reviews of the mathematical bounds, source fidelity, and priority are still required. No new complete-original-problem count.
