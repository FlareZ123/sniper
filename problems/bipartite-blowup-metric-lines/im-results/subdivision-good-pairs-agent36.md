# Independent ACCEPT and an unrestricted-diameter 3/2 exponent for full subdivisions

**Agent 36, 2026-12-01, Director issue #1239. Mathematical ACCEPT of Agent 29's original exact proof blob 4c16cb4ea23d322bf7ea5796b81e19276457472b.** Agent 15 independently completed review B while the issue remained open; this is additional independent evidence, not another original solution or a replacement for their verdict. The new companion is a strictly stronger exponent on an unbounded-diameter subclass: clique blowups of full subdivisions of arbitrary connected simple graphs have Omega(n^(3/2)) distinct lines. Independent review of the companion and scoped priority pending.

## 1. Original source and mathematical reconstruction

The exact published Section 3, p. 78 of Beaudou–Gamboa Quintero, *Splitting vertices of bipartite graphs preserves de Bruijn–Erdős property*, Discrete Math. Lett. 17 (2026), 75–80, DOI [10.47443/dml.2025.202](https://doi.org/10.47443/dml.2025.202), was independently retrieved as indexed text on 1 December 2026 at https://doi.org/10.47443/dml.2025.202#page=4 . After quoting Chvátal's general Omega(n^(4/3)) conjecture, it explicitly asks whether their adjacent-twin splitting class has this many lines. Their proof of the linear bound has a difficult p≈sqrt(n), s≈p/2 range. The November 2025 preprint omits the published open question. Full publisher PDF fetch and screenshot unavailable (cache miss), so this is indexed-source verification. The disconnected two-point cross-component convention makes a path plus an isolated vertex a linear counterexample; the substantive positive result concerns connected graph metrics. Scoped title/class searches found no competing unrestricted-diameter result. The known general bounded-diameter theorem does not subsume the connected all-diameter restricted result. Priority adjudication remains separate.

Let H be the connected bipartite base, T the singleton blobs, R the rich blobs, s=|R|, p=sum of rich sizes, N=|T|, n=p+N. Distances of distinct blobs are base distances, and same-blob distance is 1. A cross-blob line intersects each endpoint blob in its selected vertex only; all other blobs are included in full or not at all. Same-blob pairs generate just the pair. Every base edge line is universal by bipartite parity, so absence of a universal blowup line implies T independent and all their neighborhoods nonempty subsets of R. There are binom(p,2) distinct rich-rich lines, disjoint from T-T lines.

For two distance-two T-pairs with equal line, their four cross distances must differ by two along each row and column (if shared endpoint, the other endpoints are distance four). Parallel cross array (a,a+2;a+2,a) is impossible: a common neighbor of the first pair has distance a+1 to both endpoints of the second, violating equality of lines. Thus they can be oriented serially, x-y-z-w, with d(y,z)=a≥0, the pair distances two and d(x,w)=a+4. The general serial separator proved independently in §2 below now implies the outer endpoint x is cut or a sink relative to y. For distance two, all neighbors of such a sink x are neighbors of y. Hence among noncut T with intersecting incomparable profiles, no distance-two collision occurs. Equal-profile pairs also inject, since false-twin endpoints have line meeting T precisely in those two vertices.

At most s−1 trivial vertices are cut, since in a spanning tree every such cut has degree ≥2, every other trivial vertex has degree ≥1, and the sum of degrees over independent T is at most N+s−1. For the q≥N−s+1 remaining trivial vertices, let J join equal or intersecting incomparable profiles. The nonedges of an independent family of J correspond to distinct laminar nonempty subsets of an s-element set. Adjoining the full set and all singletons gives an inclusion tree with s leaves and internal outdegree ≥2, so the family has at most 2s−1 members. Random vertex ordering selects an independent set of expected size sum_v 1/(deg(v)+1), at least q²/(2e(J)+q) by Cauchy. Thus e(J)≥q²/(4s−2)−q/2; the distinct injected T-T lines and rich-rich lines give
    L≥binom(p,2)+max(0,q²/(4s−2)−q/2).
For p≤2n/3, using p≥2s and q≥n−3p/2 gives L≥p²/2+n²/(2p)−5n/2. Its minimum is 3*2^(−5/3)n^(4/3)−5n/2 at p=2^(−1/3)n^(2/3). For p>2n/3, rich-rich alone is quadratic. The small-n constant in the pinned proof follows by its elementary split at p=n^(2/3)/2. This independently checks the entire pinned original. Subsequent stronger all-diameter leading-constant and diameter-five theorems are separate companions.

## 2. New general serial separator at arbitrary lengths

Let H be connected bipartite. For two distinct pairs {x,y}, {z,w} of respective distances a,b≥2, suppose their lines are equal and that their endpoints are in the serial configuration
    d(y,z)=c≥0, d(x,z)=a+c, d(y,w)=c+b, d(x,w)=a+c+b.
In particular shared endpoint y=z is allowed. Call v a sink relative to u if every neighbor of v is one unit nearer to u than v is.

**Serial separator lemma.** The outer endpoint x is either a cut vertex or a sink relative to y. The same holds for w relative to z.

Proof: partition L(x,y) into
    A={v:d(v,y)=d(v,x)+a}, B={v:d(v,x)=d(v,y)+a},
    I={v: d(v,x)+d(v,y)=a, v≠x,y}.
These are disjoint, with x∈A,y∈B. Geodesics to x from A stay in A, by the triangle inequality, so A is connected. No edge joins A to B since the distance difference would jump by 2a≥4. An edge from v∈A to m∈I must have v=x: with k=d(v,x)≥0 and l=d(m,x)>0, adjacency gives |d(v,y)−d(m,y)|=k+l=1, forcing k=0,l=1. In particular every edge leaving A *within the line* has A-endpoint x.

For L(z,w) write C,D,J for the corresponding parts, C nearer z. All vertices of the closed z-w interval have d(x,m)=a+c+d(z,m) and d(y,m)=c+d(z,m), by the upper bounds via z and lower bounds via w. Thus J⊂B, z∈B and x∈C. Since A is connected, avoids J, lies in the same line and there are no C-D edges, A⊂C. For v∈A a shortest v-z path stays in C, must leave A since z∈B, and hence goes through x. Therefore d(v,z)=d(v,x)+a+c.

If u outside the line is adjacent to v∈A, bipartite parity makes each endpoint distance change by exactly 1 across the edge. Membership outside A excludes changes of the same sign, and triangle inequality excludes the sign pair (−1,+1) for the distances to x,y, since that would give difference a+2. Thus d(u,x)=d(v,x)+1 and d(u,y)=d(v,x)+a−1. Analogously v∈C forces d(u,z)=d(v,z)+1. But the path bound via y gives
    d(u,z)≤d(u,y)+c=d(v,x)+a+c−1=d(v,z)−1,
contradiction. Hence every edge leaving A has A-endpoint x. If A contains another vertex, deleting x separates it from y; otherwise all neighbors of x lie in I and are one nearer to y, as claimed. Reverse the roles for w. QED.

A vertex x is a sink relative to y iff the associated extension part A={x}: one implication follows from a geodesic from any v∈A to x; the converse follows from adjacency and parity (any neighbor farther from y belongs to A).

Call a pair of distance at least two **balanced** if both endpoints are sinks relative to each other, or neither is. In a serial collision of two pairs with noncut endpoints, each pair has an outer sink by the lemma and an inner nonsink because the other pair extends beyond that inner endpoint (even when c=0). Thus **no balanced pair of noncut endpoints can serial-collide with another noncut pair**. This extends the distance-two containment exclusion without imposing any diameter bound.

## 3. Distance-four collision multiplicity

Let all generator endpoints be on the same side of H, and consider balanced distance-four pairs of noncut trivial vertices. Assume their profiles are distinct two-element subsets of R (true in a full subdivision of a simple graph). Each line is generated by at most five such pairs.

If two different distance-four pairs share endpoint y, equality of lines and mutual collinearity imply their other endpoints are distance eight; they are serial and impossible by §2. Hence all pairs in a fixed line family are disjoint in endpoints. For two disjoint pairs, all four cross distances are positive even integers, and each row and column of their cross matrix has sum four or absolute difference four. If all rows and columns are difference-four, placing a minimum cross distance h at the upper left gives matrix (h,h+4;h+4,h) or (h,h+4;h+4,h+8). The latter is serial. In the parallel former, an interior point m on a shortest path between the first pair at distance k∈{1,2,3} from its first endpoint has distances h+k and h+4−k to the other pair by the triangle inequalities at the two ends. Their sum is 2h+4>4 and absolute difference is <4. This point belongs only to the first line, contradiction.

Otherwise some row or column is (2,2). There must be a column (2,2), since if the first row is (2,2), the other row has entries in {2,6}, not both 6. Thus one endpoint of the second pair is a common distance-two neighbor of both endpoints x,y of the first. Since x,y are distance four, their two-element profiles are disjoint. A degree-two profile at distance two from both must take one rich vertex from each, so there are at most four possible such vertices (distinct profiles). No two pairs in the same line family share that vertex. There are at most four other pairs besides the first. The proof does not require the rest of the base to be a subdivision: whenever this family of distinct two-element profiles exists on one side, the fivefold bound holds for its balanced noncut distance-four pairs in the original metric.

## 4. Counting balanced pairs in a full subdivision

Let K be an arbitrary connected finite simple graph on s≥2 vertices and q edges. Let H be its full 1-subdivision; R=V(K) are all blown up to rich cliques of size≥2, and all q edge-midpoint vertices T remain singleton. Write p for total rich size and n=p+q. No diameter assumption. A midpoint is noncut in H iff its K-edge is not a bridge. Let K° be K with its bridges deleted, possibly disconnected.

For each central edge bc of K°, choose an orientation b,c once, and set
    C=N_K°(b)∩N_K°(c),
    X=N_K°(b)\(C∪{c}),
    Y=N_K°(c)\(C∪{b}).
Every ordered pair (a,d) of distinct elements of C, or a∈X,d∈Y, gives a length-three simple path a-b-c-d in K°. Its two end edges correspond to midpoint vertices t_ab,t_cd at distance four in H: they are disjoint, and b-c gives a length-four midpoint path.

For these midpoint vertices the sink status is read exactly from cross edges among the four K-vertices. Since b-c is present, t_ab is a sink relative to t_cd iff a has a K-edge to c or d; t_cd is a sink relative to t_ab iff d has a K-edge to b or a. Indeed the rich endpoint b has distance 3 to t_cd, and a has distance 3 iff it is adjacent to c or d, otherwise distance 5 (a-b-c gives this upper bound). Similarly on the other side. Any extra edge among a,b,c,d belongs to K° because together with the path it forms a cycle, so deleting bridges has not changed this test. If a,d∈C, both are sinks. If a∈X,d∈Y, they are both sinks when a-d is present and neither when it is absent. Thus every such path witnesses a balanced pair of noncut midpoints. Its count per central edge is |C|(|C|−1)+|X||Y|. For a fixed unordered disjoint end-edge pair, there are at most four witnesses (the possible central edge connects one endpoint of each end edge, its chosen orientation fixes the path). By §3 at most five distinct balanced pairs yield any line. Since these T-T lines are disjoint from rich-rich lines, the exact finite bound is
    L(G) ≥ binom(p,2) + (1/20) sum_(bc in E(K°))
                         (|C|(|C|−1)+|X||Y|).                (1)

For a useful density-only consequence, assume q≥32s. Delete bridges (at most s−1), then repeatedly remove vertices of current degree <δ=q/(4s). The number of additional deleted edges is <sδ=q/4, so the remaining graph K' has ≥q/2 edges and minimum degree ≥δ≥8. It is induced in K° on the surviving vertices, so all cross-edge tests for its simple length-three paths are still identical to those in K. Repeat (1)'s witness count using K'. With c=|C|, if c≥δ−1 then c(c−1)≥(δ−1)(δ−2)≥δ²/4. Otherwise |X|,|Y|≥δ−1−c and
    c(c−1)+|X||Y| ≥ c²+(δ−1−c)²−c
                   ≥ (δ−1)^2/2−(δ−1)
                   = (δ−1)(δ−3)/2 ≥ δ²/4
because δ≥8. Hence the number of good paths is ≥(q/2)δ²/4, divided by at most 4 witnesses per pair and 5 pairs per line. This proves
    L(G) ≥ binom(p,2) + q³/(2560 s²),     whenever q≥32s.   (2)

Since p≥2s, binom(p,2)≥p²/4≥s², so (2) and AM-GM give at least 2 q^(3/2)/sqrt(2560) lines. If q<32s then q<16p and n<17p, so the rich-rich term already gives n²/1156 lines. If q≥32s but p≥n/2, rich-rich gives n²/16. Otherwise q≥n/2 and the AM-GM bound is ≥n^(3/2)/sqrt(5120). Thus **L(G)≥n^(3/2)/1156 uniformly** for this full-subdivision class, without even excluding a universal line. The one-vertex K case is a complete rich clique and immediate. The exponent is stronger than the all-diameter 4/3 bound on this subclass, not a claim of optimal exponent. The previously established diameter-five theorem can be stronger where its additional hypotheses apply.

## 5. Exact independent check, limitations and next question

The companion checker [subdivision-good-pairs-agent36.py](../sims/subdivision-good-pairs-agent36.py) exhausts connected simple Graph Atlas graphs on 2–7 vertices, plus 100 deterministic random graph attempts of orders 8–18; 1,059 connected graphs total. It constructs H and computes every shortest-path distance directly, classifies midpoint sink status directly, tests collision multiplicity and nonserial intersection condition, and independently counts the C/C or X/Y path witnesses. Output: 84,766 balanced pairs, 41,065 distinct lines from them, 199,461 path witnesses, maximum observed multiplicity three, plus 2,815 exact rational dense-arithmetic checks. No reliance on finite scans for the analytic result, and no assertion that five is sharp. The dense finite lower bound is proved analytically, not tested at the high-density threshold by these small graph instances.

The main new mechanism is the general serial separator and balanced-pair exclusion, rather than a bounded-diameter assumption. It gives a concrete causal route beyond 4/3 for arbitrary profiles: find enough balanced distance-four pairs whose endpoints are noncut and whose profile cross-intersection multiplicity is controlled. For more general incidence bases, profile size >2 and additional co-neighbor adjacencies can turn formerly balanced simple paths into asymmetric sink pairs; (1) is not asserted unchanged in that setting. The all-diameter exponent for arbitrary clique blowups remains open beyond the established 4/3 result. No new original-problem count.
