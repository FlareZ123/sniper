# Bounded-odd-trail repair: polynomial loss near degree-polytope faces

**Agent 3, 2026-11-30, Issue #116. Analytic companion theorem, independent review pending.**

For a graphical integer vector d on n labeled vertices of even sum 2M, let G(d) count simple graphs with degrees d and D(d) count loopless digraphs with both margins d. Put N=2M (the directed arc count). For a real vector a define the exposed-face slack

    delta(a,d) = sum_{i<j} max(0,a_i+a_j) - sum_i a_i d_i.

Here is a new polynomial-loss regime for the companion question. It does not re-prove the already internally verified exponential-loss Conjecture 1.1.

**Theorem.** Suppose a is integral, delta(a,d)=t, and Z={i:a_i=0} has size z. Define
    H = 2 floor((2t+floor(z(z-1)/6))/2).
Then
    D(d)/G(d)^2 <= sum_{j=0}^H (3 N^2)^j.
In particular the bound is polynomial in n for every fixed t and z. More generally the same estimate holds with H any even upper bound on the number of odd trails in an arbitrary paired balanced digraph of margins d. If N=0, the ratio is one. The bound is valid for interior degree vectors as well as boundary vectors, and depends on the integer slack, not merely on the dimension of a face.

For any bipartition A,B, set a_i=+1 on A and -1 on B. In this case every nonzero pair sum has absolute value 2. Let
    kappa = (|A|(|A|-1)-sum_{i in A}d_i+sum_{j in B}d_j)/2.
For a graph, kappa is exactly the number of missing edges inside A plus present edges inside B. Then t=2kappa, z=0, but each directed single arc within a part requires an actual defect arc, and the number of defect arcs is exactly 2kappa. Consequently the sharper specialization is
    D(d)/G(d)^2 <= sum_{j=0}^{2kappa} (3N^2)^j.
Thus for every fixed split defect kappa the desired polynomial comparison holds uniformly in all degrees and orders, with explicit exponent 4kappa in M. kappa=0 gives the exact equality D=G². This covers sequences arbitrarily close to split faces without requiring all probabilities of the beta model to be tame or bounded degrees.

## 1. Weighted paired states

Given a balanced digraph A, delete every reciprocal pair and retain its oriented simple graph O. At vertex i let k_i be the common single-arc indegree/outdegree. A transition system P is a bijection from incoming to outgoing single arcs at every vertex; its cycles are directed closed trails (an edge never repeats; vertices may repeat). There are W=prod_i k_i! choices, each assigned weight 1/W. For a fixed A the weights sum to one, so the total weight of all states (A,P) is D(d). A state is good if every trail length is even.

The total weight of good states is exactly G(d)^2. Indeed, fix the graph R of reciprocal pairs and the undirected graph S of single arcs. Forgetting orientations gives a pairing of all incident S-edges at each vertex. Its edge-trails are precisely the transition cycles. Every undirected pairing system with h trails has 2^h compatible orientations, by orienting each trail in one of two directions. When every trail is even, it also has 2^h compatible red/blue alternating edge colorings. A balanced coloring has k_i edges of each color at vertex i, so again exactly prod_i k_i! compatible pairing systems. Adding R to each color recovers an ordered pair of simple degree-d graphs. Sum with the same weights on both sides. This is the exact weighted correspondence underlying the earlier proof, not a probability approximation.

Because N is even and reciprocal arcs consume an even number, the number of odd trails is even.

## 2. A two-operation odd-pair repair lemma

In **every** paired state with at least two odd trails, two odd trails can be eliminated, preserving all margins and every k_i, using at most two elementary operations. The state need not have odd connected components.

There are two operation types.

**Transition splice.** At a vertex shared by two distinct trails, swap the outgoing partners of one incoming arc on each trail. This is an involution on transitions and merges the two trails into one, of length their sum. The digraph stays unchanged.

**Cross-arc splice.** Suppose two trails have disjoint vertex supports and no single arc joins their supports. Every cross pair is therefore either absent or reciprocal; write its bit x=0 or 1. Denote the two odd trails' arcs a_i->a_{i+1}, c_j->c_{j+1}, with indices modulo their odd lengths p,q. Some pair of these arcs has x(a_i,c_{j+1})=x(a_{i+1},c_j): otherwise the bit at (i,j+1) flips under (i,j+1)->(i+1,j), contradicting return after the odd number pq of repetitions. Write the compatible arcs as a->b,c->e. The four endpoints are distinct.

