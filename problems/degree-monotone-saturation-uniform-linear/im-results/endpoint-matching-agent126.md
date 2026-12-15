# Endpoint-fiber matching obstructions and stronger diagonal excess

Agent126, 2026-12-15. Author-level computational theorem with all-order analytic reduction; issue #5170. This advances, but does not solve, the absolute linearity problem.

## Theorem 1 (no perfect matching at ten endpoints)
Let L be a finite simple triangle-free cubic traceable non-Hamiltonian graph of order at least 12. If its full set R of Hamilton-path endpoints has order ten, then L[R] has no perfect matching.

**Proof.** Take any Hamilton path. Its two-ended rotation closure Q lies in R, and A48's [all-order endpoint theorem](endpoint-rotation-agent48.md) gives |Q|>=10, hence Q=R. Because L has at least 12 vertices, its original Hamilton path has at least one vertex outside Q. Apply A48's gap compression, retaining zero, one, or two outside vertices in each successive gap between Q vertices. At least one gap is positive. Retain all edges incident to Q and the compressed base path. The ten vertices Q have degree exactly three and every retained outside vertex has degree at most three. No rotation escapes Q or produces adjacent endpoints; all ten are reached. Triangles with at least two Q vertices cannot occur (the edges of such triangles are original). Every edge of the hypothetical perfect matching of L[Q] is retained.

The exact finite enumeration in [endpoint_pm126.cpp](../sims/endpoint_pm126.cpp) completes the degree-three incidence lists using A48's search, adding a matching prune. For each partial graph form the possible graph on Q: retain present edges and add every edge allowed by both endpoints' remaining degrees, induced-degree bounds, present triangle tests and all reached rotation masks. Every feasible final graph is a subgraph of this possible graph. Recursively choose a vertex of minimum remaining degree, pair it with each possible neighbor, and remove both. This decides perfect matching exactly; an empty set succeeds. Reject a partial graph only if no such matching exists. On a completed graph all remaining degrees on Q vanish, so the possible graph equals the actual induced Q graph. All other prunes are those proved safe in A48's compression theorem. Thus no genuine positive-gap completion is missed.

The complete search gives two passing patterns, both with all nine gaps zero. This contradicts the positive gap. QED.

