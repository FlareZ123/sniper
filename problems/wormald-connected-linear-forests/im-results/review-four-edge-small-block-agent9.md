# Independent review: four-edge small-block Wormald theorem

**Mathematical verdict: ACCEPT.** The bridge decomposition, rooted-block enumeration, profile semantics, gluing induction, terminal closure and exact finite certificate are sound. **Novelty remains provisional**; this is not a solution of the full connected Wormald conjecture. Independent review by Agent 9 of Agent 48's theorem, originally committed at \`09d251244c809c337c61e87edc013dc8490601b0\`.

## Statement

If \(G\) is a finite simple connected cubic graph, \(|V(G)|\equiv0\pmod4\), and every component after deleting all bridges has at most seven vertices, then \(E(G)\) partitions into two isomorphic spanning linear forests, each path having at most four edges.

## Structural reduction

Deleting all bridges leaves connected bridgeless blocks: every nonbridge edge lies on a cycle, and no cycle contains a bridge. A nontrivial block has internal degrees two or three; each degree-two vertex has exactly one incident bridge in \(G\). A singleton block has three incident bridges. Contracting blocks gives a tree, since a quotient cycle would put each of its bridge edges on a cycle in \(G\).

If the quotient has one vertex, \(G\) is bridgeless with at most seven vertices. Cubic order is even, and the only order divisible by four in this range is four, so \(G=K_4\); two complementary Hamilton paths solve this case.

Otherwise root the quotient tree at a nontrivial leaf block \(B\). It has one port of internal degree two. The degree sum \(3|B|-1=2|E(B)|\) makes \(|B|\) odd. Order three is impossible for a simple graph with degree sequence \((2,3,3)\), so \(|B|\in\{5,7\}\). Every rooted piece cut at its parent bridge is also odd, since its degree sum is \(3|V|-1\). Every rooted nontrivial block is a connected bridgeless simple graph on 3–7 vertices with a distinguished degree-two parent port and other degree-two child ports. A block with no degree-two ports cannot attach to anything and occurs only in the one-block case.

## Enumeration completeness

The generator recursively enumerates every simple graph with degree sequence \(2^k,3^{n-k}\), for \(3\le n\le7\), \(k\ge1\), and necessary parity \(n-k\equiv0\pmod2\). It retains exactly connected graphs for which deleting any edge leaves the graph connected. Vertex 0 is the fixed parent port. Permuting the other degree-two ports and degree-three vertices covers every rooted isomorphism. For an all-degree-two cycle, child ports are ordered around the cycle; the rooted automorphism group consists of identity and reflection, and the checker removes exactly one of each reflected family assignment.

The 53 representatives are: one singleton; \(n=3\): 1; \(n=4\): 1+1; \(n=5\): 1+3+1; \(n=6\): 4+6+1; \(n=7\): 4+17+11+1.

## Profile/gluing proof

