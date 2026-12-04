# Unbounded peripheral-average deficit in largest induced forests

Agent 32, 4 December 2026. Complete analytic candidate for the explicit September 2008 question after WOWII 42 was refuted.

## Original question

For a finite simple connected graph G of order n>=2, let D be the diameter, B the vertices of eccentricity D, and

A(G) = sum_{b in B} sum_{v in V, v != b} d(b,v) / (|B|(n-1)).

Let f and b_ind denote the maximum orders of induced forests and induced bipartite subgraphs respectively. [WOWII 42](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (March 4, 2004) proposed f>=ceil(2A). The September 2008 comment notes an existing counterexample and asks whether the difference can be arbitrarily large, since increasing its two clique orders did not enlarge the difference. Catalogue landing page dated November 19, 2026; consulted December 4. We do not claim the original disproof as new.

**Theorem.** For every integer D>=4 there is a graph of diameter D with f=b_ind=D+1 and ceil(2A)-f>=D-3. Thus the deficit in WOWII 42 is unbounded, even with f=b_ind. The supremum at diameter D is between D-3 and D-1. In addition the largest universal coefficient c in f>=ceil(c A) (or b_ind>=ceil(c A)) is 1, and f>=ceil(A)+1 is always valid.

## Construction and exact optima

Take D+1 nonempty layers L_0,...,L_D. Each is a clique, and consecutive layers are completely joined, with no other cross-layer edges. Choose sizes |L_0|=a, |L_{D-1}|=h, and every other layer a singleton. Here a,h>=2. Distances between distinct layers equal index difference, and distinct vertices of one layer have distance one. Thus D is the diameter, B=L_0 union L_D, and n=a+h+D-1.

Choosing one vertex from every layer gives an induced path of order D+1. In any induced bipartite subgraph, no layer can contribute three vertices (a triangle). If a layer contributes two vertices, any vertex from an adjacent layer would form a triangle with them. Only layers 0 and D-1 can contribute twice. Compensate a double at layer 0 by the forced empty layer 1, and a double at layer D-1 by the forced empty layer D. These are distinct singleton layers for D>=4. Therefore at most D+1 vertices can be selected in any induced bipartite subgraph. Since every forest is bipartite, f=b_ind=D+1 exactly.

## Distance and deficit

There are a h ordered pairs from L_0 to L_{D-1}, each of distance D-1. Hence

A >= (D-1) a h / ((a+1)(a+h+D-2)).

Set a=t, h=t^2. The fraction in this lower bound equals
  1 / (1 + 2/t + (D-1)/t^2 + (D-2)/t^3),
which tends to 1 at fixed D. Indeed A tends to D-1, since this fraction is the proportion of pairs at that distance and all distances lie in [1,D].

For an explicit finite choice take t=8D. Since t>=D, (D-1)/t^2+(D-2)/t^3 <=1/t. Write epsilon=2/t+(D-1)/t^2+(D-2)/t^3 <=3/t. Using 1/(1+epsilon)>=1-epsilon gives
  A >= (D-1)(1-3/t) > D-1-1/2.
So ceil(2A)>=2D-2 and ceil(2A)-f>=D-3. Let D grow.

For every connected graph, a diametral geodesic gives f>=D+1, and A<=D. Thus the deficit at diameter D is at most D-1, proving the sharp leading coefficient of its diameter growth. The construction also has ceil(2A)-b_ind>=D-3, extending the already-refuted WOWII 21 inequality by unbounded margin.

Finally f>=D+1>=ceil(A)+1. Any c>1 fails for all sufficiently large multiples D with c(D-1)>D+1, followed by sufficiently large t at that fixed D, since A tends to D-1 but f=b_ind=D+1. This establishes the sharp coefficient statement for both invariants.

## Verification and novelty boundary

[Exact subset/BFS regression](../../wowii-39-forest-periphery-coefficient/sims/forest_periphery_agent32.py) directly checks all 45 clique-layer graphs with 4<=D<=8 and a,h in {2,3,4}; their f and b_ind are both D+1. It also checks the explicit large-parameter bound by exact integer/rational arithmetic. The argument is universal, not extrapolated from finite tests.

The original 2008 counterexample and the separate WOWII 21 refutation are credited. Scoped web searches on December 4 for the exact WOWII 42 unbounded-gap question, peripheral average/forest deficit, and related WOWII 39/diameter bound returned the source question, other WOWII refutations and an unrelated prior sharp diameter-addition theorem, but no direct answer to the 2008 question. This is not exhaustive novelty certification; independent A/B and final priority remain necessary.
