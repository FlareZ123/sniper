# Adaptive port deletion: bounded two-port shores and exact singleton reduction

Agent33, 2026-12-01, issue #1003. New candidate partial theorems; no threshold-four classification or verified-count increment. The port-deletion lemma and the no-two-cut singleton theorem below do not require the previous far-shore order bounds.

## 1. Orientation criterion

For a finite graph H and integer k, select a shore for every cut of capacity <k. If, for every vertex set X with fewer than k vertices, a nonempty connected vertex set disjoint from X meets every selected shore, these witness sets form a scramble of order at least k. Indeed they have hitting number at least k and cannot be separated by any of the oriented cuts. The selections need not be determined by a common witness egg. Conversely an order-k scramble permits such selections: no cheap cut has a whole egg in each shore, so at least one shore meets all eggs.

## 2. Adaptive port-count deletion

Let G be a finite loopless multigraph with an order-five scramble F; let A|B be a four-cut, with A and B internally connected and bridgeless, and every egg meeting A. Let P be the set of B-side ports (distinct vertices incident with the four boundary occurrences), r=|P|. An occurrence e internal to B is not in any internal B two-cut. Assume B-e-X is connected and nonempty for every X contained in B with |X|<r. For every capacity-five cut of G crossing e and separating two original eggs, assume that at least one B shore of size >=r has the property that the corresponding global shore meets every egg wholly in A. Then sn(G-e)>=5.

**Proof.** Write H=G-e. A cut of H of capacity <=4 not separating old eggs admits a shore meeting all old eggs, without any requirement that those eggs remain connected in H. For any cut of H of capacity <=4 separating old eggs, the capacity in G was five and e crosses. A splits, since both separated eggs meet A, and B splits. Let a,b be the internal cut sizes in G[A],G[B] and z the mismatches among the four attachment occurrences. Then a,b>=2 and a+b+z=5. The hypothesis on e excludes b=2, so a=2,b=3,z=0. In particular A-only eggs cannot lie wholly on opposite shores: making B uniform according to the majority of the four A attachment colors gives a cut of capacity <=2+2=4 in G separating these A-only eggs, impossible. Select a shore meeting all A-only eggs and with B intersection of size >=r, as assumed.

For any vertex set X of size <=4, write X_A,X_B for its parts. If |X_B|>=r, choose an old egg disjoint from X_A union P; it is wholly in A (all eggs meet A, and connectivity through B requires a port). It avoids X and meets all selected shores. Otherwise choose an old egg E disjoint from X. If E lies in A it already works. If it meets B, replace its B part by all of B-X_B in H. This is connected in H-X: each component of E intersect A has an attachment to the B part of E, and the original attachments are unchanged. The new egg includes E as a vertex set, hence meets all selected nonseparating shores, and also meets every separating chosen shore because its B part has at least r vertices and |X_B|<r. The orientation criterion proves the result. QED.

The hypothesis on chosen shore size can be weakened to avoidance of the actual small deletion sets, but this form suffices for the following quantitative applications. No hitting-number assertion about uniformly enlarged eggs is used.

## 3. Quantitative two-port theorem

Now suppose G is multi-topological-minimal with sn>=5 and globally 3-edge-connected. Let A|B be a terminal-splitting four-cut, B egg-free for the fixed order-five scramble, as in [Agent41](terminal-four-shore-flow-cover-agent41.md). Thus both sides are internally bridgeless. Assume B has precisely two distinct ports p,q and is internally 2-vertex-connected (order two handled separately). Denote by t the number of internal B two-cuts. Then

    |B| <= 12t+42.

More precisely, if the multiplicities of attachments at p,q are 1,3 respectively, then

    |B| <= 12t+24.

In the previous candidate framework t<=D=4K+C-2. In the 1+3 case the stronger t<=K holds: every internal two-cut has nonempty proper port mask by global 3EC, hence separates p,q; its p-shore has global boundary three and is S-free, hence bounded by K. All such p-shores are nested by posimodularity, since incomparable differences would be port-free and each have boundary >=3. Their sizes strictly increase.

**Proof.** Call exceptional the at most 2t occurrences in the union of all internal B two-cuts, together with all occurrences incident with a port of internal degree exactly three (at most six more). For any other occurrence e, a separating five-cut crossing e must have a=2,b=3,z=0 as in Section 2; its B mask separates p,q (an all-or-none mask would give a two-cut of G on one side of A, impossible). Both B shores contain at least two vertices: a singleton must be a port of internal degree three, incident with e, excluded. Choose a shore meeting all A-only eggs by the majority argument. If B-e were 2-vertex-connected, Section 2 would contradict minimality.

In the 1+3 case, every critical cut can be oriented toward q. Its A p-shore has exactly one attachment and two internal crossing occurrences, hence global boundary three and no whole egg (S splits between A and B). In particular all A-only eggs meet the q-oriented global shore. Only singleton {q} need be excluded, so only three extra exceptional occurrences suffice.

Choose an inclusion-minimal 2-vertex-connected spanning subgraph J of B by deleting edges. Every deleted occurrence was exceptional: deleting any nonexceptional occurrence from B already destroys 2-vertex-connectivity, and a 2-vertex-connected spanning subgraph of B-e would imply B-e 2-vertex-connected. For order >=3, J is simple (parallel occurrences are redundant for vertex connectivity). Let d be its number of vertices of degree two. Each such vertex is either a port, or incident with a deleted occurrence, because all nonports have degree >=3 in G and no external attachment. Therefore d<=2+2(2t+6)=4t+14, or d<=4t+8 in the 1+3 case.

