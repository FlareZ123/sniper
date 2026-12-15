# Conjecture 11.6: arbitrary subdivisions, even-port transfer, and cyclic blocks

Agent 31, 2026-12-15. **Author-level partial theorems; independent review pending.** Source: Artem Solganik, Egor Yurov, Aleksandr Mamleev, Dmitrii Iarochkin, Daniil Shapko, *Isomorphic linear-forest bisections of cubic graphs with paths of order at most four*, arXiv:2612.17977v1, Conjecture 11.6. Use the source's definitions and its Lemma 11.3 child profile table. This extends [the bipartite-block theorem](bipartite-block-profiles-agent31.md) and [the once-subdivided bipartite-host theorem](subdivided-bipartite-host-profiles-agent31.md). It does not settle general nonbipartite shores.

## Local choices

Write (D,H) for the combined charge and P3 imbalance of a nonparent port and its attached permitted child (K4^e, K3,3^e, rung-subdivided prism, Theta), with the port red. With a bichromatic attachment, each child type has a choice (0,0) and a choice (0,-1). If the port is isolated in the current block coloring, each child also has a choice (2,1): for kappa1 and kappa2 use a bichromatic child with entry (1,-1,-1), for kappa3 use a merged child with entry (2,1,0). Reversing colors negates D and H. In particular any isolated blue nonparent port can be neutral, supply H=+1 at no charge cost, or supply (D,H)=(-2,-1). The small child profiles are exactly those in Lemma 11.3; see previous proofs for the table. All neutral choices are bichromatic, hence safe even when the port already belongs to a nontrivial monochromatic block component.

Here and below P3 imbalance is red count minus blue count. A genuine profile entry (s,d,t) has red parent root, root component order s, total charge d and P3 imbalance t excluding the root component. The star operation adds (3,d,t-1) for genuine (1,d,t). Thus the three genuine entries (1,1,0),(1,1,1),(1,-1,-1) imply kappa1 inclusion.

## Lemma 1 (pair insertion)

In a decorated block subdivide one block edge by two new ports, attach arbitrary permitted children to the two new ports, and keep the original parent port. Every genuine profile entry whose root component has order 1 or 2 is preserved.

Proof. Given its witness coloring, if the replaced edge is bichromatic, color the new path alternately and attach neutral children with H=0. Existing components are unchanged. If it is monochromatic and not in the root component, color the two new ports opposite to its ends. The old component is split, and a new monochromatic P2 appears. If the old component was P3 its loss is canceled by the H adjustment of one opposite-color new port. If it was P2 no correction is needed. There are no new components exceeding three vertices. If the edge is in the root component of order 2, its ends are the red root p and its unique red neighbor u. Use the path p(red), x(red), y(blue), u(red); the new root component has order 2 and u becomes isolated. Attach neutral children with H=0. All cases retain the charge because every inserted port's charge is canceled by its child. They retain t by the specified corrections. Repetition proves the same for any even number of inserted ports on arbitrary block edges. QED.

## Lemma 2 (orientation with one reserved slot)

In any loopless multigraph F of maximum degree 3, its edges can be assigned to incident vertices with at most two assigned at each vertex, even if one designated vertex has capacity one. For each vertex subset U of size >=2, the number of internal edges is at most floor(3|U|/2) <= 2|U|-1, and for |U|=1 it is zero (no loops). These inequalities imply Hall's condition for assigning edges to copies of their endpoints with the stated capacities: an edge subset has all its edges internal to the union of its endpoints, and that union has at least as many slots. QED.

## Lemma 3 (balanced-core transfer)

Let H be a loopless cubic multigraph, and replace edges by paths with k_e>=0 internal ports. Assume the resulting block is simple. Call the vertices of H core vertices. Suppose one can color the core with zero charge, so every unsubdivided edge is bichromatic. Choose the parent p and another port q, and fix the coloring of their paths so that p is red isolated and q blue isolated, with all edges alternating except possibly one monochromatic edge at a path endpoint (not touching p or q). The two ports may be on the same path. Then kappa1 is contained in the decorated block's star-profile, with arbitrary permitted children.

Proof. For every other path with k_e>=2, alternate if endpoint parity allows; otherwise place the only monochromatic edge between its first two internal ports. For k_e=1 with equal core endpoint colors, color the port opposite to both. For k_e=1 with opposite colors, choose the port color by assigning that edge to one core endpoint. Apply Lemma 2 to the multigraph of these edges, reserving one slot at the core vertex incident to the optional monochromatic endpoint edge of the designated paths. The only possible monochromatic components in the block are isolated vertices, P2s and stars with a core center and two port leaves (P3s). In particular there are no monochromatic cycles or longer paths. All core-centered P3s can be canceled independently by using the neutral H-adjustment at one of their nonparent port leaves. The root and q are isolated, so neither is used in this cancellation.

Attach neutral children everywhere, using these corrections. The total charge is 1 (zero core charge plus parent root), and H=0. Changing q's neutral child yields H=1. Instead activating q supplies (-2,-1), so the charge becomes -1 and H=-1. This gives the three genuine isolated-root entries and hence kappa1. QED.

## Theorem 4 (all arbitrary subdivisions of simple bipartite cubic hosts)

Let H be a simple connected bipartite cubic graph. Subdivide each edge e an arbitrary nonnegative number k_e of times, at least one positive, choose any parent port p, and attach arbitrary permitted children at all other ports. Then the conclusion of Conjecture 11.6 holds.

