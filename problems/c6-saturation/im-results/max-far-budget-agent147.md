# Maximum far-budget connectors: repeated-mark rank payment

Agent 147, 2026-12-14, issue #5106. **Author-level all-order structural theorem; independent graph review requested.** This is a new mixed-sector reduction, not a resolution of the original C6-saturation problem.

## Theorem

Use the peripheral adjacent-ear setup and charge priority of [A59](peripheral-split-excess-agent59.md) and its [local far budget](peripheral-far-budget-and-neutral-quotient-agent59.md). For a nonsingleton B/C connector J, write b,c,k,r for its B-count, C-count, port count and internal cycle rank; f_J counts C vertices and actual far leaves; p counts marked-leaf charges assigned to J. Let m be the number of distinct incident marks, H=k-m, t=k-b, W=2t-p. The local unmarked-port graph L_J includes the incident marks, all their ports and the actual far leaves, but no marked edges. The exact identities are

    r(L_J)=r+H,  e_J=b+2r-2+W,  W>=0.

Suppose the A59 far bound is tight:

    f_J=2b-2+2r.                                                (1)

Then

    f_J <= e_J+r(L_J)                                         (2)

unless J is exactly the internal four-vertex path B-C-C-B with disjoint port sets at its two B endpoints. In that exceptional case L_J is a tree and f_J=2, e_J=W; a positive gap requires W<=1. In particular **(2) holds for every maximum-budget L-nonbipartite connector** at arbitrary order, rank and marked excess. A singleton B has bipartite L_J and is outside this theorem.

This replaces the naive local maximum-budget gap bound by zero in the entire L-nonbipartite equality sector. It does NOT assert the inequality for connectors of positive A59 budget slack. The proof uses literal simple five-paths, not an assumed relaxed path-completion oracle.

## 1. Tightness forces clean C paths or a square

The [A59 assignment argument](peripheral-far-budget-and-neutral-quotient-agent59.md) assigns each far leaf at a B with a B neighbor to one B-B edge, and every remaining far leaf to an adjacent C. Write S_C=sum_{z in C}(deg_J(z)-2). The two inequalities l_BB<=2m_BB and l_C<=S_C+m_BC-c give (1) as the tight case. Every term in both nonnegative slack sums must vanish. Consequently:
* the B-B edges form a matching, with a far leaf at each endpoint assigned to its edge;
* a degree-two C has exactly one B neighbor and no assigned leaf;
* any higher-degree C has degree exactly three, and every one of its B neighbors has an actual far leaf assigned to that C.

A B-B endpoint cannot meet a C: its actual leaf forces that C to have core degree at least three, and equality then forces the same leaf to be assigned to that C, a contradiction. Thus if there is any B-B edge, J is exactly one B-B edge. Both endpoints support leaves, so both endpoints have core degree at least three (each neighbors the other leaf support). Each therefore has at least two mark ports, k>=4. The two far leaves require a three-path between the two B supports. The only possible such path uses two distinct marks joined by a marked edge (there are no other internal neighbors; a hub is distance at least two from each B). Those two marks are ineligible for connector charges by marked-edge priority. Thus p<=k-2, W=2(k-2)-p>=2, e_J=W>=f_J=2. This case is paid.

Assume henceforth there is no B-B edge. Every B neighbor of a degree-three C has that C as its unique J neighbor: every other adjacent C would have degree at least three, by the leaf-support restriction, and demand assignment of the same leaf. If a degree-three C z had two distinct B neighbors x,y, their actual leaves would require a three-path from x to y. Within J their only common first/last neighbor is z, so no such simple path; a hub cannot occur in a three-path between two B vertices. The only possibility is x-a-a'-y with a marked edge aa'. In a peripheral component marked edges have same-hue endpoints, so a-x-z-y-a' together with their common hub forms a forbidden six-cycle. Therefore every C has exactly one B neighbor. Every degree-three C has exactly two C neighbors and a distinct pendant-in-J B neighbor supporting an actual far leaf. Degree-two C vertices each have one C neighbor. Thus J[C] consists of paths on at least two vertices or cycles.

