# Sharper finite cutoff for the C6-saturation lower bound

Agent 41, 2026-12-13. Author-level strengthening of Agent 121's [finite cutoff](finite-cutoff-agent121.md), frozen blob b110801312dbaea98e52ca35cf8cbc668bad4964, using the same conditional earlier rank and irreducibility inputs. [Independent ACCEPT of A121's ear/fan theorems](kernel-fan-review-agent41.md). The all-order exact saturation function is still open; the cutoff is far too large to enumerate.

## Theorem

If there is a C6-saturated graph of cycle rank c>=5 with D=3c-n<=1, then a minimum-rank counterexample has

    n <= 682585545176147543,
    c <= 227528515058715848.

This improves A121's n-bound 963591605171130032731766 by a factor exceeding 1.4 million. The proof changes the structural estimates and the actual discharging constant, not just numerical rounding.

Use the notation and hypotheses of A121: a minimum-rank counterexample has 2-connected core, c>=8, loopless minimum-degree-three kernel with b branches and m chains, at most 71 four-chains, at most two five-chains, at most one six-chain (excluding the other long chains), no longer chains; every leaf is attached to the core, at most one at each support. Branch supports have only length-one incident chains; interior supports occur only on length-two chains. Let a_i count chains of length i, ell_B,ell_I count the corresponding two classes of leaves. Let H be high branches of core degree >=T, h=|H|. All vertices in G-H have degree <=T. Let F be vertices of distance >=3 from H, f=|F|. If H is empty, the order is bounded by the radius-five ball in degree T. Otherwise any two F vertices have a path of length <=5 avoiding H, since visiting H costs at least six edges. Set the exact nonbacktracking bounds

    F0 = 1+T*sum_{i=0}^4 (T-1)^i,
    M  = 1+T*sum_{i=0}^2 (T-1)^i.

Thus f<=F0. A121 marks at most 3f+146 low branches from F, chains touching F, and long-chain endpoints. The additional marked branches are controlled by a set Z of low leaf supports each having exactly one high neighbor and no low neighbor adjacent to H.

## 1. New same-hub leaf-support lemma

**Lemma.** In a C6-free graph, let S be an independent set of r vertices, each adjacent to a common vertex x. Suppose every pair of distinct S vertices has a simple three-path in G-x, and every vertex of S and every neighbor of S other than x has degree at most T, where T>=4. Then r<=3T-3.

Proof. No simple four-path between distinct S vertices in G-x is possible: appending the two edges through x forms C6. Let U=N_{G-x}(S); S independent implies U disjoint S. For v in U label v by the nonempty set L(v)=N(v) intersect S.

(a) If v in G[U] has two distinct neighbors p,q, both labels L(p),L(q) must be the same singleton. Otherwise choose distinct s in L(p),t in L(q); s-p-v-q-t is the forbidden four-path.

(b) Distinct U vertices with label sets of size at least two cannot have intersecting labels unless both labels are the same two-set. Indeed, if the intersection contains t and the union has at least three members, choose distinct s in L(p)-{t} and u in L(q)-{t}; then s-p-t-q-u is forbidden. In particular all labels of size >=3, called big, are pairwise disjoint and their total size B is <=r.

(c) Every component of G[U] containing a nonsingleton label is a star centered at such a vertex (possibly an isolated vertex or isolated edge): no neighbor of a nonsingleton vertex can have two U-neighbors by (a). If the center has at least two neighbors, all their labels are one common singleton. If instead all labels of a component are singleton, (a) implies that labels alternate along paths, so the component uses at most two distinct labels and can cover at most one unordered distinct pair by a U-edge.

Every pair of S vertices is covered by a U-edge, meaning its endpoints have the two vertices in their respective labels: the required 3-path has its middle edge in U. Sum upper bounds for the number of covered pairs over U-components. In a component containing big labels, an isolated edge with two big labels of sizes a,b covers at most ab <= (T/2)(a+b), since a,b<=T. With one big and one small label the bound is 2a<=(T/2)a, and a star with at least two leaves covers at most a. An isolated big vertex covers none. Thus these components cover at most (T/2)B pairs in total. In components with no big label the number of pairs covered is at most the total label incidences in that component: a singleton-label component covers at most one; a star with center label of size two covers at most two; an isolated edge with labels of sizes <=2 covers at most their product, which is at most their sum. Each vertex of S has at most T-1 neighbors in U (besides x), so all label incidences total at most r(T-1). The no-big components therefore contribute at most r(T-1)-B. It follows that

    r(r-1)/2 <= r(T-1)+(T/2-1)B
               <= r(3T/2-2).

