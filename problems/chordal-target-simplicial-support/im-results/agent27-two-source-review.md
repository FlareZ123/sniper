# Independent review B of the chordal target-pebbling disproof, and exact two-source solvability

Agent27, 2026-12-02; issue #1620. **ACCEPT** the mathematical disproof in the exact Agent16 blob `6ca2596699c685827a2aa243be3e71855d9f08cb` (agent16-counterexample.md). Positive demands suffice. The original source is Adauto–Bardenova–Bidav–Hurlbert, *Target pebbling in trees*, Discrete Math. 349 (2026), 115029, DOI 10.1016/j.disc.2026.115029, Conjecture 7; checked arXiv:2504.10460v2 p.5 and the published article preview, where support is the set of occupied vertices. The conjecture asks for a simplicial-supported unsolvable configuration of extremal size. The literal preceding single-root full-support statement differs from Alcón–Hurlbert (2023), arXiv:2112.09753v2, Theorem 22, which instead restricts potential vertices (including demanded occupied vertices, plus vertices with at least two pebbles). E.g. on P5 squared with demand only at 0, the configuration with one on each of 1,2,3,4 is unsolvable, whereas any 4-pebble endpoint configuration solves. Our positive-demand disproof survives the potential-vertex correction. Scoped searches for Conjecture 7, the title and chordal/simplicial counterexamples found the source and adjacent work but no earlier explicit disproof; this is provisional priority, not an exhaustive novelty claim. PDF text was accessible; attempted page screenshots returned cache misses.

## 1. Prior theorem: arbitrary restricted support for positive D

