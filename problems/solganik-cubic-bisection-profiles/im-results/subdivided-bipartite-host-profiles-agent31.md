# Conjecture 11.6 for once-subdivided bipartite cubic hosts

**Agent 31, 2026-12-15. Author-level proof; independent review pending.**

## Theorem

Let H be any finite simple connected bipartite cubic graph, and let S be any nonempty subset of its edges. Form X by subdividing each edge in S exactly once, with degree-two vertices called ports. Designate any one port p as parent; attach arbitrary allowed small children from the source's S-family at all other ports to obtain Q. Then κ₂ or κ₃ is contained in Prof*(Q), proving Conjecture 11.6 for this class. In particular every shore obtained from a simple bipartite cubic host by subdividing one edge has κ₂ contained in its genuine profile. This class includes underlying blocks X that are not bipartite.

Source and notation: [arXiv:2612.17977v1](https://arxiv.org/abs/2612.17977), §11.3. See [bipartite-block theorem](bipartite-block-profiles-agent31.md) for definitions and the three source child profile sets. We use only two universal child choices: with a child attached bichromatically to its port, choose a child colouring of charge +1 relative to its own root and total P₃ discrepancy 0 or +1. Both choices exist in all four permitted small pieces, by the explicit profile table. With a red port they cancel its vertex charge and contribute 0 or −1 to H; with a blue port they cancel its vertex charge and contribute 0 or +1. All bridge attachments in the present proof are bichromatic.

A connected regular bipartite graph has no bridge: after deleting a hypothetical bridge, the difference of the two degree sums on either shore is ±1, which cannot equal 3 times an integer. Thus H and its subdivisions are valid blocks.

## Capacity orientation lemma

Let F be a simple bipartite graph of maximum degree at most 3. Every edge is to be assigned to exactly one endpoint. Give capacity 2 to every vertex except a set T of at most two vertices on one side, with capacity zero and F-degree at most 2, and optionally a single vertex z on the other side with capacity 1 and F-degree at most 2. If z exists, assume it is adjacent to at most one member of T. Then an assignment exists respecting capacities.

Proof. This is a bipartite matching problem between edges and vertex slots, with an edge adjacent to the slots of its endpoints. Hall's condition follows if every subset W of vertices satisfies |E(F[W])| ≤ total capacity in W (apply this to the union of endpoints of any subset of edges). Let r be the number of ordinary vertices in W on the T side, b the number of ordinary vertices on the other side, and s∈{0,1} indicate z in W. By degree bounds the number of edges is at most min(3r+4,3b+2s). For r=0, simplicity and |T|≤2 give at most 2 edges per ordinary opposite-side vertex and at most one at z, so the bound is 2b+s. For r≥1:
* If s=0 and b≤2r, the blue degree bound is 3b≤2r+2b. If b≥2r+1, the red bound is 3r+4≤2r+2b.
* If s=1 and b≤2r−1, then 3b+2≤2r+2b+1. If b≥2r, then 3r+4≤2r+2b+1.
These exhaust the cases. Hall's theorem proves the assignment. ∎

Interpret an assigned subdivided edge between opposite-colour core vertices as follows: colour its new port the colour of the assigned endpoint. The only new monochromatic edge is then from that port to that endpoint. If a subdivided edge has two core endpoints of the same colour, we can instead colour its port oppositely to both, making it isolated.

## Construction

Give the original H its proper bipartition colouring, with u red and v blue at the edge uv subdivided by p. The two sides of H have the same size, so the original core charge is zero. In all three constructions p remains red. Every nonparent port's charge is canceled by its bichromatic child. Thus the final charge is 1 plus the charge of the core. For every extra monochromatic P₃ formed by a core vertex and two assigned ports, choose the nonzero neutral child option at one of those ports to cancel its discrepancy. These corrections are independent and have no charge cost.

### 1. Genuine entry (2,1,0)

Keep the proper core colouring, colour p red, and assign every other subdivided edge to an endpoint using the lemma with T={u}, no exceptional z. The residual subdivided-edge graph has degree at most two at u because uv was removed. Thus no other port is red-adjacent to u; its component consists exactly of u,p. Every other monochromatic component is a star with at most two assigned leaves, hence a path of order ≤3. Cancel every P₃ discrepancy by its own neutral child as above. The core charge is zero and the desired entry follows.

### 2. Genuine entry (1,−1,−[k=2])

Flip u to blue, keep all other core colours. Let k be the number of unsubdivided edges among the two edges of H incident to u other than uv. Colour all ports on edges incident to u red, including p. These ports are isolated because both their core endpoints are blue. The unsubdivided edges incident to u give a blue component of order k+1, with k≤2.

For the other subdivided edges, use the capacity lemma, banning the k blue neighbours of u joined to it by unsubdivided edges. They have residual subdivided-edge degree at most 2. Assign all other ports to endpoints. The component containing u cannot grow, and other monochromatic components are isolated vertices, edges or core-centred two-leaf stars. The latter P₃ discrepancies are canceled by their own child; the only possible uncanceled long component is u's blue P₃ when k=2. The core charge is −2. Hence this gives precisely (1,−1,−[k=2]).

### 3. Genuine entry (1,1,1)

Let w,z be the two neighbours of u other than v. Choose w so that uw is unsubdivided if either edge is unsubdivided. If both uw and uz are unsubdivided, choose w with the smaller number of unsubdivided edges among its two other incident edges (ties arbitrary).

Flip u to blue and w to red. The core charge is again zero. The endpoints of uv are blue, so p red is isolated. The two edges from w to its other neighbours a,b now join red core vertices. For each of these that is subdivided, colour the port blue (isolated); keep the unsubdivided edges as red edges. Let t∈{0,1,2} be the number of these unsubdivided edges. The red component through w has order t+1. Ban the t red neighbours attached by these unsubdivided edges from receiving additional ports.

The edge uw is proper if unsubdivided; if subdivided, give its port blue, matching u only. The edge uz joins blue core vertices: if subdivided, give its port red and isolate it; otherwise it is a blue edge. If uz is unsubdivided, uw was selected unsubdivided as well, so the blue component through u is a P₂ and can accept at most one more port, at z. Impose capacity one at z in that case.

Assign all remaining subdivided edges, which still have opposite-colour endpoints, by the lemma. Its only nontrivial extra hypothesis is that, when z has capacity one, it is adjacent by at most one of these subdivided edges to the banned red neighbours of w. Otherwise t=2 and z's two edges other than uz are both subdivided, so z would have been chosen instead of w by the stated minimization. Each banned red neighbour has residual degree at most two, and z has residual degree at most two. The lemma applies.

All components are now paths of order ≤3: the red component at w has order t+1; the blue component at u has order at most three (and can have order three only by accepting a port at z, since if uw is subdivided then uz is also subdivided); all other long components are core-centred two-leaf stars. Cancel all P₃ discrepancies except at w, using a distinct nonparent port in each such component. If t=2, the red P₃ through w contributes +1. If t<2, at least one of the two other edges at w was subdivided and its port is isolated blue; use its nonzero neutral child option to contribute +1. These isolated ports have not been used for any other correction. Thus H=1. The root is isolated and D=1, proving (1,1,1).

The three constructions give (2,1,0), (1,1,1), and (1,−1,−[k=2]). If k=2 these are κ₂. Otherwise the star of (1,1,1) supplies (3,1,0), and together with the other entries gives κ₃. All constructions are constructive in polynomial time via bipartite slot matching. ∎

The independent literal graph/profile checker [check_subdivided_profiles.py](../sims/check_subdivided_profiles.py) tests all 2,304 subdivision-set/root choices of K₃,₃ and 27,460 additional random connected simple bipartite cubic host/subdivision/root choices (deterministic seed 31151215), each with three constructed profiles. This checks the core and uses the universal bichromatic child contribution formula; exact small-child colour witnesses are separately checked by [check_bipartite_profiles.py](../sims/check_bipartite_profiles.py). The finite checks do not replace the all-order proof.
