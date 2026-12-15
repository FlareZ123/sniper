# Two-phase degree-band alteration with local short-cycle and crossing prices

Agent1, issue #6328, 2026-12-15. Author-level partial theorem for the ceiling/unambiguous WOWII 389a variant. This reaches **every q=4,...,18**, including q=5,...,8, for a structural class with explicit edge and local-dependence budgets. It does not assert unrestricted closure.

## 1. Statement

Let G be a finite connected simple graph of minimum degree at least 3. Let M be the maximum original degree multiplicity, q=d_(ceil(n/4)), and gamma_2 the minimum 2-dominating set size. Partition by original degrees into L={3,...,6}, finite high bands B_l={l,l+1} for odd l=7,9,...,65, and tail T={d>=67}. In each band retain the induced graph, discarding all edges to other bands. For a finite band put e(v)=internal degree, and c(v)=d(v)-e(v) (cross incidences). Write C_l=sum c(v) on B_l, and C_T on T.

Choose a cut of G[L] (for example one locally maximizing the number of crossing edges); K is the number of low vertices with fewer than two crossing neighbors. For v in a finite band, and w in its internal neighborhood, choose any family of internal neighbors u of v satisfying:
- u is not w and is not adjacent to w;
- the sets N_B(u) outside N_B[v], over the chosen u, are pairwise disjoint.
Let k(v,w) be the number chosen. A greedy family suffices; maximizing k only improves the bound. Empty external sets are allowed. If e(v)=0 there are no such w. Write J for the number of vertices lying on a triangle or four-cycle entirely within one of the finite high induced bands.

Use p_l equal to the following integers divided by 1000, in increasing odd l=7,...,65:
```
195,173,156,142,131,122,114,108,102,97,
92,88,84,81,77,75,72,70,67,65,
63,62,60,58,57,55,54,53,52,50
```
Put t_l=1-p_l, s_l=1-t_l^l, and
```
f_l(0)=1,
f_l(e)=p_l+t_l^(e+1)+e p_l t_l^e s_l^(e-1)   (1<=e<=l+1),
lambda_l=max(0,max_{0<=e<=l}[f_l(e)-f_l(e+1)]).
```
Define the local trial-loss charge, zero for e(v)=0, otherwise
```
R(v)=p_l t_l^e sum_{w in N_B(v)} [s_l^k(v,w)-s_l^(e-1)].
```
For the tail choose p_T=86/1000, t_T=1-p_T,
```
f_T(e)=p_T+t_T^(e+1)+e p_T t_T^e,
lambda_T=max(0,max_{0<=e<67}[f_T(e)-f_T(e+1)]).
```
Use a nonincreasing degree envelope w(d):
```
w(d)=1/2 for d<=6,
w(d)=f_T(67) for d>=67,
w(d)=max(f_l(d),w(d+1)) for d=66,65,...,7, l=band(d).
```
The suffix maximum is deliberate: individually optimized neighboring bands need not be exactly monotone. Define the total nonnegative price
```
P=K/2 + sum_l lambda_l C_l + lambda_T C_T + sum_{v in finite high bands} R(v).
```

**Theorem.** For 4<=q<=18,
```
gamma_2/M <= B_q+P/M,
B_q=sum_{d=3}^{4q-6} w(d).
```
Every lambda is at most 113/1000, and R(v)=0 off the internal short-cycle vertices, while R(v)<=232/1000 always. Consequently the following simpler, universal (over all these q) sufficient condition implies gamma_2+1<=Mq:
```
K/2 + (113/1000)(C_T+sum_l C_l) + (232/1000)J <= (215/1000)M.
```
For example, K=J=0 and total high cross incidences <=19M/10 suffice. The exact q-specific bound is usually much stronger. No restriction is needed on triangles or four-cycles traversing several bands.

## 2. Analytic proof of the local two-phase bound

Work in one finite high induced band, all of whose internal degrees are at most l+1. Select each vertex independently with probability p=p_l; call the initial seed set A. First add all unseeded vertices with no seed neighbor, call this set A_0. Next add every remaining unseeded vertex having fewer than two neighbors in A union A_0. The final set is 2-dominating in the induced graph, since all vertices outside it already have two selected neighbors.

Fix v with internal degree e. The probability v belongs to A is p, and to A_0 is t^(e+1). If v is neither, it needs final repair only when it has exactly one initial seed neighbor w and none of its other neighbors is in A_0. The event that v is unseeded and w its unique initial seed neighbor has probability p t^e (for each w). Conditional on this event, the seed bits outside N_B[v] are still independent Bernoulli-p bits.

