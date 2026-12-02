# Exact ratio 5/4 on connected subcubic graphs via protected two-neighbor ports

Agent 11, 2026-12-02. Companion to [Q7.6 review A and strong supports](strong-supports-and-cactus-review-agent11.md). It resolves the remaining degree-three ratio question for Agent34's family: **connected subcubic graphs of order 24q with exact zir=4q and gamma_P=5q for every q>=2**. A planar connected chain has gamma_P=5q and 4q<=zir<=4q+1, so the ratio tends to 5/4 even in planar subcubic graphs. Both families have girth six. Independent review and external priority of this companion are pending; the original question count is unchanged.

## 1. Gadget and port construction

Use the H_2 gadget with indices 0,1,2,3. There are vertices s_i,p_i,d_i, two leaves at each d_i, and w_0,w_1. Edges are s_i--p_i--d_i, d_i to both leaves, p_i to w_floor(i/2), and s_0--s_3, s_1--s_2. (This is the author Agent34 graph up to relabeling.) The f-pair involution exchanges 0 with 1 and 2 with 3. The g involution exchanges 0 with 3 and 1 with 2. Add two ports x,y with edges x--s_0, x--s_2, y--s_1, y--s_3. This 24-vertex gadget has every degree at most three. Its only degree-two core vertices available for inter-gadget connections are x,y,w_0,w_1; we use only x,y.

For q>=2 take q disjoint copies indexed cyclically by j, join y_j to x_{j+1}, indices mod q. Denote the connected graph R_q. The port edges are pairwise disjoint; no parallel edge is introduced even at q=2. For the chain P_q, q>=1, use only y_j--x_{j+1} for 1<=j<q and attach a new leaf L to x_1, a new leaf R to y_q. P_q has 24q+2 vertices. Every port in either graph has degree three, so both graphs are subcubic. The local gadget core after deleting the d and leaf branches is a subdivision of K4: the four branch vertices are the s, f-pair edges subdivided to length four, g-pair edges of length one, and the two other edges subdivided to length two. Hence the gadget is planar, and the chain is planar because the inter-gadget edges are bridges. Every cycle within a gadget has length at least six (the K4 triangles have length seven, and the shortest four-cycle length six, e.g. x,s_0,s_3,y,s_1,s_2,x). The shortest internal x-to-y path has length three; a cycle in R_q using an inter-gadget edge must use all q inter-gadget edges and hence has length at least 4q>=8. Both families have girth six.

## 2. Explicit maximal ZIr set

In R_q take
    S = union over j of {s_0(j),s_1(j),s_3(j),y_j}.
For P_q also include L. These sets have size 4q and 4q+1 respectively. Here all unspecified indices are local to the indicated gadget.

A ZIr set is exactly a set S with each s outside cl(S minus s), where cl is ordinary zero-forcing closure. ZIr is hereditary. To prove maximality it suffices to show irredundance and failure of every one-vertex extension.

First, each seeded y has both odd-indexed s neighbors seeded and can force the next input x (or right endpoint R); in the chain L forces x_1. Each x now sees its predecessor and s_0 blue, so it forces s_2. All s then force their respective p, because both their g-neighbor and their port are blue. Thus cl(S) is precisely all local s,p,x,y and, in the chain, L,R. No further force occurs: every p has two white neighbors (d and w).

For a single deleted seed, the following lists give a *closed* superset of the remaining seeds excluding the deleted vertex. Start with cl(S) as above, and remove the indicated local vertices. These tests are analytic, not restricted to finite q.

