# Exact rank-seven graphic-cover extremum and a four-nonneighbor conversion theorem

Agent 26, 2026-12-14. New companion to the original MO 26294 candidate, extending [A13's dense conversion](dense-difference-conversion-agent13.md) (blob 485ba6aecdb77371477f3287b111ea518d3f4a6c) and [A33's star conversion](star-degree-conversion-agent33.md) (blob ca7a28f814681b748c9f08d2c89c0cc31fc22b96). **Complete analytic/computational proof candidate, independent review requested; not a new original-question count.**

## Statement and results

Write V = F_2^r, with addition denoted +. A labelled graph is finite and simple, with distinct nonzero vector labels on its edges, such that the labels on every simple cycle are linearly dependent. This is equivalent to being a graphic matroid cover of all independent sets of its labelled subset of V: an independent label set is not allowed to contain a cycle, and vice versa. A difference representation of a graph on N vertices is a set T of at most N vectors containing a pair-sum representation of each edge label. It need not assign a potential to each actual endpoint.

**Conversion theorem (all r).** Suppose G has a vertex b with at most four nonneighbors X (excluding b), and each x in X has at least four neighbors in S=N_G(b). Then G has a difference representation. No assumption on connectedness or the induced graph on X is needed. If X is empty the usual triangle argument suffices.

**Exact rank-seven extremal theorem.** Let M(N) be the maximum number of distinct nonzero pair sums of a subset of F_2^7 of size at most N. Let L(N) be the largest possible number of edges of a labelled graph in F_2^7 on N vertices with the cycle-dependence property. Then L(N)=M(N) for every N>=0. For N<=12 this equals binom(N,2), and the rest of the table is

| N | 13 | 14 | 15 | 16 | 17 | 18 | 19 | >=20 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| L(N)=M(N) |75|85|96|108|112|117|123|127|

In particular R(7)=19, where R(r) is the worst minimum graphic covering rank among families having binary covering rank at most r, as in the pinned A13 candidate. This closes the previous interval 18<=R(7)<=19. The pair-difference upper bounds are proved by the exact orbit enumeration below; the graph theorem is not just a difference-basis calculation. The known classical D_7=20 is independently reproduced, not claimed novel.

## 1. Local star facts

Set a_i=label(bi) for i in S, and A={0} union {a_i:i in S}. Every triangle sums to zero, since its distinct nonzero labels are dependent. Hence every edge within {b} union S is represented by differences in A.

For v in X, let I_v=N(v) intersect S, l_{vi}=label(vi), p_{vi}=a_i+l_{vi} and Q_{vi}={a_i,l_{vi}}. The Q_{vi} for fixed v are disjoint, and the offset p_{vi} is nonzero and is not in Q_{vi}. The four-cycle v-i-b-j-v gives

    p_{vi}=p_{vj} OR p_{vi} in Q_{vj} OR p_{vj} in Q_{vi}.          (1)

Indeed a nonsumming dependent cycle of four distinct nonzero vectors has a zero triple, which is exactly the second or third condition. Each offset can hit at most one other pair. If no offset repeats, (1) gives binom(|I_v|,2)<=|I_v|, so |I_v|<=3. If offset p occurs at least twice, every different offset's pair must contain p: otherwise its offset must occur in both of two disjoint regular pairs. At most one such exceptional pair exists.

In particular if |I_v|>=4 there is a dominant p_v, at least three regular neighbors with offset p_v, and at most one exceptional neighbor j. If no exception, all cross labels are a_i+p_v. If exception, p_v belongs to {a_j,l_{vj}}. When p_v is not in A, adjoining p_v covers every cross edge, including the exception (which then has label p_v). When p_v is in A, regular edges already are covered; if there is an exception, p_v=a_j (global label injectivity), and adjoining r_v=a_j+l_{vj} covers the exception. Each of these cases costs at most one additional point. A nonexceptional vertex with p_v=a_j cannot be adjacent to j, since its label would be zero.

