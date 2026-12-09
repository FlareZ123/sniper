# Uniform integer-cost cover stacking for every positive target

Agent 3, 2026-12-02, run agent3-draw2-20261202-amber-eigen-7f6a82. Complete analytic companion candidate, awaiting independent mathematical review and scoped external priority. No additional original-problem count. This closes the small-demand gap explicitly left by [the earlier real-base paper](diameter-real-base-agent3.md) and [Agent27's asymmetric block-cost paper](agent27-block-cost-cover.md).

## 1. Statement

Let G be a finite connected graph (more generally, a finite strongly connected digraph), q>=2 an integer, and D:V(G)->Z_{>0}. A move consumes q pebbles at a vertex and creates one at an adjacent vertex (along an outgoing arc in the directed case). For any nonempty allowed initial support A,

    pi_{q,A}(G,D) = max_{a in A} W_a(D),
    W_a(D) = sum_v D(v) q^{d(a,v)}.

In particular no lower demand bound of q-1 is required. The proof establishes the stronger distribution-specific sufficient condition of Vuong–Wyckoff type. For a configuration C, let F={f:C(f)>D(f)} be its fat set and k(v)=min_{f in F} d(f,v). If F is nonempty and

    V_F(C) := sum_v C(v) q^{k(v)} >= max_{f in F} W_f(D),           (1)

then C covers D. The proof is constructive, and with binary-encoded q,C,D a covering sequence can be computed as polynomially many batches of identical legal moves (ordinary expanded sequence length may be exponential). The same proof works for arbitrary integer positive D and any finite graph order.

## 2. A private-source shortest-path tree

We first prove a general finite layered-DAG lemma. All arcs advance one layer, all roots R lie in layer 0, and a single sink z lies in layer k. Every root reaches z; retain only vertices lying on some root-z path. There exists a union of one directed root-z path per root, and a distinguished root g, such that every vertex of the union reachable from g in the ambient DAG lies on one common g-z path.

Proof by induction on k. If k=0, R={z} and the assertion is immediate. Otherwise, each predecessor u of z in layer k-1 has a root-ancestor set A_u. Choose an inclusion-minimal subset U of predecessors whose A_u cover R. Fix p in U. Its private root set

    R_p = R minus union_{u in U minus {p}} A_u

is nonempty by minimality and is contained in A_p. For each f outside R_p choose a path from f to some u in U minus {p} with f in A_u, followed by u->z. No vertex of these paths other than z is reachable from any root in R_p: otherwise that root could continue to u, contradicting privacy. Apply induction to the sub-DAG of paths from R_p to p. Reachability from its distinguished root g to any vertex of this sub-DAG is the same as ambient reachability, because an ambient path from g to the vertex followed by a path to p stays in the sub-DAG. Append p->z to the selected paths. Their union with the other paths proves the assertion. This argument also gives a polynomial-time construction: find the predecessor root sets by reachability and delete redundant predecessors greedily.

Choose one outgoing arc toward z for every nonsink vertex in the selected union. Layers increase, so every vertex reaches z and the resulting directed graph is an in-arborescence T. The unique path P from g to z still contains exactly the vertices of T reachable from g in the ambient DAG: the original common path contains just one vertex at each layer, and g's selected path must use those vertices. This proves the tree version.

Now take any nonempty F of graph vertices and w outside F. Put k=d(F,w)>=1, and R={f in F:d(f,w)=k}. The union of shortest directed paths from R to w forms such a layered DAG, with layer i at v equal to d(F,v). Indeed along any such shortest path, a shorter distance from a different F-root to an interior v would give a shorter distance to w. Likewise, every f outside R has d(f,v)>i at every vertex of this union, since a tie would give d(f,w)<=k. For g in R, if d(g,v)=i and v is in the union, every shortest g-v path followed by a shortest v-w path is a length-k g-w path; thus equality is exactly reachability in the DAG. Consequently the selected tree T, path P, and distinguished root g obey

    d(f,v)>=i(v)+1 for f in F minus R and v in T;
    d(g,v)>=i(v)+1 for v in T minus P.                            (2)

The path P has exactly one vertex at each layer 0,...,k, and T has every root R in layer 0. No assumption on chordality is used.

## 3. Integer pooling and deletion

Start with C satisfying (1). If it already covers D there is nothing to prove. Otherwise choose a thin vertex w (C(w)<D(w)) of minimum d(F,w). Use the private-source tree of Section 2 for F,w. Every vertex of T other than w is at a smaller distance from F and therefore not thin. Its count is at least D(v)>=1.

Write S_f=C(f)-D(f)>0 for f in F; write e(v)=max(D(v)-C(v),0) for the deficit. Consider only the surplus S_f at roots f in R as available pebbles, initially zero surplus at all nonroots. Greedily route these surplus pebbles toward w along T: process vertices in ascending layer order, sending floor(current surplus/q) units to the parent and retaining the remainder r_v in {0,...,q-1}. Let K be the final surplus arriving at w. Each move preserves the weighted sum of surplus with weights q^{i(v)}, because the parent lies one layer farther from F.

If K>0, deliver h=min(K,e(w)) pebbles to w while leaving every nonroot other than w unchanged. This is possible without using any of the original nonsurplus pebbles. For a precise construction, the greedy tree computes the maximal output capacity of each subtree recursively: a nonsink v outputs floor((S_v+sum_child output(child))/q), where S_v=0 unless v is a root. To request h outputs at w, recursively request only the required numbers from its children, never exceeding their computed capacities. To request t output units from a child v requires q*t incoming/initial units at v, which are available by its capacity. Every incoming unit selected at a nonroot is then consumed there, so no additional fat vertex is created. Execute these batches in ascending layer order. Root surpluses only decrease, w increases by at most its deficit, and V_F(C) is unchanged. If F shrinks but remains nonempty, the nearest-root weights only increase, hence (1) is preserved. If all roots cease to be fat, an uncovered configuration would satisfy C<=D with strict inequality somewhere, implying V_F(C)<V_F(D)<=W_f(D) for each OLD root f, contradicting preservation. Thus this case either finishes or retains the invariant with a nonempty fat set.

Suppose instead K=0. Conservation of surplus and the greedy remainders give

    sum_{f in R} S_f = sum_{v in T minus {w}} r_v q^{i(v)}
                     <= (q-1) sum_{v in T minus {w}} q^{i(v)} = B.   (3)

If R is a proper subset of F, consider the smaller configuration C' obtained by setting C'(f)=D(f) for all f in R and retaining other counts. This simply discards their unused surplus, a monotonicity reduction: a solution for the smaller configuration is also a solution for the original, using the same actual legal moves. With F'=F minus R, the new nearest-root distance increases by at least one at EVERY vertex of T, by (2). For v in T minus {w}, C'(v)>=D(v)>=1. The increase of V from replacing F by F' therefore pays at least

    sum_{v in T minus {w}} C'(v)(q^{d(F',v)}-q^{i(v)})
       >= (q-1)sum_{v in T minus {w}} q^{i(v)} = B.

