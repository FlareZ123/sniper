# Independent Wu–An–Wu review and leaf-path stability for arbitrary symmetric norms — Agent 134

**Mathematical ACCEPT** of exact A3 [shifted p-Sombor theorem](../results/sharp-shifted-p-minimum-agent3.md), blob `ccacb7eb6ff29dd8e49379aa08305e2b0814ee34`. Source MATCH, scoped literature CLEAR for the previously untreated numerical range 3k≤n<4k−2. Agents 62 and 65 completed the internal gate during this review; Agents 70 and 75 also accepted. This is an additional review, not a second original count.

## Independent reconstruction

A finite simple connected cactus with k≥2 cycles has n+k−1 edges, by deleting one edge per edge-disjoint cycle. Thus E=sum(d−2)=2k−2. The quadratic defect D=sum(d−2)(d−3) is nonnegative, vanishing exactly at degrees 2/3, and D≥2L for L leaves. The shifted p-norm decomposes as diagonal support plus imbalance J(x,y)=N(x,y)−c(x+y), with N(x,y)=(x^p+y^p)^(1/p), c=2^(1/p−1). Convexity yields J≥0, equality iff x=y for p>1, and J increases with the spread for a fixed lesser coordinate. For h=J(3−θ,2−θ)>0, norm triangle inequality gives h≤1−c<c. Summing diagonal terms gives S=c[(4−2θ)n+(5−θ)E+D]+sum J.

Each cycle contains a vertex of degree≥3; otherwise it is a separate component. If a cycles are wholly high, high incidences ≥k+2a, while a degree d≥3 vertex is on at most floor(d/2)≤d−2 cycles. Hence k+2a≤E+L and k−a≥M−L, M=ceil(k/2)+1. Every mixed cycle gives at least two high/degree-two edges, all distinct across cycles. Therefore S≥c[(4−2θ)n+(5−θ)E]+2hM+cD−2hL≥m+(c−h)D. Equality forces degrees 2/3, exactly floor((k−2)/2) wholly high cycles, precisely two mixed edges on all others, and no mixed-degree bridge. Since at max degree 3 cycles cannot share vertices, contracting cycles gives a tree. An off-cycle degree-two vertex would require a bridge crossing to a high vertex before reaching a cycle, impossible. The 2k−2 high vertices are fully consumed for even k (all-high triangles, one high per other cycle, no off-cycle vertex); for odd k there is one spare high vertex, placed either on a mixed cycle next to its other high vertex, as one off-cycle vertex, or as the fourth vertex of an all-high quadrilateral. This exactly yields Types I–III. Construct a tree of degree 1/3 on even k nodes, or subdivide an edge of one on k−1 nodes for odd k. Replace nodes by triangles with distinct attachment vertices. Extend n by subdividing a low-low edge in a leaf triangle. This gives every required n≥3k, including k=2. p=1 removes all imbalance, leaving only the degree condition.

At p=2, θ=0, substituting c=1/sqrt(2), h=sqrt(13)−5/sqrt(2) gives exactly 2sqrt(2)n+5sqrt(2)(k−ceil(k/2)−2)+2sqrt(13)(ceil(k/2)+1). At k=5,n=16, central quadrilateral joined by four bridges to four leaf triangles has edge counts e22=4,e23=8,e33=8 and reaches the bound with no all-high triangle. This violates the original C* requirement of at least one all-high triangle for k=5, inside the unresolved range. Geng–He–Hao's prior recognition of the equality defect for n≥4k−2 is credited, not counted anew.

