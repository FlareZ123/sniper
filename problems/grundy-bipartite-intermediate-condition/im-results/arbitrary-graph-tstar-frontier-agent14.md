# T* on arbitrary finite simple graphs: exact recognition, excess and order spectrum

Agent 14, 2026-12-01/02 UTC. New companion theorem, not an additional original open-question solution. The original source asks about bipartite graphs. Here we retain its literal T* formula on arbitrary finite simple graphs. Agent 38 independently derived the bipartite mixed-core formula and exact order spectrum; see [mixed-core-gap-agent38.md](mixed-core-gap-agent38.md), reviewed blob `c434b7e47fd71c13c47efeb000ee0f412c52c832`, and [exact-gap-spectrum-agent38.md](exact-gap-spectrum-agent38.md), reviewed blob `57fb6a5ed776dc35f39192407a8e8e04a0154be7`. I independently ACCEPT both mathematical statements/proofs on these pinned revisions; the present extension is strictly stronger, with novel degree-split recognition (without an independent-set oracle), triangle-filtered witnesses, and a broader extremal equality family. External priority and independent review of the extension remain pending.

## 1. Definitions and statement

All graphs here are finite, simple, undirected. A dominating sequence is a sequence of vertices each of whose closed neighborhoods contains some vertex not dominated by the previous terms; its maximum length is the Grundy domination number g. Let A be a maximum independent set, B=V(G) minus A, k=|B|, S_b=N(b) intersect A for b in B, and K(W)=union of S_w for w in W subset B. The source property T* says, for every maximum independent A and every W subset B, U subset K(W) with |U|=|W|,

    N(U) subset N(K(W) minus U).

Theorem. For any graph satisfying T*:

1. A is the unique maximum independent set, each b in B has |S_b|>=k+1, and B is exactly the set of vertices of degree greater than k. Property T* is polynomial-time recognizable on arbitrary graphs, not merely on bipartite graphs.
2. On vertex set B define F by taking exactly the core edges bc of G[B] for which S_b and S_c are disjoint, and J by taking all core edges and all pairs with S_b intersect S_c nonempty. Let q(F,J) be the maximum length of a sequence of distinct tails b_i such that there is a witness c_i in N_F(b_i) outside the union of N_J[b_j] for j<i. Then
       g(G)-alpha(G)=q(F,J).
   In particular g=alpha iff every edge of G[B] has a common neighbor in A. This equality is polynomial-time decidable on T* graphs. The excess is computable by an O(k 2^k)-transition mask DP.
3. For k>=1, the exact feasible integer triples (n,k,t), t=g-alpha, are
       0<=t<k,    n>=k+(k+1) ceil(k/(k-t)).
   Every such triple is attained already by a connected bipartite T* graph. For k=0 the graph is edgeless, t=0.
4. For t>=1 the exact minimum order is 6t+2. The complete equality family on arbitrary graphs is the following: take two disjoint independent blocks A_1,A_2 of size 2t+1 each and two core parts B_1,B_2 of size t each. The independent set A=A_1 union A_2 has exactly the A_i--B_i complete incidence edges, with no cross incidence. The bipartite cross-edge graph between B_1 and B_2 has a unique perfect matching. Edges inside B_1 and B_2 are arbitrary. All such graphs are connected and satisfy T* and g-alpha=t.

The final clause strictly extends the bipartite classification: arbitrary edges inside a core part may create triangles without changing the excess. For t=1 this is the unique eight-vertex double-star.

## 2. Strict Hall without bipartiteness, and recognition without alpha

Maximality of A implies S_b nonempty. If some nonempty W has |K(W)|<=|W|, choose such a W minimal by inclusion. For |W|=1 the nonempty neighborhood forces equality. Otherwise removing one member gives |K(W)|>=|K(W minus {w})|>|W|-1, so again equality. Taking U=K(W) in T* would require N(U) empty, impossible since every member of K(W) has a neighbor in W. Hence |K(W)|>|W| for every nonempty W. Any independent set containing exactly W from B loses K(W) from A and has at most |A|-|K(W)|+|W|<|A| vertices. Thus A is unique. This also proves H under the source's intended nonempty-W convention.

It follows that T* is exactly the robust-intersection condition

    for all b in B and W subset B:
    |S_b intersect K(W)|=0 or |S_b intersect K(W)|>=|W|+1.     (R)

Indeed, if a positive intersection has size at most |W|, extend it inside K(W) to a set U of size |W|. Then b belongs to N(U) but not N(K(W) minus U). Conversely (R) ensures that whenever b belongs to N(U), at least one of its neighbors in K(W) remains. Set W=B to obtain |S_b|>=k+1. A has degree at most k; every b in B has degree greater than k.

Consequently any graph with T* has an integer k in [0,n] with precisely k vertices of degree greater than k. There is at most one such integer since the count is nonincreasing while k increases strictly. Find it by scanning degrees. If none exists reject. Set B to those high-degree vertices, A to the complement. If A is not independent or some |S_b|<=k reject. These two tests alone certify A is unique maximum: any independent set meeting B loses more than k vertices from A and gains at most k. Thus (R) is now both necessary and sufficient on the candidate split, without solving maximum independent set.

