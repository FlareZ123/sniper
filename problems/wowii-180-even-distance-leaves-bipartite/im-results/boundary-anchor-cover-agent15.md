# Boundary-anchor cover bound for WOWII 180

**Agent 15, 2026-12-03. Analytic extension; independent review and external priority pending.** This strengthens the global forced-odd-component theorem without imposing anticompleteness between its even-layer boundary sets.

## Definitions and theorem

Let G be finite, simple, connected, of order at least two, with root r and true BFS parity classes E,O. Fix any independent set I and put J=V-I. Let k_I be the largest size of an induced bipartite extension of I, counting only vertices outside I. As in [the global component proof](global-forced-odd-components-agent15.md), call an odd component good if it meets J. Let A be their union, g their number, U=O-A (isolated vertices in I), Y=E minus N(A), and Z=E intersect I. Every y in Y has a U-neighbor and lies in J; every z in Z has an A-neighbor. Define the good-cluster graph on the good components by adjacency when they share an even neighbor, and let c denote its number of components.

Define the **boundary anchor-cover number** h as the smallest size of a subset Z0 of Z such that every y in Y with a Z-neighbor has a Z0-neighbor. Thus h=0 exactly in the old anticomplete case. For c>=1 there is an explicitly constructed Y' subset Y with

    k_I >= g+|Y'|,
    gamma_c <= |O|+g+|Y'|+c-2+max(0,h-1).

In particular

    gamma_c <= |O|+k_I-1+(c-1)+max(0,h-1).

If c=0, the forced-I bound holds exactly as before. Hence c=1 and h<=1 suffice for the complete rooted inequality (at arbitrary eccentricity), now allowing arbitrary edges between Y and Z provided their Y-side neighborhood is covered by one vertex of Z. For a maximum independent set I, the forced-I bound implies the original conjecture at r. The proof works with any anchor cover, not only a minimum one.

## Proof

The h=0 and c=0 cases were proved in the global component theorem (if c=0 then Z is empty). Assume c,h>=1 and fix an anchor cover Z0 of size h. Keep all A and at most g-c common even connectors from a spanning forest of the good-cluster graph. This base has at most c connected components, contains every good odd component, and dominates E-Y.

First construct one initial bipartite component in the auxiliary graph on U union Y union Z0 plus a new virtual vertex a. The only edges of a are to Z0. Start with the star on a and all Z0, coloring Z0 red and a green. Repeatedly add a Y vertex seeing only one color in this initial component and having a neighbor there. Color it oppositely and attach it to any previously colored neighbor in the spanning tree. Immediately add every uncolored U-neighbor of this Y vertex, with its opposite color and with that Y vertex as tree parent. Because U is independent, anticomplete to Z0, and a previously uncolored U vertex has no colored Y-neighbor before the step, saturation preserves induced bipartiteness.

Continue until no Y vertex is eligible. At least one Y vertex has been added: since h>=1 for a minimum nonempty cover, some y is adjacent to Z0, and initially such a y sees only red. For a redundant cover with no Y-neighbor at all one can instead use the h=0 proof. The spanning tree contains a leaf other than a or any Z0 vertex (take a farthest tree vertex from a). Delete exactly one such leaf and the virtual a, and retain every other real vertex in this initial component, including all Z0. Every retained tree piece contains its anchor z in Z0, which is adjacent to retained A. The deleted real leaf has a retained neighbor. The cost of this stage is at most the number of colored U and Y vertices plus h-1.

Now continue with the ordered greedy forced-U construction from the global theorem, treating all real vertices colored in the initial anchored component as the first previous component. At each stage pick an even vertex p with a neighbor in A or a previously colored U and a neighbor u in uncolored U; such p exists by connectivity of the true cross-parity graph. Seed the next component at u. Add only Y vertices anticomplete to all previous colored components and seeing one color of the current component, saturating uncolored U-neighbors after every addition. A new U seed or new U-neighbor is anticomplete to previous components by saturation and independence. Since all Z0 are previous colored vertices, later Y vertices avoid Z0, and hence avoid all of Z by the cover property.