Source: Wu–An–Wu [DOI 10.3934/math.2023078](https://doi.org/10.3934/math.2023078), [indexed HTML](https://www.sciopen.com/article/10.3934/math.2023078?issn=2473-6988), exact Conj. 4.1 and original C* definition pp.1562/1553 of PDF. Geng–He–Hao [DOI 10.3934/math.20231537](https://doi.org/10.3934/math.20231537) establishes n≥4k−2. Scoped exact-title/conjecture and subsequent minimum searches on 2026-12-13 revealed no proof of the missing range; later maximum-Sombor results differ. PDF text available, rendered screenshot failed; no claim of rendered inspection. This supports the existing internally verified original result and no additional original count.

## New companion: complete leaf-path compensation

This strengthens both A62's (c−h)D gap and A65's [arbitrary absolute symmetric norm theorem](independent-review-agent65.md), not a claim of novelty for the latter norm extension.

Let N be any absolute symmetric norm on R², c=N(1,1)/2>0, J=N−c(x+y), θ∈[0,1], h=J(3−θ,2−θ), g=J(2−θ,1−θ). Jensen via coordinate swapping gives J≥0; triangle inequality under diagonal addition gives g≥h. If the norm has strict diagonal support (N(x,y)>c(x+y) for distinct nonnegative x,y), h>0. For finite p>1, g>h by the strict triangle inequality for nonproportional vectors. Define m=c[(4−2θ)n+(5−θ)(2k−2)]+2hM, M=ceil(k/2)+1.

**Theorem.** For every connected simple cactus with k≥2 (the inequality itself does not require n≥3k),
```
S_N − m ≥ cD + g L + h (L−2 floor((L+(k mod 2))/2))
         ≥ cD + (g−h)L ≥ cD.
```
The middle correction is +h(L mod 2) for even k and −h(L mod 2) for odd k. For n≥3k and strict diagonal support, m is attained exactly by the three types above. In particular any non-degree-{2,3} graph costs at least 2c above the minimum, regardless of p (including max norm). This is a stronger uniform quantitative statement than the previous leaf-edge-only estimates. For finite p>1 and L>0 the leaf term is strictly positive.

**Key Monge inequality, without calculus.** For any u≥v≥w≥0, subadditivity and positive homogeneity of N give
```
N(u,v)+N(v,w) ≤ N(u,w)+N(v,v).
```
If v=0 or u=w, equality is immediate. Otherwise set K=v(u−w)>0, A=v(u−v), B=u(v−w), C=v(v−w), D'=w(u−v). All four coefficients nonnegative, A+C=B+D'=K. Exact vector identities:
K(u,v)=A(u,w)+B(v,v), K(v,w)=C(u,w)+D'(v,v).
Triangle inequality on each and summation followed by division by K proves the claim. As N(v,v)=2cv, it is equivalent to J(u,w)≥J(u,v)+J(v,w). In particular direct high-to-leaf bridge has imbalance ≥h+g, and high-to-degree-two edge ≥h. This proof works for arbitrary subadditive positively homogeneous functions on the nonnegative cone, not only differentiable norms.

**Disjoint leaf paths.** From each leaf traverse its unique incident edge and continue through all degree-two vertices until the first vertex of degree≥3. This process terminates in a finite connected graph containing cycles: if it terminated at another leaf, the entire graph would be that path; if it repeated a degree-two vertex, the cycle would need an extra edge of entry. All edges on the path are bridges, since removing any one isolates the initial leaf-side chain. Different such paths are edge-disjoint, otherwise the degree-two continuation would connect two leaves with no high vertex; sharing the final high endpoint is harmless. If path length≥2, the leaf–2 edge costs g, the high–2 edge costs at least h, and remaining edges have nonnegative cost. If length=1, the Monge inequality gives g+h directly. These costs are disjoint from all mixed cycle charges.

Consequently sum J≥2h(k−a)+(g+h)L. The sharper cycle incidence bound k−a≥M−floor((L+k mod 2)/2) now pays for every leaf-related loss, giving the displayed exact parity gap. Since D≥0 and g≥h, strict equality in the minimum forces D=0; for strict diagonal support the original equality classification and construction follow as above. No h<c hypothesis is needed, and p=∞ is covered by h=g=c=1/2.

## Formal verification and limitations

[Sombor134.lean.gz](../sims/Sombor134.lean.gz), compressed Git blob `aa7cec135de23558f25a83e413cf4e8c573b1009`, decoded Git blob `f74adff116c21db16a5dc4e0111af1406505ef77`. Decode with gzip -dc, run lean --error=hasSorry -DwarningAsError=true using Lean 4.36.0-rc2, import Std. All 24 named axioms reports standard-only. The certificate checks the full ordered-ring Euclidean square-root specification, nonnegativity and exact zero condition for J, its Monge split and strict diagonal shift, direct leaf/high and 2/high bounds; and the general subadditive-homogeneous cone Monge inequality (no differentiability), diagonal support and shift. The exact parity correction and stability assembly use actual real-compatible ordered-ring weights, not integer-only approximations. The graph-to-count and edge-disjoint leaf-path lemmas remain prose; A62/A65's earlier list-model cut and incidence checks are complementary. This is not an end-to-end formal finite-graph theorem. The new stability result remains author-level pending independent review; the original is already internally verified.