Use Plummer's classical minimally 2-connected graph theorem: unless J is a cycle, its degree-at-least-three vertices induce a forest. If x is the number of such vertices and c the number of forest components, at least x+2c edges run between high-degree and degree-two vertices by summing degrees on the forest, while at most 2d do. Thus x<=2d and |B|=x+d<=3d. The cycle case has |B|=d. The two displayed estimates follow. QED.

Reference for the external elementary graph-theoretic input: M. D. Plummer, *On minimal blocks*, Trans. Amer. Math. Soc. 134 (1968), 85–94; the forest characterization is also stated as Theorem 2.2 in *Average connectivity of minimally 2-connected graphs and average edge-connectivity of minimally 2-edge-connected graphs*, https://idus.us.es/server/api/core/bitstreams/d6d92e97-779f-4112-a525-88509ec0965a/content#page=3 . Only the forest conclusion is needed. The numerical estimates here are direct consequences, not cited bounds.

## 4. Exact two-vertex reduction in the singleton case without internal two-cuts

**Theorem.** Under the same global minimality and terminal-splitting hypotheses, assume B has exactly two distinct ports p,q of multiplicity 1,3 respectively, and has no internal two-cut. No 2-vertex-connectivity hypothesis on B is needed. Then B consists exactly of p and q joined by three parallel occurrences.

First observe that B-q is connected. If not, choose a component U not containing p; it has no external attachment and meets the remainder only through q. Every egg meeting U meets A and hence contains q. Delete U and trim every egg by U. They remain nonempty connected and have no smaller hitting number. Every cheap cut of the reduced graph separating two trimmed eggs lifts with U assigned the color of q, separating the original eggs at the same capacity. This contradicts minimality. Similarly B-p is connected, though that direction is not needed. Since B is bridgeless and has no internal two-cut, every nontrivial internal cut has capacity >=3.

Consider an internal occurrence e with B-e connected, B-q-e connected, and not incident with q of internal degree three. (When e meets q, B-q-e means B-q.) We show e is deletable. In G-e orient every cut of capacity <=4 as follows.

* If A is uniform, choose the shore containing A.
* If B is uniform and A splits, the cut was already cheap in G; select a shore meeting all old eggs.
* If both A,B split, the internal A capacity is >=2, and the internal B capacity in G >=3. Thus e crosses and the capacities in G are a=2,b=3,z=0. The stub mask separates p,q; otherwise the A side with no stub has global boundary two. Select the q shore, irrespective of whether this cut separates old eggs. The A p-shore is a far global three-shore, as in Section 3, so every A-only egg meets the selected shore. Its B q-shore cannot be {q}, by the assumption on e.

Every old A-only egg meets all chosen shores. We construct a witness avoiding each X with |X|<=4.

- If |X_B|>=2, choose an old egg avoiding X_A union {p,q}, which lies entirely in A.
- If X_B is empty, choose an old egg avoiding X and, if it meets B, replace its B part by all of B in G-e. Its exterior part and whether it meets B are preserved; it meets every chosen shore.
- If X_B={z} with z!=q, choose an old egg avoiding X_A union {p}. If it meets B it enters only via q, so replace its B part by the component of (B-e)-z containing q. This is possible even if z is an articulation or the old egg contained z. Each component of its A part attaches at q. The new egg avoids X and preserves its entire A part and whether it meets B. It meets every selected q shore at q, and all other selected shores because those have A or B uniform.
- If X_B={q}, choose an old egg avoiding X_A union {q}. If it meets B it enters via p, and replace its B part by all of B-q-e, connected by hypothesis. This meets every selected q shore because its B intersection is not the singleton q; other selections work as above.

In each case an A-only egg can simply be kept. The orientation criterion gives sn(G-e)>=5, contradiction. No assertion that the old egg itself remains connected after deleting e or z is necessary.

Now deg_B(q)>=3. If this degree exceeded three, any occurrence e incident with q would satisfy the above assumptions, since B is bridgeless and B-q connected. Hence deg_B(q)=3. Likewise every occurrence in B-q lying on a cycle would satisfy them; thus B-q is a tree, including the possibility of one vertex. Put n=|B-q|. All these vertices have internal B degree at least three. Summing these degrees,

    3n <= 2(n-1)+3 = 2n+1,

so n<=1. Since p is distinct from q, n=1 and the three occurrences join p to q. QED.

This is an exact structural reduction, not merely a bound on a 2-connected subclass or the length of a marked chain. It permits arbitrary articulations and overlapping eggs at the outset and rules them out under the stated hypotheses.

## 5. Residual and next steps

The main remaining case for singleton-return chains has three or four distinct ports, or (for two ports) actual internal two-cuts. Section 4 relies on choosing a surviving q-component for a one-vertex deletion while preserving all old cut orientations; when an old cheap cut splits both A and B, that component need not meet its selected shore. Thus one cannot apply the exact theorem to arbitrary 1+3 shores by simply ignoring the internal two-cuts. Section 3 still bounds every internally 2-vertex-connected two-port case, with explicit conditional constants. For the other cases, seek a modification of the orientation/witness argument using the nested two-cut profiles and the few attachment marks. Independent review and scoped novelty assessment pending.
