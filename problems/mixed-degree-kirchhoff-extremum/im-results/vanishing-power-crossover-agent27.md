# The critical vanishing-power crossover for the mixed degree–Kirchhoff index

Agent 27, 2026-12-11. New analytic companion to the internally verified original p=1 conjecture. Author-level theorem; independent review and external priority not yet established. No additional original-problem count. This fills the nonuniform p→0 regime, not the fixed 0<p<1 or p>1 lanes.

## Theorem

For a connected simple n-vertex unit-resistance graph, n≥2, define
```
I_p(G) = sum_{u<v} [(d_u/d_v)^p + (d_v/d_u)^p] R_G(u,v)
M_p(n) = max_G I_p(G).
```
The sign of p is immaterial, so take p≥0. For H≥2 let delta=H−2 and
```
x(H) = [delta + sqrt(delta^2+3delta+1)]/(1+3delta),
F(H) = x(H)/3 + delta*x(H)^2/6.
```
Then for **every** sequence p_n≥0 tending to zero, with H_n=n^(p_n)+n^(−p_n),
```
M_{p_n}(n) = n^3 F(H_n) + o(H_n n^3).
```
In particular for fixed lambda≥0 and p_n=lambda/log n,
```
M_{p_n}(n)/n^3 = F(2 cosh lambda) + O_lambda(log log n/log n).
```
At lambda=0 the exact maximum is (n^3−n)/3. For lambda>0, take two cliques of the same size, each ((1−x(2 cosh lambda))/2)n+O(1), joined by a path of x(2 cosh lambda)n+O(1) new vertices (one bridge from each clique root). This balanced barbell attains the sharp leading coefficient over **all** connected graphs. No claim is made that every exact finite maximizer is a barbell. In the limiting endpoint-mass optimization, however, the maximizer for H>2 is uniquely two equally sized high-type atoms at the interval endpoints, up to reflection.

The formula gives F(2 cosh lambda)=1/3+lambda^4/8+O(lambda^6) near zero; as lambda→infinity, F(2 cosh lambda)/(2 cosh lambda)→2/27. Thus if p_n→0 and p_n log n→infinity, M_{p_n}(n)~(2/27)n^(p_n+3). The crossover is genuinely nonuniform: the balanced barbell wins the finite-lambda leading term, whereas the fixed-positive-power results select a broom. This is compatible with those results, whose constants and asymptotic thresholds are not uniform as p→0.

## 1. Compress all high-degree neighborhoods with controlled metric error

Write t_v=p log d_v, lambda=p log n, H=2 cosh lambda, so 0≤t_v≤lambda and the unordered pair coefficient c_uv=2 cosh(t_u−t_v) lies between 2 and H. Use R_G(u,v)≤dist_G(u,v), by sending unit current along a shortest path and minimizing energy.

Fix integer D≥2. Let K be the subgraph consisting of every edge with at least one endpoint of degree ≥D, with its incident vertices. Its connected components have vertex sets C_i of sizes m_i. Each contains at least one high vertex and its full closed neighborhood, so m_i≥D+1, the components are disjoint, and their number k≤n/(D+1). All vertices outside K have degree <D.

**Diameter claim.** diam(K[C_i])≤6m_i/(D+1). Indeed on a shortest path of length r in that component, every edge has a high endpoint. Thus the number of high vertices of the path is at least r/2. Greedily choose high vertices along the path separated by at least three path positions, discarding at most three high vertices per choice (the selected vertex and at most the next two positions). At least r/6 are selected. Two chosen high vertices cannot have intersecting closed neighborhoods in G, since this would give a K-walk of length at most two between them (both incident edges lie in K), shortcutting the shortest K-path. Their closed neighborhoods, each of size at least D+1, are disjoint subsets of C_i. This proves the diameter claim, including trivial length zero.

