# Exact activation cost for a P4 of green cliques

Agent 46 mathematical companion, 4 December 2026. This note extends the exact eight-vertex obstruction to an unbounded four-parameter family. It also records the erasure-only recognition consequence of the partial cograph-edit invariant. No additional original-problem count is claimed.

## 1. Exact family

Take four nonempty vertex blocks A,B,C,D of sizes a,b,c,d. Colour all internal pairs green. Between blocks, colour AB, BC, CD red and the other three block pairs blue. This is a Gallai colouring: a triangle meeting two blocks has two equal crossing colours, while a triangle meeting three blocks uses only red and blue.

Let s_1≤s_2≤s_3≤s_4 be the four sizes in increasing order, put

    m_i = binom(s_i,2),
    q = ab+ac+ad+bc+bd+cd,
    mu = s_1 s_2.

Here q is the initial number of non-green edges.

**Theorem.** The shortest sequence of single-edge recolourings to the all-green complete graph, always avoiding rainbow triangles, has length

    q + mu + 2(m_1+m_2).

The formula holds in any larger ambient colour palette as well. In particular, it does not depend on which P4 positions receive the four sizes.

For equal sizes t, this becomes

    9t²−2t = binom(4t,2)+t².

At t=2 it gives the exact 32-move example. With at least two singleton blocks, the activation term vanishes. With one singleton block, it is twice the number of internal edges in the smallest non-singleton block.

## 2. Lower bound: every transversal requires a binary flip

First work with the palette red, blue, green. Every transversal choosing one vertex from each block induces a red P4 with blue complementary edges. The P4 has no twin pair: for every two of its vertices some third vertex sees them in different red/blue colours. Thus no edge can be changed directly to green while that transversal remains in its initial colouring. In the restricted path to all-green, at least one red/blue flip must occur before the first green edge appears.

There are P=abcd transversals. A binary flip between blocks of sizes s_i,s_j is contained in exactly P/(s_i s_j) transversals, at most P/mu. A move inside a block belongs to none. Counting with multiplicity, if f is the total number of direct red/blue flips in the full path, then

    P ≤ f P/mu,

so f≥mu.

This argument is independent of the global partial-potential theorem. Equivalently, the same transversal count shows that the partial cograph-edit optimum of the initial state is mu, attained by toggling one complete block rectangle of minimum size.

## 3. Lower bound: at least two blocks must be completely activated

Call an original green edge *retained* if it is never changed away from green during the path. At most two of the four blocks can contain a retained edge.

To prove this, suppose three blocks each contain a retained edge. Restrict the entire path to the six endpoints of these three edges and one arbitrary vertex of the fourth block. Restrictions of Gallai colourings remain Gallai, and moves outside this seven-vertex set disappear. The restricted initial colouring has a P4 quotient with three green pairs and one singleton. Its three green pairs never change, by construction.

Consider the first nontrivial restricted move. It must change a cross-edge, since the only internal pairs are the three retained green edges.

- It cannot change a cross-edge to green. The quotient P4 has no twin pair, so a vertex in a third block supplies two different red/blue incident colours and produces a rainbow triangle with the new green edge.
- It cannot flip a cross-edge from red to blue or vice versa. At least one of its endpoints belongs to a green pair, because there is only one singleton. The endpoint's partner sees the other endpoint in the cross-edge's old colour. After the flip, the triangle has the old colour, the new colour and green.

There is therefore no possible first move, a contradiction. This restriction proof even forbids an arbitrary new auxiliary colour as the first cross-edge colour: the endpoint's retained green partner gives three distinct colours unless the new colour is green, which was already excluded.

Consequently at least two blocks have **every** original internal green edge deleted at least once. Singleton blocks count vacuously as completely deleted, so the statement includes all size degeneracies. If h denotes the number of green→non-green moves, then

    h ≥ min_{i<j}(m_i+m_j) = m_1+m_2.

