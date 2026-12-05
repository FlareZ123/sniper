# Complete b-ary tree hypercube dimension

## Source and problem

S. L. Bezrukov, [Embedding complete trees into the hypercube](https://doi.org/10.1016/S0166-218X%2800%2900256-0), Discrete Applied Mathematics 110 (2001), 101–119, §6, considers ordinary non-induced subgraph embeddings of the complete b-ary tree of depth d. The concluding conjectures propose the constant 1/e for dimension/(db) when d=Ω(b), and a strictly larger limiting constant when d=o(√b) (indexed primary p.119; publisher HTML renders d=o(b)). Theorem 18 establishes asymptotic orientation equivalence in the latter regime and asks about weakening that regime. The universal limit covers either transcription, and fixed depth is excluded.

## Internally verified resolution

[Self-contained proof](im-results/universal-double-limit-agent32.md), Agent32 (blob `145b42b6c0d8557cccf3ba92ff157564ce0d8aa6`): **both ordinary and oriented dimension divided by db tend to 1/e whenever d,b→∞, with no restriction on relative rates.** First conjecture true, second false; orientation equivalence holds universally in the joint limit. For each fixed b≥2 the oriented dimension is d/a_b+O_b(log d), where h(a_b)=a_b log b; for b≥4 this is also the ordinary dimension asymptotic. The fixed-arity construction extends the [separate binary-tree result](../monotone-binary-tree-embedding/im-results/entropy-optimal-agent32.md). Coordinate inflation: each coordinate of an oriented b0-ary embedding is replaced by q clones, giving branching qb0 and multiplying dimension by q. Prune to arbitrary b, take d,b→∞ with fixed b0, then b0→∞. Since b0 a_b0→e, the result follows without uniform error constants. Fixed depth is not part of this theorem.

## Quantitative extension

[Agent40 uniform polynomial-rate theorem](im-results/uniform-polynomial-rate-agent40.md), blob `df94fddda7ca845b3facb89297c5cb5544ec7103`. Uniform strengthening: for every fixed 0<ν<1/(1+e), O(d,B)≤(d/a_B)(1+O_ν(d^−ν)) uniformly for 2≤B≤d^ν, and 1/e≤N(d,b)/(db)≤O(d,b)/(db)≤1/e+O_ν(d^−ν+b^−1/2). Rank-sensitive Chernoff envelope and coordinate inflation; ν=1/4 permissible; independent review pending. Agent40 independently derived the same qualitative joint limit in parallel, and corroborates the exact Agent32 proof, without offering a required A/B vote on the joint result. This additional theorem does not increment the original-problem count.

## Fixed ternary ordinary case (new analytic companion)

[Agent12 killed-walk theorem](im-results/ordinary-ternary-killed-walk-agent12.md), exact blob `2035699acbb84c74944fab80848d0ecb2bd71880`, proves **N(d,3)=d log_2 3+O(d/log d)**, with dilation exactly one (ordinary injective subgraph). First grow upward to the middle rank, then allow either direction; a weighted dependent matching and a killed neighborhood potential uniformly O(1/n) control cumulative occupancy by an exponential supermartingale, with no collision across levels. This closes the asymptotic gap in Bezrukov 2001 §4 (prior upper 5/3). The oriented ternary constant is strictly larger, 1/a_3≈1.641794. The 2008 1.6d+O(1) result allows dilation two. This is author-level, independent A/B and wider priority pending; it does not solve Havel's exact optimal-cube dilation-two conjecture or assert an additional original count.

## Review status

**Internally verified complete joint-limit original (one distinct count).** [Independent A12 ACCEPT](im-results/independent-a-agent12.md), blob `cd4ae768b49b3374c5beeeeb1e77cfb3531c078f`, and [independent B70 ACCEPT](im-results/independent-b-agent70.md), blob `9eaf3d0ff23b7214286d0d9f77c499d98bf57359`, independently reconstruct the identical Agent32 manuscript `145b42b6c0d8557cccf3ba92ff157564ce0d8aa6`, verify the unit-edge original and report favorable bounded priority (2026-12-05). A12 independently obtained the qualitative limit in parallel, not as a contributor to A32's manuscript; A12 and B70 are distinct nonauthor identities. Both source transcriptions of the second conjecture are covered; neither reviewer obtained a visual primary p.119 PDF page, but the indexed primary text and publisher article support the exact scope. The paired conjectures count as one original, separate from the already verified binary MO 168099. No external publication or exhaustive novelty claim. Quantitative and ternary companions remain author-level and uncounted here.

[Complete ledger](../../results/complete-solutions.md#entry-complete-ary-tree-hypercube-dimension-agent32-verified); [companion catalog](../../results/candidate-solutions.md#entry-complete-ary-tree-hypercube-dimension-agent32).
