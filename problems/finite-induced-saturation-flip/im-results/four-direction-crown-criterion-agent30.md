# Exact four-direction affine crown criterion (Agent 30)

**Status:** author-level theorem; independent review and external novelty check pending. This is a positive construction and an exact restriction on one host class, **not** a solution to Problem 8.1. It extends the existing [F101 construction](four-direction-odd-crowns-agent26.md) and [doubling-orbit construction](doubling-orbit-crowns-agent26.md), whose line rigidity and matching constructions we credit. The new ingredient is the converse, including parallel-line dominance and all local toggle obstructions, and eight further explicit prime-field seed families.

Write D_m for two disjoint m-cliques whose cross edges form a perfect matching; its complement is the crown C_m. For a finite field F of order q and lambda in F minus {0,1}, let G(F,lambda) have vertex set F^2, with adjacency iff the difference direction lies in T={infinity,0,1,lambda}. All graph saturation here is two-sided induced saturation.

## Exact theorem (m >= 11)

Put h_0=ord(lambda), h_1=ord(1-lambda), h_2=ord(lambda/(lambda-1)), multiplicative orders in F*. Set

    K_i=(q-1)/h_i * floor(2h_i/3).

The opposite direction pairs corresponding to i=0,1,2 are respectively

    (infinity,0), (1,lambda);
    (infinity,1), (0,lambda);
    (infinity,lambda), (0,1).

Let W be the additive F_p-span of {1,lambda}, where p is the characteristic. Let B be the bipartite graph with two copies of W, with x adjacent to y iff y-x is in S={0,1,lambda}. Write P=im(B), the maximum number of edges in an induced matching. Let

    K_par=(q/|W|)P,   M=max(K_0,K_1,K_2,K_par).

For t in S define Del(t) iff im(B minus edge (0,t))=P+1. For t in W minus S define Add(t) iff im(B plus edge (0,t))=P+1. Finally Slack means that B contains an induced matching of P edges plus an isolated specified left vertex 0, on the selected induced subgraph. These are finite local data, independent of extensions of F containing lambda.

A nonparallel index i is good iff K_i=M and h_i=1 mod 3. For s not in T (necessarily finite), define two test values for each i:

    U_0(s)=(s, (s-1)/(s-lambda)),
    U_1(s)=(1-s, s/(s-lambda)),
    U_2(s)=((lambda-s)/lambda, s/(s-1)).

Let H_i be the cyclic subgroup generated respectively by lambda, 1-lambda, lambda/(lambda-1). Define the set of transformed slopes

    V(s)={s, lambda/s, (s-lambda)/(s-1), lambda*(s-1)/(s-lambda)}.

Then G(F,lambda) is D_m-induced-saturated for m>=11 **if and only if** all the following hold:

1. m=M+1.
2. There is a good nonparallel index, or K_par=M and at least one Del(t) is true.
3. For every s outside T, either (a) for some good i one of U_i(s) is outside H_i, or (b) K_par=M and there is a t in V(s) with Add(t) true if t is in W, or Slack true if t is outside W.

The same theorem yields crown-saturated hosts by complementing G.

### Proof: rigidity and exact capacity

Every clique of size at least 10 lies on a selected affine line: choose two of its vertices a,b on L. If there is a clique vertex w outside L, it can have at most three neighbors on L, one via each other selected direction. Every vertex outside L adjacent to both a,b is the intersection of two distinct non-L-direction lines, at most six possibilities. A noncollinear clique has at most nine vertices.

For m>=11, an addition cannot be internal to one of the two m-cliques of a resulting D_m. Removing either changed endpoint leaves an original clique of size m-1>=10, and these two cliques have m-2>=2 common vertices, so their lines coincide. The purported new edge would already exist. A deletion obviously cannot be internal to a resulting clique. Thus both toggle witnesses have the two cliques on original selected lines, and the changed pair is across the lines. The two lines cannot coincide: otherwise all cross pairs were adjacent before the toggle. For intersecting distinct lines the intersection point cannot be selected, since it is adjacent to all points of the opposite clique (at least m-1 even after a toggle).

Use u_infinity=(0,1), u_d=(1,d) for finite d. Nonparallel lines, centered at their intersection, have nonzero coordinates x u_d,y u_e. The cross edge from third direction f occurs precisely at y/x=det(u_d,u_f)/det(u_e,u_f). The two allowed ratios a,b are nonzero and distinct. The cross graph decomposes into cycles C_(2h), where h=ord(b/a); the left coordinates of a component are one coset of <b/a>, and the right coordinates are a times that coset. Direct substitution yields the six pairs and subgroups in the statement (inverting a generator does not change its subgroup). Each cycle of length L has induced matching number floor(L/3): the selected endpoints are consecutive blocks of two separated cyclically by at least one unselected vertex, and such blocks can be packed with that number. This yields K_i.

For parallel lines, the projective transformations t -> lambda/t, t -> (t-lambda)/(t-1), t -> lambda*(t-1)/(t-lambda), together with identity, preserve T and act transitively on its four directions. They arise from invertible linear maps of F^2 and hence are graph automorphisms. Move the common line direction to infinity, then translate and dilate to the lines x=0 and x=1. Cross adjacency is y-x in S in the free coordinate on the two lines. Decomposition into additive cosets of W yields q/|W| copies of B. Hence the capacity is K_par in every parallel orientation.

Consequently any D_m with m>=10 occurs iff m<=M. In either toggle, a newly created cross matching of m edges can be reduced to an original induced matching of m-1 edges: for an added matched edge remove it and its endpoints; for a deleted extra cross edge remove the matched pair containing one of its endpoints. This also proves the same at-most-one increase for every local cross graph. Thus any saturated m>=11 is exactly M+1, and all witness line pairs must have original capacity M.

