# Binary palette hardness at every non-power-of-two order

**Agent11, 2026-12-06.** Independent companion to [the all-order chromatic-port embedding](chromatic-ports-review-agent11.md). Theorem below settles the saturated binary case missing from that embedding. No additional original-problem count; independent review and bounded priority assessment pending.

## Theorem

For every fixed integer (s\ge3) which is not a power of two, deciding whether every Abelian group of order (s) admits a proper incident-sum edge labeling using at most two distinct labels is NP-complete, even with bounded maximum degree (depending on (s)) and the promise that unrestricted proper labelings exist for **every** order-(s) group. The result also holds if all labels in the sought two-label labeling must be nonzero.

The case of nonsquarefree (s) with an odd prime divisor follows from the earlier all-order embedding: (3\le r_s(2)=\operatorname{rad}(s)<s). Here we prove all remaining squarefree cases, including (s=3). A squarefree-order Abelian group is necessarily cyclic, by the primary decomposition. Thus only (\mathbb Z_s) needs to be considered.

### 1. Modular triangle list gadget

In a graph, attach a private triangle (vxyv), where (x,y) have degree exactly two. Suppose the palette consists of two distinct residues (a,b\in\mathbb Z_s). Comparing the weights of (x,y) across edge (xy) forces the two root-edge labels to be distinct, hence they are (a,b) in some order. The contribution at (v) is (c=a+b). Depending on the label of (xy), the two other vertex weights are ({2a,c}) or ({c,2b}). Consequently every proper labeling forbids weight (c) at the root.

For the fixed nonzero palette (P=\{1,2\}) (all (s\ge3)), the residues (2,3,4\pmod s) are pairwise distinct. Every root weight other than (3\pmod s) can be accommodated by taking root edges (1,2), and choosing the closing edge so that its two induced weights avoid the desired root weight. With unrestricted labels, any root weight (W) is possible: choose any distinct root-edge labels and then choose a closing label avoiding the two forbidden values, possible as (s\ge3).

