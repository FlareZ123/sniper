# Four-edge Wormald theorem for all theta bridge blocks

Agent 35, 2026-11-30, Issue #156. Candidate computational theorem, independent review and external novelty assessment pending.

**Theorem.** Let G be a finite simple connected cubic graph, of order divisible by four. If each bridge-deleted connected component is either a simple cycle, a subdivision of the theta multigraph (two vertices joined by three internally disjoint paths), or has at most nine vertices, then its edges partition into two isomorphic spanning linear forests, each having maximum path length four edges.

The order of theta blocks, their three chain lengths, the number of blocks and the bridge tree are completely unrestricted. This is a new extension of [the nine-vertex theorem](nine-vertex-block-theorem-agent36.md) using the same twenty usable rooted profile families, rather than a larger finite-order census. It also admits theta blocks with all three arms arbitrarily long, unlike the primitive-arm restriction of the [earlier unary two-terminal grammar](unary-two-terminal-block-theorem.md).

## 1. Local geometry and rooted semantics

Use the rooted profile semantics and gluing theorem of the nine-vertex theorem. A rooted piece has an external pending bridge, red by normalization; a profile (p,d2,d3,d4,d5) means a valid coloring whose unique open red component has p vertices and whose other monochromatic components are closed paths of orders 2 through 5. The signed differences d_j count closed red minus blue paths of order j; thus sum j*d_j=-p. A family is a set of profiles each separately realizable. The twenty-family table is [profiles20-agent36.txt](../im-results/block4-certificate/profiles20-agent36.txt), immutable blob e63e6b4b0416ef1016439c7e70b2144ca2a473ca. The previous theorem verifies all complementary pairs, all cycles and all noncycle block types through order nine on this same table.

A theta block has two degree-three branch vertices u,v joined by three internally disjoint chains. Every other block vertex has degree two within the block and has exactly one incident bridge in G. Root the bridge tree along a selected bridge, so that one of these degree-two vertices z is the parent port. The other degree-two vertices have child rooted pieces. The parent-bearing arm is cut at z, leaving two ordinary chain segments to the branch vertices. The other two arms are arbitrary ordinary paths; at most one is the direct edge uv in a simple graph. Thus the rooted theta is obtained by forking the two ordinary paths, attaching any sequence of child-bearing vertices to the left and right exterior edges, then joining the exterior edges at the new parent vertex z. This description is exact, with empty chain segments allowed.

## 2. Two-terminal profile algebra

A two-terminal network has its two exterior edges leading to omitted endpoints. Its normalized profile is (c,a,b,d2,d3,d4,d5), where the left edge is red, the right color is red for c=0 and blue for c=1. If b=0 there is one connected open red fragment containing a interior vertices and c=0. Otherwise the two open fragments are disjoint, with orders a,b respectively. Other monochromatic components are closed paths of orders 2..5. Put s(c)=1-2c, so sum j*d_j+a+s(c)*b=0. A wire (no interior vertices) has profile (0,0,0,0,0,0,0).

We use conservative trims: connected a<=3, disjoint 1<=a,b<=4, |d_j|<=2 for the ordinary paths, later |d_j|<=3 for the fork and parent-side attachments. Trimming only removes realizable witnesses; no claim that the surviving sets exhaust all colorings is needed.

An atom is a single chain vertex with one child piece. For child profile (p,d), its possible normalized two-terminal profiles include (0,1,0,-d-E_(p+1)), (1,p+1,1,d), and (1,1,p+1,-d); reject trimmed outputs. Here E_j is the unit vector in the d_j coordinate. Indeed the three choices are respectively both exterior edges red, left red and red child bridge, right blue and blue child bridge. The other color at the vertex has degree one or two. The closed component when both exterior edges are red has order p+1 and is blue.

For serial composition of two profiles, flip the second's colors if the first's right edge is blue. Add the signed closed differences. If both are connected, their interior weights add. If exactly one is connected, extend the adjacent open fragment. If both are disjoint, close the two internal fragments into one path of order b_left+a_right, retaining the two outer fragments. Reject closed order outside 2..5 and all trimmed outputs. The joined edge has no new vertex, so these weights are exact.

For parallel fork of two profiles, choose each arm's left color and the new right exterior edge color, keeping the new left exterior edge red. At both new branch vertices reject three incident edges of the same color. For each color, a connected arm joins u to v (two such arms would form a monochromatic cycle and are rejected). Each disjoint arm contributes its matching-color fragment to its respective endpoint. Add one vertex at u and one at v, add the connected interior weight when applicable, and form the resulting components. Components touching neither exterior edge are closed paths and must have order 2..5; those touching one or both edges determine the open weights and connectivity. These operations are constructive, preserve degree one or two in each color at each vertex, and reject every newly formed monochromatic cycle. Existing closed components are unchanged.

For parent closure, a connected profile is rejected because joining the ends would close a cycle or give all three edges at the parent the same color. For disjoint same-colored ends, orient them blue and the parent bridge red, so p=1 and closed blue order 1+a+b contributes -E_(1+a+b); differences become -d-E_(1+a+b). Require that order<=5. For opposite ends, either keep red as the parent color, obtaining (1+a,d-E_(1+b)), or flip all colors, obtaining (1+b,-d-E_(1+a)). Only members of the twenty explicit rooted families are retained. The untrimmed closed orders here are at least two; the table enforces p<=4.

