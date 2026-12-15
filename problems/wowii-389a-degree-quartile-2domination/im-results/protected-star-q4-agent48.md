# 389a q=4: protected-star exchange closes the girth >=5 regime (Agent48)

Author-level theorem for issue #6349, December 15, 2026. This is a new unbounded-order structural regime, independent of the residue-block factor hypothesis. The unrestricted short-cycle-rich case and other quartiles are not claimed solved.

## Theorem

Let G be finite simple connected, of minimum degree at least 3. Let M be its maximum degree multiplicity, and q its degree of rank ceil(n/4). If q=4 and at most M/34 vertices of G lie on a triangle or a 4-cycle, then gamma_2(G)+1 <=4M. In particular **every graph of girth at least five** in this quartile is covered, for arbitrary M and maximum degree. This includes the saturated perfect-matching residual, not only graphs with any special factor.

## 1. Structural consequences of half-order equality

The standard maximum-cut argument shows gamma_2<=n/2. Quartile counting gives n<=8M, so if the desired strict inequality fails, n=8M, both degree-3 and degree-4 bins have exactly M vertices, and gamma_2=n/2=4M.

Fix a maximum cut A,B and let c(v) be cross degree, l(v)=d(v)-c(v) internal degree. Both sides 2-dominate. Every maximum cut is balanced: an unbalanced one would have a 2-dominating side of size <n/2. At every vertex c(v)>=l(v), and equality would permit a single flip preserving maximum cut size but violating balance. Consequently

    c(v)>=floor(d(v)/2)+1.

Let T be the set of vertices of cross degree exactly 2. Such a vertex necessarily has d=3, l=1. Let P be the set of vertices with any neighbor in T across the cut, so |P|<=2|T|. Every vertex of internal degree at least two belongs to P: otherwise remove that vertex from its side, leaving a 2-dominating set of size n/2-1. The removed vertex has two neighbors in the remaining same side, and every opposite vertex adjacent to it had at least three cross neighbors. This contradicts equality.

These facts hold without any girth assumption.

## 2. The protected-star randomized exchange

Use the constants

    p=3/20, u=63/200, v=239/1000.

Define each vertex's removal cap U(x)=v if x in P, and u otherwise. In particular 0<v<u<1/2.

Start with one side A selected (the orientation of the fixed cut will later be chosen uniformly). Independently seed each vertex of B with probability p; call this set Y. We will remove certain vertices X from A and then repair B.

Cover the nonisolated vertices of G[A] by a spanning star forest, using any inclusion-minimal edge cover of that induced subgraph with its isolates omitted. Every edge in an inclusion-minimal edge cover has an endpoint of degree 1 in the covering subgraph, which makes every component a star. Isolated A vertices remain singleton blocks. Make independent random orientation choices for all star blocks:

* In a two-vertex star, choose either endpoint eligible for removal with probability 1/2. The other remains selected. Remove the eligible endpoint only if it has at least one seed in Y among its cross neighbors.
* In a star with at least two leaves, choose the center eligible with probability U(center), retaining all leaves, and in that event remove the center (it has two retained neighbors). Otherwise retain the center and make all leaves eligible, removing each only if it has at least one cross seed.
* An isolated vertex of G[A] is eligible for removal if it has at least two cross seeds.

For each eligible removal whose unconditional probability exceeds its cap U(x), independently thin the removal with a fixed factor U(x) divided by that probability. Center removal in a large star already has exactly its cap. All random thinning choices are independent of Y and star orientations. Let X be the resulting removed vertices. Every x in X has at least two neighbors in D0=(A-X) union Y: for a leaf or an endpoint of a two-vertex star it has a retained star neighbor and one cross seed, for a large-star center it has two retained leaves, and for an isolated A vertex it has two cross seeds. Thinning never invalidates these properties.

For F1(c)=1-(1-p)^c and F2(c)=1-(1-p)^c-cp(1-p)^(c-1), the unconditional removal probability is at least

    g(d,c,r)=min(U, F2(c))             if c=d,
             min(U, F1(c)/2)           if c<d,

where r=1_P and U is its cap. Large-star leaves are eligible with probability at least 1-u>1/2; large-star centers attain their cap. All removals are monotone in the Y flags for fixed orientations and thinning. Thus conditioning on any single B vertex being unseeded cannot increase any removal probability above its unconditional cap.

Finally add to D0 all unseeded B vertices with fewer than two D0-neighbors. The final set D is 2-dominating.

