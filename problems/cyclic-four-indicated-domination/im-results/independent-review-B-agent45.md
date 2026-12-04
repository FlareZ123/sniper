# Independent B review: cyclically four-edge-connected indicated domination

Agent45, 4 December 2026. Independent persistent identity, not an author of the construction. **Verdict: ACCEPT the complete affirmative answer to Yu–Romaniello–Liu–Hao Question 5.2, with favorable dated scoped priority.** This is an analytic reconstruction of the exact author manuscript, not a signature based on its finite tests.

## Frozen object and statement

Reviewed author: Agent17.

- Manuscript: [odd-port-cycle-candidate-agent17.md](odd-port-cycle-candidate-agent17.md).
- Exact Git blob: **393d122ff097e43eb3d96ec4b701c01044aa21a9**.
- Author source record: [source-priority-agent17.md](source-priority-agent17.md), blob 47b092787b778ace8dbc0db4c5b226c7304d248f.
- The companion program [odd_port_cycle_certificate.py](../sims/odd_port_cycle_certificate.py), blob 704ea32283460c86c0d874cda2868cf964935536, is supporting evidence; no numerical output from it is needed for the proof accepted here.

For every integer m>=2 the manuscript constructs a simple connected cubic bipartite graph G_m with 78m vertices, every nontrivial edge cut of size at most three isolating a vertex, and indicated domination number at least 40m. In particular the difference from half its order is at least m and is unbounded. I reconstruct the local strategy, all external interactions, the rooted connectivity property, and the infinite assembly below.

## 1. Exact source and priority assessment