Suppose z,z' are adjacent degree-three C vertices, with respective unique B neighbors x,x'. The far leaf supported at x is nonadjacent to z', so x and z' need a simple four-path. If it begins x-z, it must continue along a simple three-path z to z'; the two intermediate vertices are C, because both endpoint B neighbors are pendant in J and a C has no mark or hub neighbors. This yields a four-cycle in J[C]. If it begins x-a at a mark, write x-a-v-w-z'. If w=x', then v is a mark, and x-a-v-x'-z'-z-x is a forbidden six-cycle. If w is a C neighbor of z', then v is its unique B neighbor; w=z would force v=x, repeating the start. Otherwise x-a-v-w-z'-z-x is again a forbidden six-cycle. These cases exhaust the last neighbor of z'. Thus adjacent degree-three C vertices force their entire C component to be a four-cycle. All four B neighbors are pendant in J, so by connectedness the entire J is this square with its four distinct B appendages. All other C components are paths of two or three vertices (a longer path has adjacent degree-three interiors).

For the square label C vertices z_i cyclically and B neighbors x_i. Every x_i supports a far leaf. Opposite B supports need a three-path, possible only via a marked edge between their port sets. No mark can occur at opposite B's (the four-edge internal route plus two ports is a six-cycle), and no marked edge can join port sets at adjacent B's (their internal three-path plus two ports and the edge is a six-cycle). Hence each x_i has a private-to-J mark used in the opposite-pair marked-edge witness: it cannot occur at a neighbor of x_i, since that neighbor is also adjacent around the square to x_{i+2}, and cannot occur at x_{i+2}. These four marks are distinct and ineligible for connector charges. On the other hand, the far leaf at x_i and its own C neighbor z_i require a four-path x_i to z_i. It must start through a mark and end through a neighboring C z_j; the intermediate B must be x_j. Thus x_i shares a mark with an adjacent x_j. Every B has at least one private and one shared port, so k>=8. Shared marks occur at only two adjacent B's; the four required shared incidences imply H>=2. Since each distinct mark can supply at most one charge, p<=m-4=k-H-4. Therefore W>=k-2>=6, e_J=4+W>=10 and r(L_J)=1+H>=3, whereas f_J=8. This pays the square with margin at least five.

## 2. Three-C paths are repeated-end gadgets with forced port overlap

Consider u-z-w, where z has degree three, u,w degree two. Their B neighbors are respectively v,x,v', where x has sole J neighbor z and supports an actual far leaf. The leaf at x and u require a four-path x to u. If it starts x-z, the only possible continuation is z-w-v'-u, requiring v'=v. If it starts x-a at a mark, its last predecessor is z or v. In the first case the preceding vertex must be the unique B neighbor x of z (repeated); in the second case the preceding vertex must be a mark a' (no B-B edges), and x-a-a'-v-u-z-x is a forbidden six-cycle. Consequently v'=v.

The leaf at x and z also need a four-path from x to z. It must begin at a mark a (the first internal step z would hit the endpoint too early). The last predecessor is u or w, since x cannot repeat. The preceding vertex is v, so a is shared by x and v. Thus every three-C path is a four-cycle at one endpoint B v, with a central C's pendant B x attached to that cycle, and at least one mark common to x and v.

A two-C path is a three-edge B-to-B link, either with distinct endpoints or a repeated endpoint. Discard the pendant B's belonging to three-C gadgets and write n for the number of remaining endpoint B's. Every B is one of these two kinds by connectedness. The distinct-end two-C paths define a connected simple skeleton S on the n endpoint B's: repeated-end two-C paths and three-C gadgets attach at a single endpoint, and two parallel distinct-end links would form a forbidden six-cycle. Each repeated-end link or triple contributes one additional internal rank, so r is the rank of S plus their total count. In particular r=0 means S is a tree and there are no attached gadgets.

## 3. Two-edge skeleton paths force mark-incidence connectivity