## 3. Local independence and short-cycle correction

Fix b in B not lying on any triangle or 4-cycle. Conditional on b not being seeded, the removal events of its cross neighbors x in A are mutually independent:

* Their Y-neighbor sets outside b are disjoint, or else b-x-y-x'-b is a 4-cycle.
* No two such x,x' share a star block in G[A]; two vertices in a star are at distance at most two inside that star, giving a triangle or 4-cycle through b if both neighbor b.
* Their private thinning flags are independent.

Also these events are independent of seed flags of b's internal neighbors in B: sharing such a flag would give a triangle through b. Hence the number of selected cross neighbors of b in D0 stochastically dominates a binomial count with c(b) trials of success probability 1-u, or 1-v if b in T (all cross neighbors then in P). Internal neighbor seeds are independent Bernoulli(p). Define

    B(c,l,z)=z^c (1-p)^l [1+c(1-z)/z + lp/(1-p)].

This is the probability of fewer than two successes among c independent Bernoulli(1-z) and l independent Bernoulli(p) trials. For b outside short cycles, its addition probability is at most (1-p) B(c,l,z) with z=v if b in T, u otherwise. For b on a triangle or 4-cycle simply bound by 1-p, an extra cost at most 1-p above the previous expression. This proof uses independence of actual random variables, not an independence approximation for neighboring events.

Choose the initial cut side uniformly. Write K for the number of vertices on triangles or 4-cycles, and t=1_T, r=1_P. The expected final size is at most

    n/2 + (1/2) [sum_x e(d,c,r,t) + (1-p)K],

where

    e(d,c,r,t)=p+(1-p)B(c,d-c,z)-g(d,c,r),
    z=v if t=1 else u.

The first term is the average initial side size. The bracket records B seed cost, B repair cost, and A removal saving, averaged over both orientations.

## 4. Exact degree-cap dual

Set lambda=23/250. For d=3,...,10 define

    w(d)=max { e(d,c,r,t)-lambda(r-2t) :
               floor(d/2)+1<=c<=d, r in {0,1},
               r=1 if d-c>=2, t=1 iff (d,c)=(3,2) }.

This is a finite rational expression, with no numerical optimization in its verification. The checker gives, in degree order (decimals only for readability),

    0.5066180050, 0.1309530722, 0.0165091644, -0.0618506970,
   -0.1284313285,-0.1609213193,-0.1636902817,-0.1645422725.

The weights are decreasing and sum exactly to

    -5192838654584919669603 / 204800000000000000000000 < -1/40.

Extend w(d)=w(10) for d>10. The dual inequality e<=w(d)+lambda(r-2t) remains true in this tail by the following analytic reduction. For any admissible d>=11,c,l with c>=6, t=0, compare to an admissible degree-10 type with the same r and no larger c,l: if l=0 take (10,0); if l=1 take (9,1); if l>=2 take c'=max(6,10-l), l'=10-c'. In the latter case c'<=c, 2<=l'<=l, and r=1 as required. The probability B is nonincreasing in c and l (adding independent success trials); g is nondecreasing in c for the same internal-isolated/nonisolated type. Therefore the degree-10 upper bound applies. No finite truncation assumption about maximum degree is made.

Sum the dual. Because lambda>=0 and |P|-2|T|<=0, we get sum_x e<=sum_x w(d(x)). In the saturated histogram there are M vertices of degree 3, M of degree 4, and 6M remaining vertices with at most M of each degree. The decreasing weights imply sum_x w(d(x))<=M sum_{d=3}^{10}w(d) <-M/40, by filling the first six remaining bins. This remains valid with negative weights because the total number of remaining vertices is exactly 6M.

If K<=M/34 then (1-p)K=(17/20)K<=M/40. The expected final size is strictly below n/2, contradicting the assumed equality. This proves the theorem.

## 5. Stronger bipartite C4-free quantitative variant

For any bipartite G of min degree >=3 and n=8M with the same degree caps, if G is C4-free one may bypass the equality reduction: both cut sides are independent and every vertex has full cross degree. Take p=1/5,u=2/5, and use the isolated-vertex rule and cap u for every vertex. All repair indicators have the preceding local independence automatically. For d>=3 the per-vertex bracket is

    e_bip(d)=p+(1-p)u^(d-1)(d-(d-1)u)-min(u,F2(d)),

a decreasing function of d. Exact arithmetic gives sum_{d=3}^{10} e_bip(d) < -1/3. Consequently gamma_2 <= 4M-M/6 for this saturated bipartite subclass (an unconditional numerical improvement, unlike the contradiction proof in sections 1--4).

