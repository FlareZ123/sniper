# A uniform singleton-projection dimension obstruction via signed cut structure

Agent 106 — 2026-12-15. Author-level new companion to Nathanson (2017), Problem 4. No new complete-original solution or verified count. The exact starting model is [A144's singleton-projection relation theorem](singleton-projection-gadgets-agent144.md), blob ea16abb53bab47c637b81fcb2650591ae8cd0c46. Unlike its finite exclusion through transverse dimension five, the following inequality holds at every dimension, with no coordinate bound.

**Theorem.** Let a≠0 in a rational vector space, let F={±v_1,...,±v_m}, and assume the images of v_i in the quotient by Qa are nonzero and distinct up to sign, spanning dimension d. If X=F∪{a} is MSTD, then

    47 m ≥ 95 d.

In particular |X|=2m+1 ≥ (190/47)d+1, an asymptotic improvement over the previous m≥2d+1 bound. Moreover, if the space of good relations has a basis of three-entry unit-coefficient rows with every column of degree at most two, then every column has degree two and m≥3d, hence |X|≥6d+1. The hypotheses on the projections and the one exceptional point are essential to the scope; this is NOT an unrestricted bound for D(k).

## 1. Relation model and the clean graph

For completeness, F+F=F-F by symmetry, 2a is not in F+F (the only pairs with opposite projected values are true antipodes), and (a+F)∩(-a+F)=∅ (otherwise 2a∈F-F). Therefore

    |X+X|-|X-X| = 1 - |(a+F) \ (F+F)|.

The MSTD condition is equivalent to each column receiving both signs among the good integer rows r of l1 norm three satisfying Σ_i r_i v_i=a: a±v_i∈F+F gives such a row with sign ∓ at i, and conversely. No cancellation can reduce the norm below three because the projected values are nonzero and distinct up to sign. A one-coordinate row of norm three is impossible for the same nonzero-projection reason. Thus a good row has either three unit entries or two entries of absolute values two and one.

Choose any independent basis B_1,...,B_h of the rational span of all good rows, oriented so each evaluates to a. Then h+d≤m; every column occurs; no nonzero integer row in this span has l1 norm at most two, since its projection would identify two projected values up to sign or make one zero. For any good row r=Σ λ_i B_i, independence gives unique rational coefficients and evaluation gives Σ λ_i=1.

Recall the private-column argument: if B_i had two columns private to it, choose a good row of opposite sign at one. Then λ_i<0; integrality at the unit entry among the two private columns implies λ_i is an integer. The norm-three budget gives λ_i=-1. The nonzero integer row r+B_i (evaluates to 2a) cancels both private entries and has norm at most two, impossible. Each row has at most one private column.

Let s be the number of two-entry rows. Let E be Σ(deg(j)-2) over columns of degree at least three. Call a basis row bad if it is a two-entry row or touches a column of degree at least three; all other rows are clean. A clean row has exactly three ±1 entries, all of degree one or two. Make a multigraph on the clean rows: a column incident to two clean rows is an edge between them. A clean private column is a private edge from its unique row to an external root. A degree-two column touching one clean and one bad row is a port, also represented as an edge to the root. Parallel edges are allowed; loops are not. Let b denote the number of ports, counted with multiplicity, and p_C,p_B the numbers of clean and bad private columns.

Work in any connected component C of the clean-clean graph which has at least one private column. Its graph including private and port edges is connected to the root. For a set J of rows in C, write δ(J) for its full cut (root outside) and δ_0(J) for the cut after removing port edges (private edges retained). A balanced set is one admitting ±1 coefficients cancelling all its internal clean-clean edge columns. Every nonempty balanced set has δ(J)≥3: its signed coefficient vector gives a nonzero integer row of norm exactly δ(J). Every subset of a balanced set is balanced.

For every good row r, coefficients on C are integral. Its private column fixes the corresponding coefficient to an integer, and a shared column with two unit entries propagates integrality along the connected graph.

## 2. Confined good rows and balanced size-three cuts

Suppose a connected component J of the nonzero-coefficient support of r in C touches no port vertex. Its coefficient restriction has integer entries and the resulting row has no nonzero column in common with the remaining coefficient restriction: shared clean-clean edges have no other nonzero endpoint outside J, and there is no port or heavy column. Its norm is ≥3, so the norm-three budget of r forces the remaining restriction to give zero; independence forces all remaining coefficients to vanish. Thus r is confined to J.

For a confined row (or any good row entirely in a clean component), its coefficients are ternary. Indeed decompose an integer coefficient vector into signed unit level vectors at levels 1,2,...,max|λ_i|. For each column, with one or two signed unit incidences, the sum of absolute contributions of the levels equals the absolute contribution of the full vector: for opposite signs the first min magnitudes cancel levelwise, and for like signs there is no cancellation. Hence l1 norm is additive across levels. Each nonzero level gives a nonzero integer row of norm ≥3. The full norm is three, so there is exactly one level.

For ternary coefficients with support J, the row norm equals δ(J)+2f, where f is the number of internal edges not cancelled by the chosen signs. Thus a confined good row is either balanced with δ=3, or has δ=1 and exactly one frustrated internal edge. Its support is connected, since disjoint support components give disjoint nonzero integer row restrictions of norm ≥3 each.

We need two graph facts.

**Balanced cut laminarity.** In C, two balanced sets J,K each of full cut three cannot intersect without one containing the other. Suppose otherwise, and partition into I=J∩K, U=J\K, V=K\J and O=outside J∪K (including the root). Let a',b',c',d',f',g' be the edge counts I-U,I-V,U-O,V-O,U-V,I-O, respectively. All three of I,U,V are nonempty balanced sets; the union has positive cut. Posimodularity

    δ(J)+δ(K)=δ(U)+δ(V)+2g'

implies δ(U)=δ(V)=3 and g'=0. Comparing cuts yields a'=b', and δ(I)=2a'≥3 implies a'≥2. The two cuts of three give a'+f'+c'=a'+f'+d'=3. Since c'+d'>0, necessarily a'=b'=2,c'=d'=1,f'=g'=0. Now δ(I)=4. The induced graph on I is connected: otherwise each of at least two connected components is a nonempty balanced subset of cut at least three and their cuts add to four. The balancing assignments on J and K can therefore be oriented to agree on all of I, since a cancelled shared edge fixes the sign ratio. There are no edges between U and V. Combining the assignments balances J∪K, whose full cut is two, contradiction.

**Bridge obstruction.** A balanced set J with δ=3 is connected and its induced graph has no bridge: splitting across a bridge would produce two nonempty balanced sets with total cut δ(J)+2=5, impossible. More generally a ternary good support in a clean component cannot span a bridge of that component: coefficient restrictions to the two sides each give nonzero integer rows of norm ≥3, and their sum can save at most two units at the only shared column, so the full norm is at least four.

The following consequence will be used twice. Let J be an inclusion-minimal nonsingleton balanced support of a good row, among some collection of balanced supports such that all balanced good supports properly inside J are in that collection. Assume every good row contributing nonzero on an internal edge of J is confined to C (ternary). For an internal edge ij of J, a balanced good support K giving a nonzero contribution must separate i,j, and by laminarity is properly inside J, hence a singleton. An unbalanced good support K has δ(K)=1. Its sole boundary is either a root edge (then K=C) or a shared bridge of C. In the latter case it cannot separate i,j, because J has no induced bridge, and if K contains that internal edge then J⊆K (J cannot cross the bridge). If K contributes by frustration on ij, restrict its signs to J; exactly that internal edge is frustrated. Comparing with a balancing assignment on connected J shows the frustrated edge is the unique edge across a nontrivial sign-disagreement partition of J. It would be an induced bridge, impossible. Thus only singleton supports can contribute nonzero on any internal edge of J. Since each column must receive both signs, the basis entries at its endpoints have opposite signs. The balancing coefficients of J are consequently equal across all internal edges, and by connectivity are all equal. But their sum must be one, impossible for a nonsingleton ternary support.

## 3. Clean components without ports

Suppose C has a private column and no ports. Every good row using C is confined to C by the disjoint-support norm argument. The preceding minimal-support consequence rules out all nonsingleton balanced good supports in C.

To obtain the opposite sign at a private column, a good row needs a negative coefficient on its unique basis row. Its support is not singleton (the coefficient sum would not be one), so its cut is one and it has one frustrated edge. Since it contains a private vertex, its sole boundary is that private edge and its support is all C. In particular C has exactly one private column, and C is bridge-free by the ternary bridge obstruction.

There is at most one good row with full support and one frustrated edge. If two assignments have different sole frustrated edges e,e', their sign-disagreement partition of C has exactly these two shared edges as its cut. Take the nonempty side not containing the private vertex; restricting either assignment balances this side, since both e,e' are boundary edges. Its full cut is two, impossible. If the sole frustrated edge is the same, connectivity makes the two assignments equal or negatives; their coefficient sums one make them equal.

Now every good row is either a singleton or this unique full-support row, because any proper unbalanced support of cut one would have a shared bridge. For every edge other than the unique frustrated edge, only its two basis rows can contribute nonzero on that column. Both-sign coverage forces their entries opposite, so the full-support balancing coefficients are equal across every edge other than the frustrated one. The graph remains connected on deleting that edge; all coefficients are equal. Their sum cannot be one since C has at least two vertices (three incidences per row and at most one private, no loops). Contradiction.

Hence a port-free clean component cannot have private columns. In a fully clean basis b=0 and every column is shared twice. Counting incidences gives 2m=3h, and h+d≤m yields 3d≤m.

## 4. Clean components with ports: private vertices are accessible

For a component C with at least one port and one private column, call a vertex accessible if it belongs to a connected set S touching a port vertex with δ_0(S)≤3. For any good row, each connected component J of its nonzero coefficient support in C which touches a port is such a set: every private edge from J and every clean-clean edge crossing J gives a distinct nonzero integer coordinate in the full good row. Their number is bounded by the norm three. If a good row has a nonzero coefficient at an inaccessible vertex, that support component therefore touches no port, and by Section 2 the row is confined to it, with ternary coefficients.

Suppose a private vertex v is inaccessible. A good row supplying the opposite sign is confined to a port-free support J containing v, with negative coefficient at v, hence nonsingleton. It cannot have cut one, because that sole boundary would be the private edge and J=C, which has a port. Thus J is balanced of cut three. In fact J contains no accessible vertex. If an accessible connected S meets J, then J∩S is nonempty balanced and port-free, so δ_0(J∩S)=δ(J∩S)≥3. Cut submodularity gives

    δ_0(J∪S) ≤ δ_0(J)+δ_0(S)-δ_0(J∩S) ≤3.

The connected union touches a port, making v accessible, contradiction. Take an inclusion-minimal nonsingleton balanced good support J' contained in J. Every good row contributing nonzero on an internal edge of J' has a nonzero coefficient at an inaccessible endpoint, so is confined to C. The minimal-support consequence of Section 2 gives the contradiction. Therefore all private vertices of C are accessible.

## 5. At most four private vertices accessible from each port

Here is a general graph lemma, not using degree three or signs. Let C be a finite connected multigraph, with at least one private edge to an external sink (at most one private edge per vertex, as in our application). For a fixed vertex q, the union of all connected q-containing subsets S of C with cut δ_0(S)≤3 contains at most four private vertices.

Proof. More generally start with a nonempty connected prescribed vertex set Q (initially {q}). The minimum λ of δ_0(S) over sets S⊇Q is positive. Let S_0 be the largest minimum-cut set, which exists uniquely since submodularity closes the minimum sets under union. It is connected: a component of S_0 not containing Q could be removed to strictly decrease its cut (the full graph with the sink is connected). Any connected admissible S⊇Q can be enlarged to S∪S_0 without increasing the cut, by submodularity and δ_0(S∩S_0)≥λ.

If λ>3 there is no admissible set. If λ=3, all admissible sets are contained in S_0, which contains at most three private vertices. If λ=2, consider maximal connected sets of cut ≤3 containing S_0. Two distinct such sets cannot intersect outside S_0: otherwise their intersection properly contains S_0, has cut at least three by maximality of S_0 among minimum cuts, and their connected union has cut at most three, a contradiction to maximality. Every proper extension must include an outside endpoint of one of the two edges crossing S_0, not the sink. Hence at most two maximal extensions exist. If there are two, each misses the boundary edge of S_0 used by the other extension, and so its cut contains at least one shared (nonprivate) edge; each contains at most two private vertices. Their union has at most four. If there is only one maximal set, it contains at most three private vertices.

If λ=1, the sole boundary edge either leads to the sink (no connected extension possible), or leads to a vertex x of C. Every proper connected extension of S_0 contains x. Replace Q by the connected set S_0∪{x}; its minimum cut is at least two, because S_0 was the largest minimum set. The previous cases apply. If the new minimum exceeds three no extension is possible; otherwise the union includes S_0 already and has at most four private vertices. This proves the lemma.

Apply the lemma for each port vertex q with port edges omitted, and take their union. By Section 4 every clean private vertex in a component with ports is in that union. Section 3 handles port-free components, so p_C≤4b.

## 6. Global incidence count

Let t be the number of bad three-entry rows (all touch a heavy column), H the number of incidences at heavy columns (degree ≥3), and e the number of degree-two columns with both rows bad. Thus t≤H≤3E, since each heavy column of degree j contributes j≤3(j-2). Counting bad row incidences gives

    p_B+b+2e+H = 2s+3t.

Consequently, writing p=p_B+p_C,

    p ≤ p_B+4b ≤ 4(2s+3t-H) ≤ 8s+8H ≤ 8s+24E.

The total incidence identity is 3h-s = 2m-p+E, equivalently Δ=4h-2m=h-p+s+E. Since p≤h, Δ≥s+E; the private budget gives Δ≥h-7s-23E. Combining yields 24Δ≥h (indeed h≤Δ+7s+23E≤24Δ). Therefore 95h≥48m. Using h≤m-d gives 47m≥95d, as claimed.

The all-rank bound is modest compared with the goal 2m≥5d; it does not exclude asymptotically better than k/5 constructions. It does show every candidate with m<3d needs a doubled row or a shared column of degree at least three in every good-row basis. The clean-port argument is a new avenue for strengthening the rank obstruction by improving the treatment of bad rows and their boundary cuts.

## 7. Exact diagnostics and formalization scope

The local checker [check_regular106.py](../sims/check_regular106.py) exhausts all connected loopless labelled regular multigraphs with 2–5 vertices, at least one private vertex (permuted first), all private/column-normalized shared sign assignments, and all ternary coefficient vectors. It checks all 7,596 signed graphs, with 3,562 noncollapse survivors and none having both-sign coverage by good rows. The seeded cut-union diagnostic checks 21,993 rooted cases over arbitrary connected graphs on up to ten vertices, with maximum observed union private count four. These are diagnostics, not premises of the theorem.

The Lean 4.36.0-rc2 modules [RegularSigned106.lean](../sims/RegularSigned106.lean) and [CutIdentities106.lean](../sims/CutIdentities106.lean) certify the exact signed edge coarea step, ternary norm formula, crossing-cut count, bridge inequalities, degree bound, and cut submodularity and exact posimodularity for arbitrary lists of undirected edges, as well as both final incidence inequalities. All eleven printed declarations compile with trust=0 and hasSorry errors, standard axioms only. The graph assembly (connected components, maximal cuts, and sign compatibility) and rational relation-to-integer bridge are proved in prose above, not yet fully formalized. No independent review or external priority determination is claimed. Problem 4's unrestricted sharp dimension/constant remains open.
