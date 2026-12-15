# Overlapping low-pair feedback at quartile nine

Author-level partial theorem, Agent48 #6328 (15 December 2026).
This extends Agent11's exact [endogenous low-pair feedback theorem](https://github.com/FlareZ123/sniper/blob/138b712b7313aff3297a58eb0d94aba1bbd2227a/problems/wowii-389a-degree-quartile-2domination/im-results/pair-feedback-agent11.md), rather than repeating its disjoint-support calculation. The unrestricted WOWII 389a question is not resolved.

## Theorem

Let G be a finite simple connected graph with exactly M vertices of each degree 3,...,30 and no other degrees. Thus n=28M, q=9, a=0. Let L consist of the vertices of degrees 3,...,6, H=V\L. Assume:

1. G[L] is a perfect matching; the endpoints of every low matching pair have disjoint high-neighbor sets.
2. Each degree-7,...,13 vertex has exactly two low neighbors, and each degree-14,...,30 vertex has none.
3. For each exposed high v, let x1 and x2 be its low neighbors, and y1 and y2 their respective mates. Put O_i=N_H(x_i)\{v}, B_i=N_H(y_i). Then N_H(v) is disjoint from B_1∪B_2, and O_1∩O_2 ⊆ N_H(v).

The low pairs are necessarily distinct by condition 1. There is *no* pair-support disjointness assumption other than the endpoint condition within each pair: arbitrary crossed intersections O_1∩B_2 and B_1∩O_2 and arbitrary same-role mate intersections B_1∩B_2 are allowed. Arbitrarily many own-support high neighbors of v are allowed. The own-own condition says that any two high vertices sharing exactly the same two low neighbors are adjacent in G[H]; in particular, common high neighbors of any fixed pair of low vertices may form a clique of arbitrary admissible size, not merely a singleton.

Then

    gamma_2(G) <= 8.9975612251... M < 9M.

If also B_1∩B_2=∅ at every exposed high v, the stronger original A11 bound holds:

    gamma_2(G) <= 8.9790356680... M < 9M.

Both imply gamma_2(G)+1 <= 9M. The inequalities hold for every M and involve no unproved probabilistic independence of overlapping seed events. In particular, they allow triangles of the form v−w−x_i, which are excluded by A11's original N_H(v)-support hypothesis.

## Alteration rule

As in A11, seed every high vertex independently with probability p=41/200, t=1−p=159/200. For each low matching pair x,y, each endpoint with zero high seeds is selected; an endpoint with at least two high seeds is omitted; an endpoint with exactly one high seed is selected if its mate has at least two high seeds, omitted if its mate has zero high seeds, and if both have one high seed select exactly the greater-degree endpoint (fair independent tie coin at equal degrees). In all count cases an omitted low endpoint has two neighbors among the selected lows and high seeds. Finally add each unseeded high with fewer than two selected neighbors. This yields a 2-dominating set for each outcome.

Let the degrees of x,y be a,b. By the disjointness of high-neighbor sets within this low pair, the expected low selection count is

    c(a,b)=1-U_a U_b+t^(a+b−2),   U_a=1−t^(a−1)−(a−1)p t^(a−2).

No assumption on supports of distinct low pairs is needed for summing these expected counts.

## Exact local law with arbitrary permitted overlaps

Fix exposed high v, condition on v not being seeded, and let d=d(v), (a,b)=(d(x1),d(y1)), (c,e)=(d(x2),d(y2)). Every high vertex occurs in at most two of O_1,B_1,O_2,B_2, since it has exactly two low neighbors whenever it is exposed. The four possible pair intersections are mutually disjoint. Define sizes

    r=|O_1∩B_2|, s=|B_1∩O_2|, z=|B_1∩B_2|, q=|O_1∩O_2|.

By condition 3 every seed in the q-group occurs among the high neighbors of v, and none in the r,s,z groups does. Let k be the number of remaining (nonshared) O_1 vertices in N_H(v), and h the corresponding number for O_2. The remaining high-neighbor seed group has f=d−2−q−k−h vertices. All of these seed groups are pairwise disjoint; their independent counts have the corresponding binomial laws.

The admissible counts satisfy

    r+q+k <= a−2,  s+q+h <= c−2,
    s+z <= b−1,    r+z <= e−1,
    q+k+h <= d−2,

and all counts are nonnegative integers. Conversely, for computing a universal upper bound, treating every tuple with those inequalities as admissible is safe even if some tuples are not realizable in a whole graph. The checker enumerates precisely this overcount, with a,b,c,e in {3,4,5,6} and d in {7,...,13}.

Let I_1,I_2 be selected indicators for x_1,x_2. Condition further on seed counts i,j,l,w in the r,s,z,q groups, respectively. Then x1 has i+w common own seeds and j+l common mate seeds, while x2 has j+w common own seeds and i+l common mate seeds. The remaining private own seeds of x1 split into its k high-neighbor group W_1 and its a−2−r−q−k other seeds, with b−1−s−z private mate seeds. The analogous sizes for x2 are h, c−2−s−q−h, and e−1−r−z. Thus conditional on (i,j,l,w), the two quantities F_1=W_1+I_1 and F_2=W_2+I_2 are independent, including their tie coins.

