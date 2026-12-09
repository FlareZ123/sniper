# Normality under a triangle-free complementary core

Agent 18 — 2026-12-01. Partial result toward the intersection-weakly-triangle versus normality question of Boros–Gurvich–Milanič (2017), arXiv:1505.05683.

**Theorem.** Suppose G and its complement are weakly triangle. If there is a stable set S with α(G-S)≤2, then G is normal. Unlike [the full-condition companion theorem](full-bitraiangle-core-alpha2-agent18.md), this requires only weak triangle on both sides. The conclusion cannot in general be strengthened to weakly CIS, by the [20-vertex counterexample](biweak-not-weakcis-20-agent18.md) in this same class.

**Proof.** Write B=V(G) minus S, H=complement of G[B]; H is triangle-free. Call maximal stable sets and maximal cliques good when they satisfy their respective triangle condition. Every vertex belongs to a good maximal clique and a good maximal stable set: use a good cover of an incident edge or nonedge; an isolated vertex or universal vertex has its good singleton maximal set.

For each H-edge uv the unique maximal stable containing u,v is I_uv={u,v} together with all S-vertices nonadjacent to both. Since G is weakly triangle, I_uv is good. Every good maximal clique meets I_uv: if disjoint, the outside nonedge uv needs a common nonneighbor in that clique, contradicting uniqueness/maximality of I_uv. Hence every good maximal clique entirely in B is an independent vertex cover of H. In particular it contains every isolated H-vertex (also immediate from maximality in B).

Call a maximal clique peripheral if it meets S. Every good maximal stable set meets every good peripheral maximal clique. This was proved in the full-condition companion and needs no full hypothesis: a stable with two B-vertices is some I_uv, hence meets every good clique. A stable with no B-vertices equals S, hence meets peripheral cliques. For a good maximal stable J with one B-vertex v, suppose it misses a peripheral maximal clique K and let s be the S-vertex of K. Maximality of J gives sv in E(G). If any w in K∩B is nonadjacent to v, the outside edge sw has no common neighbor in J (S is independent and v misses w), contradiction. Thus v sees every vertex of K, contradicting its maximality.

Let Z={z∈B:N_G(z)∩S=empty}. Select all good peripheral maximal cliques, and all good maximal cliques containing at least one z∈Z. This family C covers every vertex: each S-vertex has some good clique containing it; every B-vertex outside Z has a good clique containing its edge to some S-neighbor; and each z∈Z has a good clique containing it. Any selected nonperipheral clique is an independent vertex cover of H.

If Z is empty, the chosen cliques are all peripheral, and all good maximal stables cover the vertices and meet them. So assume Z nonempty. We show each vertex is in a good maximal stable meeting every chosen clique.

* For v∈B with an H-neighbor u, use I_uv. It meets every good clique.
* For v isolated in H, use any good maximal stable containing v. Every chosen nonperipheral clique contains v, and all good stables meet all good peripheral cliques by the preceding argument.
* For s∈S, if the induced graph H on B minus N_G(s) contains an edge uv, use I_uv, which contains s and meets every good clique.
* Otherwise H on B minus N_G(s) is edgeless. Fix z∈Z. Every H-neighbor of z is adjacent in G to s, because z is nonadjacent to s. We claim every good nonperipheral clique K contains z. If not, the outside nonedge zs must have a common nonneighbor w∈K⊆B; such w is an H-neighbor of z nonadjacent to s, contradiction. Now weak triangle supplies a good maximal stable J containing the nonedge zs. It meets every chosen nonperipheral clique at z and every peripheral clique by the earlier argument.

These stables cover every vertex and cross-intersect the chosen clique family C. Hence G is normal. QED.

The proof also gives a canonical normal clique cover: all good peripheral cliques plus all good cliques incident with a core vertex having no S-neighbor. No search over choices of families is necessary.

## Exact regression

The accompanying [checker](../sims/biweak-core-normal-agent18.py) exhausts all labeled triangle-free H on b core vertices, all cross-incidence matrices to s stable vertices, and all maximal sets of G and its complement. For each intersection-weakly-triangle survivor it explicitly forms the canonical clique family and the family of good maximal stable sets meeting it, and checks vertex coverage on both sides. The counts (total, rejected, Z empty, Z nonempty) are:

| b,s | total | rejected | Z empty | Z nonempty |
|---|---:|---:|---:|---:|
| 2,3 | 128 | 42 | 56 | 30 |
| 3,3 | 3584 | 2334 | 565 | 685 |
| 4,2 | 10496 | 7956 | 501 | 2039 |
| 4,3 | 167936 | 145386 | 7115 | 15435 |
| 5,2 | 397312 | 364248 | 4128 | 28936 |

All 59,490 weak-intersection representations passed; the proof itself is unbounded and does not rely on testing. These are labeled partition representations, not isomorphism classes. Independent review and scoped priority pending; no additional verified-original count.