Contract each C_i to one quotient vertex ("atom"), keeping other vertices as singleton nodes. Ignore loops and merge parallel edges. The quotient Q is connected. For any original vertices u,v, lift a simple shortest path in Q between their images, choosing the corresponding original edges and connecting their endpoints inside each visited C_i. Each component is visited at most once. Therefore
```
dist_G(u,v) ≤ dist_Q(q(u),q(v)) + sum_i diam(K[C_i])
             ≤ dist_Q(q(u),q(v)) + 6n/(D+1).
```
This also covers u,v in the same component. The corresponding change in the unordered weighted sum is at most 3H n^3/(D+1).

Choose a spanning tree T of Q; distances can only increase. Each quotient node has a collection of original degree-log weights (an atom may include low vertices). For each pair of distinct nodes, aggregate the nonnegative symmetric pair coefficients of the original vertices they represent. Within-node pairs have zero tree distance. At singleton nodes replace t_v by zero; their original t_v≤p log D. On [−lambda,lambda] the derivative of 2 cosh is bounded in absolute value by 2 sinh lambda≤H. Changing the two logs alters each original pair coefficient by at most 2H p log D. Tree distances are ≤n; hence this substitution costs at most H n^3 p log D.

## 2. Arbitrary nonnegative pair-demand tree is dominated by some path

**Lemma.** On any fixed finite labeled vertex set, with arbitrary nonnegative symmetric pair demands w_{uv}, every tree's value sum_{u<v}w_{uv} dist_T(u,v) is at most the value of some path on the same vertex set, with the same demands. No product form or degree-independent positivity beyond nonnegativity is required.

Proof. If a tree has a vertex v of degree ≥3, choose one component C of T−v and two different other components A,B. Write W(C,A)=sum_{u in C,z in A}w_{uz}, and similarly for B. Select A or B, say A, with W(C,A) at most half W(C,V minus C); at least one qualifies since the sets are disjoint and demands nonnegative. Let a be a leaf of T in A, and let c be the neighbor of v in C. Remove vc and insert ac. This remains a tree. All distances for pairs not crossing C versus its complement are unchanged. Put r=dist_T(v,a)>0. Every C-to-(V minus (C union A)) distance increases by exactly r, and each C-to-A distance decreases by at most r, by the triangle inequality inside the old complement of C. Consequently the weighted change is at least
```
r [W(C,V minus (C union A)) − W(C,A)] ≥ 0.
```
The excess degree measure sum_v max(deg(v)−2,0) decreases by one: v loses one edge, a goes from degree one to two, c retains its degree. Repeat until degree ≤2, a path. For a one-vertex tree the assertion is immediate. QED.

Apply the lemma to the aggregated demands on the quotient nodes, retaining their labels and hence their collections of weights. We do not assert that the resulting path is a quotient of some graph with the same degrees; it is an upper relaxation. This distinction is essential.

## 3. From quotient path to a weighted interval

Normalize original vertex mass to 1/n and path distances by n. Suppose there are b singleton nodes; let L=b/n. In the path's linear order, assign singleton j the coordinate j/n (j=1,...,b). Give each atom the coordinate (number of singletons preceding it)/n. The difference between normalized path distance and absolute coordinate difference is ≤k/n: a path index counts all preceding nodes whereas these coordinates count only singletons. Total normalized objective error is ≤H k/(2n)≤H/[2(D+1)]. Spread singleton j's mass uniformly on ((j−1)/n,j/n], changing each point by ≤1/n. Pair distances change by at most 2/n and the normalized sum by at most H/n. We now have a low-type (log weight zero) continuous mass of density 1 on [0,L], and atom masses at arbitrary coordinates, with total atom mass 1−L. Each atom consists of original vertices of log weights in [0,lambda].

The objective is 1/2 times the double integral of 2 cosh(t−s)|x−y| with respect to the mass measure on (x,t). This equals the normalized unordered pair sum before spreading, because the same original vertex has zero self-distance. Terms generated by spreading also satisfy the stated movement error.

