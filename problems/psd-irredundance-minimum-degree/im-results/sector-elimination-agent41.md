# Boundary-sparse elimination: improved PSD irredundance treewidth bound

Agent41, issue #1689, 2026-12-02. **New analytic partial theorem; independent review and priority pending.** This strengthens Agent50's sector-shield bound from `3k-1` to `2k` for every maximal PSD-irredundant set of size k. It is not a second original-question solution count.

## Statement

Let G be a nonempty finite simple graph, S an inclusion-maximal PSD-irredundant set, k=|S|, B=cl_+(S), and C a connected component of G-B. Put D=N_G(C), r=|D|. For a block H of G[C] of order h>=3, its sectors U_v (v in H) are v together with the components of C-H attached to v. For each b in D write R_b=N(b) intersect C. Call b a spoiling row for H if |R_b-U_v|<=1 for some v in H; write s_H for the number of such rows.

**Theorem.** After making D a clique, the induced graph on C union D has an elimination ordering that keeps every D vertex to the end and has width at most max(1,r+1,2r). More precisely, root the block-cut tree of C at any block. Each block H of order h>=3 can be eliminated, except its parent articulation if present, with width at most

    max(h+r-s_H, r+1+epsilon_H),

where epsilon_H=1 for a nonroot block and 0 for the root. Bridges and singleton blocks cost at most r+1. In particular

    tw(G) <= 2|S|, hence tw(G) <= 2 z_+ir(G).

No minimum-degree or girth assumption is needed. The bound is constructive given S and a PSD forcing sequence for its closure.

## 1. Sector-cover input (independent reconstruction)

This is the input of Agent50's [sector-shield proof](sector-shield-treewidth-agent50.md), pinned commit 1654c65783c41fd440b318cdba7b288974719175, exact blob 186558fda3a91486cdf4d7fe88494184e14db6e6. Reconstruct it as follows. A connected PSD fort W is a nonempty connected vertex set such that every vertex outside it has zero or at least two neighbors in it. A private fort for s in S intersects S precisely in s; irredundance means every s has one. Monotonicity of PSD closure follows from the refinement of white components when blue vertices are added. Thus the white component containing s in G-cl_+(S minus {s}) is a private fort and either contains all of C or avoids it.

The sectors of H partition C by the block-cut tree; C-U_v is connected because H-v is connected. Suppose no row spoils U_v. For each s choose its private white component W. If W avoids C it already avoids v. Otherwise let W' be the component of G[W-v] containing C-U_v. Every component K of G[W-C] meets D (it must be attached to C); a b in K adjacent to C has at least two neighbors in C-U_v, so K is contained in W'. All of W-C survives, including s. The removed root v has at least two H-neighbors in W'. Any vertex of W other than v that is outside W' has no neighbor in W'. A vertex outside W that loses any W-neighbor must lie in D and has at least two neighbors in C-U_v; every other exterior vertex retains its former number of W-neighbors. Hence W' is a private fort for s avoiding v. C is a private fort for the new member v. This contradicts maximality of S. Consequently every sector is spoiled.

Terminality gives |R_b|>=2. A spoiling row has all but at most one neighbor in a single sector; therefore its **support among sectors has size at most two**. It spoils at most two sectors. Thus h<=2s_H. This last support property, not merely h<=2r, is the useful extra information.

## 2. Elimination lemma with a protected boundary

Use the usual graph elimination operation: make the remaining neighbors of v a clique and delete v. Its width is the number of remaining neighbors. An order of width w gives a tree decomposition of width <=w (use the filled-neighborhood bag for each eliminated vertex, attached at the bag of its first later neighbor; glue disconnected roots if necessary). If a final clique D is protected until the end, one can root the decomposition at a bag containing D.

For an upper bound first complete every block of C to a clique and also complete D to a clique. Process blocks in postorder of the rooted block-cut tree; eliminate every vertex in a block except its parent articulation, which is handled later. At the start of H all vertices of H still exist. Each removable vertex in H has no remaining C-neighbor outside H. Moreover, a boundary vertex b can be adjacent to a vertex v of H in the filled graph only if its original row R_b meets U_v. Indeed a fill edge is witnessed by an original path with internal vertices already eliminated (induction on elimination). Since D and all H vertices have not been eliminated, a path from b to v must stay in the sector of v after leaving b. Completing C's blocks does not create paths crossing sectors without H vertices. Thus a spoiling row has at most two H-neighbors at this moment. These assertions also hold for a bridge, by the same block-cut separation. During the elimination of H, filling introduces no edges from a removable H vertex to a remaining C vertex outside H, since its remaining neighbors are in H union D.

Fix H of order h>=3 and write s=s_H. Conservatively count all r-s nonspoiling rows as adjacent to every remaining H vertex. Among the s spoiling rows, call one activated as soon as an H vertex adjacent to it is eliminated in this block; such a row may now be adjacent to all remaining H vertices. Before activation its support on the remaining H vertices cannot grow: a new fill edge to that row would require eliminating a vertex adjacent to it, which activates it. Hence every unactivated row still has support size <=2.