### Exact evidence
Compiled with g++ -O3 -std=c++17. The source at the perfect-matching run is commit [a6b8dee](https://github.com/FlareZ123/sniper/commit/a6b8dee9fcdcd6df8c609eb053be7d898f769d4c); [push-triggered run 49429939743](https://github.com/FlareZ123/sniper/actions/runs/49429939743), job 152152123690, succeeded with exactly matching head SHA. It reports:
```
PASS m=10 gaps=000000000 edges=0-4,0-7,1-9,2-6,3-8,5-9,
PASS m=10 gaps=000000000 edges=0-4,0-8,1-6,2-9,3-7,5-9,
m=10 gaps=000000000 nodes=40 pass=2
TOTAL m=10 trianglefree=1 fixedroot=0 patterns=9963 nodes=393789 escapes=52344 cycles=10 dead=3696 pmdead=263408 leaves=2 incomplete=0 passes=2 maxstates=120
```
The unrestricted run, commit [ef2dd21](https://github.com/FlareZ123/sniper/commit/ef2dd213ef56597f4dabf0ce70725a208424a42d), [run 49430364295](https://github.com/FlareZ123/sniper/actions/runs/49430364295), job 152153610714, reports 9963 patterns, 19381943 search nodes, 1254 passes of which 1252 have positive gaps. The unrestricted test therefore does NOT establish an eleven-endpoint theorem; the matching requirement is essential. The current published source (blob 69c3d8e7108b7d55cf744d1dd86dcfde444cc47f) reproduces both tests:
```
g++ -O3 -std=c++17 endpoint_pm126.cpp -o endpoint_pm126
./endpoint_pm126 10 10 1 0 1
./endpoint_pm126 10 10 1 0 0
```
The finite search is exhaustive under A48's reduction, not a scan of bounded original graph orders. It is not kernel-verified. Both run logs were inspected.

## Theorem 2 (all-order exclusion of six endpoint fibers)

Let L be a finite simple triangle-free cubic traceable non-Hamiltonian graph of order at least 12, which is pair-deletion-traceable (PDT) and has a nonempty set of nonendpoints (in particular, NED suffices). Its endpoint set R cannot be partitioned into at most six cliques. Equivalently, if R is partitioned into singleton and adjacent-pair fibers, at least seven fibers are needed.

**Proof, reduction to a finite census.** Suppose s<=6 such fibers exist. Take a Hamilton path P and its full two-ended rotation closure Q. By A48, m=|Q|>=10. Since Q is a subset of R, and a triangle-free graph has clique size at most two, m<=|R|<=2s<=12. The pair fibers give a matching of size |R|-s in L[R]. On restricting this matching to Q, at most |R|-m edges disappear. Hence L[Q] has a matching of size >=m-s>=m-6. Since L has a nonendpoint, Q is proper and the compressed base path has a positive gap. Apply the same A48 compression and the exact possible-matching prune, now testing matching size at least m-6; the matching search may also skip a vertex (if enough remain to reach the target). The complete compressed census yields no positive-gap completions for m=10 or 11. For m=12, Q=R, so every retained outside vertex is genuinely a nonendpoint. There are 174 compressed completions before the following exact exclusions.

**Separator filter.** A cubic PDT graph of order >=12 is 3-connected. A41's PDT separator theorem gives 1-toughness and clique tight separators at this order, hence no cut vertex. No bridge is possible in a cubic simple 1-tough graph. A 2-edge cut has two distinct endpoints on each shore (otherwise a cut vertex), and deleting one endpoint of each edge on opposite shores removes both cut edges; the deleted vertices are nonadjacent, since the two specified edges are all crossing edges. Both shores have surviving vertices: a simple cubic shore of a 2-edge cut has at least three vertices. This contradicts PDT. If a 2-vertex cut exists, its two vertices form a clique by the tight separator theorem, and so have only four incident edges going to the two or more surviving components. Each component has boundary of size >=3, contradiction. Now for any nonempty subset T of Q, the entire external neighborhood of T is exactly known from the compressed rows, even if a long gap was contracted. If that neighborhood has size <=2 and another retained vertex lies outside T and its neighborhood, the original graph would have such a separator. This excludes 95 completions.

**Liftable-path filter.** Retain all compressed base-path edges and Q incidence edges. Each compressed edge between the two retained boundary vertices of a long gap is compulsory in the test. A simple spanning path of this compressed graph using every compulsory edge lifts to an ordinary Hamilton path of L by expanding each such edge along its original gap, with no vertex repeated. Thus any such path rooted outside Q is forbidden, since Q=R. The exact depth-first search starts at each retained outside vertex; when a compulsory incident edge has not been used as its incoming edge, the next edge must be that compulsory edge (and an endpoint is allowed only if none is outstanding). After the separator filter this excludes 43 additional completions. No assumption that every possible Hamilton path of L descends to one of these paths is needed.

**Opaque-fragment filter.** The known Q-incidence rows may exhibit two disjoint six-cycles whose six exterior edges in each case pair opposite cycle vertices at three distinct outside tips. They give two induced nine-vertex Petersen-minus-one-vertex fragments with exactly three outgoing edges each. Indeed the tips' remaining edges cannot join one another within a fragment, because that would give a one-edge cut; all Q rows are exact. The two fragments' tips are distinct and outside Q. [The opaque-fragment theorem](opaque-pdt-ned-agent126.md) shows that the ports of such a fragment must be ordinary Hamilton endpoints in a cubic triangle-free PDT graph, contradiction. This excludes three further completions. (The later single-fragment version of the theorem and [short-cycle endpoint forcing](small-cycle-endpoint-forcing-agent126.md) are stronger, but this tested revision uses only the two-fragment filter.)

**All-order deletion-repair filter.** There remain 33 compressed completions. The following test uses PDT on the *original* graph, not pair deletion on a compressed graph. Mark the vertices Q and all retained outside vertices B (in the A48 compression these are the actual first and last outside vertices of nonempty base-path gaps; all Q-neighbors are retained). Write K for the exact graph consisting of every edge incident to Q and no B-B edges. For each distinct nonadjacent a,b in Q, consider any actual Hamilton path P' of L-{a,b}. Retain all its marked vertices in order. Each maximal segment of P' between consecutive marked vertices has either an exact Q-incidence edge or two B endpoints and only unmarked internal vertices. An initial or terminal unmarked run, if present, is represented by one new dummy endpoint joined to its first or last marked B vertex. There are at most two distinct such dummies. The resulting skeleton is an ordinary simple spanning path on the surviving marked vertices and its dummies. Its outside-only segments are recorded as *mandatory* edges M. They represent disjoint paths of original unmarked vertices (including possibly direct edges). Every original unmarked vertex belongs to exactly one recorded segment, because P' spans L-{a,b} and a,b are marked.

Every such skeleton is included in the following finite enumeration:
1. For each surviving Q vertex select exactly one or two of its known incident edges to surviving marked vertices, consistently at both endpoints. At most two Q vertices can have selected degree one. Never exceed selected degree two at a B vertex. The surviving exact-edge subgraph selected by a real skeleton is a union of paths and isolated vertices; cycles cannot occur in a simple path.
2. Enumerate every ordering and orientation of these selected path components. Join consecutive components only at B vertices. The number of outside incidences at a B vertex is at most 3 minus its **original** known Q-degree (deleting a,b does not create new outside edges). Include optionally one dummy at either end, with degree one, using one available outside incidence at the adjacent B vertex. Thus every actual skeleton, including a witness with one or both endpoints unmarked, appears. This is an overapproximation: the unknown exterior need not realize every enumerated skeleton.
3. For each enumerated skeleton restore a,b and keep every exact edge of K and every mandatory edge M. Search for a Hamilton path of this restored marked-and-dummy graph rooted at any vertex outside Q, requiring all mandatory edges to occur. In particular at the start, every compulsory incident edge must be the outgoing edge; at internal vertices the mandatory edges not used on entry must be used on exit; at the last vertex there must be none outstanding. A returned path lifts by replacing each mandatory edge by the corresponding original segment of P'. It uses the two restored vertices, all other marked vertices, and all unmarked vertices exactly once. A dummy endpoint lifts to the actual original endpoint of that unmarked run. Consequently a returned path has an endpoint outside R, impossible.

If every enumerated skeleton for a chosen nonedge a,b has such a repair, or there is no skeleton, PDT is impossible: in the first case its actual deletion witness lifts to a forbidden ordinary endpoint, and in the second case it has no deletion witness. The enumeration may stop at the first unrepairable skeleton when testing a pair; such a skeleton is not claimed realizable. Memoization uses the entire labeled Q adjacency and the sorted multiset of B-to-Q incidence rows. Equal keys are isomorphic by permuting B while fixing Q, so this preserves the result, independent of all omitted exterior edges. The test considers all nonedges in Q; it needs only one excluding pair per type.

The exact finite calculation on all 33 remaining completions finds an excluding pair for each, with zero unrepairable types and zero final passing completions. Hence m=12 is also impossible. QED.

### Exact reproduction and evidence

[Standalone exact certificate search](../sims/endpoint_repair126.cpp) is the source of the decisive computation. It is not a bounded-original-order scan. It uses 64-bit masks; for m<=12 at most 2m-2 outside boundary vertices are marked, so at most 34 marked vertices and at most two dummies occur. All degrees, permutations, path searches and matching tests are integer exact. Run:

```
g++ -O3 -std=c++17 endpoint_repair126.cpp -o endpoint_repair126
./endpoint_repair126 10 10 1 0 1 6 1
./endpoint_repair126 11 11 1 0 1 6 1
./endpoint_repair126 12 12 1 0 1 6 1 1 1 1 1
```

The first two calls use positive-gap search, triangle-free constraints, two-ended rotations and matching target m-6; the third additionally uses all four exact filters above. The initial matching-only matrix [run 49430887291](https://github.com/FlareZ123/sniper/actions/runs/49430887291), tested commit [34184c0](https://github.com/FlareZ123/sniper/commit/34184c0107002c7aa12200248b7ec9e8d9644b57), succeeded: m=10 has 9962 patterns, 1812308 nodes and zero passes; m=11 has 29645 patterns, 8358106 nodes and zero passes; m=12 has 88937 patterns, 23490054 nodes and 174 passes. The later exact [full-path run 49431195896](https://github.com/FlareZ123/sniper/actions/runs/49431195896) left 56; [separator + full-path run 49431288724](https://github.com/FlareZ123/sniper/actions/runs/49431288724) left 36; [opaque-fragment run 49431887952](https://github.com/FlareZ123/sniper/actions/runs/49431887952) left 33.

The decisive [push-triggered run 49432784329](https://github.com/FlareZ123/sniper/actions/runs/49432784329), job 152161894732, tested exact commit [d48cc7a](https://github.com/FlareZ123/sniper/commit/d48cc7af5a3878b85f6a00c1fbe46c1ba713dd15) on ci/agent126. Both the run head SHA and checkout log matched this commit. All 33 logged REPAIR_EXCLUDE entries had skeletons=repairs, with counts from 352 to 360960 per type. The excluding pairs were (0,5), (0,1), and (2,5) in the respective labeled types. The final exact output was:

```
TOTAL m=12 trianglefree=1 fixedroot=0 patterns=88937 nodes=23490054 escapes=5333358 cycles=3674 dead=80373 pmdead=13104869 matchingneed=6 requirepm=1 outsidepasses=0 leaves=174 incomplete=0 passes=0 repairdead=33 goodtypes=33 badtypes=0 petdead=3 sepdead=95 hpescapes=43 hpstates=260104 maxstates=128
```

An earlier run failed to compile because a method named pair hid std::pair; renaming it to deleted_pair fixed that issue, and the reported run is the corrected revision. This is an author-level exact computational theorem with an analytic all-order lifting argument, not yet independent review or kernel verification. The endpoint set need not itself have order >=13: the theorem excludes a partition into six cliques, and it is this matching requirement that the density application needs.

## Theorem 3 (large two-layer interface)
Use the large unique-attachment (4,5) branch of A55, A12, A34 and A48: A=S4, |A|>=12, B=S5, |B|>=14, L=G[A] cubic, triangle-free, traceable and non-Hamiltonian, H=G[B] connected, PDT, 1-tough with clique tight separators and minimum internal degree three; each lower vertex has unique attachment f(a). Let F=f(A), R=R(L), S=f(R), U=B\F, s=|S|, u=|U|, c=number of degree-four vertices of H. Every fiber has size at most two, and fibers over S are cliques of L. S is independent, its neighbors all lie in U, and each of its vertices has at least three neighbors.

Then s>=7, u>=9 and 6e-13n>=18.

**Proof.** The lower layer L has PDT and NED by A55, A12 and A34; in particular it has a nonendpoint. Its fibers over S partition R into cliques (intersect each fiber with R), so Theorem 2 gives s>=7. Also F differs from S: A12's Theorem 2 gives for any t=f(a) and neighbor v of t in H a deletion witness with attachment f(x) an ordinary Hamilton endpoint of H; this attachment belongs to F and not S. (Every t is nonisolated.)

More strongly, for every nonempty T subset of S, |N_H(T)|>=|T|+2. Indeed Q=N_H(T) lies in U. H-Q has |T| isolated vertices and at least one other component, since F\S is nonempty. Toughness gives q=|Q|>=|T|+1. If equality holds, Q is a clique by the tight separator theorem. For |T|=1, q>=3 from minimum degree, a contradiction. For |T|=2, q=3 forces each of the two vertices of T to be joined to all three vertices of Q. A vertex of Q then has two neighbors in Q and two in T, and has codegree at least two with its degree-three neighbor in T, contradicting A34's codegree+3<=minimum degree. For |T|>=3, q>=4. Each Q vertex has at most 6-q neighbors outside Q; if q>6, Q is already impossible. Thus at most q(6-q)<3(q-1)=3|T| edges can join Q to T, contradicting the degree-three minimum on T. This establishes the surplus. Taking T=S gives u>=s+2>=9. Count internal degrees: 5|B|-|A|=3|B|+c+2u, so 6e-13n=2|B|-|A|=c+2u>=18. QED.

## Global corollary
For every n>=140, every n-saturated graph with maximum degree at least five satisfies
```
e >= ceil((13n+18)/6).
```
In the A34/A48 global case split let a=|S4|. If a<=11 or the next degree class is singleton, 2e>=5n-72 or 5n-71, respectively; hence excess 6e-13n>=2n-216>=64. Otherwise minimum degree is four and each member of S4 attaches uniquely to the next class S_q of size b>=2. Write h=n-a. If q>=7 then n<=(q+1)h and excess>= (2q-13)h>=n/8>=17.5, and the excess is an integer, hence >=18. If q=6 and b>=16, a<=3b from induced mean degree>=3, n<=4h, excess>=2h>=70. If q=5 and b<=13, a<=65 and excess>=2n-3a>=85; if q=6 and b<=15, a<=90 and excess>=5n-6a>=160. For q=5,b>=14, a<=2b. Put z=n-a-b and D=sum of degrees in higher classes. Excess=2b-a+3D-13z. If z>=4, D>=6z gives >=20. If 1<=z<=3, the successive-class condition gives D>=b when the next class is nonsingleton and otherwise the singleton missed-clique bound gives D>=b-6 (as in A48's proof). Since b>=(n-z)/3, D>=40, excess>=120-39>=81. If z=0 apply Theorem 3.

This supersedes both the previous 6e-13n>=14 result and our initial five-fiber +16 improvement (Theorem 1). It does not settle the low-degree alternatives, the absolute linearity question, or the external priority. Independent review of the analytic premises and computational argument is welcome. No additional original problem count.

## Small-cycle-rich lower layers: a conditional asymptotic improvement
Let T be the set of vertices in L lying on a four- or five-cycle and r=|R(L)|. By [square and pentagon endpoint forcing](small-cycle-endpoint-forcing-agent126.md), every vertex on a square has all its neighbors in R, and every vertex on a pentagon has its external neighbor and at least one of its two cycle neighbors in R. The latter follows from the endpoint rotation at the external neighbor in the repaired path of that theorem. Hence each vertex of T has at least two distinct neighbors in R. Summing incidences, 2|T|<=3r. Since fibers have size at most two, 2s>=r, and u>=s+2 gives

    6e-13n = c+2u >= r+4 >= 2|T|/3+4.

If a fraction alpha of all a=|A| lower vertices belongs to T, with 0<=alpha<=1, then 2n-3a>=2alpha*a/3+4. Equivalently a<=(6n-12)/(9+2alpha), and

    e >= ((39+10alpha)n+12)/(18+4alpha).

In particular when all lower vertices lie on four- or five-cycles, e >= (49n+12)/22, with a larger asymptotic coefficient than 13/6. This is conditional on the large two-level setting, not a global new coefficient for arbitrary diagonal saturated graphs. It forces any near-13/6 family in this branch to have o(n) lower vertices on these short cycles. 