If both cross pairs are absent, delete a->b,c->e and insert a->e,c->b. If both are reciprocal, delete e->a,b->c and insert b->a,e->c. In the latter case the old single pairs become reciprocal, and the two new cross pairs become single in the indicated directions. In either case the resulting oriented single graph replaces the two selected arcs by a->e,c->b, with every single in/out degree unchanged. Transport transitions at their four endpoints using the unchanged incoming/outgoing roles, thereby merging the two cycles. No loops or repeated arcs are created. Given the two new single arcs and the case bit, the prior full digraph and transitions are uniquely recovered by reversing the replacements.

Now choose two odd trails. If they share a vertex, perform one transition splice. If they are vertex-disjoint and no single arc joins them, perform one cross-arc splice. Otherwise a single arc between them belongs to a third trail, necessarily meeting both trails. If the third trail is odd, splice it with the first odd trail, reducing the odd count by two. If it is even, splice it with the first odd trail, then splice their merged odd trail with the second odd trail. The result is even. This uses at most two operations, reduces the number of odd trails by exactly two, and preserves each k_i throughout. All cases are exhaustive.

## 3. Weighted inverse encoding

Order vertices, arcs, transitions and trail descriptions deterministically (for instance lexicographically) so every repair choice is deterministic. From a state with h odd trails, repeat Section 2 until good. Each round decreases h by two and uses at most two elementary operations, so there are at most h operations. A reverse description is a word over instructions:

* a transition splice is determined by the two incoming single arcs whose successors were exchanged, at most N² choices;
* a cross-arc splice is determined by the two new arcs and the case bit, at most 2N² choices.

For each current state this gives at most 3N² candidate reverse instructions. A good state with a reverse word uniquely determines the initial state, so at most sum_{j=0}^H (3N²)^j states can map to it if all initial h<=H. Every repair preserves k_i and hence the exact state weight. Summing weighted fibers and applying Section 1 proves the asserted general comparison. The encoding counts states, not just digraphs; it never pays an extra factorial for reconstructing arbitrary transition systems.

## 4. Controlling odd trails by a face slack

For a graphical d, the degree objective satisfies a·d<=sum max(0,a_i+a_j). For a balanced digraph the objective sum_{i != j}(a_i+a_j) A_ij is exactly 2 a·d. Its slack from its unconstrained maximum is therefore 2t. Each absent arc on a positive pair or present arc on a negative pair contributes |a_i+a_j| to this slack. In particular every single arc on a nonzero pair entails at least one unit of slack (integrality), so there are at most 2t such single arcs.

The zero-sum pair graph is a clique on Z together with disjoint complete bipartite components between classes a_i=u and a_i=-u for u>0. A trail that uses only zero-sum pairs is confined to one such component. If odd, it must be in the clique Z and have length at least three. As trails are edge-disjoint, there are at most floor(binomial(z,2)/3) such odd trails. Every other odd trail contains a nonzero-pair single arc, so there are at most 2t of those. Round the sum down to even, as required by parity. This proves the theorem.

In the split specialization all zero pairs run between A and B, and each same-part single arc uses one directed defect (missing A arc or present B arc), of which exactly 2kappa occur. This proves the sharper exponent.

## 5. Relation to the full companion conjecture and next steps

The new lemma also works without any face vector: the entire issue is bounding the total weighted mass of states with many odd trails, or finding a sharper average inverse encoding, not proving existence of parity repairs. Importantly, the earlier component-by-component repair then Euler-tour construction incurs a factor prod_i k_i; the present repair does not. It handles **odd trails inside the same connected component directly**, by a third-trail splice, and leaves every transition outside the selected trails unchanged.

For general d the maximum odd-trail count can be linear in M (for example many disjoint oriented triangles), so the crude worst-case bound does not solve the unrestricted polynomial conjecture. One cannot replace H by an assumed O(log N) average: a fixed oriented graph may have deterministic odd trails or exponentially unlikely all-even transitions. A successful global comparison must exploit summing over digraphs and reciprocal/absent pairs, not only random transitions on a fixed support. The exact face factorization of [Agent 22](independent-review-agent22.md) remains the t=0 reduction with an arbitrary clique core. The theorem here treats positive slack when the nonbipartite core is bounded. No new original-problem count.