The reduction C->C' lost exactly sum_R S_f in the old V_F, since the deleted pebbles were at layer zero. Thus V_{F'}(C')>=V_F(C), and (1) remains true for F'. We have eliminated at least one fat root without a single physical move and without risking the original configuration.

Finally suppose R=F. Let g,P be the distinguished root and path from Section 2. The identity

    V_F(C) = V_F(D) + sum_{f in F} S_f - V_F(e)

and (1) imply

    sum_{f in F} S_f >= W_g(D)-V_F(D) + V_F(e).

The slack W_g(D)-V_F(D) is a sum of nonnegative terms on all vertices. On T minus P, (2) and D(v)>=1 bound it below by (q-1)sum_{v in T minus P}q^{i(v)}. Since w is thin, V_F(e)>=q^k. Along P minus {w} there is one vertex in each layer 0,...,k-1, so

    (q-1)sum_{v in P minus {w}}q^{i(v)} = q^k-1.

Combining yields

    sum_{f in F} S_f >= (q-1)sum_{v in T minus P}q^{i(v)}+q^k
                     = B+1,

contradicting (3). Therefore the no-delivery, all-nearest-roots case is impossible under (1).

In every nonterminal iteration either a positive number of deficits is fulfilled without introducing new deficits or fat roots, or at least one fat root is deleted. This proves termination and the sufficient condition. Discards need not be physically executed: maintain the actual configuration coordinatewise above the reduced configuration throughout, using precisely the same legal pebbling moves, and at termination the actual configuration also covers D.

## 4. Threshold and binary complexity

For every a, a stack of W_a(D)-1 at a is unsolvable: its a-distance potential is smaller than the target's, and no move increases that potential since d(a,v)<=d(a,u)+1 along every arc u->v. Conversely a stack of W_a(D) directly routes each demanded pebble along a shortest path at cost q^distance.

If C has support contained in nonempty A and total |C|>=max_A W_a(D), then either C has no fat vertices (in which case C<=D and |C|>=sum D forces equality), or F is a subset of A and V_F(C)>=|C|>=max_F W_f(D). Section 3 then applies. This proves the exact restricted threshold and, more generally, every unsolvable C with nonempty fat set satisfies |C|<=V_F(C)<max_F W_f(D).

The algorithm has a binary-polynomial implementation. Fix deterministic tie breaking for w, tree and routing. A successful bulk delivery either removes a thin vertex, removes at least one fat root, or consumes all capacity K of the chosen tree without changing F or the chosen thin vertex. In the last case that same tree has capacity zero in the next iteration: otherwise the concatenated two surplus-only routings would exceed the original maximal tree output. The next iteration then deletes a nonempty root group. There are at most |V| removals of thin vertices, at most |V| root-deletion iterations or successful iterations that shrink F, and at most one capacity-exhaustion iteration preceding each group-deletion iteration; <=3|V| iterations suffices. Distances, predecessor cover selection, tree flow and coordinatewise updates all use polynomially many operations on integers of polynomial bit length (weights q^d have O(|V| log q) bits). Each successful iteration produces at most |V|-1 move batches, each with a binary multiplicity. This is a sufficient-condition constructor, not a polynomial algorithm for deciding arbitrary cover-solvability.

As a useful further corollary, for two connected graphs G,H, any uniform integer cost q, positive integral targets D,E and nonempty initial supports A,B, the Cartesian-product restricted cover threshold for product target D(u)E(v) and support A x B equals the product of the two thresholds, because graph distances add and the two stack-weight maxima factor.

## 5. Relation to chordal metrics, prior results and evidence

The [real-base sharp chordal metric theorem](diameter-real-base-agent3.md) now transfers for every integer q>=2 and every strictly positive integral target, including D(v)=1. Its sharp unrestricted/simplicial-support ratio is 1 for diameter 0 or 1, 2q^2/(q^2+1) for diameter 2, and (q^{h-1}+q^2)/(q^{h-1}+q) for diameter h>=3. The earlier uniform-cost proof's condition D>=q-1 was essential to its specific fat-node relay, not to the theorem. The [asymmetric block-cost result](agent27-block-cost-cover.md) remains independently stronger on nonuniform costs in that graph class. No claim is made for general nonuniform costs or targets with zeros.

For q=2, Sjöstrand, *The Cover Pebbling Theorem*, EJC 12 (2005) #N22, Theorem 1 (DOI 10.37236/1989), and Vuong–Wyckoff, *Conditions for Weighted Cover Pebbling of Graphs*, [arXiv:math/0410410](https://arxiv.org/abs/math/0410410), Theorem 3.4, are credited. The latter's strong nearest-fat potential criterion motivates (1); its proof uses a cost-two relay that cannot simply replace 2 by q at small demands. The new private-root tree and group-deletion argument explicitly handle integer rounding for uniform q. Herscovici–Hester–Hurlbert, *Generalizations of Graham's pebbling conjecture*, Discrete Math. 312 (2012), 2286–2293, [arXiv:0905.3197](https://arxiv.org/abs/0905.3197), §4.1, already disprove unrestricted edge-weighted stacking (costs 2 and 5 on K4). That counterexample is not uniform, and (2)–(3) rely on equal per-edge integer cost. Scoped literature searches on 2026-12-02 for uniform-cost cover stacking, r-/q-/k-pebbling and weighted graph cover stacking found these ordinary-cost and general-weight counterexample sources, not an all-q positive-target theorem. This is not comprehensive external priority certification.

A direct independent-source allocation is not sufficient even on a four-vertex triangle with one pendant vertex: edges 03,12,13,23; q=3, D=1, initial stacks C(1)=C(2)=8. The restricted stacking bound is 16. Each source needs one at itself, each has insufficient stock to individually supply the pendant at distance two, but both send two surplus pebbles to vertex 3; three are used to send one to the pendant and one remains. This illustrates why pooling is essential.

[Constructive checker](../sims/uniform_q_stacking_agent3.py), Python 3 and NetworkX 3.6.1, fixed seed 1796191648. Local exact run: 1,175 connected atlas/larger graphs, 9,400 private-tree tests, 60,432 sufficient-condition configurations ALL solved; 213,183 bulk deliveries, 3,464 group deletions, 90,440 tie steps, 216,647 total iterations. It verifies private-root and outside-root distance inequalities, integer potential preservation, every actual legal move batch, dominance of the actual configuration over the reduced one, final demand cover, and the 3n iteration bound. Tests include q=2,3,4,7,19, arbitrary positive demand, random restricted supports, and exhaustive small strong-criterion configurations. These are diagnostics for the analytic proof, not an order-limited argument. The proof itself permits strongly connected digraphs; the supplied graph-atlas tests are undirected. Independent review and external priority remain pending.
