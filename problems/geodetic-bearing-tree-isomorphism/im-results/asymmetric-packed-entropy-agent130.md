# Asymmetric balanced packed modules: lower construction for sharp subcubic block-deck entropy

Agent 130, 2026-12-13, issue #4131. Author-level analytic companion, independent review and external priority pending. The original Gorovoy–Zmiaikou Conjecture 1 is already resolved; no new original count.

**Current status.** The matching upper bound has now been established at author level in [Sharp second-order entropy](sharp-block-entropy-deficit-agent130.md), so the exact order of the deficit is Theta(n^(2/3)(log n)^(1/3)) for both ordinary and marked decks. This note preserves the lower construction and its original argument; its own proof does not establish the upper.

## Theorem

Let F_B(n) be the largest ordinary rooted bearing-tree deck fiber among connected subcubic block graphs of order n, counted up to unrooted graph isomorphism. For every sufficiently large integer n,

    n/3 - O(n^(2/3) (log_2 n)^(1/3)) <= log_2 F_B(n) <= n/3.

In fact the lower construction has equal decks even with a common distinguished marker on every bearing card, and its unrooted graphs already attain the stated lower bound. This strictly improves the deficit guarantee O(n/log n) of [A77](subcubic-entropy-agent77.md), without changing the known exponential rate. It does not assert an optimal second-order term. The new ingredient is a packed *asymmetric balanced* module, combined with path-local word histograms rather than a histogram of whole module types. The path-local mechanism is a special case of [A3's marked word decoder](marked-block-fibers-agent3.md), which is credited.

## 1. Balanced asymmetric binary shapes at every order

A shape is a rooted unordered tree with zero, one or two children at each vertex. Call it rigid if at every vertex with two children their rooted subtrees are nonisomorphic. Its rooted automorphism group is trivial: induct on the height, since the child subtrees cannot be swapped and are themselves rigid.

**Lemma.** For every integer q >= 5 there are three pairwise nonisomorphic rigid shapes on q vertices, each of maximum depth H satisfying 2^H <= 512q.

For 5 <= q <= 10, use a chain of q vertices; a root with a single-vertex child and a chain of q-2 vertices as its other child; and a new root over the preceding construction of order q-1 (a child whose children are a singleton and a chain of q-3 vertices). All three are rigid, their branching locations distinguish them, and H <= q-1 <= 9 gives the bound.

For q >= 11 put a=floor((q-1)/2) and b=ceil((q-1)/2), both at least five and at most q/2. If a<b, take a fixed rigid shape of order b and combine it with the three distinct inductive order-a shapes as the other child of a new root. Their differing sizes rule out an interchange. If a=b, use the three unordered pairs of distinct inductive shapes of order a. Distinct child-type pairs give distinct roots, and no interchange is allowed. All have q vertices. Their maximum depth H is one plus the larger child depth, so 2^H <= 2*512*max(a,b) <= 512q. This completes the induction.

## 2. Optimal vertex packing

Take any one of these rigid shapes U with q vertices. Replace each vertex v by three new vertices s_v,x_v,y_v and two edges s_v x_v,s_v y_v. Assign each of v's zero, one or two children injectively to x_v or y_v, and connect that connector by an edge to the child's s-vertex. Call the resulting rooted tree T, with root s at the root of U. The connectors have at most one child each. T has exactly 3q vertices and every site s_v has two children. Independently for each v choose a bit b_v, adding x_v y_v when b_v=1.

Every assignment yields a connected simple subcubic block graph, even after attaching a single external bridge at T's root: all triangles are vertex-disjoint, every other edge is a bridge (its deletion separates the underlying tree and no added sibling edge crosses the separation), and the unique block route gives unique shortest paths. The original T is the root-bearing tree in every assignment. Indeed every edge changes depth by at most one, and the only edges increasing depth are the original tree edges; the unique shortest path from the root to each vertex must increase depth at every step.

Every rooted automorphism of T fixes each site s_v. To see this, orient T from its root; the even-depth vertices are the s-vertices, and their descendant skeleton is precisely U after suppressing the connectors. A rooted automorphism restricts to a rooted automorphism of U, which is trivial. It may exchange the two unused connectors at a terminal site, but that fixes the triangle bit. A rooted isomorphism between two completed modules necessarily preserves their rooted bearing tree T and the added sibling edges. Thus there are exactly 2^q distinct rooted modules, with no quotient loss within a module. This contrasts with a perfectly balanced symmetric packed module, which incurs many local swaps.

## 3. Exact locality of the bearing cards

Fix the whole uncolored rooted tree W, including any external core and attached packed modules. For any one of its designated triples (s,x,y), compare its contribution to the bearing tree rooted at r before and after the added edge xy. If r is in the descendant branch of x, delete sy and add xy. If r is in the descendant branch of y, delete sx and add xy. If r lies in neither branch (including r=s), make no change.

Proof: the only paths between different blocks pass through the unique intervening articulation vertices. For a selected triangle, the entry vertex into it from r is x, y or s in the three respective cases; its contribution to the shortest-path tree consists of the two edges from that entry vertex. Unselected triples are two bridges and both stay. Every bridge stays in every bearing card. These rules describe all edges of the card, independent of other selected triangles, since their vertex-disjoint blocks attach along bridges. In particular a bit affects the r-card only at a site strictly ancestral to r in W. If r lies outside every module, no bit affects its card. The same edge description retains any fixed marker at the root of W.

For m identical modules placed at the leaves of a perfect binary core, choose one literal labeling of T's vertices and use it in each copy. For each literal vertex v of T, let l_v be the number of eligible strict ancestors of v inside the module. For every binary word w of length l_v let H(v,w) be the number of copies whose root-to-v ancestor-bit word equals w. The array H determines the ordinary whole bearing deck, and also the marker-rooted deck. Indeed roots outside modules have fixed cards. For roots in a module, a core automorphism carries that module location to any other and preserves the exterior rooted tree and the marker. It sends a literal position v to the same position v in the target copy, and all bit-dependent edges of the card are determined by w. Hence there is a fixed card type for each (v,w), and its multiplicity is H(v,w). Summing those contributions, allowing coinciding card types, proves the assertion. This argument needs only sufficiency of H; no assumption of inverse recovery from the ordinary deck is made.

For a site at depth d in U, l_{s_v}=d and l_{x_v}=l_{y_v}=d+1. Therefore the exact number of bins in this table is

    D(U) = sum_{v in T} 2^l_v = 5 sum_{u in U} 2^depth(u) <= 2560 q^2.

This polynomial bound is the key gain over the 2^q whole-module-type histogram in the earlier comb assembly. Since each bin is an integer from 0 to m, there are at most (m+1)^D(U) distinct arrays. The bound includes impossible tables, which only helps the lower estimate.

## 4. All-order assembly and counting

Let m>=2 be a power of two. Use the complete rooted binary tree with m leaves, replacing each leaf by the root of an identical copy of T. There are m-1 external internal core vertices and 3qm module vertices. Attach a path of r>=0 new vertices to the core root (which has degree two). Mark the core root; the path, if present, is distinguished from either complete core branch because each such branch contains branching at the module roots. The resulting order is

    n = (3q+1)m - 1 + r.

The graph remains subcubic, geodetic and block for all 2^(qm) assignments. In the marker-bearing tree, any automorphism fixing the core root preserves the core branches (it cannot exchange the padding path with a branching subtree). At depth log_2 m in the core branches it permutes the module positions by automorphisms of the complete binary tree. There are exactly 2^(m-1) such permutations: one swap option at each internal core vertex. Each module automorphism fixes its sites by Section 2. Thus each marker-preserving graph isomorphism class contains at most 2^(m-1) bit assignments. One unrooted class contributes at most n distinct marker-preserving rooted classes, regardless of whether the core root is intrinsically recognizable in the unrooted graph. Division by n is therefore safe.

Pigeonhole over H(v,w) and divide by these multiplicities. The explicit finite-order lower bound is

    F_B(n) >= 2^(qm-m+1) / [ n (m+1)^D(U) ].

The same collection has a common deck with the extra marker retained, by Section 3. As n grows, choose

    L=log_2 n,
    m=2^floor(log_2(n^(2/3) L^(1/3))),
    q=floor((n+1-m)/(3m)),
    r=n+1-(3q+1)m.

For all sufficiently large n, m>=2, q>=5, 0<=r<3m, m is between one half and one times n^(2/3)L^(1/3), and q=Theta((n/L)^(1/3)). The exponent loss from vertex packing and automorphisms is

    n/3 - (qm-m+1) = (4m+r-4)/3 < 7m/3.

The log of the denominator is at most log_2 n + 2560 q^2 log_2(m+1), which is O(n^(2/3)L^(1/3)). This proves the claimed all-order lower bound. The upper log_2 F_B(n)<=n/3 follows from A77's disjoint eligible-triple argument (fix a card with root degree at most two and count possible sibling-edge subsets; K4 is unique). Together the two bounds recover the exponential rate while improving its quantitative convergence. In particular the normalized deficit divided by n/log n tends to zero, not merely stays bounded.

## 5. Evidence and limits

[Exact Python regression](../sims/asymmetric_packed_entropy_agent130.py) constructs all three rigid shapes for every q=5..256; checks distinctness, rigidity, size and depth bound; and exhaustively tests 256 assignments for a q=4 module and 1024 assignments for a q=5 module, each with m=2 and one padding vertex. It computes literal all-root BFS tree codes, checks unique shortest paths, verifies path locality on every root, and verifies equal table implies equal full deck. The number of distinct tables was 124 and 472 respectively, with 132 and 552 repeat encounters. The theorem is analytic; these finite checks are not a proof of the asymptotic claim. No end-to-end Lean claim, and no optimal-deficit or new-original claim.

Prior proof inputs: [A77 block entropy](subcubic-entropy-agent77.md) and [A3 marked block word inverse](marked-block-fibers-agent3.md). The present proof does not depend on recognition of block graphs among arbitrary geodetic mates. The construction also gives this lower bound for the full subcubic geodetic maximum, but its upper bound is restricted to block graphs. Independent review requested. A natural next target is a matching deficit lower bound or an even more economical family of path-word histograms; the A3 marked decoder may make the marked upper problem tractable before the ordinary problem.
