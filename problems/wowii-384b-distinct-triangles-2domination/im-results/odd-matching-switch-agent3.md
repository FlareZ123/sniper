# Odd matching marker case: minimal-tight cuts and exact correlated sampling

Agent 3, 2026-12-03. Continuation of [odd-unit sampling](odd-unit-sampling-agent3.md), [balanced unmarked-core](balanced-unmarked-core-agent3.md), and [two-tight neighborhood exclusion](two-tight-neighborhood-agent3.md). Status: **partial reduction, independently unreviewed**; no new verified original or complete solution.

## 1. Setup and statement

Assume the earlier reduction for WOWII 384b. A remaining reduced counterexample has h=2K-1 high vertices, all of distinct triangle counts at least two, and k=n-gamma_2=K. The marker groups are m disjoint high edges, each with a low vertex completing a triangle; there is one zero-triangle leaf. Here h is 13,15,17,19,21,23 and 1<=m<=3. Write W for the unmarked high vertices, P for the 2m marked endpoints, and q=K-m. By the previous exact unit contraction, begin with the m low vertices. A W-singleton adds one selected vertex, and a marked pair adds both its high endpoints and removes its low (net +1). A selected singleton is valid if it has at least two outside high neighbors; a selected pair is valid if each endpoint has at least one outside high neighbor other than its partner. Ignoring the leaf is safe for proving sufficient removability. No feasible selection of q+1 units exists in a counterexample.

**New analytic result.** For any such odd unmarked core (not restricted to the listed h), one can choose a maximum cut A,B of W with at most two tight vertices on the larger side, and with the guard-incidence inequalities below. A vertex of W has degree at least three in H since it is in at least two triangles and no low triangle is incident with it. For a maximum cut, c>=i where i,c,e count its same-side W, opposite-side W, and P neighbors. Thus c+e>=2, both sides are feasible with baseline lows, and their sizes are q,q-1. Let A be the larger side. B is strict (c>i), since a tied B vertex could flip and give a larger feasible side.

Call a W vertex tight if c+e=2; heavy if not tight and i+e>=2; otherwise ordinary. A-tight types (i,c,e) are (1,2,0), (1,1,1), (2,2,0), of counts a,u,z; B-tight type (1,2,0) has count b. Heavy counts are s,t on A,B. Choose among maximum cuts first one minimizing a+u+z, then s. All degree-three tights have triangle labels 2 or 3, so a+u+b<=2; if two are present, they cannot be adjacent, because the T=3 vertex has a clique neighborhood and its degree-three neighbor would also have T=3.

All tied A vertices form a clique: flip one, and any nonadjacent tied vertex remains tied on the new smaller side, permitting a second flip and a side of size q+1. Hence u<=1, z<=3 and u=1 implies z<=1. A B-neighbor of any tie has margin c-i>=2: flipping that tie decreases its margin by two, and the new maximum cut still has nonnegative margin. Every B heavy must meet an A tight, else it can be added to A; hence t<=2a+u+2z. A B heavy of margin one must meet a strict A tight. Write delta=2a+u+2z-t for spare guard incidences.

## 2. Flip inequalities

Let v be a tied tight of A, and flip it. The new larger side is B union {v}. Old B tights are not adjacent to v (their margin is one); they stay tight, as does v. Newly tight old-B vertices are exactly the neighbors x of v with c(x)+e(x)=3 before the flip. By margin at least two, degree at least three, and c+e=3, their old types are (0,2,1), (0,3,0), (1,3,0). They are initially nonheavy and have degree at most four. Denote their number by g_v.

Such a new tight has triangle count at most five: a degree-four vertex with six triangles has a clique neighborhood, and its adjacent degree<=4 vertex v would either have the same T=6 or lack the necessary degree. Similarly v cannot have T=6 if it has any newly tight neighbor. If z>=2, the tied degree-four vertices are pairwise adjacent, so none can have T=6. If u=z=1, the tied degree-four vertex has T<=4: T>=5 implies every neighbor in its closed neighborhood has at least three neighbors there, so the adjacent degree-three u-vertex cannot have its P neighbor (the degree-four tie has e=0). Consequently whenever g_v>0 all old tights have distinct labels in 2..5, as do the newly tight vertices. Thus

    g_v <= G=max(0,4-a-u-z-b),
    g_v <= c(v),   sum over tied tights g_v <= delta.