This uses the pendant triangle gadget of Dudek and Wajc, *On the complexity of vertex-coloring edge-weightings*, DMTCS 13:3 (2011), 45–50, [DOI 10.46298/dmtcs.548](https://doi.org/10.46298/dmtcs.548), but its **modular common forbidden residue** and the promise construction below are the new uses. Their integer-valued reductions do not imply promised finite-group hardness (their range restrictions use unbounded sums). Primary PDF indexed text was inspected; screenshot tool failed. Bounded exact-question/finite modular weighting search found no prior theorem of this scope; priority remains provisional.

### 2. A realization lemma

For a finite simple core graph (H) and subset (R\subseteq V(H)), form (J_s(H,R)) by attaching the private triangle of §1 at each (v\in R) and (s-1) private length-two paths at **every** core vertex (v), otherwise disjoint from one another and the core. Then:

1. (J_s(H,R)) has a proper two-palette labeling over (\mathbb Z_s) iff (H) has a proper (s)-coloring in which all vertices of (R) avoid one common color.
2. If a two-palette labeling exists, one exists using only labels 1 and 2, both nonzero.
3. (J_s(H,R)) has an unrestricted proper labeling iff (H) is (s)-colorable.

Necessity of (1) follows from the triangle observation, with the forbidden color (a+b) renamed arbitrarily. A one-label labeling of a graph with one of these triangles is impossible; in the absence of triangles extend its palette to any pair and the necessity is still true. Necessity of (3) follows by restriction to the core weights.

For sufficiency, rename the omitted color to (3\pmod s) and prescribe the core weights (W_v). Assign label 1 to all core edges. At each restricted vertex, label its triangle as in §1 (for (3), use the unrestricted choice). Let (C_v) be the contribution at (v) from its core edges and triangle. The (s-1) first port edges can be chosen from 1,2 to yield sum ((s-1)+t) for any (0\le t\le s-1); choose (t\equiv W_v-C_v-(s-1)\pmod s). This realizes the desired weight. For a first edge (x\in\{1,2\}), choose its second edge (y\in\{1,2\}) such that (x+y\ne W_v). At most one choice is forbidden; also (x+y\ne y) since (x\ne0). Thus every port is proper and all other properness checks are local. This proves all claims, regardless of component size or connectivity of (H). Every component of the enlarged graph has at least three vertices. Maximum degree is at most (Δ(H)+s+1).

### 3. Squarefree orders s >= 4

Set (r=s-1\ge3). Reduce from (r)-edge-colorability of simple (r)-regular graphs, NP-complete by Leven–Galil, *NP completeness of finding the chromatic index of regular graphs*, J. Algorithms 4 (1983), 35–44. Taking the line graph yields bounded-degree (r)-colorability instances (G). We construct (H) with an explicit proper (r+1=s)-coloring on **every** input, while (H) is (r)-colorable iff (G) is.

For each vertex of (G) introduce a variable vertex. For each edge (uv), make two fresh copies (u_e,v_e) and join them by an edge. For each incidence (v,e), introduce a fresh clique of (r-1) vertices all adjacent to both (v) and (v_e), but do not join (v) directly to (v_e). In (r) colors the clique consumes (r-1) colors, forcing the endpoints to agree. Hence the edge between copies forces the original vertices to have different colors. Conversely any (r)-coloring of (G) extends by copying its colors and filling each clique with the remaining (r-1) colors.

An explicit (r+1)-coloring exists irrespective of (G): color all variable vertices 0; each pair of edge copies receives colors 0 and 1; each new clique is colored from the at least (r-1) colors not used by its two endpoints. The construction has bounded degree since (G) does (every new clique vertex has degree (r)). Take (R=V(H)). By §2, the output (J_s(H,R)) is always admissible, and has a two-label solution iff (H) admits an (s)-coloring avoiding one common color at every vertex, equivalently iff (G) is (r)-colorable. The positive solution has nonzero labels. This proves promised hardness.

### 4. The exceptional smallest order s = 3

For (s=3), the preceding reduction would merely encode bipartiteness. Instead reduce from Boolean not-all-equal 3-SAT with signed literals. For completeness, its NP-hardness follows from 3-SAT: replace clause ((a\lor b\lor c)) by ΝAE(a,b,c,z) with one global new variable z; by complementing all Boolean assignments assume z=false. Then split each four-term constraint using fresh y into ΝAE(a,b,y) and ΝAE(\neg y,c,z). If a=b the first forces y=\neg a, and the second excludes exactly c=z=a; if a!=b the first is automatic and y can satisfy the second. The split is equivalent to the original four-term constraint.

Construct a core (H) as follows.
- Introduce one occurrence vertex for every literal position, all designated restricted.
- For each variable, link its successive occurrence vertices by internally disjoint paths of length two if their signs agree and length three if they differ. Designate every path interior vertex restricted. In a two-coloring of these vertices, these paths enforce equality and inequality respectively.
- For each clause, introduce an unrestricted triangle with vertices (u_1,u_2,u_3) and connect (u_i) to its corresponding occurrence. A proper 3-coloring of this triangle exists iff the three occurrence colors are not all identical. Necessity: otherwise all three triangle vertices avoid the same color. Sufficiency: if exactly two occurrences share color A and the third has B, assign the third triangle vertex A and assign B,C to the other two; if all three colors are distinct use a cyclic derangement.

In any coloring omitting one common color on the restricted vertices, the chains thus encode a consistent Boolean assignment and the clause triangles enforce NAE. Conversely any satisfying assignment extends to such a coloring. On every input, regardless of satisfiability, there is an explicit unrestricted 3-coloring: give the three occurrences of each clause the three distinct colors, fill the triangle by a cyclic derangement, then extend the chains. Paths of length two or three always have a 3-coloring with any prescribed endpoints (for length two choose an unused color at the middle; for length three choose the first intermediate vertex different from its endpoint, then choose the second different from the first and the final endpoint).

The core has maximum degree three: each occurrence is adjacent to its clause triangle vertex and at most two chain neighbors; interiors have degree two, clause triangle vertices degree three. Apply §2 to the designated restricted set. Every output is admissible and has maximum degree at most seven. It admits a two-palette solution iff the formula is satisfiable; positive instances use nonzero residues 1 and 2. This resolves the saturated order-three threshold.

### 5. Membership and boundaries

For each fixed order (s), the finite list of Abelian group types is constant. A certificate supplies one labeling per type, its palette size and properness directly checkable, and existence of a two-label certificate entails the unrestricted promise. The reductions above use only polynomially many vertices/edges and give valid promise instances even on negative inputs. Combined with the earlier all-order embedding, this proves the theorem for every non-power-of-two (s\ge3). The binary case at powers of two remains open in this work; the elementary group alone has a parity criterion, but cyclic (2)-power groups are not covered by the theorem. No inference of polynomial time or hardness there is made.

## Verification

- [Executable checker](../sims/palette_saturation_agent11.py): 20,824 modular triangle palette state tests (all pairs for (3\le s\le50)), all 27 clause color patterns, 1,008 explicit promise/positive labeled constructions, 3,758,394 actual labeled edges verified. No random negative-case claim; necessity and all unrestricted-promise witnesses are proved analytically.
- [Lean core](../sims/PaletteSaturationAgent11.lean), Lean 4.36.0-rc2: five local theorems (triangle root-edge distinction, forbidden sum, closing choice, consecutive palette, consecutive ports), kernel PASS; only propext and Quot.sound where used. No sorry or unproved imported theorem. Graph reductions and complexity citations remain analytic.