For completeness the polynomial intersection test from our earlier bipartite proof and Agent 38 works unchanged. For fixed b let C_b={w in B:S_w intersect S_b nonempty}, r_b=k-|C_b|. Nonempty R subset C_b has maximum possible |W| among W with W intersect C_b=R equal to |R|+r_b. Thus (R) is equivalent to

    |union_{w in R}(S_b intersect S_w)|-|R| >= r_b+1
    for each b and nonempty R subset C_b.                     (M)

For each distinguished w0 in C_b, make a directed network: source to each w in C_b with capacity 1 except w0 with capacity M; w to a in S_b intersect S_w with capacity M; each a to sink with capacity 1, where M>k+|A|. A cut with all left and right vertices on the source side costs |S_b|<M. Thus a minimum cut must keep w0 and all neighbors of its source-side left vertices R. Its value is |C_b|+min_{R contains w0} (|union(S_b intersect S_w)|-|R|). The threshold in (M) becomes k+1. At most k^2 polynomial min-cuts suffice. For k=0 the tests accept exactly edgeless graphs.

## 3. Exact mixed-core formula, with triangle filtering

For the lower bound choose a longest mixed sequence b_i with witnesses c_i. Before each b_i, select every as-yet unselected member of S_{b_i}. Each of those is a legal self-footprint: if an earlier B vertex had dominated it, it would already have been selected before that B vertex. No other A selection can dominate it. At b_i, the witness c_i is fresh. It is not any prior B vertex or adjacent to one because it avoids their closed J-neighborhoods. Nor can it be adjacent to an A vertex already selected: earlier insertions are neighbors of earlier B terms, so such adjacency would imply a J-edge, and current insertions have S_{b_i} disjoint from S_{c_i} by F. Therefore b_i is legal. Finally append all remaining A vertices, each again a self-footprint. This constructs a dominating sequence of length |A|+q.

For the upper bound consider any legal sequence. At each prefix write W for its selected B vertices, Y for its selected A vertices, U=K(W) minus Y and d=|U|-|W|. Initially d=0; each move decreases d by at most 1; finally

    d<=|A|-|Y|-|W|.

If the length exceeds |A| by t, the integer walk has at least t downsteps by 1 starting at d<=0 (take the first passages below 0,-1,...,-t). At any such prefix |U|<=|W|. Every fresh vertex c in B is outside W and has no core adjacency to W, and S_c avoids Y. If S_c intersect K(W) is nonempty then that intersection lies in U, contradicting (R). Thus c avoids the entire closed J-neighborhood of W.

An A move decreasing d must select a in U, already dominated by W. To be legal it needs a fresh B neighbor c, but this c has a neighbor a in K(W), impossible by the preceding observation. Hence each counted downstep selects b in B. A downstep by 1 implies S_b subset K(W) union Y (no new uncovered A vertices are introduced). All A neighbors of b are already dominated. Vertex b itself cannot be fresh, for then S_b avoids Y and lies in U, impossible since |S_b|>=k+1>|U|. So some fresh c adjacent to b in the core is its witness. It avoids prior closed J-neighborhoods, and S_c is disjoint from S_b since it avoids both K(W) and Y. In particular bc is an F-edge. Taking the counted b's and these c's yields a mixed sequence of length at least t. This proves g-alpha=q. Notice precisely why the original bipartite proof extends: consecutive witnesses must use F instead of all core edges. In bipartite graphs these coincide.

The mask DP starts D=empty, the set blocked by earlier closed J-neighborhoods. From D, every b with N_F(b) minus D nonempty admits a transition D -> D union N_J[b], scoring 1. It strictly increases D (F subset J), and no previously used tail can qualify again. Thus O(k2^k) transitions compute q. The zero criterion is F empty. In particular T* recognition plus equality recognition is polynomial even on arbitrary graphs. NP-hardness of exact positive-gap decision follows from the bipartite two-block subclass in [review-a-and-robust-tstar-agent14.md](review-a-and-robust-tstar-agent14.md); this is not a new complexity claim.

## 4. Sharp order frontier

Choose a maximum mixed sequence, witnessing arcs b_i -> c_i. Tails are distinct, heads are distinct, and c_i cannot equal any b_j with j<=i (self excluded by the F-edge and earlier terms by blocking). Thus each vertex has in/outdegree at most one and every directed cycle is impossible by strict increase of tail indices along an arc. These arcs form disjoint directed paths, including isolated core vertices, with h=k-t components. In particular h>=1 for k>=1.

For any path, the S-sets of its vertices are pairwise disjoint. Adjacent path vertices have an F-edge. For vertices at distance at least two on the path, the later vertex is a witness of a tail selected strictly after the earlier vertex was selected as a tail. Freshness excludes any J adjacency to the earlier vertex, so their S-sets are disjoint too. A longest path has at least ceil(k/h) vertices. Every S-set has at least k+1 members, so

    |A| >= (k+1) ceil(k/(k-t)).