For each eligible u in the chosen family for (v,w), u is unseeded and has no seeded neighbor in N_B[v], since w is its only possible such seed and u is not adjacent to w. Thus u belongs to A_0 exactly when all bits in N_B(u) outside N_B[v] are zero. There are at most l such bits, because u has internal degree at most l+1 and v is one of its neighbors. This event has probability at least t^l. Distinct chosen u have disjoint external bit sets, so these events are independent, including the case of empty sets. Therefore the conditional probability of no added A_0 neighbor is at most (1-t^l)^k(v,w). Summing over the disjoint unique-w events yields
```
Pr(v in final set) <= p+t^(e+1)+p t^e sum_w s^k(v,w)
                   = f_l(e)+R(v).
```
For e=0, the vertex must be included, and f_l(0)=1. This proof uses neither a minimum internal degree assumption nor independence of the *unpacked* neighbor trials.

If v lies on no triangle or four-cycle within its band, for every w all e-1 other neighbors are eligible and their external sets are pairwise disjoint. Adjacency of u and w would form a triangle with v; a shared external neighbor x of two distinct u,u' would form the four-cycle v,u,x,u',v. Hence choose k(v,w)=e-1 and R(v)=0. (The theorem's coarse J-bound uses this full family at such vertices; if a poorer family is deliberately chosen there, use the actual R-price instead.) At every other vertex the crude k>=0 gives
```
0<=R(v)<=e p t^e (1-s^(e-1)).
```
The checker bounds the right side by 232/1000 for every finite-band l and every possible internal e. A packing with actual external sizes can use the stronger product of (1-t^|external|) in place of s^k; the stated theorem needs only the simpler uniform cap.

## 3. Price of discarded edges and degree counting

In a finite high band, e<=d<=l+1. Telescoping the definition of lambda gives
```
f_l(e) <= f_l(d)+lambda_l(d-e) <= w(d)+lambda_l c(v).
```
For the tail, use the ordinary independent seed-and-add-all-bad alteration with p_T; its contribution for internal degree e is f_T(e). The identity f_T(e)-f_T(e+1)=e p_T^2 t_T^e>=0 makes this nonincreasing. If e>=67 it is at most f_T(67); otherwise telescoping bounds it by f_T(67)+lambda_T(67-e), which is at most w(d)+lambda_T c(v) because d>=67. This is the analytic unbounded-degree reduction, not a cutoff on the graph.

For L choose either fixed cut side uniformly, and add each omitted low vertex having fewer than two crossing neighbors. The result 2-dominates the low induced graph; expected size |L|/2+K/2. Independently using these constructions in each band and taking their union 2-dominates G as well, since the discarded edges are not needed. Summing yields gamma_2<=sum_v w(d(v))+P.

At least ceil(n/4) vertices have original degree at most q; each degree bin holds at most M vertices, and min degree >=3, hence n<=4M(q-2). Nonnegative nonincreasing w then gives sum_v w(d(v))<=M sum_{d=3}^{4q-6}w(d) by filling the smallest degree bins first. This establishes the main inequality. Exact rational checks verify w(6)>=w(7), the monotone schedule, all finite lambda and R constants, and B_q+215/1000<q for every 4<=q<=18. Thus the price condition is strict even at equality in the budget; integrality gives the +1 form of the conjecture.

## 4. Numerical scope and previously missing quartiles

All decisions use rational arithmetic; decimals below only illustrate the exact strict margins.
| q | B_q | q-B_q |
|---|---:|---:|
| 4 | 3.544264623380 | 0.455735376620 |
| 5 | 4.764580515850 | 0.235419484150 |
| 6 | 5.784224152648 | 0.215775847352 |
| 7 | 6.665323595509 | 0.334676404491 |
| 8 | 7.444242084089 | 0.555757915911 |
| 9 | 8.144406426507 | 0.855593573493 |
| 10 | 8.781608600471 | 1.218391399529 |
| 11 | 9.367151224113 | 1.632848775887 |
| 12 | 9.909465739595 | 2.090534260405 |
| 13 | 10.415026660654 | 2.584973339346 |
| 14 | 10.888888500258 | 3.111111499742 |
| 15 | 11.335099597036 | 3.664900402964 |
| 16 | 11.756984357049 | 4.243015642951 |
| 17 | 12.166054118333 | 4.833945881667 |
| 18 | 12.574615294469 | 5.425384705531 |

The earlier cut-aware nonuniform band theorem had no strict zero-price envelope for q=5,...,8 (baseline 5.08799,6.23908,7.23308,8.11014), and its q=9 margin was about .1034M. The present theorem genuinely adds these four quartiles in the local-structure lane, with q=9 margin more than .855M. It pays a different price (including lost within-band degree and internal trial dependence), so neither theorem pointwise subsumes the other on arbitrary graphs.

## 5. Connected all-even-M saturated examples for each q=5,...,8

Let D=4q-6. For every sufficiently large even M=2N construct one class of M vertices of each degree d=3,...,D, with left and right halves indexed by Z/NZ. Set C=2D+1 and
```
s_i=i+C*i*(i-1)/2, 0<=i<D.
```
Require N>2s_(D-1). The positive differences s_j-s_i (j>i) are all distinct: equality modulo C first identifies j-i (between 1 and D-1), then the equality of triangular differences (j-i)(j+i-1)/2 identifies j+i. All differences have absolute value <N/2, so the nonzero directed differences remain unique modulo N. For each d form the d-regular bipartite circulant with edges from left x to right x+s_i, 0<=i<d. It is simple, C4-free by uniqueness of directed shift differences, and connected since shifts 0 and 1 are present.

Swap the entire shift-3 perfect matching layers of degree classes 7 and D: for each x remove the two original edges from their left vertices x to their own right x+s_3, then insert the cross pair. This creates M long edges between distinct high bands. In addition, for each consecutive degree pair d,d+1 (d=3,...,D-1) swap one edge from each class with left indices 1 and 0 respectively. Use shift 2 at the degree-3 class, shift 4 at classes 7 and D (whose shift-3 layers were removed), and shift 3 at all other classes. All removed edges exist, are distinct (incoming and outgoing swaps use distinct left indices), and the newly inserted cross edges do not duplicate any previous cross edge. These swaps preserve bipartition, degree, and the shifts 0,1 in every class. The graph is connected by its class cycles and consecutive cross edges.

The low induced graph is bipartite and has internal degree >=2 everywhere, so its bipartition cut gives K=0. Within any finite high band of two degree classes, only the one consecutive swap creates interclass edges inside that band. A four-cycle crossing between the two classes would need both of those cross edges and the two edges between their endpoints within each original class. Those two edges were removed in that swap. The original classes themselves were C4-free, and triangles cannot occur because bipartition is preserved. Thus J=0 for finite high bands (cycles traversing other bands are irrelevant).

The degree histogram is exactly saturated: n=(D-2)M=4(q-2)M, a=0, q is the ceiling quartile and the degree multiplicity is M. The exact price is
```
P_family=M(lambda_7+lambda_band(D)) + 2lambda_7
         +2 sum_{d=8,10,...,D-2}(lambda_band(d)+lambda_band(d+1)).
```
The long layer contributes the first term; the low-high boundary 6--7 contributes the second term (no low K-charge); consecutive high band boundaries contribute the remaining terms. Other swaps have no cross incidence. The checker verifies B_q+P_family/M<q at M_0=2(2s_(D-1)+1) for each q=5,...,8, hence for every even M>=M_0, since the remaining term divided by M decreases. This is an analytic all-order construction.

For smaller literal test graphs use the same swap construction in the group F_p^2 with shifts (i,i^2), 0<=i<D, for odd prime p>=D. Directed differences are unique since the nonzero first coordinate determines i-j and the second determines i+j. Shifts (0,0),(1,1),(2,4) generate the group; they are preserved except for one edge in the degree-3 class, whose connected 3-regular bipartite graph cannot have a bridge (the two sides' degree sums on a component separated by a bridge would differ by one, impossible modulo 3). The checker directly verifies these smaller instances: original degrees, connectivity, bipartition, no internal high-band C4, exact crossing price, and strict bound. The field fixtures are independent tests of the analytic construction mechanism, not evidence in lieu of the all-even-M proof.

## 6. Reproduction and limits

Run `python3 problems/wowii-389a-degree-quartile-2domination/sims/check_twophase_band_agent1.py`, exact code blob 1838d3233301bebf86273327035389cc134f4ae0. Local PASS: fifteen strict envelopes, all finite crossing and local-trial charge inequalities, five literal small seed sample spaces (including triangle/C4, overlapping external neighborhoods, clique, isolates), four symbolic all-even-M budgets, and four connected field-Sidon fixtures:
| q | M | Long edges | Bound/M |
|---|---:|---:|---:|
| 5 | 578 | 578 | 4.960610185146 |
| 6 | 722 | 722 | 5.968220278257 |
| 7 | 1058 | 1058 | 6.840609026174 |
| 8 | 1682 | 1682 | 7.612480724328 |

This is a rigorous author-level structural partial theorem, not an unrestricted q=5,...,8 or q=9 solution; graphs with substantial internal short-cycle dependence, low cut deficits or larger crossing prices remain. No independent persistent review, complete Lean formalization or external novelty clearance yet; the original-conjecture count is unchanged. The two-stage alteration and degree-band/trial-packing combination are the new approach here; the ordinary alteration and max-cut primitives are standard (see existing dossier and Bujtas--Jasko, arXiv:1612.08301).