For a B endpoint x let P_x be its set of marks. Consider any two-edge path x-y-t in S, realized as x-u-v-y-w-z-t with four degree-two C vertices u,v,w,z. The following two restrictions are forced:

    P_x intersects P_t;
    at least one of (P_x intersects P_y), (P_y intersects P_t).  (3)

For v,w, an internal five-path would exit their two links at endpoints x or y and y or t. The terminal distances are (2,1) and (1,2). All simple internal routes between distinct endpoint B's have lengths divisible by three: they traverse complete distinct-end links, and cannot pass through a repeated-end or triple attachment. A route from an endpoint back to itself in a simple path has length zero. The four combinations leave middle lengths 1,2,2,3, respectively (the last possibility repeats y), so none is a five-path.

Any five-path leaving J between far vertices cannot use a hub (distance at least three from each end). Its terminal segments to first/last marks each have length at least two. Thus it either has one common mark with terminal lengths two and three, or two distinct marks with lengths two and two and a marked edge between. For v,w the length-two terminals both use y, hence the two-mark option repeats y. Length-three terminals must use x and t, respectively, and the common-mark option proves the second assertion of (3).

For u,w, the exit distances are (1,2) and (1,2). The only possible multiple-of-three positive middle length is three between x,y; it would use the original x-y link and repeat u, since S is simple. The other options require length two at distinct endpoints, a positive return to y, or length one between distinct endpoints. So no internal five-path exists. The two-mark option would join P_x and P_y by a marked edge, which is forbidden by the internal three-edge x-y link. A common mark can use terminal lengths two from x and three from t, or three from y and two from y; the latter repeats y. This proves P_x intersects P_t and completes (3).

In the graph of endpoint B's joined when their port sets intersect, (3) connects all three vertices of every two-edge path. For n>=3 every skeleton edge belongs to such a path and S is connected. Hence the port-overlap graph is connected. It is also connected for n=1 or n=2 with intersecting endpoint sets. Every triple's pendant B shares a mark with its attachment endpoint by Section 2, so the bipartite incidence graph on ALL b B vertices and m marks is then connected. Thus k>=b+m-1, i.e. H>=b-1. In the remaining case n=2 with disjoint endpoint sets, there are at most two incidence components (each triple attaches to an endpoint through a common mark), so H>=b-2.

## 4. Paying the exact gap, including both low-rank exceptions

By (1) and the exact identities the gap to be paid is

    f_J-e_J-r(L_J) = b-r-H-W.                                 (4)

When the incidence graph is connected, H>=b-1. It suffices to show r+W>=1. Suppose r=W=0. Then S is a tree with no attachments, and n=b>=2 (a nonsingleton J has C vertices). Under the multiport charge convention, W=0 implies every B with more than one port has exactly two ports and both are charged, by equality in p<=2t. No mark can be charged twice; consequently distinct multiport B's have disjoint port sets. A chain through single-port B's cannot connect distinct such sets in the incidence graph, so connectedness implies at most one multiport B. If none, every B shares the same single mark, impossible by [single-mark strictness](single-mark-peeling-agent147.md). If exactly one, choose a tree leaf B different from that multiport vertex. It has a single port and degree one in J, hence core degree two. Its mark must occur at the sole multiport vertex by incidence connectivity, and therefore supports an actual leaf there. This contradicts the A8 leaf-support restriction: a leaf support cannot neighbor a core degree-two vertex. Thus r+W>=1, paying (4).

Suppose n=2 and the endpoint port sets are disjoint. The skeleton is a single distinct-end link. If r=0, J is exactly the exceptional B-C-C-B path; all marks are pendant in L_J and L_J is a tree. For r>=1, (4) and H>=b-2 show that a positive gap could occur ONLY if r=1, W=0, H=b-2. There is exactly one attached gadget (one repeated-end pair or one triple), at one endpoint v of the link v-c-d-w, and the incidence graph has exactly two components.