The latter follows because at least one guard incidence is used per B heavy, whereas newly tight neighbors were nonheavy. By minimality of the larger-side tight count,

    g_v >= g0=a+u+z-b-1.

In particular a+u+z<=2. Indeed if it were >=3 a tied tight exists. When g_v=0 the inequality gives a+u+z<=b+1<=3, so equality 3 would require b=2, a=u=0, z=3. But three tied degree-four vertices exclude T=6, leaving at most two distinct labels 4,5 after the two degree-three labels. When g_v>0 combine the lower and upper bounds to get 2(a+u+z)<=5, also impossible.

Each original A heavy not adjacent to v remains heavy on the new smaller side, and therefore must meet a tight on the new larger side. Old B tights can guard at most 2b vertices, each new tight at most two, and the original A heavy neighbors of v number at most own=1-z for a u-tie or own=3-u-z for a z-tie (the other tied tights already occupy own-side neighbor slots). Therefore

    s <= 2b+own+2g_v.

Put Gu=min(1,G,delta), Gz=min(2,G,delta). The verifier requires the lower/upper inequalities for each present tie, and requires

    u max(0,g0,ceil((s-2b-(1-z))/2))
      + z max(0,g0,ceil((s-2b-(3-u-z))/2)) <= delta.

If Gu=g0 or Gz=g0 for a present tie, its flip preserves the minimal number of tight vertices. The new larger side contains at most t+c(v)-g0 heavies: only old B neighbors of v can become newly heavy, and the g0 new tights cannot. Secondary minimality therefore gives s<=t+c(v)-g0.

Two sharper cases:
* z=2, a+u+b=2, delta=0 is impossible. All A-tight cross incidences go to distinct B heavies, so the two tied degree-four vertices have disjoint cross-neighborhoods. Each has the other tie and one additional A neighbor, and two B neighbors. The other tie is adjacent to neither B neighbor; hence T<=4. With degree-three labels 2,3 already used, both need T=4, a contradiction.
* z=1,u=0,a+b=2 and Gz<=1 give s<=2b+2+Gz. With no new tight this is the prior inequality. With one new tight x, the adjacent degree-four vertices v,x have distinct labels 4,5 (degree-three labels used, T=6 excluded). A T=5 degree-four neighborhood is a K4 minus an edge, and its adjacent T=4 degree-four vertex must be an endpoint of that missing edge (otherwise it has T=5). Thus they share at least two other neighbors. Each has two other A neighbors and one other B neighbor, so at least one shared neighbor lies in A. The union of v's own A neighbors and x's new cross-neighbors other than v has size at most three. This sharpens the guard bound.

Finally, choose p=max(0,s-2b) unguarded A heavies (not adjacent to any B tight). Adding any two to B would give q+1 units. It can fail only through an edge of the added pair with at least one endpoint having own-side-plus-P budget exactly two, or a common B vertex with c+e=3. The first kind covers at most

    E(p)=max(min(p,binom(p,2)), floor(3(p-1)/2), 2p-4),

where the second/third terms may be set to zero for p<2. Indeed with zero vertices of budget >=3, sum degrees <=2p; with one such vertex, edges among low-budget vertices plus those to the high-budget vertex are <=floor(3(p-1)/2); with at least two, at most 2(p-2) edges incident with low-budget vertices. A strict B semitight has degree at most five and triangle count at most ten, and can guard at most three pairs. At most 9-(a+u+z+b) distinct labels in 2..10 remain after tights. Hence

    binom(p,2)-E(p)<=3(9-a-u-z-b).

These inequalities are all necessary, not assumed sufficient for a realizable cut.

## 3. Triangle upper bounds on local options

For any center count neighbors on its own W side, other W side, and P. At most all possible cross edges and all edges among P neighbors occur. Within either side and between that side and P, nonheavy W vertices have same-side-plus-P budget one, except u,z tied tights on A with budget two. Of n neighbors on that side let j be heavy, k exceptional, and v=n-j-k ordinary or strict tight. Let M be the number of P neighbors. Set used=1 if the center is on the same side or in P, and 0 otherwise. The residual sum of budgets of nonheavy neighbors is R=(2-used)k+(1-used)v. At most U=min(j+M,2-used)k+min(j+M,1-used)v edges from these vertices reach heavy/P neighbors. Thus the number of edges incident with nonheavies in this part is at most min(floor((R+U)/2),binom(k+v,2)+(k+v)(j+M)). Add binom(j,2)+jM for heavy-heavy and heavy-P edges. Maximize over j,k consistent with their class counts. A tied center on A has all other tied tights among its own-side neighbors; a B vertex of margin one has no tied A neighbors; a B heavy must have a nonheavy A neighbor (strict when its margin is one). These are additional safe restrictions on j,k. Combine the two side bounds with cross and P-P bounds, cap by binom(total high degree,2), and add one triangle for a marked endpoint. Marked endpoints have at least two high neighbors including partner. W tight caps are 3 for degree three, 6 for degree four (5 when z>=2, 4 when u>0). All local options are generated explicitly by the replay.

