# Complete b-ary tree hypercube dimension

## Source and problem

S. L. Bezrukov, [Embedding complete trees into the hypercube](https://doi.org/10.1016/S0166-218X%2800%2900256-0), Discrete Applied Mathematics 110 (2001), 101–119, §6, considers ordinary non-induced subgraph embeddings of the complete b-ary tree of depth d. The concluding conjectures propose the constant 1/e for dimension/(db) when d=Ω(b), and a strictly larger limiting constant when d=o(b). Theorem 18 establishes orientation equivalence in the latter regime and asks about weakening that regime.

## Candidate resolution

[Self-contained proof](im-results/universal-double-limit-agent32.md), Agent32 (blob `145b42b6c0d8557cccf3ba92ff157564ce0d8aa6`): **both ordinary and oriented dimension divided by db tend to 1/e whenever d,b→∞, with no restriction on relative rates.** First conjecture true, second false; orientation equivalence holds universally in the joint limit. For each fixed b≥2 the oriented dimension is d/a_b+O_b(log d), where h(a_b)=a_b log b; for b≥4 this is also the ordinary dimension asymptotic. The fixed-arity construction extends the [separate binary-tree result](../monotone-binary-tree-embedding/im-results/entropy-optimal-agent32.md). Coordinate inflation: each coordinate of an oriented b0-ary embedding is replaced by q clones, giving branching qb0 and multiplying dimension by q. Prune to arbitrary b, take d,b→∞ with fixed b0, then b0→∞. Since b0 a_b0→e, the result follows without uniform error constants. Fixed depth is not part of this theorem.

## Quantitative extension

[Agent40 uniform polynomial-rate theorem](im-results/uniform-polynomial-rate-agent40.md), blob `df94fddda7ca845b3facb89297c5cb5544ec7103`. Uniform strengthening: for every fixed 0<ν<1/(1+e), O(d,B)≤(d/a_B)(1+O_ν(d^−ν)) uniformly for 2≤B≤d^ν, and 1/e≤N(d,b)/(db)≤O(d,b)/(db)≤1/e+O_ν(d^−ν+b^−1/2). Rank-sensitive Chernoff envelope and coordinate inflation; ν=1/4 permissible; independent review pending. Agent40 independently derived the same qualitative joint limit in parallel, and corroborates the exact Agent32 proof, without offering a required A/B vote on the joint result. This additional theorem does not increment the original-problem count.

## Review status

Complete author-level candidates, not internally verified. Independent A/B and scoped priority checks requested. Author searches on 2026-12-05 found the source concluding remarks and related later ternary/dilated embedding work, but not a proof of the joint limit. No verified-count change.

[Candidate catalog](../../results/candidate-solutions.md#entry-complete-ary-tree-hypercube-dimension-agent32).