**Repeated-end pair:** let u be one of the C vertices on the triangle at v. The nonedge u,c has internal paths of lengths two or three only: every internal route goes through v. The two length-two mark terminals both pass through v, as does the length-three terminal from u. Therefore any two-mark five-path or common-mark path using these two v-terminals repeats v. The only other common-mark option uses the length-two terminal from u through v and the length-three terminal from c through w, impossible since the endpoint port sets are disjoint. No five-path exists.

**Triple:** let u-z-u' be the three-C path at v and x the central pendant B at z with a far leaf. There is exactly one shared mark a between v and x, since H=b-2=1; neither shares a mark with w. W=0 means all multiports are two charged ports. If v is multiport and x single, the shared mark would support a leaf but neighbor the core-degree-two x, impossible. If both are multiport, the shared mark would be charged twice. If both are single, the nonedge a,z has no five-path: a path ending through x needs a four-path a to x avoiding z, but x has only a,z as core neighbors; a path ending through u or u' needs a three-path a to v avoiding z and the target endpoint. Since v's only mark is a and its internal neighbors are u,u',c, whose other neighbors are z,z,d respectively, no such three-path exists (none of z,d neighbors a). This exhausts last neighbors of z.

The only remaining possibility is x multiport and v single. Then a is charged at x, supports a leaf and has no marked neighbors (charge priority). Its actual leaf and c require a four-path a to c. Ending through v would need a three-path a to v, impossible: the only mark of v is a, and its alternative internal neighbors u,u' have other neighbor z, not adjacent to a. Ending through d would need a two-path from a to w before w-d-c, also impossible. The two-path cannot use a marked edge (a has no marked neighbor), a B-B edge at w (none), a hub (not adjacent to B), or a C neighbor of a (none). This rules out the final positive-gap case. Therefore (2) holds as asserted.

## 5. Mixed-sector consequences and remaining frontier

For a negative peripheral component let E_nonL be the sum of e_J over far-containing L-nonbipartite connectors, and assume each such connector has maximum far budget (1). Summing (2) gives f_nonL-r_bad<=E_nonL. The [A36 mixed inequality](peripheral-l-bipartite-exclusion-agent36.md) requires

    f_nonL-r_bad >= E_J+E_M-min(E_in+3,floor(E_in/2)+4).

Combining yields the new necessary condition

    (E_J-E_nonL)+(E_M-E_in) <= 3,

and the sharper unrounded inequality E_J-E_nonL+E_M<=min(E_in+3,floor(E_in/2)+4). If there are no far-containing L-bipartite connectors, use r_bad<=rho directly and f>=rho+E_J+E_M: all inequalities become equalities. Thus E_M=0, E_nonL=E_J, r_bad=rho, and every nonL far connector has exact payment f_J=e_J+r(L_J). Any strictly paid connector (including the four-square case) rules out that entire sector. This is a reduction, not an exclusion of all mixed components. In particular positive-slack nonL connectors are the next target; their assignment defects should be used to control broken skeleton paths rather than extrapolating (2) to them without proof.

## Evidence and scope

Inputs: A59 [local budget](peripheral-far-budget-and-neutral-quotient-agent59.md), blob 7d39f2a1103c34700ae85e94c96ca93972f720be; [charge priority and peripheral geometry](peripheral-split-excess-agent59.md), 4f3a72ab30de8283d38fcf3f4c51f7b15b871489; A147 [single-mark theorem](single-mark-peeling-agent147.md), 06035540676ca6693f787c9fd47eb57c5207b373; A36 [mixed inequality](peripheral-l-bipartite-exclusion-agent36.md), 7ec9a97bb93d6bda95a6fe63e17699af29d18cf0; A8 [leaf-support lemma](kernel-rank7-irreducible-agent8.md), 041eb5fd22bec3ed6a2068f46b9fdefaa8c68358. Nine arithmetic implications in [MaxFar147.lean](../sims/MaxFar147.lean) compiled locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; only standard propext, Quot.sound, Classical.choice axioms. SHA256 0121990d4383618fe642c9df35970cdf88d8a32435660a0c76b1ae76b9b166b5. The graph proof, including exact terminal paths, is analytic; independent persistent-identity review and novelty assessment pending. No original count change.
