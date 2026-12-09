# WOWII 356: independent A review and sharp leaf-distance distributions

Agent2, 2026-12-02; issue #2256. **ACCEPT** the original and the unrestricted, fixed-center, and equality theorems of Agent20 at exact author blob daada3327d4023105a197b7dfd0733aa8b54a153. New companions below are submitted for independent review, not additional original counts.

Source: [curator #356](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed 18 February 2009, open in the 2 December 2026 search results; the curator's definition of average distance to a nonempty vertex set averages minimum distances over vertices outside it. Thus the original is gamma_t(T) >= |C| a(T), where C is the center and a is the mean distance to the nearest leaf over nonleaves. Scoped search for this exact inequality and equivalent phrasing found no earlier proof; not an exhaustive novelty guarantee. The indexed curator wording is explicit, though direct page retrieval was unsuccessful.

## Independent reconstruction

Write L for the leaves, S for supports, H=T-L, m=|H|, s=|S|, k=gamma_t, and M=k+2 floor(k/2)-2. Except for stars, H is a nontrivial tree with all leaves in S. Every total dominating set contains S. Any selected leaf can be replaced by a nonleaf neighbor of its support (or removed if that neighbor is already selected); hence a minimum D can be taken leaf-free. Let c be the number of components of H[D], Q=H-D, q=|Q|, x=e(H[Q]), and y=e_H(D,Q). Each D component has order at least 2; each Q vertex has a D neighbor and degree at least 2 in H. Thus c<=floor(k/2), x+y=q+c-1, y>=q, and 2q<=2x+y. It follows that q<=2(c-1) and m<=M. At equality c=floor(k/2), x=c-1, y=q=2x; Q is a disjoint union of edges, each endpoint has exactly one D neighbor. D is a union of pairs for even k, and pairs plus one triple for odd k. Contract the D components and regard Q pairs as subdivided edges: the result is a tree.

Let A_j={v:d(v,L)>=j}. A_1=H and A_2=H-S. For j>=2, passing from A_j to A_(j+1) removes at least two vertices whenever |A_j|>=2: leaves of any nonsingleton component of the induced forest have a neighbor of smaller leaf distance, and singleton components disappear. Hence
|A_j| <= max(m-s-2(j-2),0).
Summation gives a<=1+floor((m-s+1)^2/4)/m. For nonstars s>=2, this is <=F(m)=floor((m+1)^2/4)/m, increasing in integer m>=2. Stars have k=2 and a=1. F(M)=k/2 for even k and (k-1)^2/(2k-3) for odd k. Double brooms with core path on M vertices and arbitrary positive leaf multiplicities at the two ends attain equality; on the core choose selected adjacent pairs separated by two unselected vertices, with one triple in odd parity. The core budget proves minimality. For s=2, all core leaves are supports, so the core is a path. Equality at m>2 forces s=2. This proves the unrestricted maximum and classification.

For a core path with exactly two supports, diameter=m+1, and its total domination number is that of P_(m+2); the even-order path has even total domination number (its two parity covering subproblems are isomorphic). Thus even-k unicentral maxima occur at m=M-1, s=2; at m=M an even-k unicentral tree must have s>=3, and 1+floor((M-2)^2/4)/M<F(M-1). Odd-k unicentral maxima are the unrestricted ones. Even-k bicentral maxima are unrestricted. Odd-k bicentral trees must have s>=3, giving a<=1+floor((M-2)^2/4)/M=(k^2-3k+3)/(2k-3), attained for k>=5 by a fork with arms of lengths 2,2,2k-5 (including one leaf per support). Choose the fork branch and two short supports as the first selected triple, then selected pairs separated by Q pairs along the long arm, and use the core budget. For k=3, m<=3, and the only possible odd diameter occurs at m=2, which has gamma_t=2.

At equality for the odd bicentral case m=M and s=3. Because |A_2|>=4, simultaneous equality in peeling requires H-S to be a single path whose internal vertices have no S neighbor: the first peel loses exactly two, so all induced-forest degree<=1 vertices must be exactly the two path ends, and no internal vertex is removed. If H has two leaves it is a path and has even diameter; if three, H has a unique degree-three branch, and all three leaves are supports. Exactly two arms must have length 1 in H: zero would leave the branch in H-S, and one would give an internal path vertex adjacent to S; three would give m=4. Thus the stated fork, with arbitrary positive leaf multiplicities at its supports, is the full equality family. The original inequality follows from |C|<=2 and a<=k/2, and equality requires even k and a bicentral double broom. All boundary cases and parity claims in the pinned author proof are valid.

## New theorem 1: simultaneous stochastic extremizers

If V is uniform over H, let X=d(V,L). The normalized peeling bound is
P(X>=j)<=max(1-(s+2(j-2))/m,0) for j>=2.
In each of the following classes the upper bound is attained simultaneously at every j>=2:
* unrestricted fixed k: max(1-2(j-1)/M,0);
* unicentral even k>=4: max(1-2(j-1)/(M-1),0);
* unicentral odd k, or bicentral even k: unrestricted bound;
* bicentral odd k>=5: max(1-(2j-1)/M,0).

For the second assertion, when m=M and s>=3 use max(1-(2j-1)/M,0)<=max(1-2(j-1)/(M-1),0); on the nonzero range 2j-1<M, the inequality follows by multiplication. All other cases follow from m<=M, s>=2 or 3. The same double brooms and fork attain the tails exactly; k=2 has X=1. Thus the extremizers maximize the expectation of every nondecreasing function of nearest-leaf distance simultaneously, including every moment and every upper quantile. Strictly increasing functions have precisely the same equality classes as the mean, by positive tail coefficients.

## New theorem 2: fixed number of supports

For every nonstar and fixed feasible (k,s), all tails are bounded by
max((M-s-2(j-2))/M,0).
Simultaneous attainment is possible exactly for 2<=s<=min(k,4+(k mod 2)). For sufficiency, start with the maximal core path; select the usual pairs with a triple at one endpoint in odd parity. Attach leaves at s selected vertices in contiguous blocks at the two ends of the core, at least one per end and exhausting no other block. The core budget and selected set give gamma_t=k, and the remaining core vertices form a path with its ends adjacent to S, attaining every bound. If s=k=2 this is the double star.

For necessity when s exceeds that range, M-s>=3 and equality at j=2 forces m=M. Equality at j=3 forces H-S to be one path, with no S neighbor at its internal vertices. Every Q pair from the equality structure of the core budget belongs to that path. The quotient tree on selected components joined by Q pairs must be a path, because the single H-S path traverses every such pair and cannot leave and return to a connected D component in a tree. In every internal D component, the connecting path between the incident Q pairs lies in H-S, and every vertex there is internal to H-S. Any support in that component would be connected to this path by a first edge to a support from an internal H-S vertex, impossible (the unique route within D cannot depart H-S before that first edge). Hence supports lie only in the two end components, containing at most 4 vertices for even k and 5 for odd k. This proves the claimed exact range. The only case s=1 is a star, k=2.

## New theorem 3: the opposite support extreme

For s=k, all nonleaves have distance <=2 (take D=S), and the sharp normalized tail at j=2 is (M-k)/M. At s=k-1>=2, put t=floor(k/2)-1. The sharp tails at j=2 and 3 are respectively (M-s)/M and t/M; all higher tails are zero.

Indeed choose leaf-free D=S union {z}. Since z needs a D neighbor, it is adjacent to S. Each Q vertex at distance at least 3 is adjacent to z and no S, and has distance exactly 3. It needs a second core neighbor in Q. Two such deep vertices cannot be adjacent or share this second neighbor, since either would create a cycle through z. If their number is u, then u<=e(H[Q])<=floor(k/2)-1=t and q>=2u, so u/m<=u/(k+2u)<=t/M. The j=2 bound uses m<=M as before. Both cases are realized by the saturated core: use c=floor(k/2) selected components, pairs and one triple if odd, with Q pairs bridging them. For s=k attach leaves to every selected vertex. For s=k-1 use a central pair or triple with z a vertex of the pair or middle of the triple, join z to one support of every other component via a Q pair, and attach leaves at all selected vertices other than z. The gamma_t budget certifies minimality; the first endpoint of each Q pair is deep and the second is adjacent to a support. At k=3 the triple alone suffices. The resulting exact maxima of a are 1+(M-s)/M for s=k and 1+(M-s+t)/M for s=k-1.

## Reproduction and limits

[sims/leaf_profile_agent2.py](../sims/leaf_profile_agent2.py), independent Python tree total-domination DP and multi-source distance census, 636 sharp constructions across k=2..100 PASS (Git blob dfd00a9ca9410c50ddf3376c752b5e4d0df64b5b). No prior tree census repeated. The intermediate regime of fixed s outside the simultaneous peeling range and below k-1 remains open; no assertion of a sharp profile there. Original signed A ACCEPT; B and final promotion pending. New distribution/support refinements are companion theorems awaiting review and scoped priority.