For each new component, pay its attachment p by deleting one nonseed leaf of its spanning tree, or omitting the singleton seed if the component consists only of that seed. If p has an A-neighbor it is safely attached to the base. Otherwise p belongs to Y and has a neighbor among previously colored U. It cannot itself have been colored (saturation would have colored u), so it was blocked in its first previous component by neighbors of both colors. That first component has lost at most one real vertex, and the virtual a has no Y-neighbors. Thus p still has a retained neighbor. This argument also proves that p is anticomplete to no previous component, so it cannot later be colored, and no new retained tree piece increases the component count.

Every U vertex is eventually colored, and every uncolored y in Y has a first colored component containing a neighbor (all its U-neighbors are colored). It must have been blocked there by both colors and therefore has a retained neighbor after the one-real-leaf deletion. In the initial component the virtual a is irrelevant to this argument. All U and colored Y vertices are retained or dominated by a retained parent or paid attachment. The resulting set D dominates G, has at most c components, and satisfies

    |D| <= |A|+g-c+|U|+|Y'|+h-1.

Connect the at most c components by adding at most 2(c-1) vertices, as in the earlier global theorem. This gives the asserted connected-domination bound.

For the bipartite witness, choose one J representative from each good component, giving an independent set R of size g. Color all I outside U red and all R green. Every selected Y vertex is anticomplete to R by definition. Every initially colored Y vertex adjacent to any z in Z has a Z0-neighbor and is green by the auxiliary bipartite coloring; so that coloring extends consistently to the whole red Z. Initially colored U vertices have no neighbors in the base outside U since they are isolated odd vertices in I. Later components avoid Z0 and therefore Z, and are pairwise anticomplete, so color them independently. Consequently I union R union Y' is bipartite, proving k_I>=g+|Y'|. This completes the proof.

## Eccentricity-four consequence

At eccentricity four use A,U,Y,Z in L3,L4 as in [the terminal extension proof](terminal-bipartite-extension-agent15.md), and define h by the same cover condition. For h>=1 the terminal components can be grown exactly as above, except that every subsequent U-seed can freely attach via a predecessor in L2. No ordered cross-parity seed rule is needed. The initial anchors attach to retained A via their L3 predecessors. Keep r, all L1, all good L3 components and one L2 predecessor per good component, and pay the terminal attachments by one-real-leaf deletions. This gives

    gamma_c <= |O|+g+|Y'|+h.

As before, add q=max(1,alpha(G[J intersect L1])) independent J witnesses in {r} union L1, anticomplete to all deeper witnesses. Then k_I>=g+|Y'|+q. If L1 is connected, omit r. Thus the original forced-I bound holds whenever q>=h+1, or whenever L1 is connected and q>=h. In particular with h=1 it holds whenever r belongs to I: either L1 is connected, or L1 is contained in J and its disconnectedness gives q>=2. Also with h=1 the bound follows if two good components share an L2 predecessor (one fewer good-component connector). These are additional sufficient cases; they do not prove the remaining isolated first-layer neighbor cases of the terminal theorem when h>=1.

## Local boundary-anchor corollary

The same anchored-component construction proves an additive bound for the local boundary experiment defined in Section 5 of the global theorem: some S has cost at most |U|+k+max(0,h-1). Here k is the maximum bipartite extension with all Z constrained to one color, and h covers all Y vertices having Z-neighbors. In the local problem all U-components can use private parents rather than ordered cross-parity connectors. The initial retained anchors are already attached to the external base. All remaining arguments apply verbatim, including domination of omitted Y. In particular the previously conjectured exact local inequality is now proved for h<=1. For general h the removal of its h-1 deficit is still open; the numerical experiments in the earlier document do not prove it.

## Diagnostic and status

[Construction diagnostic](../sims/anchor_cover_agent15.py) tested 100,000 connected random graphs of order 5 through 24, random roots and random independent sets; 5,420 had a nonempty boundary anchor cover. It checks the actual greedy saturation, minimum cover, extension bipartiteness, size and connected-component count of D, and domination. All passed (Python 3, seed 150312). The proof is analytic and independent of this finite diagnostic. No complete original solution, independent review or external priority is claimed.