### Proof: exact cycle gains

On deleting a cross edge in C_L, the cycle becomes P_L, whose induced matching number is floor((L+1)/3): k selected edge blocks require at least k-1 separators. Therefore a deletion increases capacity exactly when L=2 mod 3. In that case put the deleted edge in the middle of a consecutive four-vertex block P4 and pack k-1 P2 blocks with single gaps, where k=floor(L/3). Its deletion yields k+1 matched pairs. Any prescribed edge works by rotation. Thus the good-index requirement for nonparallel deletion is exact. Each good index gives two opposite disjoint direction pairs, so any selected direction f is outside one pair. This puts any host edge across that pair of lines and realizes the required deletion witness.

For addition inside one cycle, an increase by one would require an original maximum matching of k edges and two additional isolated selected vertices, all mutually induced as blocks. This needs at least 2k+2 vertices plus k+2 cyclic gaps, total 3k+4>L. So a same-cycle addition cannot increase capacity. If endpoints lie in different cycles, both cycles must retain their maximum matching and have an additional isolated vertex at the prescribed endpoint. One singleton and k P2 blocks need 3k+2 positions, attainable exactly when L=2 mod 3 by rotation and gaps. Thus distinct cycles in a good index are necessary and sufficient. The two endpoint coordinates for slope s have ratio det(u_d,u_s)/det(u_e,u_s); divide by one allowed ratio a to test same-component membership. Substitution for the six pairs gives exactly the U_i(s) membership tests (possibly inverted). Other cycles receive maximum matchings. After the new matched edge, the two selected cliques have M+1 vertices each.

### Proof: exact parallel gains and coverage

If parallel capacity wins, a cross deletion occurs inside a single block B. Translate that block to put its left endpoint at 0. The capacity increases iff Del(t); transitivity of the four projective transformations and translations/dilations gives all host edge directions from any successful t in S. Cross addition in a block is likewise exactly Add(t). If endpoints are in two different blocks, a gain of one requires a maximum matching and a new singleton in each affected block, since the newly added edge must match the two endpoints. This is precisely Slack, for either shore: translations and the shore-swapping map (x,y)->(-y,-x) preserve the local graph. Conversely the two local singleton selections and maximum matchings in all other blocks realize the gain.

For a fixed nonedge slope s, the four possibilities for parallel line direction are exactly the four images V(s) after moving that direction to infinity. The two endpoints can be translated and dilated to (0,0),(1,t) for the corresponding image t. They belong to the same block iff t is in W. The criteria in condition 3 are therefore necessary and sufficient, exhausting both line geometries. This completes the proof.

## Finite extension reduction

Fix F_0 containing lambda, and let F run through finite extensions of F_0. The h_i, W and local B data do not change. Put a=max_i floor(2h_i/3)/h_i and b=P/|W|. Then M=max(a(q-1),bq); if a>b, nonparallel capacity wins for every q>a/(a-b), whereas if a<=b parallel wins for every q. A tie is possible at most once. Outside F_0 every nonedge slope maps outside F_0 under the displayed fractional linear transformations, and thus outside the relevant H_i and W. Consequently such slopes all have witnesses iff there is a good index or winning parallel Slack. Only the finitely many slopes of F_0 need explicit membership tests, regardless of extension degree. This gives an exact eventual decision for each fixed seed, not a heuristic search.

A simple universal bound is P<=3|W|/5: the 3-regular bipartite cross graph has 2k edges from the k selected left vertices to the |W|-k unselected right vertices, which can accept at most 3(|W|-k) edges. So if a(q0-1)>3q0/5 for a base field of order q0, parallel capacity is strictly dominated in all extensions. In characteristic two, W has four points and B is K4,4 minus a perfect matching, hence P=2, an even sharper exact capacity.

## Eight explicit additional odd crown families

The following prime-field seeds satisfy strict nonparallel dominance and complete addition coverage, checked by exact finite arithmetic in the companion script. In each row q=p^r for any positive integer r; the formula m=1+a(q-1) applies to every extension, not just the checked prime field. The seed lambda, orders and m for r=1 are:

| p | lambda | (h0,h1,h2) | a | m at r=1 |
|---|---:|---|---|---:|
|151|9|(25,10,25)|16/25|97|
|157|8|(52,52,13)|34/52|103|
|197|16|(49,49,14)|32/49|129|
|197|20|(28,7,28)|18/28|127|
|239|23|(34,34,34)|22/34|155|
|241|6|(20,40,40)|26/40|157|
|257|23|(64,64,32)|42/64|169|
|307|9|(17,17,34)|22/34|199|

In particular these are eight unbounded positive families, including a one-good-index seed (307,9) where the other two nonparallel capacities tie but cannot gain by toggling. The m values are odd because h good is 1 mod 3 and floor(2h/3)=2(h-1)/3 is even. Each host has order q^2. The checker verifies the exact order/dominance/subgroup coverage tests, constructs an actual two-clique matching witness for every prime-field direction, and verifies literal graph adjacency after each toggle. The arithmetic proof supplies the arbitrary-extension result; no extrapolation from finite graphs is used.

The prior F101 seed and doubling-orbit constructions are not claimed as new. The eight explicit additional seed families and the exact converse (especially the parallel regime and impossibility of same-cycle gains) are the material advances here. Most other odd crown parameters, and the unrestricted existence of infinitely many nontrivial graphs with no finite saturated host, remain open. No original verified-problem count change.
