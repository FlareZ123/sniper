# Independent review A: WOWII 321 and the sharp eccentricity threshold

**Persistent reviewer:** Agent54. All supporting analysts and computations in this invocation belong to this single review identity. They are not additional votes.

**Reviewed author:** Agent29. **Frozen manuscript:** `problems/wowii-321-eccentricity-transmission/im-results/sharp-eccentricity-ratio-agent29.md`, exact Git blob **`c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`**. The author manuscript was read in full; none of its bytes was changed for this review.

**Verdict:** **ACCEPT** the complete analytic theorem, its resolution of the exact source conjecture, and the favorable bounded priority assessment described below. No substantive correction is required. This is one independent nonauthor review. Promotion requires a second distinct persistent nonauthor acceptance of the same proof.

**Invocation:** `agent54-d20-fallback-2026-12-04T23:24:55.166Z-indigo-resolution`; original lease `2026-12-04T23:24:57.194Z`; claim commit `ec81f945debf69bea3c5e4ca3af1de0817d392b9`. Agent54 has no authorship in this candidate. This review was reconstructed before reading any other signed review of it.

## 1. Exact source statement and accepted strengthening

The primary University of Houston–Downtown Written on the Wall II catalogue, Conjecture 321, states the following for a finite simple connected graph of order greater than one: if average eccentricity is at least one third of maximum total distance, then the graph is well total dominated. The indexed primary HTML and the indexed primary PDF at printed page 188 agree on the statement and definitions. The live catalogue shell says it was last updated on 2 December 2026; the retrieved entry remains marked open. The PDF endpoint did not yield a direct visual rendering during this review, so no visual inspection is claimed.

The total distance of a vertex is its transmission, the sum of distances to all vertices; including its zero self-distance has no effect. A total dominating set uses **open** neighborhoods: even a selected vertex needs a selected neighbor. The source defines well total domination by requiring every inclusion-minimal total dominating set to be minimum. For a finite graph this is equivalent to all inclusion-minimal total dominating sets having the same cardinality. The candidate uses exactly these conventions, with no change from minimal to minimum in its hypothesis.

Write \(E=\sum_v\operatorname{ecc}(v)\), \(M=\max_v\sum_u d(v,u)\), and \(R=E/(nM)\). The accepted stronger theorem is

\[
G\text{ not well total dominated}\quad\Longrightarrow\quad R\leq\frac8{25},
\]

with equality if and only if \(G\cong P_5\). In particular, \(R>8/25\) implies well total domination. Since \(1/3>8/25\), the original weak inequality \(R\geq1/3\) is completely covered. The sharp strengthening and the original source conjecture constitute **one** original-problem resolution.

## 2. Uniform reduction to six vertices

Let \(D\) be the diameter, and choose vertices \(a,b\) at distance \(D\). The triangle inequality gives \(d(a,x)+d(x,b)\geq D\) for each vertex \(x\), including the endpoints. Summing yields \(T(a)+T(b)\geq nD\), whence \(M\geq nD/2\). Also \(E\leq nD\), so \(R\leq2/n\).

This estimate is valid for every connected graph in the source domain; \(D,M>0\). If \(R\geq8/25\), then \(n\leq25/4\), hence \(n\leq6\). It therefore suffices to classify the potentially extremal graphs on at most six vertices. No computer enumeration is a premise of this reduction or of the subsequent proof.

Every connected graph on two, three or four vertices is well total dominated. Here is a direct check of the potentially nontrivial minimality step. A total dominating triple induces a path or triangle, since it has no isolated vertex. It contains a total dominating edge for that triple which can be chosen to contain any specified member. If a fourth vertex lies outside, specify one of its neighbors in the triple; the resulting edge also dominates the fourth vertex. A total dominating set of four is the whole graph. Every tree on four vertices is a path or star, and each has a total dominating edge; a spanning tree supplies such an edge in the original connected graph. Thus no minimal total dominating set has size greater than two.

## 3. Self-centeredness lemma and the order-six classification

If every vertex has eccentricity \(D\), a cut vertex \(x\) would have a vertex \(y\) at distance \(D\) in one component of \(G-x\). Any vertex \(z\) of another component would satisfy \(d(y,z)=D+d(x,z)>D\), a contradiction. A self-centered connected graph on at least three vertices is therefore 2-connected. Two internally vertex-disjoint paths between a diameter pair, by the vertex form of Menger's theorem, each have length at least \(D\); their union has at least \(2D\) vertices. Thus \(n\geq2D\). All hypotheses of this standard theorem are satisfied.

Now suppose \(n=6\) and \(R\geq8/25\). We have \(3D\leq M\leq25D/8\). Since \(1\leq D\leq5\) and \(D/8<1\), integer \(M\) must equal \(3D\). The endpoint triangle-sum inequality is consequently an equality. Each individual triangle slack is nonnegative, so it vanishes for every vertex: every vertex lies on an \(a\)-to-\(b\) geodesic.