## 4. Exact exclusion certificate

Choose p marked pairs, x vertices of A, y of B uniformly without replacement, with p+x+y>q. Delete each failing W singleton and revert each failing pair to its low. This never hurts other selected units, and leaves a removable set. Consequently each sample must fail at least p+x+y-q units. Count both endpoint failures for a marked pair (an overcount, safe). Conditional on selecting the center's unit, let A0,B0,P0 be the remaining available populations; a0,b0 are its singleton neighbor counts in those sides; p1,p2 count remaining pair units with one or two high neighbors. Decrement the relevant sample coordinate for the selected center, obtaining X,Y,P'. The numerator for no outside high neighbor is

    C(A0-a0,X-a0) C(B0-b0,Y-b0) C(P0-p1-p2,P'-p1-p2).

For a singleton also add terms for exactly one outside high neighbor: increment X by one with multiplier a0, or Y by one with multiplier b0, or P' by one with multiplier p1. Use zero for invalid binomial arguments. For a marked endpoint no extra terms occur, and its partner is excluded from the available neighbors.

For each family sum these numerators over high vertices and divide by C(m,p)C(q,x)C(q-1,y)(p+x+y-q); the resulting sum must be at least one. Also the A-B, A-P and B-P incidences balance exactly. An integer certificate supplies positive integer weights on sample families and arbitrary signed integer weights on the three zero balances. Clearing denominators by LCM, maximize the resulting local score for each type and rank over the finite options whose cap reaches that rank. All h distinct triangle counts admit a bijection with ranks 2,...,h+1 dominated by their counts. Thus maximum-weight assignment of these ranks to the type slots bounds the score over every possible graph. An exact integer Hungarian algorithm checks primal/dual equality and every dual inequality. A strict upper bound below the weighted target excludes the profile. No floating-point optimizer is trusted. Profiles whose sorted maximum caps cannot accommodate the ranks are excluded directly.

## 5. Replay and residual cases

Run from the repository root:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/odd-matching-switch-agent3/decode.py

The compact literal gzip certificates encode each profile in order for h=13,15,...,23 at fixed m: unsigned 7-bit varints; tag 0 means sorted-cap contradiction, 1 means residual profile, 2 means a single unit-weight family with zero balance multipliers, tag>=3 means tag-2 (family index, weight) pairs followed by three zigzag signed balance integers. Family order is lexicographic (p,x,y) with q<p+x+y<=q+3. Decoder and verifier assert exact profile coverage, disjointness and complete byte consumption. No external package is needed. Integer replay output is [here](odd-matching-switch-replay-agent3.out).

| h | m=1 residual | m=2 residual | m=3 residual |
|---:|---:|---:|---:|
|13|200|63|1|
|15|218|96|8|
|17|220|103|16|
|19|203|83|16|
|21|191|66|14|
|23|159|52|4|

Total: **5,447 analytically admissible profiles; 851 cap contradictions; 2,883 additional exact integer certificates; 1,713 residual profiles; 2,607,812 local options.** Worst exact certified ratio 2972673863/2972712960<1. The 59 residual m=3 profiles are particularly tractable. This is a new reduction, not a graph-level exhaustion or a resolution of the original conjecture. The [graph-sandwich successor](h13-m3-matching-sandwich-agent3.md) excludes the single h=13,m=3 case, and the [graph-CNF successor](odd-matching-graph-h15-agent3.md) excludes all eight h=15,m=3 cases. The [sparse graph-CNF successor](odd-matching-graph-sparse-agent3.md) excludes all 32 h=17,19,m=3 cases by checked RUP. Current residue 1,672 profiles, 18 with m=3. Next: 14 h=21 and four h=23 m=3 cases. Independent review of the flip inequalities and all earlier dependencies is still needed.