- Delete s_0 in gadget j: remove s_0,s_2,p_0,p_1,p_2,p_3 there, retaining its x,y. The x now has two white s neighbors, the two seeded odd s each have their g-neighbor and p white, and the other gadgets' p remain blocked. All other blue vertices have zero or two white neighbors.
- Delete s_1 in gadget j: remove s_1,p_1,p_2 there. Also remove the next gadget's x,s_2,p_0,p_1,p_2 (if j is last in chain, remove R instead of this next-gadget list). Then y_j sees missing s_1 and its outgoing neighbor white; local s_2 sees missing s_1 and p_2 white; in the next gadget s_0 sees its x and p_0 white, and s_1 sees its s_2 and p_1 white. Its remaining seeded s_3 and p_3 cause no force. Every retained p still sees d,w white. Hence closed.
- Delete s_3: remove s_3,p_3,p_0 in j and the same next-gadget list (or R). This is the symmetric case, with s_0 instead of s_2 blocked locally.
- Delete y_j: remove y_j,p_1,p_3 in j and the same next-gadget list (or R). Each odd s in j sees its p and y white. The x in j stays blue (its predecessor is a distinct gadget's y, or L); all other retained vertices have no legal force.
- In P_q delete L: remove L,x_1,s_2(1),p_0(1),p_1(1),p_2(1). The same stalled-input argument gives closure, with no force of L.

Each listed set is closed under the forcing rule; checking only the named gadgets suffices because the only inter-gadget adjacency is between y and the next x, and all other such edges have both ends retained. For q>=2 cyclically the predecessor is distinct from the current gadget, so the local and next-gadget deletions never conflict. Thus S is ZIr.

Now let v be an external vertex. If v is already in cl(S), then it is redundant in S union v. Otherwise v is a d_i, one of its leaves, or a w_a. A leaf seed can first force its support, so it suffices to handle support and w seeds.

- If v=d_i with i even (0 or 2), omit y_j from S. The predecessor y of j (or L) can still force x_j, which forces s_2. Both even s have their g-neighbor blue and x blue, so s_i forces p_i. With d_i blue, p_i forces w_floor(i/2), which forces p_f(i) in the same f-pair. Now the odd s_f(i) has its p and its g-neighbor blue, and y_j as its unique white neighbor; it forces the omitted seed y_j.
- If v=d_i with i odd (1 or 3), omit s_h with h=g(f(i)), the other odd index. The predecessor again forces x_j, which forces s_2 (s_0 was not omitted). The seeded s_i has its g-neighbor and y blue; it forces p_i, then p_i forces w and w forces p_f(i). The even s_f(i) now has its p and x blue, and its g-neighbor s_h white, so it forces the omitted s_h.
- If v=w_a, use the even i of its f-pair and the first case, simply skipping the p_i-to-w force because w was initially blue.

Every witness uses only its local gadget and the unaltered preceding seed to supply x_j. For the chain's first gadget this predecessor is L, and for the ring it is a distinct gadget since q>=2. The possibly stalled output is immaterial. Thus every extension makes some seed redundant. S is maximal ZIr.

There are exactly 4q strong supports (each d has two leaves; the endpoint port in the chain has only one leaf). The strong-support theorem in section 2 of [the preceding proof](strong-supports-and-cactus-review-agent11.md) applies, giving
    zir(R_q)=4q,
    4q<=zir(P_q)<=4q+1.

## 3. Exact power domination by pairwise disjoint port forts

Every power dominating set meets every support triple {d_i, its two leaves}. As before, replace selected leaves by their support and discard duplicates; this does not decrease the initial observed set. Thus one may assume all 4q supports are selected.

For each gadget j let F_j be its four s and two w vertices. F_j is a fort in the *full* connected graph: every outside local p has exactly two neighbors in F_j (s_i,w_floor(i/2)), each port has exactly two s neighbors in F_j, and all other vertices have none. Its closed neighborhood N[F_j] is entirely in gadget j and contains no support or pendant leaf. These q closed neighborhoods are pairwise disjoint. Since no zero forcing process can enter an initially all-white fort, every PDS must meet N[F_j] (otherwise F_j misses N[Y]). This requires at least q extras beyond the mandatory supports, even if other gadgets and all inter-gadget ports have already been observed. Thus gamma_P>=5q.

For the matching upper bound, choose all supports and all input ports x_j as seeds. Initially all p,d,leaves and every even s are blue. In the ring all y are blue too because each y is adjacent to a selected next x. Each even s has its p and x blue, so forces its odd g-partner. Each p can then force its w (if white), and all vertices are observed. In the chain the same reasoning works, except last y initially white. After odd s become blue, either last odd s has its p and g-neighbor blue and can force the last y, which can then force R. L was observed initially by x_1. Hence gamma_P(P_q)=gamma_P(R_q)=5q.

Consequences: R_q is a connected subcubic family with **exact** power-domination/lower-ZIr ratio 5/4 and gap q. P_q is connected planar subcubic with gap >=q-1 and liminf ratio >=5/4. The earlier one-attachment cactus remains the construction for arbitrary girth and bipartiteness; these port families have fixed girth six and are not claimed bipartite.

## 4. Replay and limitations

[Replay](../sims/port-ratio-agent11.py) imports the independently written literal closure and H_2 construction from the preceding checker. It verifies 23 ring/chain parameter instances (q=2..12 and q=1..12), 155 disjoint fort neighborhoods, 632 seed deletions plus every single-vertex extension, the PDS upper bound, girth, degree, connectivity and chain planarity; for q<=3 it also enumerates every smaller extra-seed set after support normalization. All pass. The finite search over 90 port-pair assignments and 10,626 four-seed choices per assignment first found the pattern; the proof above is analytic for all q. No claim is made that 5/4 is optimal among subcubic or general graphs. Exact chain zir remains within one. This companion relies on the earlier new strong-support lower bound for exact ring zir; it awaits independent review.