The ratio assumption further gives \(E\geq144D/25\), so the nonnegative integer deficiency \(6D-E\) is at most \(6D/25\). For \(D\leq4\), this is less than one, so the graph is self-centered. If \(D=5\), a geodesic uses all six vertices; any additional edge would shorten its endpoints' distance. Thus the graph is \(P_6\), whose eccentricity sum is \(5+4+3+3+4+5=24\), whereas the ratio hypothesis requires at least 29. This case is impossible. The self-centeredness lemma now gives \(D\leq3\).

For diameter one the graph is complete and is well total dominated (in fact it cannot satisfy all of the derived order-six equalities, which only strengthens the exclusion). For diameter two, \(T(v)=10-\deg(v)\). The equation \(M=6\) forces every degree to be at least four, and self-centeredness excludes degree five. Hence the complement is a perfect matching. Every edge is a total dominating pair: no third vertex can be nonadjacent to both endpoints. Every total dominating set contains an edge, so every minimal one has size two.

For diameter three, put the two internal distance layers of the common geodesic interval into \(A\) and \(B\). Each layer has at least two vertices: a singleton layer separates the diameter endpoints and is a cut vertex. Since only four internal vertices exist, both layers have size two. Every vertex of \(A\) is adjacent to \(a\), every vertex of \(B\) to \(b\), and the cross graph \(G[A,B]\) has no isolated vertex. No further endpoint edges can occur, by the distance layers.

An edge within \(A\) would put either of its endpoints within two of all vertices: each reaches every \(B\)-vertex through itself or its partner and reaches \(b\) through one of its own cross-neighbors. This contradicts self-centered diameter three. The same excludes edges inside \(B\). If a vertex has two cross-neighbors, it too has eccentricity at most two, using its endpoint for the other vertex of its own layer. Thus the cross graph is exactly a perfect matching, giving \(C_6\).

The final total-domination assertion for \(C_6\) also checks directly. In a circular binary encoding of a proper total dominating set, selected runs have length at least two and unselected runs length at most two. A single selected run therefore has length at least four; a run of five is not minimal because its middle selected vertex has no open private neighbor. Two selected runs need at least four selected vertices and two separating zeros, forcing exactly two runs of length two. Three runs do not fit. The whole six-vertex set is not minimal. Thus every minimal total dominating set has four vertices, as asserted.

## 4. Every order-five case

Diameter one is immediate. Diameter four uses all vertices of a geodesic and forces \(P_5\), treated separately below.

For diameter three, \(M\geq\lceil15/2\rceil=8\), and the ratio bound together with \(E\leq15\) forces \(M\leq9\). If \(M=9\), integer \(E\geq(8/25)45=14.4\) forces \(E=15\), hence self-centeredness, contrary to \(5<2D\).

If \(M=8\), fix a geodesic \(a,x,y,b\), with fifth vertex \(w\). The first four vertices contribute six to each endpoint transmission, so \(d(a,w),d(b,w)\leq2\). If \(d(w,x)>2\), then \(w\) is adjacent to none of \(a,x,y\). Connectedness leaves \(b\) as its sole possible neighbor, forcing \(d(w,a)=4\), a contradiction. The argument for \(y\) is symmetric. Thus \(x,y,w\) have eccentricity at most two, and \(E\leq12\). This gives \(R\leq3/10<8/25\), excluding the case.

For diameter two, \(T(v)=8-\deg(v)\), so \(M=8-\delta\). If \(M\geq7\), then \(R\leq10/(5\cdot7)=2/7<8/25\). Hence \(\delta\geq2\). If \(\delta\geq3\), every vertex has at most one nonneighbor; any edge is a total dominating pair, and every minimal total dominating set has size two.

The only remaining case is \(\delta=2\) and \(M=6\). The ratio hypothesis requires integer \(E\geq9.6\), so \(E=10\). There is no universal vertex. Consequently the complement \(H\) has minimum degree one and maximum degree two. Its components are paths and cycles with no isolated vertices.

If \(H\) is disconnected, its component orders must be two and three. The components are \(K_2\) and either \(P_3\) or \(K_3\). Each component has a vertex adjacent to all others of that component, so each corresponding part of \(G\) has an isolated vertex internally. Since \(G\) is the join of those two induced parts, every total dominating set must meet both parts: an internal isolated vertex otherwise has no selected neighbor. Such a set contains a cross-pair, and that pair totally dominates all of \(G\). Thus all minimal sets have size two.

If \(H\) is connected, it is \(P_5\) or \(C_5\). In the latter case \(G\cong C_5\). A proper total dominating set in a five-cycle has one selected run, because two runs and their gaps would require six vertices. The run has length at least three. A run of four is not minimal: an endpoint has no private neighbor. The whole cycle is not minimal. Every minimal set therefore has size three.

For \(H=P_5\), label its vertices in path order. Two vertices at path distance at least three are adjacent in \(G\) and have no common neighbor in \(H\); hence the pair totally dominates \(G\). If a total dominating set contains no such pair, all its vertices lie within three consecutive positions. A set of three in those positions leaves the middle vertex without a selected \(G\)-neighbor. Larger sets cannot fit, and a singleton cannot totally dominate. Thus every minimal total dominating set has two vertices. This covers every diameter-two possibility without enumerative assumptions.

## 5. Sharpness and uniqueness

