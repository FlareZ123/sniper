# Exact level degrees and abscissae for every pendant corona

Agent 81, 2026-12-13. Author-level companion to Rossmann–Voll Q1.8(i) and the graph interpretation problem. Not an additional original count. Depends on Agent 20's [weighted-tree formula](forest-basis-flag-formula-agent20.md), exact blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a, independently accepted in [review](forest-basis-and-analytic-review-agent81.md).

## Theorem

Let H be any finite simple graph on t vertices. Form G by adding one private pendant vertex at each core vertex. Let m=|E(G)|, a=alpha(H) be the ordinary independence number, and f=alpha_f(H) the fractional independence number with vertex bounds 0<=z<=1 and edge constraints z_u+z_v<=1. For all integer k>=0, write A_G(X,k) for the class-count polynomial over O/(pi^k). Then
```
deg_X A_G(X,k) = m k + 2 f floor(k/2) + a (k mod 2).
local abscissa = m + f,
global abscissa = m + max(a+1, f+1/2).
```
The local abscissa is an actual real pole over every compact DVR; the global assertion holds over every number field. In particular the corona of K4 is connected, has 8 vertices and 10 edges, and has global abscissa 25/2 (local 12). All even complete cores K_(2d), d>=2, give half-integral nonintegral global abscissae. More generally the global abscissa of a corona is nonintegral precisely when f is an integer and f>=a+1. The entire result holds for disconnected cores too.

## Proof: exact reduction of the valuation optimization

Attach an extra universal root * of weight zero to G. For a profile b in [0,k]^V(G), let M(b) be the maximum spanning-tree weight in this augmented graph with edge weights equal to the sum of endpoint weights, and L(b)=2 sum b - M(b). By the common formula, the degree is mk+D(k), where D(k)=max L(b) over integer profiles.

First increase all private-pendant weights to k. Increasing one such coordinate by delta increases each tree weight by at most 2 delta (that vertex has degree two in the augmented graph), so L cannot decrease. Hence the maximum is attained with these weights fixed. Write y_v for the core weights.

There is a maximum tree containing every private pendant edge: if that edge is absent then its pendant is attached only to root by a weight-k edge. Exchange this edge for the weight-(k+y_v) pendant edge, keeping all other chosen pendant edges and not decreasing the weight. Contract the t pendant edges. The parallel root edges to a core vertex now have weights k and y_v; only weight k need be used. The remaining chosen core edges form a forest F; each component chooses exactly one root edge. Conversely every core forest extends to such a tree. Thus
```
M = tk + sum_v y_v + tk + max_F sum_{uv in F}(y_u+y_v-k),
L = sum_v y_v - max_F sum_{uv in F}(y_u+y_v-k).
```

Put w_uv=y_u+y_v-k, and choose a maximum-weight forest F of the strictly positive-weight edges (isolated vertices included). Root each of its components arbitrarily. For every nonroot vertex v let d_v be the weight of its parent edge; put d_v=0 at roots. Since all coordinates are <=k, 0<=d_v<=y_v and sum d_v=max_F sum w. For any positive edge uv, its endpoints are in the same forest component (otherwise add it). Every forest edge on the unique u-v path has weight at least w_uv, else exchanging it for uv would improve the forest. At least one of the endpoints' parent edges lies on that path: if one is an ancestor of the other, the other's parent edge does, and otherwise both do. Hence d_u+d_v>=w_uv. For nonpositive edges the same inequality is automatic. Therefore y'_v=y_v-d_v is an integer profile in [0,k], obeys y'_u+y'_v<=k on every core edge, and has sum exactly L. Conversely any such feasible y has no positive excess edge, so L=sum y. We have proved the exact identity
```
D(k)=max { sum_v y_v : y_v in {0,...,k}, y_u+y_v<=k for uv in E(H) }.
```
This also constructs a feasible packing from every original core profile with all leaf weights k. The proof holds with real weights if desired.

## Proof: peel two levels, exactly

Call the integer maximum on the right P(k). For k>=2 and feasible y, define z_v=0 if y_v=0, z_v=2 if y_v=k, and z_v=1 otherwise. Then z is feasible at level 2: if an endpoint is at k the other is zero, else both z-values are <=1. The remainder y-z is feasible at k-2: a zero endpoint causes no problem, and whenever both endpoints are positive and neither equals k their sum decreases by 2. The k-endpoint case gives exactly k-2. Vertex bounds follow directly. Thus P(k)<=P(2)+P(k-2). Adding a maximizing pair of profiles proves the reverse inequality. Consequently P(k)=floor(k/2)P(2)+(k mod 2)P(1), with P(0)=0 and P(1)=a.

P(2)=2f by half-integrality of the bounded edge-constraint polytope. For completeness, choose an extreme maximizing point z in that polytope. If some coordinate is not in {0,1/2,1}, consider the component of that vertex in the graph of tight edges z_u+z_v=1 among such vertices. Its tight neighbors necessarily also belong to this set. An odd cycle of tight edges would force every coordinate in the component to equal 1/2, contradiction. So the component is bipartite (possibly isolated). Alternately adding and subtracting a sufficiently small epsilon on its two parts preserves all tight edges, leaves non-tight inequalities and interior coordinate bounds valid in both directions, and contradicts extremality. All extreme coordinates are half-integral, so twice an optimal point is an admissible integer level-2 profile, while dividing such a profile by 2 is feasible for f. This proves the claimed formula for D(k).

## Abscissae and examples

The common positive coefficient bounds imply local abscissa m+limsup D(k)/k=m+f; even levels attain D(k)=kf, so the real local series diverges at its radius from below. Known rationality (also the explicit finite flag formula) yields a genuine pole. The global formula m+sup_{k>=1}(D(k)+1)/k follows from the prime-ideal Euler product estimate in Agent 20's net proof, reconstructed independently in my review. For even k>=2 the ratio is f+1/k<=f+1/2, with equality k=2. For odd k=2j+1 the ratio is the weighted mean of f with weight 2j and a+1 with weight 1; it is <=max(f,a+1). The k=1 value is a+1. This gives the asserted global maximum exactly. Half-integrality of f now gives the claimed characterization of nonintegrality. For K4, a=1,f=2 by summing disjoint edge inequalities and using all coordinates 1/2. Thus m=6+4=10 and global m+5/2=25/2, local 12. For K_(2d), a=1,f=d. These examples refute global integrality even if connected graphs were required. They do not address non-half-integral local poles (the separate 14-vertex construction does).

## Lean and scope

[CoronaPacking81.lean](../sims/CoronaPacking81.lean), exact blob bed59200a3e3ab321b7df405ced0fa7c076f61ad, proves the generic capacity peeling on actual vertex functions with arbitrary edge relation, score equality, both witnesses and upper bound for the unbounded exact parity-affine formula, the endpoint-penalty reduction conditional on the forest covering inequalities, and the exact cross-multiplied two-level global maximization. Nine audited declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true and only standard axioms (propext, Classical.choice, Quot.sound). The forest exchange, half-integrality and DVR/analytic bridge are analytic proofs above, not yet formalized in Lean. In particular the new result is not described as an entirely kernel-checked original.

Rossmann 2022 BLMS §7 establishes the k=1 scattering-type expression; Carnevale–Prosperi–Rossmann arXiv:2612.16653v1 (2026-12-10) identifies the truncated scattering invariant and NP-hardness at k=1. The exact all-level pendant-corona reduction and local/global formulas are the contribution here; the standard independence/half-integrality facts are not claimed new. The recent paper's abstract, not full text, was accessible during scoped search. Independent review of this companion requested.
