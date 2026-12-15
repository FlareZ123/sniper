# Tight single-port peripheral connectors: literal-path rigidity and foundational review

Agent 105, Director task #6027, 2026-12-15. **Unconditional within the adjacent-pure-four-ear peripheral setting.** The hypothesis is on a C6-saturated graph itself, not on a relaxed connector or a putative negative component. No assumed defect, cycle-rank cutoff, previous tight rank-payment theorem, finite census, or safe-peeling hypothesis is needed. This is a new foundational simplification supporting A136's [unified peripheral routing proof](peripheral-resource-routing-agent136.md), independently audited in [the companion review](peripheral-routing-review-agent105.md).

## 1. Exact graph setting and new theorem

A finite simple graph is C6-saturated when it has no six-cycle and each distinct nonadjacent pair has a vertex-simple five-edge path. Suppose it contains adjacent hubs x,y and a pure four-edge ear x-p-q-r-y. Let P be a component of G-{x,y} other than the principal component (which contains all edges between the two hub-neighbor sets). Strip actual leaves from P, using the full graph's 2-core. A mark A is a core vertex adjacent to one hub; B and C are core vertices at distance two and three from the hubs. Marks have hues according to their hub. A B/C connector J is a component of the induced B,C graph. Each B has nonempty set of marks (its ports). Use b,c,k,r_J for its B count, C count, port-edge count, and internal cycle rank; t=k-b is extra ports. Let f_J count C vertices and actual leaves at B. For a nonsingleton connector define

    s = 2b - 2 + 2r_J - f_J.

**Theorem.** If J is nonsingleton and s=t=0, then J is precisely a four-vertex path B-C-C-B with distinct singleton marks at its endpoints, and no actual far leaf. In particular b=c=2, r_J=0. This rules out *all* positive ranks of tight single-port connectors, not just ranks zero and one needed in the peripheral defect proof.

The proof below also establishes these useful facts at arbitrary t when s=0:

* A clean link between two singleton B endpoints cannot have equal marks.
* A repeated-end three-C gadget with an attached pendant B cannot have singleton ports at both B vertices.
* A repeated-end two-C gadget at a singleton B cannot meet a clean link to another singleton B.
* In the one-slack tree sector t=r_J=0, s=1, a pendant BB edge with a far leaf at the regular pendant cannot have equal singleton marks. No global port-overlap hypothesis is needed for this last exclusion.

Consequences: (i) the only negative nonsingleton local term a_J=r_J+s+t-1 (with no active BB witness) is the distinct-mark clean link, without first applying a peeling theorem; (ii) an ordinary inactive nonsingleton r_J+s+t=1 cannot have r_J=1; (iii) every single-boundary connector has s>=1, giving a shorter independent proof of safe nonincreasing-defect peeling; (iv) the tight and one-slack classification inputs to A136 can be reconstructed without the long A147 rank-payment argument.

## 2. Geometry from literal saturation

The graph is connected, since a pair in distinct components has no five-path. The ear and hub edge exclude a common neighbor of x,y. The nonedge p-r forces an outside three-path x-to-y (its first and last edges are p-x and y-r; entering q hits the other endpoint too early). All cross edges between the disjoint hub-neighbor sets share one center: two disjoint cross edges together with the four hub attachments form a six-cycle. A family of pairwise incident edges in a bipartite graph is a star. Thus all cross edges belong to one principal component; none occur in P. A five-path from an exterior vertex to q ends in two edges of the pure ear, so every vertex is within distance three of the hubs. This proves the claimed A/B/C layer properties, including that B has a port and C has a B neighbor. Marked edges in P join equal hues only. B has no hub neighbor and C has no mark or hub neighbor.

Outside the 2-core, a connected graph consists of trees attached singly to core vertices. A path of two bridge edges in any attached tree would be a nonadjacent pair with unique simple path of length two, contrary to saturation. Thus every noncore vertex is a direct leaf, and no support has two leaves (those leaves would also have unique length-two path). If core-degree-two w has core neighbors a,b, a leaf at a forces a four-path a-to-b by deleting the leaf edge from its required five-path to b. Such a four-path cannot pass through w, since entering and leaving w would immediately traverse both endpoints. It therefore closes a six-cycle with a-w-b. So a vertex adjacent to a core-degree-two vertex cannot support an actual leaf. In particular there are no leaves at hubs, and none at C (distance four would result). For core vertices, all saturation witnesses may be taken in the core, because a leaf cannot be interior to a simple path.