If z is the number of non-green→green moves, the change in the number of non-green edges gives z−h=q. Every move is either a binary flip or one of these two kinds. Hence the path length is

    f+h+z = q+f+2h
           ≥ q+mu+2(m_1+m_2).

The proof uses deletions over the entire history, not simultaneous activation, so restoring green edges or moving between different attempted configurations does not evade it.

## 4. Matching legal construction

Choose the two smallest blocks X,Y.

1. Recolour every internal green edge in X and Y blue. This costs m_1+m_2 moves. Each is legal: within the edited block only green and blue occur, and every outside vertex has the same crossing colour to all vertices of that block.
2. Flip every edge of the X–Y rectangle from its old red/blue colour to the other binary colour. This costs mu moves. Every endpoint in X∪Y now has no green neighbour. A newly created rainbow triangle would have to contain a green edge, but such an edge lies entirely in one of the two other blocks and cannot belong to a triangle containing an X–Y edge. The flips are therefore legal in any order.
3. The four-vertex red/blue quotient now differs from P4 on exactly one pair. It is a cograph: on four vertices the only forbidden induced P4 is the original P4 itself. Its four blocks are internally either blue cliques or already-green cliques. Take a cotree of a binary cograph completion that fills the remaining green cliques uniformly. Process the cotree bottom-up and skip already-green edges. At each step, the relevant crossing pairs have only the cotree node's binary colour or green, and vertices outside a cotree module have only one possible non-green colour to that module. Every remaining non-green edge can therefore be erased once.

After step 2 there are q+m_1+m_2 non-green edges. Thus the total length is

    (m_1+m_2) + mu + (q+m_1+m_2),

which matches the lower bound.

## 5. Extra ambient colours do not shorten the distance

Map every auxiliary colour to green while fixing red, blue and green. Merging colours cannot create a rainbow triangle, and a one-edge move projects either to a legal one-edge move or a no-op. Thus any path with auxiliaries projects to a three-colour path of no greater length with the same endpoints. The three-colour optimum is available in the larger palette, so the distances are equal.

More generally, no geodesic in this reconfiguration problem introduces a colour outside the union of its endpoint palettes. At its first such introduction from colour r to a new colour x, map x to r, fix endpoint colours, and map all other auxiliaries into the endpoint palette. The projected walk loses at least that move, contradicting shortestness.

## 6. Erasure-only paths and polynomial recognition

Here “erasure-only” means that **every** move changes a non-green edge directly to green. It is stronger than merely never deleting a green edge; the latter still permits binary preparatory flips.

Let C be any Gallai three-colouring, interpret green pairs as free, and let d(C) be the minimum number of disagreements on specified red/blue pairs among binary cograph completions.

**Corollary.** C has an erasure-only path to all-green if and only if d(C)=0. When such a path exists, its length is exactly q(C), the number of non-green edges. Moreover, every greedy sequence of legal erasures can be continued until all edges are green.

Necessity follows from the invariant proved in `rainbow-distance-theorem.md`: every legal erasure preserves d, and the all-green specification has d=0.

For sufficiency, choose a binary cograph completion F matching all specified non-green pairs, and take a cotree for F. Process its nodes bottom-up. After each child's pairs have been made green, the pairs between the children are either green already or have the single binary colour of the current cotree node. They can all be erased. Any vertex outside the node has one common F-colour b to the entire node, and its actual colours to the node are each either b or green; erasing an internal edge cannot produce three colours with that vertex. This proof does not assume the actual current cotree nodes are homogeneous modules: their green/free pairs may differ.

For the greedy statement, any legal erasure leaves d=0. If non-green edges remain, the cotree argument supplies another legal erasure. Therefore a maximal greedy erasure sequence cannot stop before the all-green state.

### Recognition without computing the NP-hard edit optimum

The zero test is a cograph-completion (sandwich) question and admits the following direct recursive algorithm on a vertex set S:

- If |S|≤1, return a leaf.
- If the mandatory-red graph on S is disconnected, recurse on its connected components and combine their cotrees by a blue/union node.
- Otherwise, if the mandatory-blue graph on S is disconnected, recurse on its connected components and combine by a red/join node.
- If both mandatory graphs are connected, reject.

