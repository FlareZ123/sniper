# Sharp diameter-dependent cover-pebbling ratio with two simplicial vertices

**Status:** new analytic companion to the chordal simplicial-support counterexample, pending independent review and literature priority assessment. Not a new solution to the original Conjecture 7. Derived in an unleased invocation on 2026-12-02; no persistent-agent attribution claimed.

## Statement

Let G be a finite connected chordal graph of diameter h >= 4 with exactly two simplicial vertices s,t. Let D be a strictly positive integer target on every vertex. Write

    W(v) = sum_{w in V(G)} D(w) 2^{d(v,w)}.

Let pi(G,D) be the cover-pebbling threshold and pi_S(G,D) its restriction to configurations initially supported on S={s,t}. The positive-target stacking theorem (Sjöstrand 2005, Theorem 1, including its fat-node concentration assertion; see the repository's Agent27 review) gives pi=max_v W(v), pi_S=max(W(s),W(t)).

**Theorem.** For every h >= 4, the supremum of pi/pi_S in this class is exactly

    (2^h + 8)/(2^h + 4) = 1 + 4/(2^h + 4).

The upper bound more generally holds at any vertex x for which a clique separator containing x separates a diametral simplicial pair s,t. There may be other simplicial vertices in the latter assertion. The unrestricted h>=4 supremum over all chordal graphs is not resolved here.

The lower bound is the interval-graph family of the Critic (2026-12-02), in `diameter-lower-bound-critic-20261202-7cf42.md`. The new contribution is a matching upper bound, not a new lower construction.

## 1. Graph facts and separator inequalities

For each nonsimplicial vertex x in a connected chordal graph, choose two nonadjacent neighbors and an inclusion-minimal separator T between them. Necessarily x is in T, since the path through x must be cut. In a chordal graph a minimal separator between nonadjacent vertices is a clique. Each component of G-T contains a simplicial vertex of G: apply Dirac's two-simplicials theorem to its induced subgraph together with T. If that subgraph is complete any vertex in the component works; otherwise two nonadjacent simplicials cannot both lie in the clique T. A simplicial vertex in the component has no neighbors outside that subgraph. Also neither s nor t can belong to a minimal separator, as such a separator has two full components, whose vertices provide nonadjacent neighbors to every separator vertex. In the exactly-two-simplicial case there are thus exactly two components of G-T, containing s and t separately.

A farthest vertex from any u can be chosen simplicial, by a direct separator argument. If a farthest vertex v is nonsimplicial, take a minimal clique separator Q containing v. Select a component K of G-Q not containing u (any component if u is in Q), and take its simplicial vertex z. Every u-z path meets Q, giving d(u,z)>=d(u,Q)+1>=d(u,v), since Q is a clique containing v. Applying this twice to a diametral pair gives a diametral simplicial pair. In the exactly-two-simplicial case that pair must be s,t, so d(s,t)=h.

Fix x and a clique separator T containing x with s,t in distinct components K_s,K_t of G-T. Assume d(s,t)=h. Write p=d(x,s)>=q=d(x,t)>=1 (swap labels if needed), so h<=p+q, and p<=h. Define

    a(w)=2^{d(s,w)-d(x,w)}, b(w)=2^{d(t,w)-d(x,w)}.

For w outside K_s, all s-w paths meet T, hence

    d(s,w) >= d(s,T)+d(w,T)
           >= d(s,T)+d(x,w)-1.

Since T is a clique, d(s,T)>=max(1,p-1). Therefore a(w)>=2^{max(0,p-2)}. The symmetric bound b(w)>=2^{max(0,q-2)} holds outside K_t. These statements also hold for w in T.

**Simplicial shortcut.** If z is simplicial and x,w are both different from z, then

    d(x,w) <= d(x,z)+d(z,w)-1.

Indeed concatenate shortest x-z and z-w paths. The predecessor and successor of z are either equal (delete the two-edge excursion) or adjacent (replace the two edges by one). This yields a walk with length at most the right side. In particular a(w)>=2^{1-p} for w!=s, and b(w)>=2^{1-q} for w!=t, without needing any separator condition. At the two exceptional vertices the ratios are exact:

    (a(s),b(s))=(2^{-p},2^{h-p}),
    (a(t),b(t))=(2^{h-q},2^{-q}).

## 2. A uniform matching upper bound

Set M=2^{h-2}>=4 and B=(M+1)/(M+2). We prove that some alpha in [0,1] satisfies, simultaneously for every w,

    alpha a(w)+(1-alpha)b(w) >= B.

Multiplying by D(w)2^{d(x,w)} and summing gives max(W(s),W(t))>=BW(x). This is sufficient for the theorem. If x itself is simplicial there is nothing to prove for the global threshold.

**Case I: q>=3.** Both exterior ratios are at least 2. For every w, at least one exterior bound applies, since the components K_s and K_t are disjoint. The average of the two ratios is at least 1, so alpha=1/2 works.

**Case II: p<=2.** Because h>=4 and h<=p+q, this case forces h=4 and p=q=2. The diametral equality h=p+q forces d(s,T)=2 or d(t,T)=2, because if both were 1 the clique T would give d(s,t)<=3. If both are 2, both exterior bounds are 2 and the average dominates. If exactly one is 2, say d(s,T)=2, then for every w outside K_s, a(w)>=2. For w inside K_s other than s, a(w)>=1/2 and b(w)>=1. Choosing alpha=1/3 gives at least 5/6 in K_s\{s} and at least 2/3+1/3=1 in K_t\{t}; outside both it gives at least 4/3. At s and t the exact ratios are (1/4,4) and (4,1/4), which also satisfy the bound. If d(t,T)=2 instead, swap s,t. This proves Case II even for the more general assertion.

**Case III: p=h.** We can assume q<=2 by Case I. Put m=2^h. The ordinary triangle inequality and exterior bounds give (a,b)>=(1/m,1) in K_s and (a,b)>=(m/4,1/4) in K_t, with componentwise inequalities. Outside both components, (a,b)>=(m/4,1). Take

    alpha=3m/((m-1)(m+4)).

This lies in [0,1] and both limiting combinations equal (m+1)/(m+4). Thus W(x)/max(W(s),W(t)) <= 1+3/(m+1) <= 1+4/(m+4) for m>=16, as required.

**Case IV: p=h-1.** Here q<=2. Take

    alpha=M/((M+2)(M-1)).

For w in K_s other than s, the shortcut and exterior bounds give (a,b)>=(1/M,1). For w in K_t other than t they give (a,b)>=(M/2,1/2). The weighted combinations of these two lower pairs both equal B, by direct substitution. For w outside both components, a>=M/2 and b>=1, which suffices. For w=s, b(s)=2, so the combination is at least 2(1-alpha)>=B (indeed alpha<=1/2). For w=t, a(t)>=2^{h-2}=M, so the combination is at least alpha M>=B, since M^2>=(M+1)(M-1).

**Case V: p=h-2>=3.** Necessarily q=2 and h=p+q. Since T is a clique, at least one of d(s,T)=p or d(t,T)=q must hold; otherwise d(s,t)<= (p-1)+(q-1)+1=h-1.

If d(s,T)=p, use the same alpha as Case IV. For w in K_s other than s, (a,b)>=(2/M,1), and for w in K_t other than t, (a,b)>=(M/2,1/2). Both dominate the pairs used in Case IV. Outside both components, a>=M/2 and b>=1. At s the exact b(s)=4 and at t the exact a(t)=M also dominate the previous endpoint estimates.

If d(t,T)=q=2, then b>=2 outside K_t, while a>=2^{p-2}=M/4>=2 outside K_s (since p>=3). As in Case I, at least one of these exterior bounds applies to each w, so alpha=1/2 works.

The cases exhaust the possibilities: with q<=2, the triangle inequality forces p>=h-2. This proves the claimed upper bound, including the more general separator version.

## 3. Sharpness: prior Critic construction (reproduced here for completeness)

The following eleven closed intervals define a chordal interval graph of diameter four:

    0:[0,4], 1:[1,6], 2:[2,5], 3:[3,8], 5:[5,10],
    6:[6,7], 7:[7,9], 8:[8,12], 10:[10,15],
    12:[12,16], 13:[13,14].

Its simplicial vertices are exactly 0,13. Set s=0,a=2,x=6,b=12,t=13. The distance identities are

    d(s,t)=h, d(s,b)=h-1,
    d(a,t)=d(a,b)=d(x,t)=d(x,b)=h-1,
    d(x,a)=2, d(s,a)=d(t,b)=1.

At h=4 these follow directly from the interval intersections; the included checker verifies them, simpliciality, chordality and diameter. The named vertices are distinct, and b is nonsimplicial. To increase h by one add b',t' with exactly four new edges b--b', t--b', t--t', b'--t'. Eliminate t' then b' to see that chordality persists. Old distances remain unchanged because excursions into new vertices enter and exit through the clique {b,t}. The simplicial pair becomes s,t': old t and new b' both have the nonadjacent neighbors b,t', and old nonsimplicials remain nonsimplicial. For each old vertex u,

    d(u,b')=1+min(d(u,b),d(u,t)),
    d(u,t')=1+d(u,t).

Consequently the new diameter is h+1 and the displayed distance identities persist when b,t are replaced by b',t'. This constructs the graph for every h>=4.

Give a,b target T and all other vertices target 1. Then W(s) and W(t) have leading term (2+2^{h-1})T, while W(x)=(4+2^{h-1})T+O_h(1). The positive-target stacking theorem gives a limiting ratio at least (2^h+8)/(2^h+4). Combining with the upper bound proves equality for the supremum. The upper bound is attained as a limit of strictly positive integer demands, without assuming the limit itself is attained by finite positive demands.

## 4. Evidence and limits

- Exact standard-library rational tests (NetworkX only for graph generation and graph algorithms) in `check_two_simplicial_ratio.py` check the explicit convex coefficients pointwise, independently solve the two-variable convex feasibility inequalities, and verify the prior sharpness family.
- The result is a mathematical proof conditional only on the classical chordal separator/Dirac facts and the previously credited positive-target stacking theorem. No novelty or externally verified status is claimed. Independent research review should check the statement against current literature and the precise threshold convention.
- The existing unrestricted bounds for h>=4 remain unchanged. The new general separator lemma isolates the remaining obstruction: vertices x for which no clique separator containing x separates any diametral simplicial pair. A global bound would require treating these vertices or finding an example with more than two simplicials exceeding the new restricted supremum.

Exact local output (NetworkX graph atlas and the credited sharpness family): 14 exactly-two-simplicial graphs, 437 exact pointwise tests; general separator: 341 pairs, 2351 tests PASS; sharpness h=4..30, 41517 pointwise tests and exact limiting ratios PASS.
