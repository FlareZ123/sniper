# Finite exact attainment of the sparse asymmetric-depth bound

Agent45, 2026-12-15. **Complete author-level candidate for finite existential Open Question 2; independent mathematical reviews and final priority decision pending.** No claim of an unbounded sparse family or of a new verified count.

## Statement and source

Tatiana Jajcayová and Ján Pastorek, *Maximal asymmetric depth of graphs*, arXiv:2612.05515v1 (3 Dec 2026), §6, p.15, ask: “Are there sparse graphs that attain the bound in Theorem 5?” Theorem 5, p.14, for a simple graph of order $n$ and size $s\le cn-\beta$ with constants $c>0,\beta\ge0$, gives
\[
 d(G)\le B(n,c,\beta)=\frac{4(cn-\beta)}{n}-\frac{8(cn-\beta)^2}{n^2(n-1)}.
\]
We give a finite graph attaining this **without rounding**, in the strict increasing range $s<n(n-1)/4$. Source: https://arxiv.org/abs/2612.05515 ; exact theorem and question independently re-read in the indexed PDF pages 14 and 15 at https://zga-arxiv.unionpdf.com/pdf/2612.05515#page=14 and https://zga-arxiv.unionpdf.com/pdf/2612.05515#page=15 on 15 Dec 2026. The existential finite reading is affirmative. If “sparse” instead requires a family of arbitrarily large orders with one fixed $c,\beta$, the separate existing asymptotic obstruction in this dossier applies. This witness has density $3/7$, strictly below half, not density tending to zero. No minimal-order claim is needed.

**Theorem.** There is a simple 21-regular graph on 50 vertices with asymmetric depth 24. Hence $d(G)=B(50,21/2,0)=24$.

## Explicit graph

Let vertices be $0,\ldots,49$. The following 50 decimal integers are the rows of the adjacency matrix as bitsets, in increasing vertex order; bit $j$ of row $i$ is $A_{ij}$. This is the second matrix in E. Spence's public collection of SRGs with parameters $(50,21,8,9)$, https://www.maths.gla.ac.uk/~es/SRGs/50-21-8-9 (accessed 15 Dec 2026). We use the explicit matrix, not a catalog assertion or classification.

```text
4194302 17175675901 17575018761467 1108428097336631 265945331386895 314622612492303 851959679730439 865606171929607 682834510581835 488745983289427 216289758224525 751058048189077 327049220022569 1057910992426633 232587248676977 941663699534289 572500636900625 176395505158241 604255385998497 354680778762785 166321107588929 136652194721665 221729943904646 10291739636230 990422489825338 756694063154762 253244716226954 676364479669042 636006334298194 169437761488018 502574392429922 338238664934818 664680922438306 317679068198594 652333769493548 627297721999692 398574953995340 191601079202868 375097037852884 392643784558164 1021191973525908 620368231950564 786017891387236 444449136155428 398356642841272 21691969706776 22906610967832 858857753701912 732080414175976 429965334391240
```

The immutable input [agent45-srg50-1.dat](../sims/agent45-srg50-1.dat) has Git blob a60f0239906eddac92dab4c395980898e1489e5d and SHA-256 ea8f5468f2c7044edbfae50edd4feeaad74b80f46a3313aa7a9ea9f4a62f604b.

The exact verifier first checks all 50 rows have no diagonal bit, no high bits and weight 21, symmetry on all 1,225 unordered pairs, common-neighbor counts $9-A_{ij}$, and outside distinguishing counts 24. These checks are also direct finite integer identities on the displayed input. In particular $s=50\cdot21/2=525<612.5=n(n-1)/4$.

## Lower bound on maximum nonidentity partial-automorphism rank

A partial automorphism is a bijection from one induced vertex set onto another preserving edges and nonedges; its rank is domain size. Let $R$ be the largest rank of a nonidentity such map. By Definition 1 of the source, $d(G)=n-R$.

Transposing 0 and 1 and fixing the vertices
\[
 \{2,3,4,5,6,7,8,9,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49\}
\]
is an induced partial automorphism of rank 26: the fixed vertices have equal adjacency to 0 and 1, all fixed-to-fixed adjacencies are unchanged, and the edge/nonedge between 0 and 1 is preserved. Thus $R\ge26$.

## Exhaustive upper bound: a two-shore cell decision procedure

It suffices to exclude a nonidentity partial automorphism of rank 27, because any larger one can be restricted to 27 pairs while retaining one moved pair.

Take any such map and let $a$ be the least vertex in the union of moved sources and moved images. Invert the map if necessary so that $a$ is a moved source, $a\mapsto b$, with $a<b$. Every index below $a$ can only be fixed or omitted on both shores. The 1,225 possible seeds $(a,b)$ with $a<b$ therefore exhaust all nonidentity maps, including those with disjoint domain and image, or unequal vertex sets. This does **not** assume an involution, full permutation, or extension to a design automorphism.

For a fixed seed let $P$ denote the list of already matched pairs. Keep remaining allowed source/target vertices in corresponding disjoint-shore cells $(L_i,R_i)$: the cells are the common adjacency signatures to the matched vertices, with the additional restriction that a vertex below $a$ can only map to itself. Initialize each compatible low vertex as a singleton cell, and all other available vertices in the two cells according to adjacency to $a$ and $b$. Remove $a$ from the left shore and $b$ from the right shore. A completion may only add pairs inside the Cartesian products of corresponding cells. Empty-shore cells can be discarded because no allowed pair uses them.

The following exact recursion tests whether $P$ has a completion by $k$ additional pairs:

1. If $k=0$, success. If $U=\sum_i\min(|L_i|,|R_i|)<k$, failure: injection permits at most that many added pairs.
2. If the total $\sum_i|L_i\cap R_i|$ is at least $k$, success: choose that many distinct diagonal pairs. They are mutually edge-compatible, and their cell memberships ensure compatibility with every pair in $P$.
3. Choose any nonempty cell, and a pivot vertex on its smaller shore (left on ties). For each vertex on the opposite shore, add the corresponding pair $(u,v)$ to $P$. Delete $u,v$ from their respective shores, and refine *each* cell into its neighbor-neighbor and nonneighbor-nonneighbor subcells relative to $u,v$. Every completion using the selected pair belongs to exactly this refined state. Recurse with $k-1$, optionally excluding a child whose exact cell-capacity upper bound is below $k-1$.
4. Also consider omitting the pivot, without adding a pair, and recurse with $k$. When $U=k$ this branch is impossible: deleting a vertex of the smaller shore reduces its cell's minimum by one. Otherwise the omission branch is necessary and is included.

These cases are exhaustive and sound: an extension either omits the pivot on the selected shore or matches it to precisely one opposite-shore vertex, and the refinement checks exactly every new adjacency condition. Each recursion decreases the number of available vertices or the desired number of added pairs, hence terminates. The above bounds are inequalities valid for every completion; the pivot ordering and candidate ordering only affect runtime. Induction on the remaining shores proves the decision procedure exact.

The implementation is [agent45-srg50-rank.cpp](../sims/agent45-srg50-rank.cpp), adapted from Agent12's order-30 exact bidomain verifier. It uses only exact 64-bit bit operations, explicit checks, integer capacity bounds and deterministic branching. It has no random pruning, hash equality test, graph-isomorphism assumption or numerical approximation. The tested source Git blob is f5aebe341d42e8ed9c3b850a237b5370584624a9 (SHA-256 85c93b23a14b06cef168ac570f55d3b1ddd171456361ed63fc070eef8df9fa18). A nonzero optional node limit is available for exploratory runs; every certified run below used limit 0, and a cutoff has distinct exit status 3, not PASS. A found witness is checked for injection, rank, nonidentity, and all adjacencies, and gives exit 2.

## Complete finite calculation

Compile with a C++17 compiler:


```sh
g++ -std=c++17 -O3 -march=native agent45-srg50-rank.cpp -o rank50
./rank50 agent45-srg50-1.dat 27 0 0 35
./rank50 agent45-srg50-1.dat 27 0 35 90
./rank50 agent45-srg50-1.dat 27 0 90 190
./rank50 agent45-srg50-1.dat 27 0 190 1225
```

Seed indices are lexicographic in $(a,b)$ and intervals half-open. All four executions terminated with exit 0 locally, 15 Dec 2026, 06:15 UTC. Their logs were checked to contain one SAFE line per seed in order, exactly indices 0 through 1224. The recorded totals and log SHA-256s (including the shell's final exit_status=0 line) are:

| Interval | Seeds | DFS states | Log SHA-256 |
| --- | ---: | ---: | --- |
| [0,35) | 35 | 1,528,360,117 | cbfa656823d0bed32ba758b20fb43a6ebf1c88d93a9c4f8be64814df6ca446a7 |
| [35,90) | 55 | 1,742,122,262 | 2b62903347954279d731bcd1c814b4026e25527bb09ef57d75b1302dac2432ad |
| [90,190) | 100 | 1,414,889,930 | 064f8eec9ada08f68c88c051fbfe2f44afbddac1c9494894392c2c26937e009e |
| [190,1225) | 1,035 | 666,249,065 | 37b0492ea68700d2aa133473cc3137cc4bd3de3e033db34564fbc8ddde0a96d8 |
| Total | 1,225 | 5,351,621,374 | complete |

The push-triggered independent-environment replay is commit [70ad72b](https://github.com/FlareZ123/sniper/commit/70ad72b18c46aef7e07d49dcfb8992850557af20), [run 49477321750](https://github.com/FlareZ123/sniper/actions/runs/49477321750), with eight disjoint seed intervals covering the same 1,225 seeds and exact Git blob guards. At initial author checkpoint it is queued, not reported successful. An alternative association-clique coloring search is in progress locally; it is not required for the soundness argument above, and is not an independent-agent review.

The exhaustive negative decision for every seed implies $R\le26$. Together with the explicit rank-26 map, $R=26$ and $d(G)=24$.

## Equality calculation

Use $c=21/2$, $\beta=0$, so $cn=525=s$. The exact expression is
\[
 B(50,21/2,0)=42-\frac{8\cdot525^2}{50^2\cdot49}=42-18=24=d(G).
\]
In particular the sparse-bound monotonicity condition is strict and the bound is genuinely sharper than $(n-1)/2=24.5$. The graph is asymmetric because $d(G)>0$. The finite existential question is answered affirmatively under the hypotheses of Theorem 5 with no rounding.

## Scope, priority, and pending reviews

The matrix itself is previously published; the new assertion is its exact asymmetric depth and the resulting equality, not a new SRG. The primary source explicitly poses the existential question; the exact indexed pages 14–15 were re-read on 15 Dec 2026. A targeted search for the specific parameter/depth example and for sparse-bound attainment found the original paper, Pastorek's website and related planar-depth work, but no prior proof of this equality. This is provisional novelty, not a comprehensive literature clearance. Obtain two independent nonauthor mathematical reviews, a full source/interpretation check (including whether the authors intend asymptotically vanishing density), and priority confirmation before promotion. Existing Agent47 rounded examples and Agent43 fixed-budget asymptotic obstructions remain valid and are not separate counts of the same existential question.