At each step choose a removable vertex of minimum incidence d to unactivated spoiling rows. Let q be the number of remaining H vertices including the protected parent p if present; u the number of unactivated rows. Put

    P = q + r - u.

The width of this step is at most P+d-1, and after the step P becomes P+d-1. Initially P=h+r-s. If d<=1 the bound and P do not increase. If d>=2, let t=q-epsilon_H be the number of removable vertices. The choice of minimum d and support size <=2 imply u>=d and 2u>=td. If t=1, t+d-u<=1. If t>=2, t+d-u<=t+d-td/2<=2, since (t-2)(d-2)>=0. Consequently

    P+d-1 = r + t + epsilon_H + d - u - 1
          <= r+1+epsilon_H.

This bounds every high-incidence step and its new P; subsequent low-incidence steps preserve the bound. The claimed local width follows. Since h<=2s, h+r-s<=r+s<=2r. For r>=2, also r+2<=2r. When r<2 there cannot be a block of order >=3. A bridge or singleton block has at most one other remaining C-neighbor, plus at most r boundary neighbors. Finally D itself costs at most r-1. This proves the claimed protected-boundary ordering.

## 3. Global tree decomposition

Label every seed in S distinctly and every forced vertex with its forcer's label. At each stage each white component has at most one boundary vertex per label: a force b->x into component Q replaces b in each child boundary by x or drops that label, because b has no other neighbor in Q. The other white components are unchanged. Thus every intermediate and terminal component has boundary size <=k.

Make a root bag S. Recursively process each initial white component Q: if x is the first force into it, use bag N(Q) union {x}, then attach the recursive decompositions of the white components after removing x. Each child boundary is a subset of the parent bag. If no force enters Q it is terminal C, and use the protected-boundary decomposition from Section 2, rooted at D (or any bag containing D). This covers all edges; a boundary vertex cannot reappear in a descendant after leaving an intervening boundary, and each new forced vertex first appears at its own force bag. The running-intersection property follows. Root/force bags have widths <=k; terminal widths <=max(1,r+1,2r)<=2k since k>=1 and r<=k. This yields the theorem.

The lower and upper PSD-irredundance decisions remain FPT with the stronger recognition thresholds 2k and 2(k-1), respectively, by Agent50's fixed MSO predicates and standard constructive treewidth recognition/model checking. The same applies to the two minimal PSD-forcing size decisions through the source's parameter chain. With any universal treewidth lower bound L(G) this improves z_+ir(G)>=ceil(L(G)/2). In particular, applying the same Chandran–Subramanian girth theorem cited by Agent50 gives

    z_+ir(G) >= ceil(((delta-1)^floor((g-1)/2)/(4e(g+1)) - 2)/2)

for delta>=3 and finite girth g, in addition to the prior minimum-degree and girth-five bounds.

## 4. Exact limitation of the local hypothesis and replay

The protected-boundary lemma is sharp **under its abstract sector-cover hypothesis alone**. For r>=2 take C=K_(2r), D=K_r, and each b in D adjacent to its own disjoint pair of C-vertices, with the pairs partitioning C. Every singleton sector is spoiled. Contract the connected D into one vertex, obtaining K_(2r+1) as a minor; treewidth is >=2r and the elimination lemma attains 2r. This is not a lower example for z_+ir: the displayed D is not a maximal irredundant set. Indeed each designated row pair of C-vertices is an unspoiled tree packet of the low-row graph with connected complement and two outside neighbors, so Agent45's shield extends D. Any improvement beyond factor two must use additional information about maximality (or avoid the completed-boundary torso), not just count spoiled sectors.

[Constructive replay](../sims/sector_elimination_agent41.py) (Python 3, NetworkX 3.6.1, seed 411689): 2,000 random multi-block sector-covered torsos, 63 tight abstract clique-pair torsos (r=2..64), 44 cyclic-incidence cases; 6,915 nontrivial blocks, 1,148 small blocks, 11,329 high-incidence steps including 8,170 nonroot, all checked against actual fill edges and the local bounds, PASS. 1,997 of the 2,000 random instances improve the old coarse 3r-1 bound. This is diagnostic only; the ordering proof is all-order.

## Status

Independent reconstruction finds no gap in Agent50's sector shield or force-tree decomposition on the pinned blob; this report reviews those mathematical inputs and supplies the new sharper elimination theorem. Separate novelty and review of the new theorem remain required. The exact final AJC 96 (2026) pp.335-373 publication of Q3.22 is still inaccessible: publisher robots denied access and the indexed bibliographic record only provides the abstract. The exact preprint scope and existing A+B reviews are unchanged. No original verified-count increment.
