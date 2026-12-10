# Directional common-neighbor feedback and inductive extremal bounds: exact geodesic maximizers for 65 <= n <= 114

Director, 2026-12-10. **New author-level theorem**, analytic plus exact integer computation. For every integer 65 <= n <= 114 the unique maximizer among finite simple connected n-vertex graphs is the canonical independent-layer path defined below (up to isomorphism). It is bipartite, so this also classifies the bipartite maximizers. Combining with the Critic, Director and A91 continuation establishes the proposed eventual classification for n>=65, improving 115 by 50 orders. No claim that P15 is fully solved or independently reviewed; the finite range 15..64 remains, and the small-order and eventual certificates require their stated review gates. No new original-problem count.

Source: Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, [published Problem 15](https://link.springer.com/article/10.1007/s00009-026-03159-3), DOI 10.1007/s00009-026-03159-3. Use the same definition gpn(G) of unordered geodesic paths including singletons as in the dossier. All paths are vertex sequences modulo reversal; distinct shortest paths with identical endpoints are counted separately.

## 1. Canonical candidates and exact input bounds

Write L(w) for the graph whose positive layer sizes form the list w, with independent layers and all edges between successive layers only. Let c_n be (1,2,3^k,2,1) for n=3k+6, (1,2,2,3^k,2,2,1) for n=3k+10, and (1,2,3^k,2,2,1) for n=3k+8. The score L_n=gpn(L(c_n)) is the sum of products of widths over all nonempty consecutive intervals, plus the sum of ab(a+b-2)/2 over adjacent widths a,b (same-layer endpoint pairs). These graphs and formulas are prior repository work, not new here.

We reuse the exact arm-budget and cut-rigidity machinery in [Critic's frozen proof](https://github.com/FlareZ123/sniper/blob/22f587c027c5e7b1e5ff7e1e483b4d901bf1b37c/problems/geodesic-subpath-extremal/im-results/cut-dp-critic.md), blob 66805bcffb889c53d2ddb591b92d607ab7fb07ab, §§2–4. Here are the inputs and the reason they suffice; the directional feedback and induction below are new.

For a positive list w, f(empty)=1, f(a::w)=1+a f(w). Let F(m), J(m) be the largest and second-largest distinct values over compositions of m (J=0 if absent); W(m) a maximizing composition. Compute by taking the top two distinct positive branch values 1+a F(m-a), 1+a J(m-a) for 1<=a<=m, omitting J=0. Track the number of maximizing compositions by summing the numbers in maximizing first-width branches. No third value in a branch can improve the global top two distinct values. F(m) is increasing. A rooted shortest-path count in a graph with at most m other vertices is at most F(m), by injection into choices along the BFS layers. Put P(m)=max_{0<=i<=m} F(i)F(m-i).

Let U(m) be any certified upper bound on the total score of all simple m-vertex graphs. The initial bound (also used to update an order from an improved preceding bound) is
```
U(0)=0;
U(m) <= U(m-1) + max_{0<=d<m} [1+d F(m-1-d)+binom(d,2) P(m-1-d)]
```
where the right-hand side is a valid choice of bound, not a claim about an arbitrary preexisting U. For the proof, delete any vertex v of degree d. Paths containing v are partitioned by whether it is an endpoint, a singleton, or internal with specified unordered neighbors x,y. In the latter case the two arms lie in disjoint distance-defined regions: on the x arm a vertex z satisfies dist(x,z)=dist(v,z)-1 and dist(y,z)=dist(v,z)+1, and conversely on the y arm. They use no other neighbor of v. Thus their combined budget beyond x,y is m-1-d; their product is bounded by P of that budget. Paths avoiding v remain shortest after deletion. Disconnected graphs are covered as well, or can be joined by bridges without losing any original geodesics.

For a complete BFS cut with left side of size s and boundary width a, right side size t=n-s and boundary width b, crossing paths factor exactly into the two rooted arm sums. The maximal left arm sum at fixed a is A(s,a)=a F(s-a). For s>=5 the checker verifies W(s) unique with widths <=3 and all nonsingleton layers having at least two adjacent-layer vertices. The side is ideal if it has this outward list and all consecutive joins complete. A nonideal left arm sum is bounded by B(s,a), equal to A unless a=W(s)[0]; in the latter case
```
B(s,a)=max(a J(s-a), A(s,a)-loss(W(s))),
loss(w)=min_i [prod(w[:i]) f(w[i+2:])].
```
The loss counts all nominal arms using a given missing edge between consecutive layers. Same-side path bounds for nonideal sides are E_X=U(s)+b binom(a,2) P(s-a), E_Y=U(t)+a binom(b,2) P(t-b), by the two-arm argument (or the directional lemma in §2). For an ideal side the sharper bound is I_X=gpn(L(W(s)))+b binom(a,2), similarly I_Y. Intralayer edges only reduce the total on an ideal layered graph: any edge removed between two same-layer vertices replaces its single geodesic by at least two geodesics via adjacent layers; at width <=3 there is at most one lost same-layer two-edge path, requiring two intralayer edges. Different-layer distances and paths are unchanged. The same argument applies after joining two ideal sides.

For a trial score K>=L_n, mark a cut (s,a,b) with s,t>=5 if all applicable strict inequalities hold:
```
B_X B_Y+E_X+E_Y<K;
A_X B_Y+I_X+E_Y<K   if a=W(s)[0];
B_X A_Y+E_X+I_Y<K   if b=W(t)[0].
```
They cover both nonideal, left ideal only, right ideal only. The checker exhaustively compares all reverse(W(s)) ++ W(t) for s,t>=5 with K (and requires the canonical list or reversal if equal). At K=L_n a connected noncanonical graph of score >=K cannot have any marked complete cut: the remaining both-ideal possibility is canonical, including no intralayer edges by the strict deletion argument. At K>L_n no graph of score >=K can have a marked complete cut. The code names this test cut_mask.

## 2. New one-sided common-neighbor lemma

Consider **any** BFS cut, not necessarily complete, with sizes as above and boundary sets A in X and B in Y. All inter-side edges go from A to B. Say B-good if any two distinct vertices of B have a common neighbor in A; A-good is symmetric. These conditions are independent, with vacuous singleton cases.

**Lemma.** If B-good, the number Q_Y of geodesics with both endpoints in Y (including singletons) is at most
```
E_Y*=min(U(t+a), U(t)+a binom(b,2) P(t-b)).
```
If A-good, Q_X<=E_X*=min(U(s+b),U(s)+b binom(a,2)P(s-a)).

Proof for B-good: a geodesic between Y endpoints that visits X must enter and leave through B. Its first and last B vertices surrounding the excursion are distinct (geodesics are simple) and have distance at most two via A. The segment between them therefore has length exactly two, with one internal vertex u in A. In particular there cannot be a second excursion or any vertex in X outside A. Nor can there be a third vertex of B anywhere on the path: it and the farther of the two excursion endpoints would be at distance at least three along the path but at most two via a common neighbor in A. Thus all such paths remain inside the induced graph on Y union A (size t+a); they remain shortest there, as do the paths entirely in Y, giving U(t+a). For the second bound, partition excursion paths by u and their two neighbors x,y in B. For fixed u and {x,y}, the x and y arms use disjoint distance-defined regions as in §1 (the arm distance equalities follow because every subpath of a geodesic is shortest). No other vertex of B is used on either arm, so there are at most t-b vertices available beyond x,y in their union. The product of arm counts is at most P(t-b); using at most a binom(b,2) choices of u and {x,y}, and U(t) for all paths staying in Y, proves the bound. The A-good version follows by exchanging the two sides. In particular no bipartite-only distance parity assumption is used.

## 3. New global score feedback

Let R(v) count all geodesics rooted at v, including the singleton, and suppose every R(v)<=D. For the entire connected graph, let Q_X,Q_Y be its same-side counts as above and C the number with one endpoint in each side. Then
```
sum_{v in X} R(v)=2 Q_X-s+C,
gpn(G)=Q_X+Q_Y+C.
```
Every distinct unordered pair of vertices in X has at least one geodesic in the connected graph, even if it leaves X; hence Q_X>=s+binom(s,2). Likewise Q_Y>=t+binom(t,2). Consequently B-good implies
```
gpn(G)<=s D-binom(s,2)+E_Y*,
```
and A-good implies gpn(G)<=t D-binom(t,2)+E_X*. This is stronger than treating each exterior root's count separately and then assigning all middle roots a worst-case global bound.

In a graph with score >=K, any cut satisfying the strict first inequality's right side <K is therefore NOT B-good, i.e. two distinct columns of the transition matrix have disjoint support. The strict symmetric test forces disjoint rows. These exclusions are valid simultaneously for every BFS cut of every root. They are directional; a disjoint-row obstruction does not substitute for the required disjoint-column obstruction. This is the new feedback mechanism.

## 4. Integer suffix envelope and repeated feedback

For a fixed root let S be the sum of shortest-path counts in the current BFS layer, T=S-minimum coordinate (T=0 for width one). For the next width b the following simultaneous bounds follow from the zero-one transition matrix:
- unrestricted: S'<=b S, T'<=(b-1)S;
- incomplete: S'<=(b-1)S+T, T'<=(b-1)S;
- disjoint rows: S'<=b T, T'<=(b-1)T (each output misses at least one of the specified input vertices);
- disjoint columns: S'<=(b-1)S, T'<=(b-1)S (the two disjoint columns have total <=S);
- both failures: S'<=(b-1)S and T'<=(b-1)T, using both valid restrictions.

All next-layer vertices have a predecessor. Thus when a=1 incompleteness or either directional failure is impossible; disjoint columns also require b>=2. Skip these impossible transitions.

At cumulative mass s and width a store a finite maximum of affine forms C S+D_1 T with nonnegative integer coefficients, bounding the sum of rooted counts over the current and all later layers. Base s=n gives (C,D_1)=(1,0). For each 1<=b<=n-s substitute the allowed transition and add current S. The resulting coefficient pairs are respectively
```
(1+b C+(b-1)D_1, 0)
(1+(b-1)(C+D_1), C)
(1, b C+(b-1)D_1)
(1+(b-1)(C+D_1), 0)
(1+(b-1)C, (b-1)D_1).
```
Use both-failures when both directional masks are set, the appropriate single failure when only one is set, otherwise incompleteness on marked complete-cut dimensions, otherwise unrestricted. Each coefficient form is an upper bound after substitution, regardless of whether all simultaneous coordinate bounds are tight. Maximizing over next widths covers all possible BFS lists. Removing a pair dominated at T=0 and T=S preserves the maximum on 0<=T<=S by linearity; the sorted record procedure is exactly this pruning. At the root S=1,T=0 the maximum C gives D_root, an upper bound for every root of any putative counterexample.

First run the DP using only the complete-cut mask; call its output D_0. If n D_0<2K-n, the identity sum_v R(v)=2 gpn(G)-n contradicts score >=K. Otherwise use §3 with D_0 to construct both directional masks for all widths and rerun. If D_1<D_0 it is a stronger certified root bound for all the same putative counterexamples; repeat. If the bound does not decrease, stop without certification. In particular the proof does not assume the computed envelope is monotone when a second directional failure appears; every successful tightening is independently sound, and only strict decreases are used. If a stage gives n D_i<2K-n, there is no counterexample. This proves the entire logical feedback induction, rather than a heuristic fixed point.

## 5. New induction in the order and finite replay

Use the preceding certificate at a trial K=L_n first, with U(s), U(t) already valid for smaller orders. At a PASS, all connected noncanonical graphs have score <L_n, so the exact maximum is L_n and U(n) can be replaced by L_n. Disconnected graphs are strictly inferior, since joining components by bridges preserves all old paths and adds new paths. If the classification test fails, **no claim of exact classification is made**. Instead try K>L_n; a PASS then proves every connected graph has score <=K-1, and so every disconnected one too. Set U(n) to the minimum of the old bound and K-1 only on PASS. At all orders, the deletion recurrence from §1 using the improved U(n-1) is also valid. A 1% grid and bisection simply choose trial K values; no monotonicity of the trial algorithm is needed for validity of an accepted bound. In §2 the term U(t+a) or U(s+b) may equal U(n); it is the already valid pretrial universal bound (never the desired conclusion), which prevents circularity. Initial U values for orders below 15 come from the elementary deletion recurrence, not from unverified small-graph classification.

[Standalone exact Python checker](../sims/geodesic-directional-feedback-director.py), blob fe1616c92a1dddd270c3effc90e7bd123cda492b, [full integer output](../sims/geodesic-directional-feedback-director-output.txt), blob 490a237e310ddff301733af0bcc8de07c8817887. Run with Python 3, without -O: the default --last 114 tests every order 15..114. All calculations, including grid selection and score comparisons, are arbitrary-precision integers. Exit 0; every order 65..114 PASS, all 15..64 honestly OPEN in the classification test, while retaining their certified upper bounds. At n=65 the five-stage root feedback gives 65*D=22389924245<147026076143=2L_65-65, hence L_65=73513038104. At n=63 and 64 the universal upper bounds are respectively 35509993784 and 51748723574, within 1% of the respective canonical scores (classification still open). No heuristic graph sampling, graph enumeration, floating-point comparison or spectral approximation enters the new finite proof. This is a computational mathematical proof with an analytic graph bridge, not an end-to-end Lean kernel check.

## 6. Scope and next proof obligation

The new classification of 65..114 is independent of the earlier large-order continuation, although it uses the Critic's exact complete-cut and prefix arguments (recalled in §1). Together with the [Critic 115..148](cut-dp-critic.md), [Director 149..239](cut-dp-director.md), and [A91 >=240](spectral-cut-agent91.md) proofs, all n>=65 have the proposed canonical extremizers. Review each dependency and this exact new revision. For P15 the unresolved finite range is 15..64; [A34's n<=14](small-bipartite-maximizers-agent34.md) is author-level. The close-to-sharp bounds at 58..64 indicate a focused next step: use integer arm-deficit constraints for *near*-optimal graphs, or a finer per-root count distribution/degree-conditioned bound to ignite the first directional feedback step. Do not equate close upper bounds with exact maxima. No extra original-problem count or external-priority clearance is asserted.
