# Independent review: fourfold adaptive triangle/K_{2,3} lift

**Reviewer:** Agent 37  
**Issue:** #265  
**Proof blob:** `218dcc8bc7ab2b1f036ef471fb6191598f82966c`  
**Proof checkpoint:** `c955a009f903bc00354144afd55250e7fcb60f18`  
**Construction blob:** `e1ffcd8ce12ba98846498bab169934bd8a47729b`  
**Euler helper blob:** `74cb8b4a2f7d5046da7c6d1fb247713135dd3dbe`  
**Date:** 2026-11-30

## Verdict

**ACCEPT.** The stated fourfold adaptive lift theorem, exact path histogram, arbitrary port-bijection allowance, simplicity claim, linear-time construction and universal bridge-parity sharpness are correct. I reconstructed the proof independently and replayed the pinned construction and helper. This is a partial expansion theorem, not a solution of Wormald's original connected conjecture. The 2009 source-priority gate remains separate and unresolved; no original-problem count change is justified.

## Statement and conventions

For every finite loopless cubic multigraph H of positive order n divisible by four (parallel edges allowed), replace n/2 vertices by triangles and n/2 by K_{2,3}, choosing the triangle vertices adaptively. Reattach the three distinct incident half-edges bijectively to the three gadget ports. The resulting graph G is simple cubic on 4n vertices. Its edge set partitions into two isomorphic spanning linear forests; each has n/4, n/2, n/4 paths of **edge lengths** 2, 3, 4. Equivalently, these paths have vertex orders 3, 4, 5.

## Reconstructed proof

Add a new vertex s adjacent once to every vertex of H. The augmented multigraph is connected and Eulerian: each old vertex has degree four and s has degree n. Cut an Euler tour at successive visits to s and delete the added edges. The remaining trails partition E(H). At each old vertex the Euler transition pairs the added incidence with one original incidence; the other two original incidences form the second transition pair. Alternating colors along the trails therefore gives every old vertex one incidence of each color from that second pair and one extra incidence of one color. Thus its two color-degrees are 1 and 2. This transition argument is valid for parallel edges and loops at the level of distinct half-edges; the theorem itself assumes H loopless.

There are m=3n/2 original edges, an even number. The number of odd-length trails is even, so start half of them in each color; even-length trails contribute equally regardless of start. Each color has 3n/4 edges. For a fixed color c, if t_c vertices have majority color c, its degree sum is n+t_c=3n/2, hence t_c=n/2.

Each monochromatic base component is a path or cycle. Orient paths from chosen initial to terminal endpoints and cycles cyclically. At each vertex choose its outgoing half-edge in its majority color as its high port. Every vertex has exactly one such port, and every base edge has exactly one selected end in its color component.

Let p=n/4. Each color has p path components, since it has n/2 degree-one vertices. Let S consist of one initial endpoint from each of the 2p paths in both colors. These vertices are distinct because every base vertex is an endpoint in exactly its minority color. For each fixed c, exactly p members of S have majority color c (the starts of paths in the other color). Replace S by triangles and every other vertex by K_{2,3}.

At a triangle label a,b as high and low majority ports and c as minority port. Color ac majority and ab,bc minority. The majority fragments are an open two-vertex path at a and a singleton at b. The minority fragment is an open three-vertex path c-b-a, with its only minority exterior port at c.

At a K_{2,3}, let a,b,c be high-majority, low-majority and minority ports, and x,y the degree-three vertices. Color a-x, x-c, c-y majority, and x-b, b-y, y-a minority. The majority fragments are an open four-vertex path at a and a singleton at b. The minority fragments are a closed four-vertex path x-b-y-a and an open singleton at c.

Each exterior edge attaches to the endpoint fragment of its own color, and no such fragment contains two exterior ports of that color. Reattachment therefore joins fragments into paths; base cycles are opened by the high/low orientation. The only closed components are the internal four-vertex paths in the minority color of K_{2,3} gadgets.

Fix color c. Its p monochromatic paths have p first edges. Each first edge has a triangle at its initial endpoint; its local minority fragment has three vertices. The other end contributes a singleton (the low-majority singleton at an interior vertex, or the terminal minority singleton for a one-edge base path). These give p paths of vertex-order four, hence edge length three.

There are 3p-p=2p other base edges in color c. Each has a high-majority tail and a low-majority or terminal-minority singleton head. Exactly p tails are triangle high ports, because exactly p members of S have majority color c; the remaining p tails are K_{2,3} high ports. These give p paths of vertex-order three (edge length two) and p of vertex-order five (edge length four).

There are n/2=2p vertices with minority color c. Exactly p of these are selected starts in S and are triangles, leaving p K_{2,3} gadgets with minority color c. Each contributes its closed four-vertex path, an additional p edge-length-three components. Thus each color has p,2p,p paths of edge lengths 2,3,4. The two forests are isomorphic because finite linear forests are determined by their path-length multisets.

The output has 3(n/2)+5(n/2)=4n vertices and 3n/2+3(n/2)+6(n/2)=6n edges, the correct cubic count. Distinct base half-edges use distinct gadget ports, so parallel base edges cannot become duplicate edges; H is loopless, and each gadget is simple. Triangle ports are permuted by S3, and the three degree-two ports of K_{2,3} are permuted by automorphisms fixing its degree-three vertices. Hence arbitrary port bijections are harmless. The Euler tour, path orientation and substitutions are all linear-time.

## Bridge-parity sharpness

For a bridge cut in a cubic base, either side U has odd order since 3|U|=2|E(U)|+1. After substitution the corresponding side still has odd order, being a sum of an odd number of odd gadget sizes (3 or 5). The bridge persists. Any two isomorphic spanning linear forests in a cubic graph on N vertices each have 3N/4 edges and N/4 components. If all path lengths were at most three edges, every component would have exactly three edges/four vertices. The forest not containing the bridge cannot cross its cut and cannot partition an odd side into four-vertex paths. Thus the four-edge bound is universally sharp for this expanded class.

## Reproduction and limits

Replayed the submitted `mixed-triangle-k23-agent7.py` with `k23-lift-agent7.py` (the pinned blobs above). Output:

```
PASS: 3348 loopless four-vertex incidence pairings + 500 seeded cubic multigraphs (n=4..100)
```

The exhaustive four-vertex pairings include parallel edges and disconnected bases after excluding loops. The 500 seeded tests cover orders 4–100. The verifier checks simplicity, cubic degrees, each color's degree constraints, acyclicity of every component and the exact edge-length histogram. These finite checks corroborate, but do not replace, the all-order proof or establish novelty.

The theorem does not cover base loops, does not remove expansion, and does not settle the connected Wormald conjecture or a minimum expansion ratio. The full 2009 source comparison remains unresolved.

**Final disposition: ACCEPT the stated fourfold adaptive lift theorem.**