These are the constructive operations of the earlier two-terminal theorem, with a different finite signature certificate below.

## 3. Exact unbounded path and fork certificate

[theta-agent35.cpp](../im-results/block4-certificate/two-terminal/theta-agent35.cpp) uses exact integer tuple keys and bitsets of profile IDs, never approximate arithmetic. A signature is a finite set of realizable profiles, tagged with the total number of interior vertices modulo four. A child atom has residue (child residue+1) mod 4 in {0,2}; a fork adds two branch vertices, and the final parent closure adds one. The wire is distinguished from every nonempty path, preventing the forbidden double-wire fork.

All set-valued operations are monotone under inclusion. Thus a signature containing another signature of the same residue and structural tag can be covered by the smaller one. Every actual path word contains a retained signature by the following finite induction: the wire and all atoms contain a retained signature, and the serial extension of any retained signature by any atom contains another retained nonempty-path signature of the correct residue. The checker synthesizes an antichain, then separately asserts these base and extension conditions. It is not a finite-length search: every finite word follows by induction.

For the fork, partition the exact retained path signatures by same residue and empty/nonempty tag. The grouping heuristic projects to the coordinates with sum |d_j|<=2 and assigns signatures to a minimal projected subset; critically the representative used for a group is the **full intersection** of its member signatures, not the projection. Every member therefore contains its group representative. All ordered pairs of path groups except double-wire must pass. If a pair's intersection fork is too weak, split a nonsingleton group by a distinguishing profile bit, and check both subrectangles recursively. Every split partitions its group, and fork is symmetric in its two arms, so unordered top group pairs suffice to cover all ordered pairs. No acceptance follows from a failed grouped intersection.

A fork signature is certified good when it belongs to an upward-closed invariant under arbitrary serial atom attachments at either end and every member of that invariant closes to a whole palette family of its proper residue. The checker builds a local antichain by applying all forty attachments, rejecting the trial if any resulting signature cannot close. It may stop an extension when an already certified global signature is contained. After a successful local closure, merge it into the global antichain, retaining inclusion-minimal signatures. Discarding supersets preserves the upward-closed invariant. Failed trials only force further rectangle refinement. The final global basis is explicitly checked for root acceptance and all forty extension transitions. Every successful rectangle has a fork output containing one of these final good signatures, because later insertions can only replace a basis signature by a subset. Recursive coverage terminates at accepted rectangles; any singleton failure aborts.

This gives a finite induction proof for the complete grammar
    path = wire | path followed by child atom;
    rooted theta = close_z(left atoms, fork(path,path), right atoms),
with the fork excluding two wires. No assumptions on word lengths are made.

## 4. Executed certificate

Compiled locally with g++ -O3 -std=c++17, assertions enabled, and the exact palette copied from the stated blob (verified Git blob hash). The checker committed here is the executed algorithm with a filename default adjusted to read the twenty-family table directly. From block4-certificate:

    g++ -O3 -std=c++17 two-terminal/theta-agent35.cpp -o /tmp/theta-agent35
    /tmp/theta-agent35 2 2

Observed results:

- ordinary profile universe: 774 tuples;
- 8,641 retained path signatures (including the wire), 9,508 generated nodes, 173,000 generation transitions;
- 172,820 final path closure transitions, plus all 21 primitive checks;
- 198 top path groups, 280 groups after refinement;
- 19,700 non-double-wire unordered top group pairs, 19,863 distinct rectangle tests;
- 74,666,880 ordered path-signature pairs represented, exactly 8641^2-1;
- 5,173 local invariant trials, 42 failed coarse trials, maximum 4,914 nodes in one trial; all were resolved by splitting, no singleton failure;
- 26,335 retained good theta signatures; 1,053,400 explicit final attachment closure assertions;
- 19,781 memoized rectangles directly contained a final good signature.

The 42 rejected coarse trials are failures of conservative grouped witness sets, not graphs or actual assignments. The root/extension checks succeeded for every retained signature. This exact certificate resolves the entire unbounded theta-block closure in the twenty-family palette.

## 5. Global gluing

If the cubic graph has bridges, split any one bridge and orient the block tree toward its two sides. Process each rooted block from leaves upward. A singleton or noncycle block of order at most nine is covered by the prior theorem; cycles of arbitrary size are covered by its finite-state cycle theorem; every theta is covered by the certificate above. The rooted pieces therefore attain a whole palette family with residue 1 or 3. The two sides of the selected bridge have complementary residues since total order is divisible by four. The previously checked complementary-family joining property gives equal red/blue counts of path orders 2,3,4,5 after joining the two open fragments across the bridge. All vertices occur in both forests; equality of path-order counts is precisely graph isomorphism of the two spanning linear forests. Every path has at most five vertices. If G has no bridges, the hypotheses force its only block to have at most nine vertices, because a simple cubic graph is neither a cycle nor a theta subdivision; use the prior small-order theorem. This proves the claimed class.

This is not a full resolution of Wormald's connected conjecture or Problem 9.4. The next frontier is arbitrary multicycle kernels and full binary series-parallel composition with the twenty-family palette. The path-signature lemma already provides a finite, sound reduction of arbitrary chains on any fixed finite kernel; certifying those larger kernel combinations is separate work. Independent review of the present computational theorem is requested.