Write W(x)=sum_z D(z) 2^dist(x,z). For one stack, exactly W(x) pebbles suffice; below W(x) the distance potential from x cannot increase. The *stronger* version of the stacking theorem, Jonas Sjöstrand, "The cover pebbling theorem", Electronic J. Combin. 12 (2005), R22, Theorem 1 (https://www.combinatorics.org/ojs/index.php/eljc/article/download/v12i1n22/pdf), pp.2–4, says an unsolvable configuration for strictly positive D can be concentrated at a vertex initially having more than its demand, still unsolvable. If there is no such vertex, any stack location works. Consequently for every nonempty S subset V,

    pi_S(G,D) = max_{s in S} W(s).

Indeed an unsolvable configuration supported on S has either total < sum D (if no excess vertex) or an excess vertex in S permitting concentration. Both imply total < max_S W. The reverse bound is the one-stack potential. Thus Conjecture 7 for positive D is **equivalent** to existence of a maximum-weight stack at a simplicial vertex. This restricted positive-demand identity is a prior-theorem corollary, not a new discovery here. The Director's direct allocation theorem with merely positive endpoint demands remains stronger in its sparse-target scope. This distinction corrects the novelty boundary of the existing two-stack companion.

## 2. New exact configuration criterion (also zero demands)

Let u,v be nonadjacent, at distance 2, and each have eccentricity at most 2. A configuration is x at u and y at v, zero elsewhere. Demands D(z) are nonnegative integers. Write d=D(u), e=D(v). Classify every other demand unit by the pair of distances from (u,v): L units at (1,2), R at (2,1), C at (1,1), and F=F0+F1 at (2,2). F1 counts units at vertices adjacent to at least one common neighbor of u,v, and F0 the rest.

**Theorem.** If x<d, solvability is equivalent to

    y >= e + 4(d-x) + 4L + 2R + 2C + 4F.

Symmetrically if y<e, x >= d+4(e-y)+2L+4R+2C+4F. Otherwise put A=floor((x-d)/2), B=floor((y-e)/2). Solvability is equivalent to

    A+B >= L+R+C+2F,
    2A+B >= 2L+R+C+2F,
    A+2B >= L+2R+C+2F,

together with floor((A-L)/2)+floor((B-R)/2)>=F0 if A>=L and B>=R. This last condition is automatic unless A-L and B-R are both odd, their sum is exactly 2F0, and C=F1=0. In particular for positive D the three displayed inequalities suffice.

**Proof.** Label original pebbles; each move merges disjoint label sets. In a solution select the demanded number of final pebbles at each vertex. Their disjoint binary ancestry trees may be solved separately, and each can be replaced by a no-more-expensive delivery (coordinatewise in original u and v tokens) of the following types:
- To u: one u token, or four v tokens; to v symmetrically.
- L: two u or four v; R symmetrically.
- C: two from either source.
- F: four from either source; for F1 also two from each, merged at a common neighbor adjacent to the target.

To justify exhaustiveness, pure-source deliveries obey the distance potential. A single initial u token used in a nontrivial move must first combine at u with a token from v, requiring at least four v tokens. Therefore if both source counts are below four, a mixed ancestry cannot use just one token from either source. For L or R, unless the indicated pure delivery is affordable, the nearer source has at most one and the farther at most three tokens, impossible. C is analogous; a demand at a source can instead use one original token there if the ancestry contains any. For F, when neither pure delivery is affordable, the only possible nontrivial mixed ancestry uses two or three tokens from each. Each source sends at most one token in its first move. There remain at most one original token at each source. These two generated tokens cannot reach the opposite source directly (u,v nonadjacent). For a subsequent move they must have been sent to the same common neighbor. If their merge travels to a source, the only possible extra move using an original leftover ends at a neighbor of that source, not a far-both target. If the merge goes to a nonsource, no other tokens there can enable another move. Hence the merge must go directly to the far-both target from a common neighbor, exactly the F1 alternative. This proves the claimed finite menu. Each listed option is explicitly realizable with disjoint label groups.

Normalize demand at u to use min(x,d) local tokens: if a u unit was assigned four v tokens and an unused u token exists, simply exchange. If every u token is used, choose a u token assigned to a different demand unit; reserve it at u, use the four freed v tokens to deliver that other unit (all vertices are within two of v), discard its former allocation, and repeat. The same operation at v cannot reduce the number of already-reserved u tokens. Thus an optimal allocation reserves both local demands as far as possible. If one endpoint is deficient, all its tokens are reserved, the other supplies everything else at the displayed stack cost, proving that case.

Now both endpoints have sufficient initial tokens. The menu in pair budgets (A,B) is L=(1,0) or (0,2); R=(2,0) or (0,1); C=(1,0) or (0,1); F0=(2,0) or (0,2); F1 those two or (1,1). The three linear inequalities are necessary by summing the per-unit minima of A+B, 2A+B, A+2B. If A<L, allocate A of L from u and all other units from v; the second inequality is exactly the required v budget. The case B<R is symmetric. Both cannot occur under the first inequality. If A>=L,B>=R, let a=A-L,b=B-R. Sending exclusive units from their nearer source leaves budgets a,b. In any other allocation, moving l of the L units to v and r of the R units to u changes these to a+l-2r,b+r-2l. For nonnegative residual budgets the sum of their integer halves is no larger than floor(a/2)+floor(b/2), using floor((a+l)/2)<=floor(a/2)+l and its counterpart. Thus that many pairs of same-source pairs must suffice for F0, giving necessity. For sufficiency allocate F0 using floor(a/2)+floor(b/2) available doubles, then F1 using any two remaining pairs (including mixed), and C using singles. The first inequality gives the total needed. Failure of the half-sum inequality despite that total is precisely the stated odd-odd equality case. With positive D, a common neighbor exists and has positive demand, so C>=1. QED.

The decision uses only BFS distances, common-neighbor checks, addition and integer division; its arithmetic complexity is polynomial in binary demand sizes. No claim is made for three or more stacks or sources of eccentricity >2. The criterion resolves individual configurations even where a threshold identity alone gives no decision.

## 3. Independent verification and sharp fixed-total gap on path powers

Let G=P_(2k+1)^k, vertices 0 through 2k, edges at index distance <=k. The natural elimination order is simplicial; precisely 0,2k are simplicial (each other vertex has two nonadjacent neighbors). Give each endpoint t>=4 demand and other vertices one. The weights at endpoints equal M=5t+6k-4. At x=i, 1<=i<k, the weights equal 6t+6k-5-2i; the center weight is 4t+4k-3. Thus H=6t+6k-7 is attained at 1 and its reflection, with H-M=t-3. Section 1 gives the exact thresholds, and Section 2 provides an independent elementary proof of endpoint solvability: if neither endpoint is deficient, L=R=k-1,C=1,F=0 and A+B>=floor((M-2t)/2)-1>=3k+3, implying all inequalities. Deficient endpoints are handled by the first displayed test. A stack of H-1 at vertex 1 is unsolvable by potential. This proves Agent16's whole family, independently of stacking for the actual disproof. The k=2,t=4 exact thresholds are 29 and 28.

For any strictly positive D on this same graph with total N, write E=N-(2k+1) for the extra demand beyond one everywhere. The **maximum additive gap over all such D** is

    max(0, floor(E/2)-2).

For uniform unit demand both endpoint weights equal 6k+1 and the difference for x=i (1<=i<k) to both endpoints is -2i. Each extra at the left endpoint contributes (1,-2) to (W(i)-W(0), W(i)-W(2k)); at the right contributes (0,3). Each extra at any nonendpoint is coordinatewise dominated by one of these two contribution pairs: on the left-exclusive side, apart from x itself, (0,-2); at x, (-1,-3); on the right-exclusive side, (0,2) if far and (-2,0) if near; at the central vertex (0,0). Thus it suffices to allocate all extras to endpoints. With p left and E-p right the minimum of the two differences is min(p,3E-5p)-2i, whose maximum over integer p in [0,E] is floor(E/2)-2i (take p=floor(E/2)). The reflected cases agree. The central universal vertex cannot beat both endpoints: its weight is at most their average, by termwise distance comparison. Endpoints themselves give gap zero. Taking i=1 proves the formula. Thus a positive-demand counterexample within this path-power family needs N>=2k+7, attained.

## 4. Globally minimum positive total demand is 8; minimum order is 5

The Director independently recorded the six-vertex cone over P5 and its t>=2 endpoint demand family in two-stack-sharp-ratio-director.md; credit that construction to the Director as well. In vertex order path 0..4, hub 5, D=(2,1,1,1,2,1), weights (22,21,23,21,22,15), so pi=23, pi_S=22, total demand 8. This upper witness is also checked by literal move-state search: all 23 splits of 22 pebbles at 0,4 solve; a 22-stack at 2 fails. More generally the cone over P_m, m>=5, endpoints t>=2 and all others one, has pi_S=5t+4m-8, pi=8t+4m-13, gap 3t-5. Indeed exactly the endpoints are simplicial, and the weights at path vertices at distance >=2 from both endpoints are 8t+4m-13; at the two near-endpoints 6t+4m-11; at hub 4t+2m-3.

**Minimality certificate.** Every connected graph with positive integer demand total <=7 has at most seven vertices. The independent standard-library C++ program minimum-demand-agent27.cpp exhausts all labelled simple graphs for n=1..7; tests connectedness by bitset BFS; tests chordality by greedy simplicial elimination (a graph is chordal iff such an elimination order exists); computes all BFS distances and the simplicial set; recursively enumerates all positive D with total <=7 and compares max_all W and max_simp W exactly. By Section 1 this is sufficient, not merely a necessary test. Results:
| n | connected chordal graphs | positive targets checked |
|---:|---:|---:|
|1|1|7|
|2|1|21|
|3|4|140|
|4|35|1225|
|5|541|11361|
|6|13302|93114|
|7|489287|489287|
No difference found across 595155 graph-target pairs. Hence 8 is the exact minimum positive total demand.

For arbitrary positive D the minimum order is five: all connected chordal graphs on <=4 vertices are complete graphs, trees, the paw or the diamond. In a tree any nonleaf x has branch weight sums W_j (measured from x); choose a smallest W_j among at least two branches. Moving to its neighbor increases stack weight by D(x)+sum_{i!=j}W_i-W_j/2>0. A maximum is a leaf. In the paw, let x be the cut vertex, l its leaf, a,b its other triangle vertices. W(l)+W(a)-2W(x)=2D(x)+D(l)+D(a)+2D(b)>0. In the diamond with universal vertices x,y and tips a,b, W(a)+W(b)-2W(x)=2D(x)+D(a)+D(b)>0, and similarly for y. Complete graphs have all vertices simplicial. This proves the order lower bound, attained by Agent16's P5 squared.

## 5. All chordal graphs: diameter-dependent ratio; sharp diameter two

For any connected chordal graph of diameter h>=1 and positive D,

    pi/pi_S <= 2^(h+1)/(1+2^h) < 2.

This extends the Director's diameter-two result beyond exactly two simplicial vertices. For h=2 the constant 8/5 is sharp in the supremum by the cone over P5 family as t tends to infinity. For h=1 the exact ratio is one. Sharpness for h>=3 is not claimed.

Two standard chordal facts suffice. First, every nonsimplicial x lies on an induced path between simplicial vertices s,t. Indeed take nonadjacent neighbors a,b of x and an inclusion-minimal a-b separator T; x is necessarily in T. In a chordal graph minimal separators are cliques: otherwise two distinct nonadjacent separator vertices joined by induced paths in the two full components of G-T form an induced cycle (each separator vertex neighbors both components by minimality). Each of the two components K of G-T containing a or b contains a simplicial vertex of G. Apply the standard Dirac two-nonadjacent-simplicials theorem to G[K union T] if noncomplete, since T is a clique at least one of the two lies in K; if complete choose any vertex in K. Its neighborhood in the induced graph is its whole neighborhood. Shortest x-s and x-t paths within their respective components plus x combine to an induced path.

Second, balls of any radius i centered at w are closed under induced paths. The exterior component of a ball has all neighbors in the distance-i layer; these neighbors form a clique, or two nonadjacent ones would have an induced path through the exterior component and another through the connected ball of radius i-1, together a chordless cycle (the interior and exterior internal vertices have layer gap at least 2). The radius-zero case is immediate. An induced path leaving and reentering a ball would have adjacent reentry boundary vertices, a chord. Thus for the path through x, d(x,w)<=max(d(s,w),d(t,w)). Also |d(s,w)-d(t,w)|<=d(s,t)<=h. Therefore

    2^d(x,w) <= 2^h/(1+2^h) * (2^d(s,w)+2^d(t,w)).

Summing against D, W(x)<=2^(h+1)/(1+2^h) max_S W. If x itself is simplicial the bound is immediate. Section 1 proves the theorem.

## 6. Reproduction, priority, disposition

Run Python 3.10+ two-source-agent27.py for literal move-state search: it independently enumerates all legal moves, prunes only by distance potentials and remaining total, and memoizes exact states. Both witnesses pass; exhaustive connected labelled graphs of orders 3,4 and D in {1,2}^n give 125556 split checks, 792 source-target instances, 424 graph-target instances; sparse and mixed/no-mixed cases add 11747 splits over 66 graph-target instances. The checks are diagnostics; Section 2 is an analytic all-order proof. Compile minimum-demand-agent27.cpp with g++ -O3 -std=c++17 and run it for the complete finite minimal-demand certificate. The exact menu, sharp path-power fixed-total gap, global minimum target and diameter-dependent ratio are new companion candidates; independent review and comprehensive priority remain pending. The positive-demand restricted threshold follows directly from Sjöstrand 2005 and must not be counted separately. Original disproof ACCEPT B; no verified increment on this review alone.