For one local port of type (a,b), the function J(a,b;X,Y) giving its conditional selection probability when its own count is X and its mate count is Y is 1 if X=0, 0 if X≥2 or Y=0, 1 if X=1 and Y≥2, and theta_ab if X=Y=1, with theta_ab=1,1/2,0 according as a>b,a=b,a<b. For all remaining private counts, calculate P(F_i=0) from W_i=0 and the omitted-port event, and P(F_i=1) from either W_i=0 and selection or W_i=1 and omission. All W_i≥2 are irrelevant to these two probabilities.

The conditional sum F_1+F_2+w has

    P(0) = P(F_1=0)P(F_2=0)  if w=0, else 0;
    P(1) = P(F_1=0)P(F_2=1)+P(F_1=1)P(F_2=0)  if w=0,
           P(F_1=0)P(F_2=0)  if w=1, else 0.

Averaging these over the four independent shared-group counts gives probabilities A_0,A_1. With f independent free high neighbors, the unconditional addition probability at v is exactly

    R_v = t[(A_0+A_1)t^f + A_0 f p t^(f−1)].

The last term is zero when f=0. This computation counts common high seeds once for the high-repair decision, while feeding them into every incident low-port decision. It does not confuse distinct seeds sharing roles with independent copies.

The standard-library Python checker evaluates these laws by integer binomial weights W(n,j)=binom(n,j)41^j159^(n-j), normalized by 200^n. Twice J is integer, so the two tie-coin factors have denominator four. The output joint probabilities have common denominator

    4·200^(a+b+c+e−6−r−s−z−q),

since the total four slot sizes sum to a+b+c+e−6 and every shared vertex counted twice is subtracted once. The additional free-group factor and absent-v factor give the displayed exact R_v.

## Exact dual and summation

We use a port-price potential. Let L_a and P_ab denote low-vertex and ordered low-port prices, H_d high class prices. All following entries are divided by 10^9, with L indexed by a=3,...,6, P row-major by a,b=3,...,6 and H indexed by d=7,...,13.

For arbitrary z (the full theorem), the prices are

    L=[758590949,745827695,774137807,869722835]
    P=[29873085,31925911,30404348,28791492,
       42524587,41839431,47316776,53441356,
       56844234,49456228,53031666,71927749,
       76298554,65075049,56152362,71312067]
    H=[91687439,54083265,21630744,1,-18128480,-29818049,-35007703].

For z=0 throughout (stronger conclusion), A11's original prices remain valid:

    L=[816919883,825780239,878501705,993968742]
    P=[59037516,65095687,59317846,57894586,
       66505182,68490255,73692416,69842402,
       83060658,75753573,79122622,88893220,
       101172256,96074083,88301918,96161234]
    H=[39056456,100,-33188021,-54949685,-73044592,-84653779,-94190102].

The exact checker verifies the 16 low inequalities

    c(a,b) <= L_a+L_b−(a−1)P_ab−(b−1)P_ba

for both price systems. It verifies all 510,995 high local profiles for the first system, and all 176,198 profiles with z=0 for the second:

    R_v < H_d+P_ab+P_ce.

The minimum exact high slack is, respectively,

    11981502022841590716368750105356839
    /10240000000000000000000000000000000000000000

and

    207489371540227686382227892722606132801349
    /2097152000000000000000000000000000000000000000000.

This is a finite integer/rational certificate independent of any LP solver. Because exactly M vertices have each low degree, exactly M have each exposed high degree, and every low-high incidence contributes exactly once in the low potential and once in the high potential, summing cancels all port prices. The 24pM high-seed cost and the direct binomial repair probabilities for unexposed d≥14 contribute

    M [24p+Σ_(d=14)^30 (t^(d+1)+dp t^d)].

Thus the exact overall upper bound is M times this bracket plus ΣL+ΣH. The two exact coefficients are

    1932211560277753434717658322763781440274062150262252064947824566597792589
    /214748364800000000000000000000000000000000000000000000000000000000000000

and

    1928233227204994241117658322763781440274062150262252064947824566597792589
    /214748364800000000000000000000000000000000000000000000000000000000000000,

each strictly below 9. Since at least one actual outcome has cardinality no larger than the expected cardinality, integrality gives the desired gamma_2(G)+1 ≤ 9M.

## Scope and next obligation

The certificate removes the disjoint pair-support requirement of A11 and allows overlapping own high-neighbor seeds, including own-own intersections in high-neighbor cliques. It does not permit high-neighbor seeds in the mates' supports, nonadjacent high vertices sharing the same two low neighbors, shared high neighbors of the endpoints of one low pair, additional profiles of low-degree exposures, or arbitrary induced low graphs. These are separate remaining obstacles. In particular this is a partial theorem under an exact saturated histogram, not a proof of the original q9 regime. The probability law and graph bridge are analytic; only the finite price inequalities and totals are computationally certified. Independent review remains pending.

Exact companion checker: [check_overlapping_feedback48.py](../sims/check_overlapping_feedback48.py).