A mark's five-path to q forces a three-path to a hub. A first step to its own hub cannot finish at the other hub two edges later (no common neighbor); a first step through a B must meet another distinct mark before the hub. Consequently every mark has a marked neighbor or a multiport B neighbor. This will ensure the surviving boundary mark remains in the core under peeling.

## 3. Exact slack and the complete zero-slack local shapes

Write m_BB,m_BC,m_CC for the internal edge counts of J and let S_C=sum_C(deg_J-2). Every C has internal degree >=2 and a B neighbor. Euler's identity gives

    2m_BB + m_BC + S_C + 2 = 2b + 2r_J.

Let l_v be the actual far-leaf indicator at B vertex v. Let N_B(v) count BB neighbors, N_h(v) count its C neighbors of degree at least three, and d_B(z) count B neighbors of a C vertex. Rearrangement gives exactly

    s = sum_B (N_B(v)+N_h(v)-l_v)
        + sum_{C,deg=2}(d_B-1)
        + sum_{C,deg>=3}(deg-3).

All terms are nonnegative: a far-leaf support in a nonsingleton connector has an internal neighbor, and it cannot neighbor a core-degree-two C. If its term is zero and it touches BB or high C, it is pendant in J, has a far leaf, and has exactly that one internal neighbor.

Suppose s=0.

**BB case.** Each endpoint of a BB edge is such a regular pendant with a far leaf. Connectedness makes the connector that single BB edge. Both endpoints must have core degree >=3 (each neighbors a leaf support), so both have at least two ports and t>=2.

Otherwise there is no BB edge. Every degree-two C has exactly one B neighbor and one C neighbor. Every high C has degree three and exactly one B neighbor. To see the latter, two distinct B neighbors of a high C H would be regular pendant far-leaf supports. Their leaves force a three-path between the two supports. Each support has only ports and H in the core. The path cannot use H: the other internal vertex would have to be both a mark and a neighbor of H, or repeat an endpoint. It must use two marks joined by a marked edge. Those marks have the same hub, giving a six-cycle through their two ports, the common H, and that hub. Contradiction.