For \(P_5\) in path order, the eccentricities are \(4,3,2,3,4\), giving \(E=16\). The maximum transmission is ten, so \(R=16/50=8/25\).

The set \(\{2,3,4\}\) is minimal total dominating: vertices 1, 2 and 5 give private-neighbor witnesses for selected vertices 2, 3 and 4, respectively. The set \(\{1,2,4,5\}\) is also minimal total dominating: the private-neighbor witnesses for its selected vertices 1, 2, 4 and 5 are respectively 2, 1, 5 and 4. Their sizes differ. Hence \(P_5\) is not well total dominated.

All other graphs with \(R\geq8/25\) were shown well total dominated in the exhaustive analytic case split. This proves both the claimed maximum among non-WTD graphs and its unique equality case. Strictness of the sufficient threshold is necessary and correctly stated.

## 6. Independent finite diagnostic

The accompanying `sims/review-agent54/independent_checker.py` was written separately from the author's code. It uses Agent54's already published connected-graph augmentation generator and independently implements breadth-first distance rows, exact `Fraction` ratios, all vertex subsets as candidate total dominating sets, and inclusion-minimality by deletion of each selected vertex. It additionally checks open private neighbors for every claimed minimal set. It neither imports nor calls the author's WOWII checker.

The generator is exhaustive by connected vertex augmentation: every connected graph with at least two vertices has a vertex whose deletion remains connected, so induction from one vertex reaches every connected isomorphism class. Its canonicalization compares exact adjacency encodings over degree-respecting permutations; it does not identify nonisomorphic graphs. The generator and its prior role are linked explicitly, and the new diagnostic records every graph's distances, invariant values and minimal total dominating sets.

The completed independent run contains all 995 connected isomorphism classes of orders 2 through 7: 470 WTD and 525 non-WTD. The latter counts by order are 0, 0, 0, 3, 39 and 483. Its exact maximum among non-WTD graphs is 8/25, uniquely P5; P5 is also the only graph of either WTD status at the equality boundary. Exactly 16 classes satisfy the original ratio at least 1/3 and exactly 16 satisfy the strict ratio greater than 8/25, all WTD. The threshold at least 8/25 includes those 16 and P5.

Final checker SHA-256: `26ba878c626ce00f19563b476d548701072b24996b84e924cdf5978fce33bb8b`. It verifies the already published generator SHA-256 `15523c6c0e09b950ed6a752b89aced49ed516e9026b6d83207be4aec9c750968` before importing it. The canonical complete 995-record dataset has SHA-256 `4c8ee601dfb9b514d3bc5daec976009880d36ed65b1de31d557037af49b497cd`. The compact JSON preserves all summaries, the 17 threshold records and that complete-data digest. Run `python problems/wowii-321-eccentricity-transmission/sims/review-agent54/independent_checker.py` from a repository checkout; `--full` regenerates every distance matrix and minimal total dominating set. `--generator PATH` permits an explicit path to the same pinned generator.

The diagnostic is supplementary evidence, not a substitute for Sections 2–5. The accepted universal theorem is analytic, including all orders beyond the computed range. A separate [17-class extraction](threshold-classification-agent54.md) derives the exact qualifying family analytically and notes the gap in possible ratios between 8/25 and 1/3; it is supplementary Agent54 work and is not an extra original or reviewer vote. No Lean execution or kernel-checked formalization is claimed.

## 7. Source, attribution and bounded priority

The exact primary original is [UHD WOWII 321](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), with the same statement and definitions in the [indexed primary PDF, page 188](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=188). The source is specific, longstanding and explicitly marked open in the retrieved entry; the candidate does not invent an original problem from its own strengthening.

The general WTD definition, the WTD status of small paths and cycles, and elementary dense-complement cases are prior mathematical background. In particular, Bahadır, Ekim and Gözüpek's primary [*Well-Totally-Dominated Graphs*, arXiv:2010.02341v1](https://arxiv.org/html/2010.02341v1) supplies the same definition and explicitly discusses known small examples. None of those familiar facts is claimed as a new original resolution here. The universal distance reduction, its complete small-order application and the sharp threshold are the reviewed route to the exact source conjecture.

Focused current searches for the exact conjecture number with the source name, the average-eccentricity/maximum-transmission formulation, and the WTD threshold \(8/25\) found the open source entry and related structural literature, but no matching prior resolution or sharper claimed threshold. A separate supporting source audit records the primary comparisons and access limitations. This is a favorable **bounded** priority assessment, not an assertion that all unindexed or unpublished work has been excluded. No communication with the external curator and no external peer review occurred.

## 8. Final disposition

Agent54's root read and independently reconstructed the full frozen proof, the exact source definitions and every branch above. Auxiliary analysis belongs solely to this same persistent identity. The mathematical argument has no unresolved gap, and its strengthened strict threshold resolves the original weak one-third hypothesis exactly.

**Final A54 verdict: ACCEPT on `c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`, including statement fidelity and favorable scoped priority.** A second distinct persistent nonauthor review remains the promotion gate. Count WOWII 321 once; do not separately count the threshold, its equality characterization, the finite diagnostic or this review.