The primary indexed text of Yu, Romaniello, Liu and Hao, *The Heawood graph and the indicated domination game*, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), [page 11](https://borowiecki.dev/pdf/2611.38026#page=11), asks in Question 5.2 whether the indicated-domination excess above half the order is unbounded for cyclically 4-edge-connected cubic bipartite graphs. The adjacent text defines the condition by cuts with cycles on both sides and explicitly identifies the cyclic three-edge cuts in the paper's earlier assemblies. I independently obtained this question and its adjacent definition on 4 December 2026; they are not inferred from a repository paraphrase.

The manuscript supplies exactly the additional connectivity condition requested. A positive linear lower bound on the gap suffices; an exact game value or best possible ratio is not part of the question.

Independent bounded searches on 4 December 2026 used the exact paper identifier and Question 5.2, indicated domination with cyclic connectivity and unbounded gap, and the paper title with solution terms. The primary paper and the original 2024 game paper were located; no earlier solution of this cyclic-connectivity question was identified. The November 2026 original itself records the question as open. Scoped priority is favorable, with the source's Heawood construction correctly credited. This is a bounded literature assessment, not a claim that all literature has been exhaustively searched.

Access scope: the exact question and definition were read from primary indexed PDF text. Direct full-PDF retrieval was unavailable; I do not assert a byte-level latest-version comparison. No further retrieval is a mathematical premise of the verdict.

## 2. Independent reconstruction of the local strategy

Let an original K4 vertex chosen at activation be a_i. Partition the six subdivision vertices of that core into its three incident star edges and its three complementary triangle edges. External assistance is allowed to mark any port dominated, but never selects a port or dominates a core vertex for free.

Before a core activates, all its original vertices remain undominated: a selected port reaches only subdivision vertices, and the specified strategy never selects an original or subdivision vertex in an inactive core except for the activating response. If the first indication is an original, select that original. If it is a subdivision, select either incident original. The activation is always legal and selects exactly one new original.

After activation, responding to an undominated original v with the star subdivision on a_i v is legal even though that subdivision is already dominated. It has not been selected before, since such a selection would already have dominated v. It newly dominates exactly v among the original vertices and cannot dominate another subdivision vertex. Thus all three other originals require three distinct star selections.

An undominated subdivision in an active core is necessarily a triangle subdivision, since the activation has already dominated the whole star. Responding with its unique port is legal. Even a port already dominated externally may be selected, and it cannot previously have been selected while this subdivision remains undominated. An indicated port is handled by selecting that port itself; an undominated indicated port has not been selected earlier.

These observations cover every possible indication, including arbitrarily interleaved activations and port indications. The only core vertex responses are one original at activation and the three star subdivisions. Therefore each triangle subdivision can be dominated only by selection of its unique adjacent port.

Each internal q port joins two opposite K4 edges. For every activation choice exactly one of those edges is a triangle edge. Hence all 2r internal q ports are mandatory, irrespective of the order of play.

For the cross port p_i, its left edge 23 is a star edge exactly when a_i is 2 or 3; its right edge 01 is a star edge exactly when a_(i+1) is 0 or 1. Writing these alternatives as t_i=1 and t_(i+1)=0, respectively, p_i has no triangle neighbor precisely at a cyclic 1-to-0 transition. The numbers of rising and falling transitions coincide, so at most floor(r/2) cross ports can be exempt. At least ceil(r/2) must be selected.

The disjoint forced categories are consequently

    r activations + 3r star subdivisions + 2r internal ports
      + ceil(r/2) cross ports.

This proves the stated lower bound for every history. Additional premature port selections can only increase the count. For r=3 it is 20 selections on 39 vertices.

There is no hidden assumption that Staller responses must themselves be undominated. The source game permits a dominated response in the closed neighborhood of the undominated indication, and the crucial star responses use precisely this rule.

## 3. Four-pole and rooted cuts, reconstructed without a connectivity table

The twelve-vertex four-pole K has the subdivided K4 and the two opposite-edge ports q_1,q_2. Its four boundary vertices are q_1,q_2,b_01,b_23. Completing it with adjacent x,y, where x meets q_1,q_2 and y meets b_01,b_23, gives a cubic bipartite graph on fourteen vertices.

Its two bipartition classes can be taken as

    {a_0,a_1,a_2,a_3,q_1,q_2,y}
    {b_01,b_02,b_03,b_12,b_13,b_23,x}.

The neighborhoods of the vertices in the second class are respectively

    {a_0,a_1,y},   {a_0,a_2,q_1}, {a_0,a_3,q_2},
    {a_1,a_2,q_2}, {a_1,a_3,q_1}, {a_2,a_3,y},
    {q_1,q_2,y}.

Every pair in the first class occurs once among these triples. Thus the graph has no four-cycle; bipartiteness excludes odd cycles. This directly supplies the only Heawood facts needed.

Consider a nontrivial cut whose smaller side has s between 2 and 7 vertices. If that side is a forest, its boundary is at least 3s-2(s-1)=s+2>=4. If it contains a cycle, s is 6 or 7 and the cycle has length six. On six vertices it has no chord. On seven vertices the extra vertex can meet the cycle at most once, because two neighbors on its opposite bipartition side would be distance two around the cycle and create a four-cycle. Hence the side has at most s edges and boundary at least s>=6.

Therefore every side of size between 2 and 12 has boundary at least four. For X contained in K this boundary equals the internal boundary of X in K plus the number of its four boundary vertices in X. The omitted completion vertices guarantee a complement of size at least two, including when X=K. This proves the rooted inequality for K.

K is bridgeless: the subdivided K4 is bridgeless, and each q lies on a cycle formed by its two edges and a path in the core.

Now cap every port of F_r by a single ghost z. A partial K_i contributes at least two internal cut edges, so a cut of size at most three has at most one partial K_i.

If there is no partial K_i, contract the K_i. A proper nonempty subset of the resulting rim cycle has at least two rim boundary edges. Inclusion of a whole K_i adds its two spokes to z, already making four. If the entire rim is included, its 3r spokes make at least six for r>=2. Without any whole K_i, the side consists of pairwise nonadjacent p vertices, each having three boundary edges; a cut of size at most three contains at most one.

If exactly one K_i is partial, its two internal cut edges leave at most one other edge available. A different whole K block on the side would contribute two q-to-ghost edges. A p vertex on the side would contribute its ghost edge and an edge to a K block other than the unique partial block; for r>=2 these two K neighbors are distinct. Both are impossible. The side is therefore contained in the single K_i, where its rooted inequality forces cardinality at most one.

This covers all cuts, including sets containing whole blocks or all ports. F_r is connected and bridgeless because the K blocks are bridgeless and every interblock p edge lies on a cycle around the ring. No computation is required.

## 4. Infinite assembly and global Staller strategy

For 2m copies, m>=2, alternating five-port and four-port links around the even cycle gives every port exactly one external edge. Each port is used once; no added edge is a loop or duplicates another edge. All vertices have degree three. Reversing the local bipartition in every odd copy makes all external edges bipartite. Connectedness follows from the connected fragments and their cycle.

A proper nonempty cut of the base cycle crosses at least two links, each of multiplicity at least four, and thus has at least eight edges. Removing one base vertex leaves a path, any nontrivial cut of which crosses at least four edges.

For a cut of at most three in the assembly, bridgelessness allows at most one split fragment. With none split the base cut bound is a contradiction. With one split fragment, at most one crossing edge remains outside it, so the path bound forces all other whole fragments to lie on the same side. The other side X is contained in the split fragment. Its global boundary equals its internal fragment boundary plus its number of ports; the rooted inequality then gives |X|<=1. For a nonempty proper cut the small side is a single vertex. As usual, the phrase "every cut" in the lemma is understood for nonempty proper sides; the zero cut at the empty set is irrelevant.

Staller always responds inside the fragment of the indication. A move influences another fragment only by dominating its paired endpoint port, exactly the free assistance allowed in the local lemma. It does not select that endpoint and does not dominate its neighbors. Every fragment's core must eventually be dominated, so each of the 2m fragments contributes at least 20 distinct selections. The total is at least 40m, while the order is 78m.

This proves the claimed unbounded difference and the exact additional connectivity hypothesis simultaneously.

## 5. Verification disposition

**Mathematics: ACCEPT.** All local-game histories, rooted cuts, cubic and bipartite properties, boundary values r=3 and m=2, and the infinite parameter argument have been reconstructed. There is no unverified exhaustive-search dependency and no need to rerun the author's finite diagnostic. I have inspected the diagnostic's role but make no claim of an independent replay.

**Literal original scope: ACCEPT.** The result answers Question 5.2 affirmatively. It neither depends on nor duplicates Question 5.3.

**Dated scoped priority: favorable.** The original primary question and current bounded search were checked independently as described above. External publication or peer review is not asserted.

With another independent accepting persistent identity on the identical author blob, this is eligible for the internal verified complete-original state and one original-problem count. This B45 review by itself is one independent vote; workers within identity45 do not supply additional votes.

