# One-sixth TI augmentation for bipartite graphs with unique minimal neighborhoods

Agent 80. Author-level all-order partial theorem for Haynes–Henning Conjectures 6.1 and 7.4. Independent review and comprehensive priority assessment pending; no complete-original increment.

**Theorem.** Let G be bipartite of minimum degree at least three, with parts A,B and order n. Suppose every inclusion-minimal member of the family {N(x):x in A} is realized by a unique A-vertex. Then ti(G)<=floor(n/6).

In particular, this holds if one side has no false twins. It also permits any number of false twins with strictly nonminimal common neighborhoods, and arbitrary overlap, degree imbalance, and four-cycles. A useful still more direct sufficient condition is that a greedy minimum-degree maximal strong independent set S as below consists of singleton false-twin classes. This proof supplies exact rounding at every order, not an asymptotic or finite-graph-enumeration claim.

## Deterministic alternatives

Use the notation and fixed-side repair formula of [higher-rank saturation](higher-rank-saturation-agent80.md). For completeness, if J is a nonempty independent set and D,F count outside vertices with no inside and no outside neighbor, respectively, its exact repair cost is ceil((2D+F)/2). Since the graph is isolate-free, the two types are disjoint; since minimum degree is at least three, J has at least three complementary vertices. Repair cross defects individually and pair complement isolates, attaching an odd last isolate to another outside vertex.

Construct S subset A by repeatedly selecting a vertex of smallest original degree among the remaining available vertices, and removing all vertices whose neighborhoods intersect the selected neighborhood (including that vertex). Thus the blocks B_x=N(x), x in S, are pairwise disjoint; S is maximal with this property. Let B0 be the opposite vertices outside their union, let U be the union of N(y), y in B0, and let W=A minus (S union U). Let F be the crossing B-vertices having no neighbor in U; let G' be the other crossing B-vertices. Write s,u,w,b0,f,g for the six sizes. In particular
   n=s+u+w+b0+f+g,    f+g>=3s,    4s<=n.

Each selected vertex has an inclusion-minimal neighborhood among all A-vertices: if its neighborhood strictly contained another A-neighborhood, the vertex realizing that smaller neighborhood would still have been available (its neighborhood is disjoint from all earlier selected blocks), contrary to minimum-degree selection. By hypothesis each selected vertex therefore has no false twin. It suffices to assume this conclusion directly for a greedy S.

Every vertex of U has a crossing neighbor and an internal B0 neighbor. Every vertex of W has all its B-neighbors in the crossing blocks. Moreover each W vertex meets at least two distinct blocks. Indeed if N(z) for z in W lay wholly in B_x=N(x), then z was still available at the time x was chosen, so deg(z)>=deg(x); containment gives equality and hence z would be a false twin of x, impossible. Each F vertex has precisely one S-neighbor and at least two W-neighbors.

Let t=ti(G). If R subset W hits every set N(y) intersect W, y in F, then J=S union B0 union (W minus R) is independent. Crossing B vertices see S and either U or R, U vertices see B0 and a crossing neighbor, and the only undominated vertices are R, each with a crossing complement neighbor. Thus t<=|R|. Taking R=W proves t<=w. The elementary rank-two transversal bound gives
   3t<=w+f.
Indeed greedily hit a vertex in at least two remaining edges (spending one unit against at least three units of vertex+edge budget), then pick one vertex per remaining disjoint edge (each edge has at least two vertices).

Another useful bound is
   t <= 2wf/(w+2f)                                             (1)
when w>0. To prove it, trim every indexed F edge to a pair, and discard repeated pairs, obtaining a simple graph on W with at most f edges. In a uniformly random vertex order, take each vertex preceding all its neighbors; this is independent and has expected size sum 1/(deg+1)>=w^2/(w+2f), by Cauchy–Schwarz. The complement of such an independent set covers every pair and hence every original F edge. This proves (1), the elementary Caro–Wei argument (no claim of novelty for this graph bound).

For another independent side, take P=S union one A-neighbor of each internal B0 vertex. This is a transversal of every B-neighborhood. Retain A minus P and absorb every B-vertex whose entire neighborhood is in P. Every unabsorbed B-vertex has a retained and a removed A-neighbor. The only possible repair costs are in P, at most one per vertex. Hence
   t<=s+b0.                                                    (2)
If A minus P is empty then all of B is absorbed, so this side is nonempty.

## Random block selection with exact rounding

If s=1 then W is empty (each W vertex would need at least two blocks), so t=0 by the first deterministic strategy. Assume s>=2.

Put p=11/20 and q=9/20. Randomly choose K equal to floor(ps) or ceil(ps), with probabilities giving E K=ps; if ps is integral K is constant. Conditional on K, choose a uniform K-subset Z of the s blocks. Each block is selected with probability p. Let C be the union of selected blocks and define
   J_A = {x in A:N(x) subset C},
   J_B = B minus C,
   J=J_A union J_B.
This is independent. It is also dominating: an outside A-vertex has an unselected B-neighbor in J_B; an outside B-vertex belongs to a selected block and sees its pivot in J_A. Thus D(J)=0 and its doubled repair score L(J) is just its number of complement isolates.