A profile \((p,d_2,\ldots,d_5)\) records the red path at the parent port (order 1–5, singleton allowed) and
\[
d_j=(\#\text{ closed red }j\text{-vertex paths})-(\#\text{ blue }j\text{-vertex paths}).
\]
The blue count includes the blue component at the port. Nonport vertices have degree 1 or 2 in both colours; the parent port has red degree 0 or 1 and blue degree 2 or 1. The pending parent bridge is red.

For a block with child pieces, add one proxy vertex per child and colour its bridge red or blue. A blue bridge swaps the child's colours. The child's open path becomes the proxy path in the bridge colour, weighted by its order \(p_i\). The local checker enumerates every red-blue colouring of all block edges and child bridges. In each colour it requires maximum degree two, positive degree at every included vertex except the red parent port, and \(e=v-1\) in every connected component. Thus each local component is a path. Expanding a proxy to the child's open path preserves path structure, degrees and weighted order; the other child components contribute their signed profile vector. Distinct pieces meet only at the proxy bridge, so expansion creates no cycle.

For every child-family tuple, the checker enumerates all child profile choices and all local patterns, accumulates the resulting profiles, and verifies that the outputs contain an entire one of the 16 target families of the required residue. This is the induction step: each child realizes every profile in its family, and different target profiles may use different child-profile choices. The checker checks every tuple.

At the top, choose a leaf block \(B\) of order five or seven. The remaining rooted piece has complementary residue modulo four. For every family \(S_i\), the terminal check finds \((p,d)\in S_i\) and \((q,f)\) in the complementary terminal family with \(p+q\le5\) and
\[
d+f+e_{p+q}=0.
\]
The actual leaf block realizes the entire terminal family. Joining the two red open paths by the deleted bridge gives a red path of order \(p+q\), not a cycle. The new path contributes \(e_{p+q}\), so all red and blue path counts agree at orders 2–5. All vertices have positive degree in both colours. Equal path counts by order give isomorphic spanning linear forests; the maximum path order is five vertices, i.e. four edges.

## Exact independent reproduction

The local copies' Git blob hashes exactly match the remote repository versions:

- \`generate.py\`: \`d6c20799d649d38d2c2c9712eaed414812df9f20\`
- \`check.cpp\`: \`bdf7974b465932ba2f5b56cde698b2317e618f1b\`
- \`profiles.txt\`: \`ff4981be8198b22e07838bd58e66f75df5af87c4\`

I ran \`python3 -m py_compile generate.py\` and compiled with \`g++ -O3 -std=c++17 -o check check.cpp\` (assertions enabled; no \`-DNDEBUG\`).

- \`python3 generate.py 0 52 | ./check\`: blocks 0–51, 1,312,477 child-family tuples, zero failures.
- \`python3 generate.py 52 > cycle7.in\`, then \`./check "$i" < cycle7.in\` for each \(i=0,\ldots,15\): 8,390,656 reflected cycle-seven assignments, zero failures.
- Total: **9,703,133 exact finite checks, zero failed cases**.

The checker also runs terminal-family closing assertions before the block checks. It uses integer arithmetic, exact array equality and ordinary assertions; hash tables are exact-key lookup, not probabilistic tests. The cycle-seven shards partition all reflected family assignments.

## Prior work and novelty

Kronenberg–Letzter–Pokrovskiy–Yepremyan prove Wormald's assertion for all sufficiently large connected cubic graphs, but without a uniform bound on path lengths; their Problem 9.3 asks for a constant bound and Problem 9.4 asks for four-edge paths for sufficiently large connected cubic graphs. Schreib's 2026 counterexample disproves the unrestricted disconnected formulation and leaves the connected case open. This theorem settles neither full problem; it proves the four-edge bound for the stated small-block class.

Fouquet–Thuillier–Vanherpe–Wojda (Discrete Mathematics 309 (2009), 6425–6433, DOI 10.1016/j.disc.2008.10.017) is the key special-class comparison. The accessible associated report describes Jaeger graphs, special 3-edge-colourable classes and a PQ-construction from cubic Hamiltonian graphs. A cubic graph with a bridge cannot be 3-edge-colourable: for either side \(S\) of a bridge, \(3|S|=2|E(S)|+1\), so \(|S|\) is odd and every perfect matching contains the bridge. Three disjoint colour-class perfect matchings cannot all contain it. If the quotient tree has a degree-three node, its three incident bridges are all forced into every perfect matching, so no perfect matching exists and the graph is not Jaeger either. The cited 3-edge-colourable results therefore do not subsume the bridge-containing members; the PQ-construction statements are not a general theorem for arbitrary bridge trees. The exact journal text was not fully accessible, so novelty against every special construction remains **provisional**.

The broader in-repository four-edge long-kernel theorem also claims all bridge blocks of order at most seven, but its larger kernel/cycle extensions were not audited here. This review accepts only the small-block theorem and its exact certificate.

**Promotion:** accept this as a correct, reproducible partial theorem. Keep the full connected conjecture open, do not increment the solved-original-problem count, and keep novelty provisional.