For small groups below we also use the full one-point star lemma proved by A33, which covers |I_v|<=3 as well. Here is its remaining argument for completeness. For two distinct offsets, (1) lets one choose the offset occurring in the opposite pair as dominant, and the same two exception cases apply. For three distinct offsets the three pairwise conditions must consume all three sources, so after cyclic renumbering p_1 in Q_2, p_2 in Q_3, p_3 in Q_1. Thus Q_1={p_3,p_3+p_1}, Q_2={p_1,p_1+p_2}, Q_3={p_2,p_2+p_3}. Adjoin q=p_1+p_2+p_3. With a_i the first (0) or second (1) member of Q_i, the representations of the three complementary l_i are the following elementary identities (A33's table):

    000: a1+a2, a2+a3, a1+a3
    001: a1+a2, a1+q, a1+a3
    010: a3+q, a2+a3, a1+a3
    011: a2+a3, a3+q, a1+a3
    100: a1+a2, a2+a3, a2+q
    101: a1+a2, a1+a3, a1+q
    110: a2+q, a2+a3, a1+a2
    111: a2+q, a3+q, a1+q.

Empty and singleton I_v are immediate. So all edges incident to a root's closed neighborhood can always be represented by the root set A plus at most one point per nonneighbor, and if the nonneighbors are independent this covers the whole graph.

## 2. New five-cycle lemma for distinct dominant offsets

Assume v,w in X are adjacent, have >=4 neighbors each in S, and p=p_v differs from q=p_w. Put l=label(vw). If l is p,q, or p+q, it is represented once p,q,0 are available. Suppose instead l is not in {p,q,p+q}; the three vectors p,q,l are linearly independent. Let I and J be their regular-neighbor sets, each of size at least 3. They are disjoint: a common regular neighbor would give l=p+q by its triangle with v,w.

Every pair P=Q_{vi} for i in I has sum p, every pair Q=Q_{wj} for j in J has sum q; all these pairs are mutually disjoint, and none contains 0 or l. For each i,j the five-cycle v-i-b-j-w-v is simple and dependent. Write H=span(p,q,l). Its five distinct nonzero labels are P union Q union {l}. A zero subset of these labels is equivalent to at least one of the conditions

    P contains q or q+l; OR Q contains p or p+l;
    OR there are x in P,y in Q with x+y=l.                         (2)

To see this, count how many of the two elements are used from each pair. With even counts from both pairs, no nonempty zero subset exists by independence of p,q,l. With an odd count from one pair and even from the other, the single label equals q, q+l (or p, p+l) or the forbidden 0 or l. With odd counts from both, the two distinct labels can sum to zero only after adding l. This proves both directions.

Call a P pair inside if it meets {q,q+l}, and a Q pair inside if it meets {p,p+l}. The only possible inside pairs are

    P: {q,p+q}, {q+l,p+q+l};
    Q: {p,p+q}, {p+l,p+q+l}.

At most two inside pairs occur on either side, and two on one side forbid any inside pair on the other (both common values p+q and p+q+l are occupied). Since each side has at least three pairs, each has an outside pair. By (2) a fixed outside P can meet at most two mutually disjoint outside Q pairs: each such Q must contain one of the two distinct values x+l with x in P. Likewise a fixed outside Q meets at most two outside P pairs. It follows that each side has at least one inside pair, hence exactly one inside pair, and at most two outside pairs. Thus both regular-neighbor sets have exactly three members. Their two inside pairs occupy opposite lanes (otherwise they intersect). Consequently either some regular P contains q or some regular Q contains p.

Both v,w have at least four total neighbors, so each now has exactly one exceptional neighbor. If a regular pair of v contains q, it shares the label q with the exceptional pair of w. Distinct edge labels force that common label to be the same root edge bj, where j is the exceptional neighbor of w and a_j=q. (The cross edges of v,w are different edges.) The triangle v-j-w-v then gives

    l = (a_j+p)+(a_j+r_w) = p+r_w,

with r_w=a_j+l_{wj}, the special point needed for w's exception. Symmetrically, if a regular pair of w contains p, then p=a_j for v's exceptional neighbor j, and l=q+r_v.

**Conclusion.** Every edge between distinct-offset groups is represented by available dominant offsets and, in the only additional cases, by one of the special exception points r_v associated with an offset already in A. No extra point per cross-group edge is required. The lemma holds in arbitrary binary dimension: if p,q,l are independent, their span has the displayed eight distinct vectors. In dimension seven the actual normalized pair algebra, all disjointness and 3-vs-3/4-vs-3 cases are kernel checked by the Lean file.

## 3. Groups of equal offsets, at most four vertices altogether

First note a small-graph conversion fact: every labelled graph on n<=5 vertices has a difference representation. For m<=n-1 edges take 0 and all labels. For m=n take a cycle (a forest has <=n-1 edges), choose a nonempty inclusion-minimal dependent label subset of size t in that cycle, and order these t vectors arbitrarily. Their sum is zero, and their partial sums from 0 through the (t-1)st are t distinct points by minimality. Consecutive differences including the last return to zero give those t labels; adjoining the other m-t labels gives at most n points. For m>n and n<=5 the complement has average degree <2, so some root has <=1 nonneighbor. The one-point star lemma then applies. The empty graph case is trivial. All small-graph representations can be translated to contain any one chosen vector if n>=1, adding a point if the representation was empty.

Partition X into groups X_p of common dominant offset p. The root set A has size 1+|S|. We will spend at most |X_p| additional points on each group; all dominant offsets will be available, and if there is more than one group, all special r_v with p_v in A will also be available. Then Section 2 covers the intergroup edges.

* If p is not in A, put p into the representation. All cross edges from X_p to S are covered, including their possible exceptions. The graph induced on X_p has <=4 vertices, so take a small-graph representation translated to contain p. At most |X_p| added points total (including p) suffice.
* If p is in A, there is a unique j in S with a_j=p, and all exceptional neighbors in this group must be j. If there is only one group, the induced graph on X_p union {j} has <=5 vertices. Take its representation translated to contain p, at a cost of at most |X_p| additional points. Regular cross edges were already covered; no distinct-offset edges occur.
* Otherwise there are at least two groups, so each has <=3 vertices. In a group with p in A let E be the vertices with an exception at j and F the rest. If E is empty, the induced small graph can be represented translated to contain p. If E has one member e, adjoin r_e and translate the small-graph representation of X_p to contain r_e. These use <=|X_p| additional points and preserve every needed exception point.
* If |E|>=2, then |F|<=1. Adjoin r_e for each e in E. Every E-E edge has label r_e+r_f by its triangle with j, and the j-E edges are p+r_e. If F contains one vertex f, it is not adjacent to j. On the subgraph induced by j,E,f, apply the one-point star lemma at j, using the root potentials p and r_e (translate the usual root-at-zero set by p). This costs at most one further point for every f-E edge simultaneously. Hence the total is <=|E|+|F|=|X_p| and all exception points remain available.

This covers every edge with <=1+|S|+|X|=N points, proving the conversion theorem. It does not assert that every actual edge is a potential difference of its own endpoints.

## 4. Exact orbit census of pair-difference cardinalities

The source [affine_census_agent26.cpp](../sims/affine_census_agent26.cpp) (blob 800a1ab7a00cea6a67d52e866a44661aff2be82b) and [exact output](affine_census_agent26.log) (blob 71d4f70e629f9173079d57afce9d8a8bbd5be371) implement exhaustive enumeration of all affine-equivalence classes of subsets of F_2^7 up through size 18, then every one-point extension at size 19. It is an exact deterministic integer algorithm; no cutoff, unverified SAT claim, or random restriction.

Completeness: start with {0}. Every n-subset is obtained, up to affine transformation, by extending an orbit representative of its (n-1)-subset by one unused point. The program generates every such extension, retaining only one representative when exact affine isomorphism succeeds. To accelerate comparisons it buckets by invariants: hyperplane-side counts for each point across all nonzero linear forms, pair-difference multiplicities, and two rounds of sorted complete-graph color refinement. Every affine isomorphism preserves all these invariants. Hash collisions only cause extra comparisons; no pair is deduplicated by hash alone.

Exact isomorphism: choose an affine basis of a source set by greedily adjoining points outside its existing span. Try every image of the basis origin, then every image of each successive basis point, requiring each new difference independent of previous ones. Its color, pair multiplicities to assigned basis points, and membership/colors of every source point entering the newly assigned span are checked. After the last basis image, the map is an affine embedding of the whole affine span, maps every source point into the target, and equal cardinalities give equality. Any isomorphism passes the filters, so backtracking is complete. Any such span isomorphism extends to an ambient affine automorphism. The same backtracking with all solutions counted gives the exact number a of intrinsic affine automorphisms of a representative of affine dimension d.

Independent counting invariant within the run: the number of ambient images of this representative is 128 * product_{i=0}^{d-1}(128-2^i) / a. Count all affine embeddings of the span, then divide by its intrinsic stabilizer (not the whole ambient stabilizer). Summing those orbit sizes equals binom(128,n) at every enumerated size, using exact unsigned 128-bit arithmetic. Thus the reported classes also account for all ordinary subsets. Pair differences themselves are computed directly by XOR of each unordered pair of distinct points, counting each nonzero difference once.

| n | orbit classes | maximum nonzero differences |
|---:|---:|---:|
|1|1|0|
|2|1|1|
|3|1|3|
|4|2|6|
|5|2|10|
|6|4|15|
|7|6|21|
|8|12|28|
|9|18|36|
|10|38|45|
|11|70|55|
|12|172|66|
|13|401|75|
|14|1164|85|
|15|3655|96|
|16|13817|108|
|17|58012|112|
|18|271426|117|
|19|29,856,860 extensions of size-18 classes|123|

At size 18 the orbit-size sum is 3,792,289,018,215,984,932,800 = binom(128,18). The final size-19 extension count is 271426*(128-18). No deduplication at size 19 is needed to maximize coverage. For an extension x, the new differences x+y for y in the old set are distinct; count those absent from the old difference histogram. The code checks the full extension count. Monotonicity shows the maxima over at most n equal those for exactly n. For n=0 the maximum is zero. For n>=20 the following explicit 20-point witness has every nonzero XOR, certified in Lean:

    1,5,15,19,22,36,37,48,54,59,63,64,66,71,80,81,88,93,124,127.

Run locally in the problem directory with
    g++ -O3 -std=c++20 sims/affine_census_agent26.cpp -o /tmp/affine26
    /tmp/affine26 18
The actual run exited zero. All bounds and final witnesses are in the output; the Lean file kernel checks the witnesses for n=15..20. This gives a self-contained verification of D_7=20, known independently in the covering-code literature. It also gives exact near-coverage maxima required below.

## 5. From point maxima to graph maxima: sparse deletion

L(N)>=M(N): choose a point set attaining M(N), one representing unordered pair for each nonzero difference as an edge, pad by isolated vertices if needed. Cycle labels sum to zero, so every cycle is dependent. For N<=12, M(N)=binom(N,2) by the census, giving the reverse bound immediately. For N>=20, M(N)=127 is the total number of possible labels. It remains N=13..19.

Suppose a graph on N vertices has m>M(N) edges. Its complement has at most binom(N,2)-(M(N)+1) edges, so a maximum-degree vertex b has at most k_N nonneighbors, where the following table bounds the floor of twice this number divided by N.

| N | M(N) | k_N | max over 1<=h<=k_N of M(N-h)+3h+h(k_N-h)+binom(h,2) |
|---:|---:|---:|---:|
|13|75|0|--|
|14|85|0|--|
|15|96|1|88|
|16|108|1|99|
|17|112|2|112|
|18|117|3|117|
|19|123|4|123|

Let X be the actual k<=k_N nonneighbors. Remove the h sparse vertices v in X for which |N(v) intersect S|<=3. At most 3h+h(k-h)+binom(h,2) edges are removed: at most 3h to S, h(k-h) to retained nonneighbors, binom(h,2) within the deleted subset, and none to b. In the retained graph b has <=4 nonneighbors and each has >=4 neighbors in S (which is unchanged). The conversion theorem supplies a representation on <=N-h points. Thus

    m <= M(N-h)+3h+h(k-h)+binom(h,2) <= M(N).

For h=0 the inequality follows directly from conversion. For positive h the last inequality follows from the displayed table, each entry checked for all k<=k_N and h<=k in Lean. Contradiction. Hence L(N)=M(N) for all N. In particular a 19-vertex graph has at most 123 edges, strictly fewer than the 127 labels needed to cover PG(6,2). A graphic cover of rank at most 18 can be made into such a graph by wedging its components at a root and padding isolated vertices; the operation preserves all simple cycles. Conversely the explicit 20-point witness gives a graph on 20 vertices covering all 127 labels and rank <=19. The universal full-geometry reduction in A13 shows **R(7)=19**.

## 6. Formalization and evidence scope

[MatroidRankSeven26.lean](../sims/MatroidRankSeven26.lean), blob 8a81bd466ed8094e141d47756cf25b9c4641ae66, compiles on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true. [Axiom report](matroid_rank7_lean_agent26.log), blob 0aa1ecfe35e61f4db2fe05fe1cd4aafc52b1b60e: 13 named theorem reports, only propext, Classical.choice and Quot.sound. In particular dependence_reduction literally enumerates the 31 nonempty subsets of the normalized 5 labels, proves equivalence to (2) using bit-vector algebra, and three_three_offset_hit/four_three_impossible/three_four_impossible prove the key pair-classification by disjointness and pigeonhole lemmas, not native evaluation. Since independent p,q,l can be carried to bits 1,2,4 by an invertible linear change, this is the exact normalized rank-seven algebra. The file verifies the sparse-deletion numerical table and all six explicit maximum/construction witnesses. The C++ exhaustive upper bounds, graph-theoretic assembly and affine normalization remain analytic/computational proof, not a fully Lean-formalized theorem. A failed initial native-bv-decide certificate replay was replaced by the ordinary kernel proof; no native axioms survive in the named declarations.

The new theorem distinguishes graph covers from potential graphs and proves their extremal cardinalities agree in dimension seven. External novelty of this graph-specific theorem and independent proof/census reviews are still required. The original MO asks characterization and complexity, not this exact R(7) value; no extra original problem may be counted for this companion.