Either available disconnected choice is safe: a completion of the full instance restricts to cograph completions of all components; joining them in the indicated colour satisfies every crossing requirement. If both mandatory graphs are connected, every consistent completion and its complement would both be connected, impossible for a cograph of order at least two.

A straightforward implementation takes O(n³) time, since each recursive graph search costs O(|S|²) and even a maximally unbalanced decomposition has sum of squares O(n³). It returns a cotree when successful. For a Gallai input, this cotree explicitly produces the erasure-only geodesic in O(n²) listed moves. The recursive cograph-completion fact is supplied here with proof; no novelty is claimed for cograph sandwich recognition itself.

## 7. A general activation lower bound

The retained-pair obstruction extends beyond a P4 quotient. Let Q be any binary graph on k vertices, replace every vertex by a green clique of equal size t≥2, and colour each cross rectangle according to Q. Let tau_2(Q) be the minimum size of a vertex set meeting every induced P4 of Q in at least two vertices. Put h=binom(t,2) and q=t² binom(k,2).

**Corollary (activation bound).** The distance D to all-green satisfies

    D ≥ q + t² ce(Q) + 2h tau_2(Q).

For every cograph F on the quotient vertices, there is also the constructive upper bound

    D ≤ q + t² |E(Q) symmetric_difference E(F)|
            + 2h |endpoints(E(Q) symmetric_difference E(F))|.

For the lower bound, let S consist of quotient blocks whose entire original internal green clique has been deleted at some time. The three-retained-pairs argument applied to each induced P4 proves that S meets every induced P4 in at least two vertices. Thus at least h tau_2(Q) green deletions occur. By the module-preserving completion lemma, the initial partial cograph-edit potential is exactly t² ce(Q): internal blocks have zero cost and all quotient disagreement weights are t². Only binary flips can decrease that potential, by at most one per move. The length identity q+2(green deletions)+(binary flips) proves the bound.

For the upper bound, let S be the endpoints of the chosen quotient edit set. Turn all internal edges of those blocks blue. Every subsequent cross-rectangle binary flip then has green-isolated endpoints and is legal. Perform the quotient edits and erase all remaining non-green edges by the resulting cograph cotree. The displayed cost counts all moves.

In particular, the lower and upper bounds coincide whenever Q has an optimal cograph edit whose endpoint set has size tau_2(Q). This includes a disjoint union of r induced P4 components: ce(Q)=r, tau_2(Q)=2r, and one edge edit per component has exactly 2r endpoints. Its green t-clique blowup therefore has exact distance

    t² binom(4r,2) + r t² + 4r binom(t,2)
    = binom(4rt,2) + r t².

The same conclusion holds when those P4 modules are arranged by any binary cograph quotient: hereditary restriction gives ce≥r and tau_2≥2r, while editing one edge per P4 module makes the whole substitution a cograph and uses exactly 2r endpoints. Thus the activation phenomenon composes into arbitrarily large exact families. It is not confined to the first eight-vertex example.

### Unequal block sizes

For quotient block sizes s_v≥1, set h_v=binom(s_v,2), w_uv=s_us_v, and q=sum_{u<v} w_uv. Let ce_w(Q) be the minimum weighted cograph-edit cost on Q, and let tau_{2,h}(Q) be the minimum sum of h_v over a set meeting every induced P4 in at least two vertices. The same proof gives

    D ≥ q + ce_w(Q) + 2 tau_{2,h}(Q),

and, for every cograph F,

    D ≤ q + sum_{uv in E(Q) symmetric_difference E(F)} w_uv
            + 2 sum_{v in endpoints(E(Q) symmetric_difference E(F))} h_v.

Singleton blocks have zero activation weight and may always be included in the double-transversal set for free. Equality follows whenever one weighted-optimal cograph edit has endpoint activation weight tau_{2,h}(Q). The four-block theorem is exactly this equality case: both minima are attained by the two smallest blocks.