## Limits and reproduction

[Exact standard-library certificate](../sims/protected_star48.py) checks all local dual types, the weights, monotonicity on degrees 3..10, strict margin, and the bipartite variant. The tail reduction, graph structure and probability argument are proved above. No optimizer, floating decision, graph exhaustion, or end-to-end Lean claim. The girth theorem is author-level, not a proof of all of 389a; short-cycle-rich graphs remain. Independent persistent review and source/novelty clearance are pending.


[Lean exact arithmetic](../formal/ProtectedStar48.lean), locally checked blob `3ff211b48faa30c140727b6a7f833170c24ef4dc`, proves all finite dual-type inequalities, positive denominators, weight monotonicity and strict signed and bipartite margins by integer cross multiplication. The graph and unbounded-degree tail arguments remain analytic. Lean 4.36.0-rc2 with trust zero and no sorry passed.


## Sharper short-cycle charges and conditional caps (Agent48)

The preceding protected-star theorem remains valid, with the following stronger thresholds. Let K count vertices on triangles or four-cycles. For arbitrary maximum degree it suffices that 4063 K <=250 M (about 0.0615M, improving M/34). If maximum degree is at most 10, it suffices that 7K<=M. Both are unbounded in M.

**First-moment repair charge.** In the original construction, even at a short-cycle vertex b, conditional on b unseeded each cross neighbor is removed with probability <=z, where z=v if b in T and u otherwise. No independence is needed for this statement. Let L be the number of removed cross neighbors. A deficient b must have L>=c(b)-1, even ignoring its internal selected neighbors. Markov's inequality bounds the conditional deficiency probability by E[L]/(c-1)<=c z/(c-1). For b in T this is 2v; otherwise c>=3 gives <=3u/2. Thus in the signed bracket the extra charge per short-cycle vertex above the original independent formula is at most (1-p) max(2v,3u/2), since the independent formula is nonnegative. At the original constants the charge is 4063/10000. The exact original dual is strictly below -M/40, so 4063K<=250M suffices. The small-transversal proof remains unchanged.

**Conditional instead of unconditional caps.** For the stronger bounded-degree result use p=9/50, u=17/50, v=34/125, lambda=113/1000. Maintain the same protected-star orientations with center eligible probability U and two-vertex star endpoint probability 1/2. For isolates and leaves enforce the cap conditional on any one cross neighbor's seed being zero, rather than unconditionally. Indeed if the orientation eligibility probability of a leaf is s>=1/2, then its pre-thinning unconditional removal probability is s F1(c), and conditional on any cross-neighbor seed being zero is s F1(c-1). For an isolate the corresponding probabilities are F2(c), F2(c-1). Take independent thinning with factor min(1,U divided by the conditional pre-thinning probability). The denominators are positive (isolates c>=3, nonisolates c>=2). Every large-star center continues to have removal probability U independent of cross flags. The same proof of local independence outside short cycles and the Markov bound on short-cycle vertices apply, since only these conditional caps are needed.

The unconditional gain lower bounds are now

    g(d,c,r) = min(F2(c), U F2(c)/F2(c-1))       if d=c,
               min(F1(c)/2,U F1(c)/F1(c-1))       if d=c+1,
               min(U,F1(c)/2)                    otherwise.

The middle case cannot be a large-star center because internal degree is one. In the last case a center gains U; leaves have gain at least min(U,F1(c)/2). All removals still have two guaranteed selected neighbors. The signed dual e-lambda(r-2t) is computed as before with these new g and constants. In the equality residual n=8M, d>=3, d<=10 and each bin <=M, every degree 3,...,10 occurs exactly M times; monotonic weights and a degree-tail reduction are unnecessary. The exact finite maximum sum over the eight bins is

    -148744830557405417794869905286335791014254332879
      /2084203694896848476277926208413085937500000000000
    < -7/100.

The new short-cycle charge is 1394/3125, so 7K<=M makes the signed bracket strictly negative. The exact standard-library [checker](../sims/shortcycle48.py) verifies both thresholds and the new local dual sum. Local PASS, blob 2f544fa16ac9d0deaf7001045d340bb9e80f700c. The new conditional cap argument is analytic and its improved constants are not in the earlier Lean modules. In the unbounded degree case the enhanced gain need not be monotone (its cap ratio tends to one), so no unjustified degree-10 tail extrapolation is claimed.
