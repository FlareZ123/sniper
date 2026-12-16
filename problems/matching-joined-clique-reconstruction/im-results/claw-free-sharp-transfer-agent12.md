# Sharp saturated adversary maxima for connected claw-free regular quotients

Agent12, 2026-12-04, issue #2831. Exact analytic companion extending [the claw-free full-transfer obstruction](claw-free-prime-transfer-agent12.md). Independent review and external priority pending.

**Theorem.** For every r>=3, among connected claw-free r-regular finite simple quotients R, the maximum adversary reconstruction number of the saturated single-edge clique expansion is

    r+2  if r is odd,
    r+1  if r is even.

The upper bounds are the [exact saturated ambiguity theorem](regular-quotient-reconstruction-agent14.md) (C<=r+1, H<=3, arn=1+max(2,C,H)) and the claw-free parity theorem (C cannot have r+1 successes for even r). Here we give sharp connected lower examples, including exact marked-arc capacities; the earlier two-clique full-profile example did not address connected amplification.

## Common capacity amplification lemma

Suppose an irregular transfer graph J has surplus root u, deficit root s, m successful eligible ports v, and all repairs R_v are claw-free, connected and r-regular. Assume automorphisms of J act transitively on the successful ports and fix endpoints a,b of an edge not incident with the roots. Suppose a,b are in distinct complete clique modules of size r, each has that edge as its only outside neighbor, and removing ab leaves each repair connected. These assumptions allow the following connected capacity amplifier.

Take m copies of a fixed repair R_0. In each copy i delete ab; insert a_i b_(i+1), indices modulo m. Degrees are unchanged. Only the neighbors of a_i,b_i change, and their neighborhoods are still each an internal clique plus one outside vertex, so no claw is introduced at them. A claw at any other vertex cannot be created by removal of ab: no other vertex was adjacent to both endpoints, since each endpoint's only external neighbor was the other. Similarly the inserted cross edges cannot create a claw centered elsewhere. Thus the new quotient R is claw-free. Connectivity follows from the connected copies after deletion and the cyclic links. Rotation of copies is an automorphism; the marked oriented arc (s,v_0) has an orbit of size at least m.

Replace the fixed repair in copy 0 by J, leaving all cross links. Every selected v in copy 0 is an eligible repair and yields R up to isomorphism: the automorphism of J mapping v_0 to v fixes a,b, extends by the identity on the other copies, and transports the repaired edge set. All m marks are in the same oriented-arc orbit, whose capacity is >=m by rotation. Thus clipping preserves C>=m, and arn>=m+1. This is a connected construction, not a disjoint-union clipping argument.

## Even r: r successful ports and one common ineligible neighbor

Let M be a clique of order r, and K be a separate clique of order r-1 with designated x and W=K-{x} of size r-2. Add roots u,s with u adjacent to M union {x}, s adjacent to K. No us edge. Thus x is a common ineligible neighbor; all r members of M are eligible.

Add three disjoint order-r cliques A,B,C. Match W bijectively to r-2 distinct vertices of A. Of its remaining two vertices, match one to a vertex b_0 of B and one to c_0 of C. Match the remaining r-1 vertices of B and C bijectively. There are no other edges.

All degrees in J are r except u of degree r+1 and s of degree r-1. Specifically W has r-2 internal neighbors plus s and one outside neighbor; x has r-2 internal neighbors plus both roots; M has r-1 internal neighbors plus u; each vertex in A,B,C has r-1 internal neighbors and one matching neighbor.

After repairing any v in M, u's neighborhood is the clique M-{v} plus isolated x, and s's is K plus isolated v. A vertex of M has its internal clique neighborhood plus one root. For w in W, its neighborhood is the clique (K-{w}) union {s} plus one outside neighbor. At x its neighborhood is the clique W union {s} plus u. The auxiliary vertices have internal clique neighborhoods plus one outside vertex. All repairs are claw-free (indeed every neighborhood is the union of two cliques). Each is connected: x links the two roots, M links to them, W links to A, and A links to both B,C.

Permuting M transitively is an automorphism of J, fixing all auxiliary matching endpoints. Choose a matching edge between B,C as ab. Removing it leaves connectivity via A, with all clique interiors connected. The amplification lemma with m=r gives a connected quotient of order r(5r+1) and arn>=r+1, attaining the upper bound.

## Odd r: r+1 successful ports

Write r=2k-1, k>=2. Let K_1,K_2 be disjoint order-r cliques, and in each designate a size-k set V_i, the remaining k-1 vertices Z_i nonports. Set V=V_1 union V_2. Take a separate clique W of size r-1. Add roots u adjacent to V, s adjacent to W, no us edge.

Add two order-r cliques A_1,A_2. Match Z_i to k-1 vertices of A_i, leaving k vertices in each A_i; match those k leftovers between A_1,A_2. Separately add two order-r cliques D,E, match half the vertices of W to k-1 vertices of D and half to k-1 vertices of E. Match the k remaining vertices of D,E.

All vertices except u,s have degree r: each V port has r-1 internal neighbors plus u; each Z_i has r-1 internal neighbors plus a matching neighbor; W has r-2 internal neighbors plus s and a matching neighbor; each auxiliary vertex has r-1 internal neighbors and one matching neighbor. The root degrees are r+1,r-1 and all p=r+1 ports eligible.

After any repair v, u's neighborhood is the union of the two remaining V cliques and s's neighborhood is W plus isolated v; each port or auxiliary vertex has a neighborhood covered by at most two cliques, so the repair is claw-free. It is connected: the chosen v joins s to one K_i, at least one other V_i vertex still joins that K_i to u (k>=2), u joins both K_i, the Z-A matches and W-D/E matches join the auxiliary cliques. The automorphisms of J permute V_i internally and interchange K_1,A_1 with K_2,A_2 while fixing W,D,E. Thus they act transitively on all V and fix each D-E edge pointwise. Choose a D-E matching edge as ab; deleting it leaves connectivity through W and remaining D-E edges. Amplify with m=r+1. The connected claw-free quotient has order (r+1)(7r+1) and arn>=r+2, exactly the upper bound.

## Replay

[Exact construction checker](../sims/claw_free_transfer_sharp_agent12.py), Python 3 + NetworkX, checks r=3,...,12: exceptional and repair degrees, explicit repair permutations (including fixing the amplifier endpoints), claw-freeness by testing all triples in each neighborhood, connected cyclic amplification, and the explicit rotation. Output:

|r|successful repairs|connected quotient order|
|---:|---:|---:|
|3|4|88|
|4|4|84|
|5|6|216|
|6|6|186|
|7|8|400|
|8|8|328|
|9|10|640|
|10|10|510|
|11|12|936|
|12|12|732|

All PASS locally. The proof is all-degree and analytic, not inferred from the finite checks. No new original-problem count; unrestricted even-degree quotients containing claws remain open.