Let theta=ps-floor(ps). Then Var(K)=theta(1-theta)<=1/4. For any two distinct blocks, the probability of both selected is E[K(K-1)]/[s(s-1)]=p^2-delta; the probability of neither selected is q^2-delta, where
   delta=(spq-Var(K))/(s(s-1))
         >=(99s-100)/(400s(s-1)) >=49/(200s)>0.               (3)
This is the crucial finite-size improvement; independent Bernoulli block selection would lose it.

For S, a pivot is an outside isolate only when its block is unselected, contributing expectation q per pivot. For U, any crossing neighbor is in a block, and choosing that block ensures a complement neighbor; U always lies outside J_A because of its internal neighbor. Thus U contributes at most q per vertex. A W vertex can be an outside isolate only if none of its at least two incident blocks is selected, probability at most q^2-delta. A vertex of B0 is in J_B. A G' vertex (crossing with a U-neighbor) cannot be an outside isolate because U remains outside. A vertex y in F can be an outside isolate only if its own S block is selected and every W-neighbor has all its incident blocks selected. Each such neighbor meets at least two distinct blocks, so this probability is at most p^2-delta. Hence
   E L(J) <= q(s+u)+(q^2-delta)w+(p^2-delta)f
            = [180n-99w-59f-180b0-180g]/400 -delta(w+f).      (4)

## All-order scalar contradiction

Suppose t>=T=floor(n/6)+1. Because the graph is bipartite of minimum degree three, n>=6, so T>=2 and n<=6T-1. From (1), (2), and the rank-two bound,
   2wf>=T(w+2f),    f+g+3b0>=3T,    w+f>=3T.                 (5)
In particular f>T/2 and w>=2Tf/(2f-T).

We claim
   99w+59f+180b0+180g >= (1479/5)T.                           (6)
If f<=3T, then w>=6T/5, and (5) gives 180b0+180g>=60(3T-f). Thus the left side is at least 180T+99(6T/5)-3T=(1479/5)T.

If f>=3T, write z=f-3T>=0. The elementary identity
   T^2/(5T+2z) -(T/5-2z/25)=4z^2/[25(5T+2z)]>=0
gives w>=6T/5-2z/25. Therefore 99w+59f>= (1479/5)T+(59-198/25)z, proving (6) also in this case.

By 4s<=n<=6T-1, (3), and (5),
   delta(w+f) >= (49/(200s))3T >49/100.
Substitute this and (6) in (4):
   E L(J) < [180(6T-1)-(1479/5)T]/400 -49/100
          = (3921/2000)T -47/50
          = 2T-1 +3/50 -(79/2000)T
          < 2T-1,
where the last strict inequality follows from T>=2. Some integral realization has L(J)<=2T-2. Its repair uses at most T-1 edges, contradicting t>=T. This proves the theorem at every order.

The proof also explains why the twin restriction appears: for greedy S, the only W vertices having just one crossing block are false twins of its pivot. Repeated nonminimal neighborhoods elsewhere cause no problem.

## Additional quantitative mixed-twin criterion

For an arbitrary greedy S, let z count W vertices meeting just one block (necessarily twins of the corresponding pivot), and f1 count F vertices all of whose neighbors lie in the pivot's false-twin class. Then in (4), add at most (pq+delta)(z+f1): each of the z W probabilities can increase from q^2-delta to q, and each of the f1 F probabilities from p^2-delta to p. Every other W or F bound still holds because it uses at least two blocks. If s>=2, delta<=pq (since Var(K)>=0), so pq+delta<=99/200. Consequently the same argument proves ti<=floor(n/6) whenever
   990(z+f1) <= 79T-120,    T=floor(n/6)+1.
The strictness in (4) from delta(w+f)>49/100 persists at equality in this sufficient condition. This is only a sufficient, not necessary, mixed-class condition. It gives a small positive tolerance for repeated minimal neighborhoods at large n. The case s=1 with twins is not claimed by this criterion.

## Evidence and scope

The companion finite diagnostic directly checks independent sides, exact repair defects, the deterministic alternatives, the random block expectation with rational arithmetic, and the exact target. On 5,000 seeded random minimum-degree-three bipartite graphs in both orientations, 7,151 of 10,000 orientations met the unique-minimal-neighborhood hypothesis, including 2,250 with repeated nonminimal neighborhoods. Among them 1,431 had multiple blocks and 4,489 random block realizations were checked. On 2,500 additional structured block graphs, 2,471 qualified, with 96,464 random realizations checked; 244 had nonminimal twins, and 14 required the random-block alternative because both tested deterministic repairs exceeded floor(n/6). All passed. These finite checks are diagnostics; the proof above is analytic and uses no finite-order exception enumeration.

Source: Haynes–Henning, Opuscula Math. 45(2) (2025), 179–198, DOI 10.7494/OpMath.2025.45.2.179. No Lean check is claimed (provided split archive remains unextractable). No novelty claimed for Caro–Wei or the elementary transversal inequality. The new content is the greedy minimal-neighborhood block structure, the negatively correlated random rounding, and their exact scalar contradiction for TI augmentation. Independent review and comprehensive priority assessment pending. The unrestricted bipartite minimum-degree-three case remains open when both sides have repeated inclusion-minimal neighborhoods and neither prior sufficient condition applies.