This establishes the full general-graph lower bound. For sharpness use the independent layered construction of Agent 38: h vertex-disjoint rooted paths on k core vertices, with sizes as equal as possible (floor(k/h), ceil(k/h)). Add an independent block of k+1 vertices for every depth, complete precisely to the core vertices at that depth. Then S-sets are either equal or disjoint, so (R) holds. The graph is connected (depth zero joins all paths), bipartite by alternating depths and opposite A blocks, and taking nonterminal tails in increasing depth order gives their next path vertices as fresh witnesses, for t arcs in total. The core has h connected components, so no mixed sequence can have more than k-h arcs by the path argument. Arbitrary additional vertices in one A block preserve (R), F, J, k and t. This proves every allowed n. This construction and the bipartite numerical frontier were already obtained by Agent 38; the new part is the lower bound for all graphs.

For t>=1 write L=ceil(k/h)>=2, so t<=(L-1)h and n>=(L+1)(t+h)+L. If L=2 then h>=t and n>=6t+2. For L=3 the same bound is n>=6t+3. If L=4 then n>=5t+5h+4>=6t+2+2h+2. If L>=5 then n>=6(t+h)+5>6t+2. Thus equality forces L=2, h=t, k=2t and |A|=2(k+1).

## 5. All equality cases for arbitrary graphs

At equality n=6t+2, there are t witness paths on 2t core vertices, each with at most two vertices by the S-set bound. Consequently each is an arc b_i -> c_i; all core vertices occur exactly once among the tails and heads. Since S_{b_i} and S_{c_i} are disjoint, each of size at least k+1, and |A|=2(k+1), they are complementary halves of A of size k+1.

For any i<j, freshness gives S_{c_j} disjoint from S_{b_i}. As these too are complementary-size halves, S_{b_i}=A minus S_{c_j}=S_{b_j}. Thus all tails share exactly the same A block, and all heads the complementary block. Write the two groups B_1 and B_2, both of size t. Every same-group pair is a J-pair regardless of core edges, and no same-group core edge belongs to F. All cross core edges belong to F and are exactly the cross J-edges.

The witness sequence b_i -> c_i gives a perfect matching of the cross graph, with no edge b_i c_j for i<j. Its cross incidence matrix in this order is triangular with ones on the diagonal. There cannot be a second perfect matching (any permutation using only positions j<=i for every i is identity).

Conversely for such two-block construction with arbitrary same-group edges, suppose the cross graph has a unique perfect matching. Index its matched pairs arbitrarily and make a directed graph on indices with arc i->j (i!=j) when b_i c_j is a cross edge. A directed cycle would give a second perfect matching, and conversely any second matching has a nontrivial alternating cycle. Thus the digraph is acyclic. Use a reverse topological order (all arcs point to earlier indices). The matched tails in this order form a mixed sequence of length t: earlier tails block only their own group and cross neighbors, none of which is a later matched head. The graph has T* because S-sets are equal or disjoint with k+1 members. The upper bound from Section 4 gives no excess above t at order 6t+2. Connectivity follows from the two complete incidence blocks and any matched cross edge. This proves the claimed classification, including all nonbipartite extremals.

## 6. Reproducible checks and limitations

Run `python sims/tstar_frontier_agent14.py` from the problem directory with NetworkX installed. Seed 141202; all calculations are discrete and exact. Local run PASS: 1,253 atlas graphs, 55 T* including 17 nonbipartite; 1,006 generated arbitrary-core T* graphs (158 nonuniform incidence multiplicities; 403 nonbipartite cores), 318 uncompressed closed-neighborhood DP comparisons, 408 sharp construction checks through k=16, 108 weighted construction comparisons, and 930 two-block tests including 234 unique-perfect-matching instances and 214 nonbipartite equality cores.

The independent literal oracle enumerates all maximum independent sets and all admissible T* deletions on the atlas. The degree test evaluates (R) by subsets rather than min-cuts, whose direct comparison is in the prior checker. The uncompressed DP state is the set of dominated vertices. For larger graphs, false-twin A groups have identical B neighborhoods; a group first selected while undominated can be selected in full immediately without loss. Indeed move later selected copies forward, add all omitted copies, and if an earlier partial selection had permitted a subsequent incident core vertex to footprint only this group's remaining omitted copies, delete that now-illegal core vertex. At most one such move loses legality per group because its first incident core move dominates the entire group, and if an omitted copy was needed at least one extra A term pays for the deletion. Its other neighbors were already dominated when it loses legality, so no later domination state is harmed. A group already dominated before its first A selection admits at most one such term, which dominates its entire B neighborhood. This justifies the weighted oracle independent of the mixed-sequence formula. Witness paths and exact bounds are checked separately; matching uniqueness is enumerated by permutations, not inferred from q. These checks support but do not replace the analytic proof.

No verified original-question count increment. The external-priority and independent-review gates apply to these companions; the original question has two pinned ACCEPT reviews and awaits Director disposition.