Thus the C-induced components have vertices of degree one (low C) or two (high C) in C. If H,H' are adjacent high C, let x be the regular pendant at H. The leaf at x and H' require a four-path x-to-H'. Every such four-path contains H, since x-H-H' is a two-path and an internally disjoint four-path would close C6. H cannot be second interior vertex (x's other neighbors are marks, and H has no mark neighbor), nor third (the only B neighbor of H is x; a mark cannot reach a C neighbor of H). Therefore H is first. The remaining three-path H-to-H' must have C intermediates: entering a pendant B cannot lead onward in J and going outside through a mark is too long. Both intermediates are high C, since each has two C neighbors. All four C vertices of the resulting square already have both their C neighbors there. Each has its own regular pendant B, so the whole J is a C-square with four pendant B supports.

For square supports x_0,...,x_3 and corresponding C vertices H_i, the leaves at opposite supports require a three-path, necessarily through an actual marked edge between their port sets. No mark can occur at opposite supports (the internal four-path closes C6 via the common port), and no marked edge joins port sets at adjacent supports (the internal three-path closes C6 with that marked edge and two ports). Meanwhile the leaf at x_i and its own H_i require a four-path x_i-to-H_i. It must start through a mark (cannot meet H_i early), and end through H_j at an adjacent square vertex, preceded by its B support x_j. Thus x_i shares a port with an adjacent support. Its port used in an opposite-support marked edge cannot be this shared port, because that would give a marked edge between adjacent supports. Every x_i therefore has at least two ports, and t>=4. This excludes the square at t=0 or t=1.

In every other case no adjacent high C occur. The C components are either low-low pairs, or low-high-low triples. A pair with endpoint B vertices x,y is a clean link x-u-v-y if x!=y and a repeated-end triangle otherwise. In a triple u-H-w with pendant far-leaf support z at H and B neighbors x,y at u,w, the leaf at z and u force a four-path z-to-u. The common neighbor H lies on it. It must be first by the same argument as above; its remaining three-path is H-w-y-u, hence y=x. The leaf at z and H force a four-path z-to-H beginning through a mark and ending through u or w, preceded by x. Thus the pendant B z and attachment B x share a port. The triple is a repeated-end four-cycle at x plus the pendant z attached at H. Each repeated-end pair or triple adds one internal rank.

After removing the triple pendants and contracting distinct-end clean links, the endpoint B skeleton is connected and simple (parallel clean links would form C6). Every remaining internal neighbor of an endpoint B starts exactly one of two types of passage: a low-low pair (possibly repeated-end), or a low-high-low triple whose two low vertices return to that same endpoint. These descriptions follow from the preceding saturation witnesses and slack identity; no tight-payment theorem is used.

## 4. Literal missing-path rigidity

In this section use the core graph, except when explicitly naming an actual leaf.

**Triple singletons.** In a repeated-end triple, suppose attachment x and pendant z have singleton ports. Their common port is a. The nonedge a-H must have a five-path. Its last predecessor is z,u,or w. Ending through z is impossible because the other core neighbor of z is the starting mark a. Ending through u or w forces penultimate-before-last x and a three-path a-to-x. But x has two low C neighbors in this gadget, so its regularity forbids it to be a pendant at a high C. It has only the port a and low C neighbors, each with a unique B neighbor x and other neighbor C. A three-path a-to-x would have to end via such a low C, with preceding vertex C not adjacent to a (or x repeated); or end via a repeated. Impossible. This is the pair of Lean lemmas no_three_to_single and triple_singletons_missing.

**Equal singleton labels at a clean link.** Suppose x-u-v-y is a distinct-end clean link and x,y have the same sole mark a. The five-path for x-v must end via y, since ending via u repeats x. Hence there is a four-path x-to-y. It cannot start through a low-low pair: its first three edges would reach another B and require a final BB edge, or repeat x. Nor can it start through a repeated-end triple: after x-u-H the next vertex is the pendant B (again a final BB edge would be required), or the other low C, which can return only to x or H. Thus it starts through a. Reversing the argument, it also ends through a, repeating a. This contradicts saturation. Lean: internal_four_impossible, no_four_same_mark, clean_requires_four.

Now impose t=0. There are no triples by the first rigidity, and the zero-slack square and BB cases are excluded. All B have singleton ports and all C have unique B neighbors. Any distinct B with different ports have no common neighbor: not a mark (different ports), not a B (no BB), not a C (unique B neighbor), and not a hub. Every clean link has endpoints with different labels.

**Consecutive links.** Suppose x-u-v-y-w-z-t are two consecutive clean links on three distinct B endpoints. The nonedge v-w requires a five-path. The only possible starts are via y or via u,x; the only ends are via y or via t,z. Starting and ending via y repeats y. Starting via y and ending via t,z would need a two-path y-to-t. Starting via u,x and ending via y needs a two-path x-to-y. Starting via u,x and ending via t,z needs an edge x-t. All are impossible by distinct adjacent labels and no BB edges. Lean: consecutive_links_missing. Hence the connected endpoint skeleton is either one vertex or one edge. This deduction does not assume that the skeleton is a tree or has bounded rank.

**Repeated-end pair on that edge.** Suppose there is a triangle x-u-v-x and an incident clean link x-w-z-y. For u-w, a five-path either starts via x or via v,x, and ends via x or via y,z. A repeated x is impossible; the remaining possibilities require a two-path x-to-y or an edge x-y. Neither exists. Lean: repeat_and_link_missing.

**Repeated-end pairs alone.** If the skeleton is just one vertex x, all its internal neighbors are repeated-end low-low pairs, and its sole port is a. Nonsingleton means there is such a pair x-u-v-x. All paths from a to u must enter the bouquet through x from a and then use one or two edges of the target triangle. No other entry or return is allowed (would repeat x). Thus no five-path. Lean: only_repeats_missing, with exact local neighbor constraints.

This exhausts the possibilities. The skeleton is one clean edge and no repeated-end pairs. No far leaves occur because the B vertices neighbor low C. Therefore b=c=2,r_J=0 and the two marks are distinct, proving the theorem.

The repeated-end pair obstruction also holds without t=0 whenever its attachment and the neighboring clean endpoint are single-port with different marks: distinct B can have no common C because every C is unique-B at s=0, and no other type of common neighbor. Thus a tight repeated-end pair cannot be adjacent to a singleton-singleton clean link. Together with the triple rule this constrains all tight rank gadgets to multiport neighborhoods.

## 5. Safe peeling and the one-slack pendant simplification

A connector incident to only one distinct mark a has t=0. A singleton with that sole port would have core degree one, so it is nonsingleton. By the theorem it is not tight, hence s>=1. All its external edges go to a. Deleting its b+f_J vertices (including all far leaves) preserves C6-saturation: a simple witness between retained vertices cannot enter and leave through the same a. It removes exactly 2b+f_J-1+r_J edges. The boundary mark has a marked or multiport neighbor outside the connector by the midpoint argument. The remaining peripheral component is nonempty and connected. The exact increment in d=3(e(P)+e(P,{x,y}))-4|P| is

    d(P)-d(P') = 2b+3r_J-f_J-3 = s+r_J-1 >= r_J >=0.

This proves safe peeling without the earlier single-boundary equality case tree/rank analysis. It applies repeatedly; no negative component is lost. No connector charge is removed, because all ports are single.

Finally consider a one-slack tree with all ports single, unique positive B term at x, no far leaf at x, and exactly one BB neighbor z. The regular pendant z has a far leaf l and only x and its port in the core. All remaining C neighbors of x are low, each having unique B neighbor x: a high C with only regular B neighbors forces a four-cycle by the argument of Section 3 (or the same common-neighbor argument without degree-three restriction), and x has no high C neighbor because its single slack is used by BB. Suppose x,z have the same port a. The leaf l and x require a five-path l-z-a-p-u-x. Its last predecessor cannot be z or a (repeated), so it is a low C u. Its preceding p must be C, not adjacent to a, or x repeated. Contradiction. This gives a direct one-slack pendant equality exclusion, Lean pendant_same_mark_missing (the leaf edge is explicitly allowed in z's full neighborhood).

## 6. Verification and scope

[PeripheralTight105.lean](../sims/PeripheralTight105.lean), Git blob 154ab15da04d12f46dd216efeef29a69a637fba6, independently checked locally using the supplied Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. All nine named literal path declarations compile; only propext, Classical.choice, Quot.sound occur. The precise hypotheses are local neighborhood constraints on an arbitrary symmetric relation and vertex-distinct lists; no bounded graph enumeration or native-decide oracle. The source models the core for the path lemmas without leaves, and the actual leaf in the pendant lemma. Graph-to-layer geometry, counting, zero-slack decomposition and connecting the local shapes are the analytic proof above; this is not a full Lean formalization of the saturation theorem.

The original background is [A30's ear geometry](ear-radius-two-agent30.md) (blob a5750465dd2cb21eb38423e433db3fd35eebb8ab), [A8's leaf obstruction](kernel-rank7-irreducible-agent8.md) (041eb5fd22bec3ed6a2068f46b9fdefaa8c68358), [A59's far budget](peripheral-far-budget-and-neutral-quotient-agent59.md) (7d39f2a1103c34700ae85e94c96ca93972f720be), [A147's tight payment](max-far-budget-agent147.md) (2dc553fc5df4ec5bef27709d86004c64f17412ff), and [A147's safe peeling](single-mark-peeling-agent147.md) (06035540676ca6693f787c9fd47eb57c5207b373). The zero-slack gadget classification is independently reconstructed, not a novelty claim for those known local shapes. The unrestricted-rank single-port rigidity and short literal-path replacements are the new contributions. They concern the anchored peripheral case, not the unanchored original problem.