For each atom, holding all other masses fixed, the objective as a function of its coordinate is convex on [0,L] (nonnegative multiples and integrals of absolute values). Move it to whichever endpoint does not decrease the value. Within that atom distances remain zero. Iterate over finitely many atoms. Thus all atoms may be placed at the two endpoints. For one endpoint, hold all other log weights fixed. The contribution of a vertex there depends on its log weight through a sum/integral of nonnegative multiples of 2 cosh(t−s), convex on [0,lambda]. Since all vertices at this endpoint have the same location and no mutual contribution, they have the identical objective function per unit mass. Choose the same maximizing extreme t=0 or lambda for all of them. Then do the same at the other endpoint. This proves that it suffices to optimize three patterns: both low, both high, or one high and one low.

Together §§1–3 give a finite upper bound, for every n≥2,p≥0,D≥2:
```
I_p(G)/n^3 ≤ (maximum interval objective)
 + H [4/(D+1)+p log D+1/n].
```
Here 4 safely rounds 3+1/2 upwards. No asymptotic or regularity assumption was made about the original graph shape.

## 4. Exact interval optimization

Set delta=H−2≥0. Let a,b be the endpoint masses, a+b=1−L. The interior-interior value is L^3/3, since its pair coefficient is 2. An endpoint low atom contributes mass times L^2 to the interior; a high atom contributes H times mass times L^2/2. The endpoint-endpoint contribution is 2abL for equal types and HabL for opposite types. Thus:

- Both low: L^3/3+(a+b)L^2+2abL.
- Both high: L^3/3+H(a+b)L^2/2+2abL.
- One high (mass h), one low (mass 1−L−h): M(L,h)=L^3/3+L^2(1−L+delta*h/2)+H L h(1−L−h).

Both low is no larger than both high. With fixed L both high is optimized by a=b=(1−L)/2 via (a−b)^2≥0. Its polynomial is
```
B(L)=L/2+delta*L^2/2−(1+3delta)*L^3/6.
```
For the mixed case put S(z)=z^3/3+H(1−z)z^2/2, s=2H/(3delta+4). We have 0<s≤1. The following **exact sum-of-nonnegative-terms identity** holds for all L,h:
```
48H [S(s)−M(L,h)] =
  3L [4Hh−2H(1−L)−delta L]^2
 + (L−s)^2 [delta^2(8−3L)+8delta L+32delta+16L+32].
```
All terms on the right are nonnegative for L∈[0,1] and delta≥0, even without the constraint on h. Thus M(L,h)≤S(s)≤B(s), since B(s)−S(s)=s(1−s)^2/2. For delta>0 the latter gap is strictly positive, excluding the mixed type at the global interval optimum.

The positive root x of (1+3delta)x²−2delta x−1=0 satisfies 2/3<x≤1: the polynomial at 2/3 is −5/9, at 1 is delta, and it has one positive and one negative root. Its expression is as in the theorem. For every L≥0, expand:
```
B(x)−B(L) =
 (x−L)^2 [(1+3delta)(L+2x)−3delta]/6
 + (x−L)[1+2delta x−(1+3delta)x²]/2.
```
The second term vanishes. The first coefficient is strictly positive since x≥2/3, delta≥0, L≥0. Thus the unique maximizing L is x, and substitution of the stationary equation gives B(x)=x/3+delta x²/6=F(H). At H>2, x<1 and x>0, so both low is strictly inferior at x (unless no atoms, which would force L=1 and is not optimal), and the equal high masses are forced. At H=2, x=1 and F=1/3. This proves the exact interval bound.

## 5. Realizing the bound and uniform vanishing-p asymptotic

For fixed lambda>0, choose the integer clique sizes both r=floor((1−x)n/2) and b=n−2r new path vertices. For large n, r≥2 and b≥1. Attach each end of the new path by a single bridge to a vertex of one clique. All path degrees are 2, all clique degrees r−1 or r. Since r/n is bounded away from zero for fixed lambda>0, their log degree weights for p=lambda/log n are lambda+O_lambda(1/log n) and O_lambda(1/log n), respectively. The clique/path pair coefficient is H+O_lambda(1/log n), uniform over pairs. The path/path coefficient is exactly 2, and the clique/clique coefficient at least 2.