Proof. Let the root path have k internal ports. If k=1, replace every other path of even subdivision count by its unsubdivided edge, and every odd one by a once-subdivided edge, retaining one actual port and its child in the latter case. This is a valid base block obtained by subdividing a nonempty edge subset of H once. The previous theorem gives genuine (2,1,0), (1,1,1), and one of (1,-1,-1),(1,-1,0), hence kappa2 or kappa3 in the star-profile. Recover the desired paths by Lemma 1, adding the removed ports and their actual children in pairs. All required genuine entries survive.

If k>=2, use the balanced proper coloring of the bipartite core. For even k, the root path can alternate, with the global sign chosen so p is red. At least one neighbor of p is an internal blue port q, isolated. For odd k>=3 the two core ends are opposite but the path length is even. Alternate the internal vertices with p red, choose an internal blue neighbor q, and place the single parity defect on an endpoint edge not incident to p or q. Such an end always exists: if p is at an end of the internal list choose the other end, and if k=3 with p in the middle choose q on one end and the defect at the other; the longer cases have at least one available end. Choose the reversal of the core bipartition to realize that defect. Apply Lemma 3 to get kappa1. QED.

The k>=2 part also works for loopless bipartite cubic multigraphs with simple resulting block, because Lemma 2 handles parallel edges. The k=1 part uses the prior simple-host theorem and is not claimed for arbitrary multigraphs.

## Theorem 5 (fully subdivided arbitrary cubic hosts)

Let H be any connected loopless cubic multigraph, not necessarily bipartite, with each edge subdivided at least once; assume the resulting block is simple and 2-edge-connected. Then every decorated block of this form has kappa1 in its star-profile.

Proof. First suppose |V(H)|>=4. If the root path has at least two internal ports, choose q to be one internal neighbor of p. Prescribe colors by alternating along this entire path with p red, q blue. The two fixed core endpoint colors extend to a balanced core coloring, since the host has even order >=4. All other edges are subdivided, so there is no unsubdivided-edge constraint. Lemma 3 applies without an endpoint defect.

If the root path has just one internal port, choose both its core endpoints blue, so p red is isolated. There is a disjoint host edge f: the number of edges incident to the root endpoints is at most five, whereas a cubic host on >=4 vertices has at least six edges. Color both ends of f red and extend the four fixed colors to a balanced core coloring. Alternate along f from one red endpoint, with its first port q blue. If f has odd subdivision count, this meets the other red endpoint correctly; if even, place the unique defect at the last endpoint edge. In the latter case f has at least two ports, so q is isolated. Apply Lemma 3.

The remaining host on two vertices has three parallel edges. If the root path has at least two ports, use the bipartite-core construction for k>=2 in Theorem 4. If the root path has one port, color both core vertices blue and p red. On the other two paths choose respectively the first and last ports q,r red, isolated. This is possible by alternating from the appropriate end and, when parity disagrees, putting the only defect at the opposite endpoint. Thus the two optional defects occur at different core vertices; all components have order at most two. Neutral children give D=-1,H=0 (core charge -2, parent +1). A neutral correction at q gives (-1,-1); activating q gives (1,1); activating q and correcting r gives (1,0). These are the required genuine isolated-root entries. QED.

## Corollary 6 (retaining a perfect matching)

Let H be a simple connected cubic host on at least 14 vertices, M a perfect matching, and subdivide every edge outside M at least once, leaving M unsubdivided. Then arbitrary root and permitted children yield kappa1.

Proof. The parent lies on a subdivided edge uv outside M. Select another subdivided edge f avoiding u,v and their two matching partners. There are |V(H)| edges outside M and at most 12 of them incident to the four excluded vertices, so such f exists. Prescribe core colors at the root path ends to alternate with red p, and at the f path ends to alternate with an arbitrary blue q. The four prescribed vertices are in distinct matching edges (root and f are not in M, and f avoids the root's partners). Extend by opposite colors along each edge of M, making core charge zero. Lemma 3 applies. QED.

## Theorem 7 (all cycle blocks)

Even cycles are covered by the bipartite-block theorem. For an odd cycle of length >=5, color with one blue-blue edge away from the red parent p, otherwise alternating. This can be chosen with at least one isolated blue port q (for C5 and larger, use p red, next blue, next red, then alternating with the last two blue). All components have order <=2. As there is no core, neutral children yield (1,1,0); the neutral adjustment and activation at q yield (1,1,1) and (1,-1,-1). Thus kappa1.

For a triangle color p red, both other ports blue. The two positive isolated-root entries follow by neutral child choices. If at least one child is kappa1 or kappa2, its bichromatic (1,-1,-1) supplies the negative entry (1,-1,-1), so kappa1. If both are kappa3, the bichromatic (1,-1,0) supplies (1,-1,0). Color p and one other port red, the third blue, all children neutral with H=0, to get (2,1,0). This gives kappa3 using the star of (1,1,1). QED.

## Exact computational support and scope

The deterministic construction checker [check_arbitrary_subdivision_transfer.py](../sims/check_arbitrary_subdivision_transfer.py) verifies the block colorings, component sizes, charge and H corrections. With Python/networkx 3.6.1 and seed 31151226 it checked 5,265 fully-subdivided simple cubic host/root instances, all 4,116 theta length triples 1..7 and parent positions, 5,197 arbitrary-length bipartite host instances with root path length >=2, and 3,060 retained-perfect-matching instances, total 17,638, with all three profile targets checked in each. Child realizability follows from the separately checked small profile table; this is a constructive mathematical proof, not a finite inference. The new results cover unbounded classes of nonbipartite blocks and all subdivision lengths of simple bipartite cubic hosts. General shores with nonbipartite host remain unresolved; no complete original problem is counted.