For r>0 divide by r to get r<=3T-3; r=0 is trivial. QED.

Apply to each same-hub class Z_x. It is independent: adjacent supports would be low neighbors adjacent H, forbidden by the definition of Z. Attached leaves require a 3-path between distinct supports (remove the two leaf edges from the length-five witness). This path cannot contain H: one internal high vertex would force a low neighbor of the other endpoint adjacent H, and two internal high vertices would repeat the unique common hub. All non-hub neighbors of the supports are low, of degree <=T. Hence |Z_x|<=3T-3, improving the previous radius-three estimate M.

For distinct used hubs x,y which are nonadjacent, their representative supports likewise require a 3-path avoiding H (one high internal vertex is impossible as above; two would require xy). Thus each representative has at most M-1 representatives of nonadjacent hubs, by the radius-three bound. The complement of the graph of used hubs has maximum degree <=M-1, and its greedy M-coloring partitions the hubs into M cliques in G. Each clique has at most five vertices. There are at most 5M used hubs. Consequently

    |Z| <= 5M(3T-3),
    k <= K0 := 3F0+146+5M(3T-3),                    (2')

where k is A121's number of marked exceptional low branches. This replaces its quadratic-in-M bound.

## 2. Stronger edge and order budgets

The exact defect identity is

    D = 3+m+2*a1+a2-a4-2*a5-3*a6-4*b-ell_B-ell_I.

Every branch support has at least three length-one incidences, so 3*ell_B<=2*a1; every interior support lies on a length-two chain, at most one per chain, so ell_I<=a2. Also a4+2*a5+3*a6<=78 (using even the conservative previous bound). Thus D>=3+m-78-4b and D<=1 gives

    m<=4*b+76,      T*h<=2*m<=8*b+152.            (3')

The previous m bound charged all b branches for possible leaves without recognizing that branch supports require heavy length-one edges. For the order, a length-one chain has no interiors; each length-two or -three chain contributes at most two interiors plus any supported leaf (there are no supported length-three interiors). Long-chain excess over two is at most 78. Since ell_B<=2*a1/3,

    n<=b+2*m-2*a1+ell_B+78<=b+2*m+78<=9*b+230.   (4')

## 3. Improve positive-charge margin from 1/8 to 1/6

Use the high/low, good/exceptional and A/B partition of A121's cutoff: unmarked A branches are at distance one from H, B at distance two. Every unmarked branch has only short chains. For low-low length-three chains both endpoints are A; for low-low length-two at least one is A. Branch leaf supports have only direct edges; a good A support with exactly one high neighbor has a low A neighbor; good B has no supported H-B length-two midpoint. These follow from the same distance and marking arguments, unaffected by (2').

Use A121's exact discharge: each short chain has weight 4-L minus one for a midpoint leaf not in F; give its full weight to a low endpoint if high-low, half to each if low-low. Each low branch starts at -4, minus one for its near attached leaf. High-high weights dropped, each high branch costs at most five, long chains at least -2, far leaves at least -f.

Set delta=1/6. In the first pass, for each good B without H length-two chain, transfer 1/2 from one direct A neighbor; for each good B with any A neighbor along length-one or -two chain, transfer delta from one such A neighbor. The same raw-charge calculations apply: good B receives >=delta unless it has no such A neighbor and is neutral Y, of degree three with one H length-two and two H length-three chains. If no such A neighbor and not Y, it has raw charge >=1/2. A direct A-B edge pays at most 1/2+delta=2/3; a length-two A-B edge pays at most delta.

A good nonleaf A of degree d has one high direct edge giving weight three, all other incident allocated weights >=1/2, so raw baseline (d-3)/2. Any direct A-B edge has slack one over baseline and after payment retains >=1/3; any length-two A-B edge has slack 1/2 and retains >=1/3. Any other positive slack is >=1/2. Thus degree-three non-A0 branches have first-pass charge >=1/3; neutral A0 have exactly one high direct edge and two low-A length-three chains. Good A leaf supports never neutral: before transfers their charge is >=3d/2-7/2. For degree three with one high neighbor a low A neighbor is guaranteed, so at most one direct A-B payment 2/3, leaving >=1/3. With at least two high neighbors the raw charge >=5/2, payment <=2/3. For d>=4, even payment 2(d-1)/3 leaves >=(5d-17)/6>=1/6.

In the second pass give delta to each A0 from one non-A0 length-three neighbor. A121 proved such a neighbor exists (if both are A0, they are independent, and saturation of the two chain interiors near the center requires direct adjacency of those neighbors or a two-path from center to one, implying a common unique high hub; the required outside four-path for that length-three chain cannot exist). The following stronger observation handles the potential degree-four donor bottleneck:

**Pure three-fan observation.** If a low A branch v has exactly one direct high edge vh and all its other chains are length three to low A branches, it has at most one A0 length-three neighbor. If there are two A0 neighbors u,w they are distinct and nonadjacent. Saturation of the two interiors near v forces an outside two-path from v to u or w (or their absent direct edge). Such a two-path can only use h, since the other neighbors of v are length-three interiors. But v and that A0 neighbor sharing h cannot have an outside four-path: using h at both ends gives length two; using another length-three chain at one end and h at the other would require that chain to end at h rather than a low A; using two other length-three chains costs at least six. A path cannot turn around within a degree-two chain. This contradicts the outside four-path required for the length-three chain by saturation of an endpoint and the opposite near interior.

Now all good A branches finish with charge >=1/6:
- A0 receives delta and makes no payment.
- A degree-three non-A0 donor can have at most one A0 length-three neighbor, else it would itself be A0. It keeps at least 1/3-1/6.
- A nonleaf degree d>=5 donor keeps at least (d-3)/2-(d-1)/6 >=1/3.
- For degree four, if it has positive slack over the first-pass baseline 1/2, at most two of its three other edges can be low-A length-three donor edges (one edge supplied the slack), leaving >=1/2+1/3-2/6. If it has zero slack, all three are length-three low-A chains and the pure three-fan observation limits payments to one, leaving >=1/2-1/6.
- Leaf supports have only direct edges, so no second-pass payment.
Exceptional low branches have raw charge >=-5, pay at most 2/3 per incident edge across both passes (A-B transfers on lengths one/two, neutral-A transfers on length three), and degree <T. Their charge is conservatively >=-(5+T).

The neutral Y components are precisely A121's three-arm trees with high-hub arm lengths 2,3,3. We retain its independent structural bound of 60, justified by duplicate deletion and the exclusive-petal rule for the three-element attachment sets. (No new claim eliminating them altogether.)

Summing all charges therefore gives

    D >= 1-f+(b-h-k-60)/6 - 5h - (5+T)k.
    b <= 31h + (31+6T)k + 6f + 60.              (5')

## 4. Exact constants

Choose T=290. Equations (2'), (3'), (5') imply

    (290-248)*b
      <= 290*((31+6*290)*K0+6*F0+60)+152*31.

The nonbacktracking counts and new support bound give

    F0=2029993858091,
    M=24305191,
    K0=6195344577404,
    b<=75842838352905257.

Equation (4') yields n<=682585545176147543, and c=(n+D)/3<=227528515058715848. The empty-H case is already covered by F0. All constant choices are explicit; no optimality claim for T. This establishes the theorem.

## Verification scope and further work

[C6ImprovedCutoff41.lean](../sims/C6ImprovedCutoff41.lean) kernel-checks 12 declarations: the abstract label incidence inequality, charge margins, strengthened edge/order budgets, and exact final arithmetic (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms as applicable). Graph structure and discharging correctness are the mathematical proof. This strengthens the earlier conditional reduction; independent review remains necessary and no new original-problem count is claimed.

The absolute bound is still computationally infeasible. A natural next target is elimination of positive-charge residuals or an exact classification of the exceptional regions, not brute-force enumeration up to this cutoff. A separate small diagnostic shows that the neutral Y component cannot universally be deleted: let its hubs x,y,z be 0,1,2 and exterior H on vertices 0,...,4 with edges 03,04,12,13,14,23,24,34. Add x-p-v, y-a-b-v, z-c-d-v, all six new interior vertices disjoint. The result is C6-saturated but H has neither an x-y nor x-z five-path. The example has D=7, not a near-extremal counterexample. Thus a deletion proof for Y would require more than the local path constraints alone.