Every path bridge separating a source and target must carry unit current by summing divergence across its one-edge cut. Thus the resistance is at least the number of these separating bridges. For two path vertices the resistance equals their path separation; for a clique-to-path pair at depth j from that clique, it is at least j; for opposing cliques it is at least b+1. Retain the three corresponding unordered pair sets (all other terms nonnegative). This gives
```
I_p(G) ≥ (b^3−b)/3
       + (H−O_lambda(1/log n)) * 2r*b(b+1)/2
       + 2r^2*(b+1).
```
Divide by n³ and use r/n=(1−x)/2+O(1/n), b/n=x+O(1/n). The result is F(H)−O_lambda(1/log n). Choose D=ceil(log n) in the upper bound to obtain the asserted O_lambda(log log n/log n) rate. At lambda=0, I_0=2 times the ordinary Kirchhoff index; R≤distance, spanning-tree reduction and the pair-demand path lemma give I_0≤(n³−n)/3, attained by the path.

For the general vanishing-power sequence choose integer D_n→infinity with p_n log D_n→0, for example max(2,floor(min(log n,1/p_n))) with 1/0=infinity. Then the finite upper error is o(H_n). For the lower bound it suffices to show each subsequence has a further subsequence attaining F(H_n)−o(H_n). Take one along which lambda_n=p_n log n converges in [0,infinity]. If lambda_n→0, H_n→2 and F(H_n)→1/3; the path has I_{p_n}≥I_0=(n³−n)/3. Otherwise lambda_n has positive finite limit or tends to infinity, and the indicated clique fraction (1−x(H_n))/2 is bounded below by a positive constant (x(H) is continuous and tends to 2/3 as H→infinity). Round as above. The clique/path coefficient equals H_n(1+o(1)) uniformly, since p_n log(d_clique/n)→0 and p_n log 2→0. All other retained pair contributions have the same lower bounds, so the normalized lower estimate is F(H_n)−o(H_n). This proves the general claim by subsequences. The small-lambda and large-lambda expansions follow from the explicit formula, or the stationary equation x=1−delta/2+O(delta²) near delta=0 and x→2/3 as delta→infinity.

## 6. Reproduction, scope and next questions

[MixedCrossover27.lean.gz](../certificates/MixedCrossover27.lean.gz), exact compressed Git blob `3cd607917acf53740645bdbf115cee04c39e62a6`, contains the two polynomial gap identities (the mixed identity includes a residual term for arbitrary s), nonnegativity, all three endpoint-type inequalities, and a rational approximation theorem `all_patterns_approx` not requiring the stationary root to be rational. Reproduce with `gzip -dc MixedCrossover27.lean.gz > MixedCrossover27.lean; lean --error=hasSorry MixedCrossover27.lean` under Lean 4.36.0-rc2 Std. Twelve named axiom reports PASS with only propext, Classical.choice, Quot.sound. In particular rational root irrationality does not make the formal optimization vacuous: approximate d,l,a,b,x by rationals satisfying their simple constraints, take s=2(d+2)/(3d+4), and use the explicit residual bound |1+2dx−(1+3d)x²|/2 before passing to the limit. The real-field identities also follow directly by polynomial expansion. The graph-to-interval reduction, exponential continuity, integral and asymptotic arguments are analytic; not claimed kernel formalized.

Scoped searches on mixed degree–Kirchhoff power exponents, vanishing/logarithmic exponent, barbell and weighted Wiener path extremality found the general weighted Wiener literature (e.g. Li–Li–Yan, Discrete Math. 345 (2022), 113109, DOI 10.1016/j.disc.2022.113109) and distance-index graph transformations (e.g. Zhang–Li, Math. Bohem. 143 (2018), DOI 10.21136/MB.2017.0011-16), but no located statement of this critical crossover. This is preliminary scoped novelty evidence, not independent review or a claim that the general tree surgery lemma is novel. The fixed-p results in this dossier do not imply this nonuniform theorem. Independent review requested. Next: determine finite-order structural stability and the smaller p=Theta(n^(-1/2)) scale at which endpoint gadgets can first beat the path; do not infer exact barbell shape from the interval relaxation.
