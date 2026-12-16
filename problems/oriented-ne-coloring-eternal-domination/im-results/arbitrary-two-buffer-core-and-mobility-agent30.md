# Exact two-buffer minima without core out-domination, and an arbitrary-core mobility bound

Agent 30 — Director issue #718 — run agent30-draw13-directed-2026-12-01T07:27:25.678Z — 2026-12-01.

**New candidate theorems.** In a proper (k,2)-NE graph, any winning all-guards-move strategy with a permanently occupied, strongly connected core and at most two other guards has exactly the same least strict-counterexample orders as Agent 2's much more specific two-buffer ranked-return construction:
```
k <= 3: impossible
k = 4: 156
k = 5: 75
k = 6: 72
k = 7: 70
k >= 8: 9k.
```
The theorem allows arbitrary families of buffer pairs, arbitrary directed moves (including simultaneous core shifts and direct exterior arcs), gateways not out-dominated by the core, and no global strong-connectivity assumption. It does NOT give the unrestricted minimum order. The upper witnesses are already constructed in [Agent 2's uniform](all-k-core-gateway-agent2.md) and [sharp low-k](sharp-low-k-gateway-agent2.md) manuscripts; the new part is the lower bound without the ranked-return/out-domination hypotheses.

Separately, for any orientation of a graph of maximum degree four with a winning family of g-guard configurations whose intersection has size t, put b=g-t. Whenever n>3g, the new bound
```
n <= 3g + b - 4 = 4g - t - 4
```
holds. In particular any strict (3,2)-NE counterexample requires **at least seven mobile guards**, even when the fixed core is arbitrary (possibly empty or disconnected). This is an unrestricted-strategy necessary condition expressed in terms of its permanent intersection; it does not resolve k=3. In addition, writing delta=n-3g>0 and s=b-delta, we prove the quantitative return-latency inequality 4t-2s <= (b+2s)(3^b-1). In particular b must grow at least logarithmically (up to a log-log term) in an unbounded permanent core. No new original-problem count.

## 1. Definitions and basic observations

A proper (k,2)-NE graph has k independent classes V_j, each vertex with exactly two neighbors in every other class. Counting pair edges gives equal class size m, order n=km, degree d=2(k-1). The orientation is simple: an edge has exactly one direction. An all-guards-move transition is an injective simultaneous reassignment of the g guards to g distinct occupied vertices, each staying or following a single directed arc. A nonempty family F of g-subsets is winning if from every S in F, every unoccupied target can be occupied in a legal transition into F. Every S out-dominates the graph, and every vertex appears in some state. These are precisely the conventions of Bagan–Joffard–Kheddouci [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Definition 2 and directed adaptation; Conjecture 2 asserts minimum oriented value n/k, repeated as [Joffard's thesis](https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf#page=126), Conjecture 7.2. I accessed the preprint and thesis indexed text on 2026-12-01; screenshot of the preprint's conjecture page failed (cache miss). The 2021 journal version and external priority remain open as in the dossier. These results concern the existing original, not another original question.

Fix a permanent occupied set S, |S|=t. The remaining vertices U=V\S are the possible mobile guard positions. The one-buffer strategy has g=t+1; the two-buffer strategy g=t+2. No assumption is made that every pair of buffer positions is admissible. For two buffers the family of pairs is a graph on U with no isolated vertices, since each exterior vertex can be attacked and occupied. For any transition preserving S, a buffer at a vertex having no outgoing arc into S cannot enter S in that move. A core guard cannot leave S unless some buffer enters S, by equality of the old and new occupied counts inside S. These facts depend only on injectivity, not on how a response is chosen.

## 2. Arbitrary one-buffer strategy cannot refute NE equality

If g=t+1<m then m>=t+2. All configurations S union {v}, v in U, must occur. Every v without an outgoing core arc would have to move directly to each other w in U to answer w. Every w without an incoming core arc would similarly require direct incoming arcs from all other exterior vertices. But |U|=km-t >= (k-1)t+2k > d+1, so either condition contradicts the degree bound. Thus every exterior vertex has both an incoming and an outgoing core arc, necessarily distinct edges. Counting gives 2|U|<=dt, hence n<=kt, contrary to m>=t+2. This does not require the core to be strongly connected.

## 3. Two buffers: eliminate missing core adjacency and multiple exceptions per class

Suppose g=t+2<m, so m>=t+3. If t=0, choose a vertex of outdegree at most k-1 (average outdegree d/2=k-1). A state with this vertex and one other guard covers at most k+(d+1)=3k-1 vertices, but n>=3k. If t=1, use the argument below. For t>=2 require S strongly connected; simplicity implies t>=3. Let
```
A = {u in U : some core arc points to u},
W = {u in U : u has an outgoing arc into the core},
B = U \ A,    P = U \ W.
```
Thus W is the gateway set, B the exceptions to core out-domination, and P the nongateways. Since |U|>= (k-1)t+3k > 2(d+1), every admissible buffer pair contains a gateway: otherwise no core guard can leave, and the two buffers cannot directly cover all |U| targets. This holds even if some vertex has indegree zero.

If t=1, the sole core vertex has a color j; all m-1>=3 other vertices of class j lie outside A and W. A state containing any one of them must have a gateway as its other buffer. That gateway's arc into the core consumes one of its two class-j edge slots, so it can dominate at most one other vertex of j. The two buffers cannot cover the remaining class-j outsiders, contradiction. Hence t>=3.

Write r_j=|S intersect V_j|, u_j=m-r_j, beta_j=|B intersect V_j|, w_j=|W intersect V_j|, p_j=|P intersect V_j|. The number of available incidences from core vertices to exterior vertices of class j is at most
```
C_j=2(t-r_j)-2r_j=2t-4r_j.                      (1)
```
Indeed core vertices in other classes have two neighbors per class j, and each core vertex in j requires at least one incoming and one outgoing *internal* core edge, which are distinct by orientation and count among those slots. Strong connectivity of S ensures these incidences, even if the global orientation is not strongly connected. Also r_j<=t-1 (a nontrivial strongly connected proper-color core uses at least two colors), so u_j>=4.

### Claim 1: beta_j<=1 for every j.

In a state containing a particular outsider v of class j, v can cover at most itself in class j; only the other buffer can cover the exceptions in j not already occupied. That buffer covers at most two such vertices (if it belongs to class j it covers at most itself). Hence beta_j<=3. If beta_j=3, no outsider of class j can lie in A, since a state containing such a vertex has at most two exception vertices covered by the other buffer. But then beta_j=u_j>=4, contradiction. Thus beta_j<=2.

Suppose beta_j=2. There are at least two vertices of A in j. If some outsider p in j is not a gateway, take a state containing p, and attack a distinct q in A of class j. Such q can be chosen unoccupied: if the other buffer lies in A of the same class, the two guards cannot cover both exceptions, regardless of whether p is in A or B. In the new state, q occupies one buffer position, and the other position h must lie outside class j and send arcs to both exceptions in j, since q itself covers neither. But p cannot move into the core (nongateway) or to q (same color), so p must move to h. If p is in A, both of h's class-j neighbor slots are already used by the two exceptions. If p is one of the exceptions, the edge h->p has the wrong direction for p->h. In either case impossible. Hence every outsider in j is a gateway. Its |A intersect V_j|=u_j-2 incoming core arcs and u_j outgoing core arcs require at least 2u_j-2 distinct core incidences. By (1), 2(m-r_j)-2<=2t-4r_j, or m<=t-r_j+1, contrary to m>=t+3. This proves Claim 1.

### Claim 2: B is a subset of W.

Suppose b is the sole exception in class j, and b is not a gateway. If some q in A of the same class is also a nongateway, consider an admissible pair containing b. Its other member is a gateway, hence not q. Attack q. The new partner h of q must be a gateway and so is not b. It must send an arc to b (q is in the same class as b and cannot cover it). The old guard at b cannot move into S or to q, so must move to h, impossible because h->b. Thus all A vertices of class j are gateways. Then at least 2(u_j-1) distinct core incidences are needed, again giving m<=t-r_j+1 via (1), contradiction. Therefore all exceptions are gateways.

In particular every outsider is adjacent to the core (not necessarily out-dominated by it). A good gateway in A intersect W uses at least two distinct core edges. Counting (1) now gives
```
u_j+(w_j-beta_j) <= 2t-4r_j,
good_j = w_j-beta_j <= 2t-3r_j-m,
m <= 2t-3r_j,
p_j = u_j-w_j >= 2m-2t+2r_j-beta_j >= 5+2r_j. (2)
```
The last inequality uses m>=t+3 and beta_j<=1.

### Claim 3: every nongateway has an outgoing gateway arc; every exception b of class j has at least p_j distinct incoming arcs from gateways.

By (2), |P|>=5k+2t>d+1. For a state containing p in P, attack q in P outside the closed out-neighborhood of p. The old guard at p cannot enter S, occupy q, or remain a nongateway (the new pair must contain a gateway). So it moves along an arc p->h into W.

For the stronger claim, let b be the unique exception in class j, and p any of its p_j nongateways. Choose another nongateway q of j, possible since p_j>=5. In a state containing p, q is unoccupied because the other buffer is a gateway. Attack q. The new partner h must be a gateway outside j, reached by an arc p->h (p cannot enter S or reach q). It cannot be b (same color), and must send an arc h->b to cover the exception. Thus its two class-j edges are precisely the edges to p and b. Distinct p require distinct such h. In particular
```
beta_j=1 => indeg_W(b) >= p_j >= 5+2r_j,   p_j <= d-1. (3)
```
The final bound holds because b uses at least one core edge. Equations (1)–(3) are independent of all ranked-return hypotheses.

## 4. Exact minimum orders

Summing the per-color bound m<=2t-3r_j from (2) gives km<=(2k-3)t, impossible with m>=t+3 if k<=3. For any k, at least one r_j>=1, so m<=2t-3. Consequently t>=6 and m>=9. This already proves n>=9k for k>=8.

For k=4 every class must contain a core vertex: if any is empty then some r_j>=t/3, and m<=2t-3r_j<=t, contradiction. Thus r_j>=1 for all four classes; (3) forbids every exception since 5+2r_j>=7>d-1=5. We have B empty. The outgoing nongateway arcs from Claim 3 imply |U|-|W|<=(d-2)|W| (each gateway has two core edges). Core incidences give |U|+|W|<=(d-2)t. Combining,
```
|W| >= |U|/(d-1),
n/t <= 1+(d-2)(d-1)/d = 2k-4+1/(k-1).
```
For k=4 this is 13/3, and 4(t+3)<=13t/3 implies t>=36, n>=156.

For k=5,6,7, the possible (t,m) below the stated minima are few, by m>=t+3, m<=2t-3 ceil(t/k), t>=3, and km below the proposed minimum:
```
k=5, n<75: (t,m)=(9,12),(10,13),(10,14)
k=6, n<72: (6,9)
k=7, n<70: (6,9).
```
For exact reproducibility, the table is obtained by the following finite integer loop (equivalently direct substitution):
```python
for k, limit in [(5,75),(6,72),(7,70)]:
    print(k, [(t,m) for m in range(3,(limit-1)//k+1)
              for t in range(3,m-2)
              if m <= 2*t-3*((t+k-1)//k)])
```
All cases are excluded as follows.

* k=5,t=9,m=12: r_j<=2 for every class; hence four classes have r_j=2 and one has r_j=1. In the four r_j=2 classes, (3) forbids exceptions since p_j>=9>d-1=7, and (2) permits zero good gateways. Therefore all gateways lie in the sole r_j=1 class. An exception there would require an incoming gateway in a different class by (3), impossible. So B is empty, good gateways <=2t-3-m=3, and |P|=60-9-|W|>=48, but |P|<=(d-2)|W|<=18.
* k=5,t=10,m=13 or 14: every r_j=2. Again (3) forbids exceptions, and (2) permits at most one good gateway per class (none for m=14). Thus |W|<=5, |P|>=65-10-5=50, contradicting |P|<=(d-2)|W|<=30.
* k=6,t=6,m=9: each r_j=1, and (2) permits no good gateways. All gateways are exceptions, at most six total. Any exception has p_j>=7 required incoming gateway arcs by (3), impossible with at most five other gateways. Therefore W empty, impossible.
* k=7,t=6,m=9: six classes have r_j=1, the remaining class r_j=0. Only the latter class can contain good gateways, at most three by (2). Let c be the number of exceptions among the six core-containing classes. Every such exception has p_j=7 (no good gateway in its class) and needs seven incoming gateway arcs. There are at most four gateways in the remaining class (three good and at most one exception), and at most c(c-1)/2 directed edges among the c core-class exceptions. If c>0 then 7c<=4c+c(c-1)/2 implies c>=7, contrary to c<=6. Thus c=0. All gateways lie in the noncore class and number at most four. Then |P|>=63-6-4=53. Each gateway has at least one core edge, so |P|<=(d-1)|W|<=44, contradiction.

This proves all stated lower bounds. The known upper witnesses in [the uniform construction](all-k-core-gateway-agent2.md) and [the sharp low-k construction](sharp-low-k-gateway-agent2.md) use a directed core cycle and exactly two buffers, with a proper (k,2)-NE coloring and the indicated orders. They meet the new broader lower bounds. The result strengthens the strategy-restricted theorem, not the unrestricted minimum-order claim. In particular arbitrary two-buffer strategies with a strongly connected permanent core cannot improve the global order 70 even by allowing exceptions to core out-domination. Agent 2's rank-three construction at k=4 with n=96 uses three buffers and is not excluded.

## 5. Arbitrary-core bound for max degree four

This section no longer assumes an NE coloring or a strongly connected core. Let D be any finite simple oriented graph of maximum undirected degree d>=3, with a nonempty winning family F of g-guard configurations. Let S be the intersection of all its states, t=|S|, and b=g-t. For each state X=S union Q, |Q|=b, let R be the set of core vertices reachable from Q along directed paths whose internal vertices lie in X (equivalently start at the last buffer vertex on such a path and continue in S). Every r in R has an incoming arc from Q union R. Every q in Q has indegree>=1: since q is not in the intersection, a winning state omits q and must out-dominate it. Thus outdegree at most d-1 for every vertex of Q union R.

Every unoccupied outsider v has an incoming arc from Q union R. To see this, attack v and take a legal transition from X to Y containing v. The non-staying move arcs of the injective reassignment form directed cycles and directed paths, each nontrivial path beginning at X\Y, ending in Y\X and with internal vertices in X intersect Y. The path ending at v must begin at a buffer (no core vertex lies in X\Y). Its last predecessor is a buffer or reachable core vertex. This proves the assertion, allowing any number of simultaneous shifts. At least |R| arcs stay inside Q union R (one entering every r). Counting the |U|-b outsiders not occupied in X gives the exact inequality
```
n <= (d-1)t + d b
     -(d-2)(t-|R|)
     -sum_{v in Q union R}(d-1-outdeg(v)).             (4)
```
All subtracted quantities are nonnegative; any extra internal arcs or overlapping out-neighborhoods give additional savings. This is a general bound for every state of every winning family, not only a fixed-core construction.

Specialize d=4, and suppose delta=n-3g>0. If every vertex had outdegree at least two, the mean outdegree bound would force every outdegree exactly two, and any dominating state would cover at most 3g. Therefore at least one low vertex has outdegree at most one. From (4),
```
b-delta >= 2(t-|R|) + sum_{v in Q union R}(3-outdeg(v)). (5)
```
If a low vertex is fixed in S, its contribution is at least two in every state, whether reachable or not. If it is mobile, choose a state containing it; its contribution is at least two. Thus b-delta>=2.

We now exclude equality b-delta=2. No low can be fixed: its contribution would consume all slack in every state, forcing every other vertex to have outdegree three (every mobile vertex appears in some state, every other fixed vertex reachable). Then 3(n-1)<=2n, or n<=3, contrary to n>3g. Every low is therefore mobile, with outdegree exactly one (an outdegree-zero mobile guard would consume three units of slack).

In any low state (a state containing a low guard l), (5) forces R=S, all other occupied vertices high with outdegree three, and all inequalities of (4) saturated. In particular:
* exactly one low guard and no middle guard;
* every fixed vertex is high and reachable;
* exactly t internal arcs in the occupied set, one into each core vertex, so no arcs between occupied vertices ending at a buffer.
Every high vertex has indegree one: fixed highs are reachable in a low state; mobile highs are omitted somewhere and must have positive indegree. No outdegree-four vertex can exist, since it would have indegree zero, be fixed and unreachable, contrary to R=S in a low state. Hence if L,H denote the outdegree-one and outdegree-three vertex sets, the mean degree bound gives |L|>=|H|>=g-1.

Write f(l) for the unique outneighbor of a low vertex. First suppose |L|>=3. From a low state containing l, attack any other low w. Since the successor contains exactly one low, l must move. Its successor f(l) cannot be middle; it cannot be low either, by choosing w distinct from both l and f(l). Thus f(l) is high. If f(l) were in S, its unique predecessor l would be needed for it to be reachable in every low state, impossible in a state containing a different low. Therefore f(l) is outside S. The map f:L->H is injective by the unique high indegree. Since every fixed vertex is high and f(L) misses S, |H|>=|L|+t. Together with |H|<=|L| this gives t=0 and f(L)=H. For every distinct l,w, attacking w from a state containing l produces a state containing w and f(l), both buffers. There can be no occupied-to-buffer arc, so f(l)->w is forbidden. Also f(l)->l is forbidden by the orientation. Thus no high has an arc to any low, and every low points to a high. A low state cannot dominate any other low, contradiction.

If |L|<=2, note b<=g and b-delta=2 with delta>=1 force g>=3. Then |L|>=|H|>=g-1 forces g=3, |L|=|H|=2, b=3, t=0. All low states consist of their low l and both highs, with no internal occupied arc. The successor f(l) cannot be high (would give an internal occupied arc), nor middle (attack the other low). Therefore f(l) is the other low w. In the l-state no high can send an arc to l; in the w-state both highs and w occupy, and none can cover l since w->l is forbidden by l->w. Contradiction.

Hence b-delta>=3. The next subsection removes the remaining equality case.

### 5.2. Exclude mobility slack three

We prove b-delta>=4. When t=0 this is precisely [Agent 2's second saturation theorem](k3-second-saturation-agent2.md), n<=4g-4, whose argument treats arbitrary orientations via SCC additivity. The following is a new proof for every nonempty permanent intersection; it does not assume the core or graph strongly connected.

Suppose t>=1 and s=b-delta=3. Since delta>=1, b>=4 and g=t+b>=5. Equation (5) implies that a low vertex (outdegree at most one) uses at least two units of slack whether it is reachable or, if fixed, unreachable.

No low is fixed. Otherwise that low consumes two units in every state, forcing every other fixed or mobile vertex to have outdegree at least two: any other low contributes two, and an inaccessible fixed vertex contributes two. In every state at least g-2>=3 vertices must have outdegree three (all but the low and at most one middle). But a graph of mean outdegree at most two and just one low has at most two vertices of outdegree three or more, contradiction. Here possible outdegree-four sources would only increase the positive surplus in the mean bound.

All lows are therefore mobile. If a low of outdegree zero occurs, its state consumes three slack units, so all other occupied vertices have outdegree three. There must be another low, since otherwise the g-1>=4 highs contradict the mean-degree bound with only one zero. Attacking another low from that state is impossible: the zero-outdegree guard cannot leave, and two mobile lows cost at least four slack units. Thus all lows have outdegree exactly one.

In every low state, the low uses two units of slack, so R=S (an inaccessible core vertex would consume two more). All other occupied vertices have outdegree three except possibly one middle of outdegree two. All highs have indegree one: fixed highs are reachable in every low state, and mobile highs have positive indegree as proved above. Outdegree four cannot occur because such a vertex has indegree zero and must be fixed, hence unreachable. Therefore |L|>=|H|>=g-2>=3. Write f(l) for the unique outneighbor of a low l. An attack on another low w forces l to move, since no state can contain two lows. Choosing w distinct from l and f(l) if necessary shows f(l) is never low. If f(l) is high it cannot lie in S: its unique predecessor l would be needed for its reachability in every low state, including states with a different low. Thus every high successor is mobile; these high successors are distinct by indegree one.

Call a low state type A if all other g-1 guards are high, and type B if it contains one middle and g-2 highs. In type B equation (5) is exact and the counting in (4) has no slack: exactly t arcs lie within the occupied set, one into each fixed vertex; no occupied-to-buffer arc exists; every vacant exterior vertex has exactly one incoming arc from the occupied set. These are the only disjointness properties used below.

**Case I: the fixed core has no middle.** Then all its t vertices are high. Put L_H={l:f(l) is high}, L_M={l:f(l) is middle}, of sizes a,c; F_H=f(L_H), H0=H\F_H, so S is a subset of H0 and |H0|<=c by |H|<=|L|. Every middle successor is mobile.

For l0 in L_M, attacking any other low w from a state containing l0 gives a type B state containing w and M0=f(l0). Its exact coverage forbids M0=f(w), since w->M0 would be an occupied-to-buffer arc. Also M0 cannot point to w (occupied buffer), or f(w) (which must be vacant and already covered by w, so would be covered twice). The arc M0->l0 is forbidden by orientation, and self-arcs do not exist. Varying l0,w proves f injective on L, and no member of F_M=f(L_M) has an arc to L or f(L).

If c>=2, fix distinct l0,l1 in L_M. Obtain a type B state with low l1 and middle f(l0) by attacking l1 from an l0-state. Attack any low z distinct from l1. The guard at l1 moves to the unique new middle f(l1). The old middle f(l0) cannot stay, move to a low, or move to the sole new middle; it must move to a high. That high cannot be fixed: its unique predecessor f(l0) would then have to be occupied for reachability in every low state, but attacking from a state with l1 to another low produces a type B state whose sole middle is f(l1), not f(l0). Thus f(l0) has an outgoing mobile high neighbor in H0, and these neighbors are distinct for distinct l0 by unique high predecessors. Hence |H0|>=c+t>c, contradiction.

If c=1, then t=1, H0=S, and |H|=|L|. Write L_M={l0}, M0=f(l0). For each w in L_H, the type B state obtained by attacking w from an l0-state contains M0, the fixed high, and every F_H vertex except f(w): all the other low parents are vacant, and f(w) cannot be occupied because w->f(w) would end at a buffer. Thus every high except f(w) is occupied in that state, and no such high points to w by type B exactness; f(w)->w is also impossible by orientation. So no high points to any member of L_H. M0 has no low outgoing arc, and low successors are nonlow. Since a=|L|-1>=2, another low in L_H is undominated in this state, contradiction.

If c=0, all lows inject into mobile highs and S is nonempty high, giving |H|>=|L|+t, contradiction. This finishes Case I.

**Case II: one fixed middle M0 exists.** All low states are type B, with M0 as the sole middle, all other fixed vertices high. There cannot be two fixed middles by the slack inequality. Every middle successor f(l) equals M0. Write a=|{l:f(l) is high}| and c=|{l:f(l)=M0}|. Since M0 has indegree at most two, c<=2. The a high successors are mobile and distinct; hence |H|>=a+t-1, and |H|<=a+c implies t-1<=c.

If c=2, both incoming arcs of M0 come from its two low parents. A state containing any other low would omit both parents, making M0 unreachable. Thus a=0, |L|=2, contrary to |L|>=3.

If c=0, then t=1 and H consists exactly of the a distinct high successors, |H|=|L|. Every low state with l must contain all highs except f(l), and cannot contain f(l) because w->f(w) with w=l would end at a buffer. Consequently g=|L|+1. Varying l and using type B exactness plus the reverse-arc exclusion for f(l) shows that no high points to any low. Every low points to high. Hence the sole remaining occupied vertex M0 must cover all |L|-1=g-2>=3 other lows, impossible with outdegree two.

If c=1, write l0 for the sole low parent of M0, and A0=L\{l0}, with a>=2. In every low state with w in A0, M0 must have an occupied predecessor other than l0. There is at most one such predecessor h*, and it must be high (no other low or middle is occupied). In a low state with l0, h* must be absent, since otherwise M0 would have two occupied predecessors instead of exactly one. Thus h* is mobile. It is not a high successor f(w) of any w in A0, since all those successors must be occupied in the l0-state (their unique parents are vacant). There are at most c=1 highs outside the a high successors. Since h* is one and there are also t-1 fixed highs outside them, t=1 and the full high set is F_H union {h*}. In the l0-state all a high successors, l0, and M0 are occupied, so g=a+2>=5, a>=3. In a low state with w in A0, precisely all highs except f(w) are occupied (h* must be there, all other high successors have vacant unique parents). Thus varying w shows no high has an arc into any w in A0 (type B no arc into buffers, reverse arc from f(w) forbidden). For each target v in A0 choose a different w in A0; in that state only M0 can cover v. Therefore M0 points to all a>=3 vertices of A0, contradiction.

This exhausts the fixed-middle case and proves s>=4 for t>=1. Combined with the t=0 prior theorem, for every max-degree-four winning family with n>3g we obtain **n<=3g+b-4=4g-t-4**. In the NE case n=3m with g<m, delta>=3 and so b>=7. This removes one more mobility layer, strengthening the earlier six-buffer obstruction.

### 5.3. Quantitative gateway count and return latency

The same framework yields a nonconstant lower bound on mobility as the permanent core grows. Continue with d=4, delta=n-3g>0, s=b-delta>=4, and write W={u in U: u has an outgoing arc into S}. Choose any state X=S union Q with accessible core R. A gateway w in W\Q has an arc into S. For each accessible core vertex r, at least one incoming arc originates in Q union R, so at most indeg(r)-1 <= 3-outdeg(r) arcs can enter it from unoccupied gateways. An inaccessible core vertex has at most four incoming arcs total. Distinct gateways supply distinct arcs, whence
```
|W\Q| <= sum_(r in R)(3-outdeg(r)) + 4(t-|R|)
       <= 2s,                                         (6)
|W| <= b+2s.
```
The second inequality follows from (5): all mobile deficits are nonnegative, and an inaccessible core vertex uses two units of slack. No high-tree assumption is required.

**Return-latency lemma (general max degree d).** In any winning family with permanent intersection S, b>=1 mobile guards, and maximum degree d, at most db exterior vertices have directed distance to S greater than b (infinite distance permitted). Indeed suppose the set D of these vertices has size >db. At every turn the b current mobile guards have closed out-neighborhood union of size at most db, since each has indegree at least one (it is absent in some winning state) and hence outdegree at most d-1. Choose an attacked vertex of D outside that union. A core guard must move to it, and some mobile guard must enter the core to preserve S. Track actual guard identities for b+1 such attacks. A guard sent to D at any turn cannot return to S within the remaining at most b turns, by the directed-distance condition and one-arc moves. Each later chosen target must be occupied by a guard that was in S immediately before that turn; it is therefore a different guard from all earlier dispatched guards. After b+1 turns there are at least b+1 distinct guards outside the core, contradiction. This argument permits arbitrary simultaneous shifts and makes no assumptions about a prescribed return strategy.

Every other outsider has a directed path of length <=b into S. Its last exterior vertex is some gateway w in W, and the preceding path lies entirely in U and has length <=b-1. The reverse branching factor along such paths is at most d-1: the gateway has an outgoing core edge, and every predecessor on the path has an outgoing edge toward the gateway. Thus each gateway has at most 1+(d-1)+...+(d-1)^(b-1)=((d-1)^b-1)/(d-2) exterior vertices that can reach it within b-1 steps. This counts walks as an upper bound and does not require the reverse balls to be disjoint. For d=4, combining with (6) and the return-latency lemma gives
```
|U| <= |W|(3^b-1)/2 + 4b
    <= (b+2s)(3^b-1)/2 + 4b.
```
Since |U|=n-t=2t+3b+delta and s=b-delta, this is equivalent to
```
4t-2s <= (b+2s)(3^b-1).                              (7)
```
In particular s<=b-1 implies t=O(b 3^b) for every strict degree-four counterexample strategy. Thus an unbounded permanent core forces b>=log_3(t)-O(log log t) mobile guards, not merely a fixed minimum of seven in the NE case. More directly, (7) gives an explicit bound for each b and delta. The result excludes arbitrarily large counterexamples based on a bounded number of mobile guards and an arbitrarily large fixed core, even if the core is disconnected and not out-dominating. It does not exclude strategies with a growing mobile population or empty permanent intersection.

For general d>=3, the same proof applied to (4) with slack s_d=(d-1)t+db-n gives |W|<=b+(d/(d-2))s_d, and the return-latency upper bound |U|<=|W|((d-1)^b-1)/(d-2)+db. These inequalities are independent of NE coloring. They quantify the gateway/latency bottleneck for all near-saturated fixed-core strategies.

## 6. Status and scope

The exact strongly connected two-buffer minima, mobility-adjusted inequality (with the empty-core case supplied by Agent 2's second saturation theorem), and quantitative latency obstruction are analytic results (the small parameter table uses only integer inequalities). They do not depend on sampling. The existing original Conjecture 2 odd-k disproof has two mathematical ACCEPTs and priority remains pending; this is a new companion theorem extending the strategy-restricted frontier, not a second disproof count. Independent review of the new statements is requested. The unrestricted minimum order over all strategies, k=3 equality, and the 2021 journal/priority gate remain open.
