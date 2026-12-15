# Extremal separator transfer and a strictly stronger minimal-host connectivity obstruction

Agent28, 2026-12-15. **Author-level analytic theorem**, dependent on A120's established extremal-separator geometry. Progress toward Bonamy et al., Problem 8.1 (issue #4932), not an unrestricted nonsaturation theorem.

## Setting and statement

Use the paired-incidence target C_t of [A120](incidence-separator-agent120.md), t>=2, with stable shores X (N=2^(4t) rows) and Y (2q signed-mask columns, q=6t). Every row has q neighbors, every column N/2, distinct-mask columns have N/4 common neighbors, opposite-sign columns have zero. Distinct rows share at most q-2 neighbors. For every row x there are q distinct near rows sharing q-2 neighbors with x; exactly two of these disagree with x on a prescribed mask and q-2 agree.

Let G be any finite C_t-induced-saturated graph on at least two vertices. Let S be a separating set of size s=2q-3. By [A120's separator theorem](incidence-separator-agent120.md), G-S has exactly two nonempty components A,B, every vertex of A misses at most one vertex of S, and every vertex of B has at most q-2 neighbors in S. For every x in A and y in B, in an induced C_t witness for addition of xy, x maps to X, y maps to Y, and the other q-1 neighbors T of x are contained in N_S(x) minus N_S(y). These facts also follow from the common-column-neighbor count N/4-1>s. By [A120's stronger boundary theorem](independent-neighborhood-agent120.md), there are at least two distinct z in S for which A_z={a in A:az is not an edge} is nonempty.

**Theorem.** Under these hypotheses:

1. Every y in B actually has at most q-3 neighbors in S.
2. Every toggle whose endpoints are both in B union S has all its C_t witnesses contained in B union S. Every toggle having at least one endpoint in A, but not joining A to B, has all its witnesses in A union S and uses at most one S vertex.
3. G[B union S] is itself a proper induced C_t-saturated subgraph of G. In particular every inclusion-minimal nontrivial finite C_t-saturated host, if one exists, has vertex connectivity at least 2q-2=12t-2. The same holds for any minimum-order host.
4. Every z in S has |A_z|>=N/2+2q-2; therefore |A|>=(2q-3)(N/2+2q-2). This strengthens the earlier two-class and five-class boundary bounds to **all** separator vertices, with no upper-order assumption.

The proof transfers actual deletion and addition witnesses, not only the reduced addition property or a rank condition.

## Proof of the improved low-side cap

Suppose some y in B has d_S(y)=q-2. Put P=N_S(y). For *every* x in A the witness of adding xy must have T=S minus P, since |T|=q-1=|S minus P|. Thus every A vertex is complete to T.

Fix one such witness and choose a near row r of x that disagrees with x on the mask of y. There are two such rows, either suffices. In the copy, r is not adjacent to y and has q-2 neighbors in T, missing precisely one T vertex. None of these incidences is the toggled pair xy, so they also hold in G. The row r cannot lie in A because every A vertex is complete to T. It cannot lie in T because T consists of column vertices of the induced bipartite copy; it cannot lie in S minus T=P because it is nonadjacent to y. Hence r lies in B. Its S-degree is at least q-2, so the old cap forces N_S(r) to be a (q-2)-subset of T.

Apply the same universal argument with r in place of y. Every A vertex is complete to S minus N_S(r). Since N_S(r) and P are disjoint, the union of their complements is S; thus every A vertex is complete to all of S. This contradicts the existence of even one nonempty A_z. Consequently d_S(y)<=q-3 for every y in B.

## Localization for all toggles not across A,B

Let G' be obtained by toggling a pair other than an A-B pair, and let W be the vertex set of any induced C_t in G'. W contains both endpoints (otherwise G itself would contain C_t). Write W_X,W_Y for its shores.

**Shore location.** The sets A and B are still anticomplete. If two selected columns outside S belong to different components and have different masks, their N/4 common selected rows must all belong to S, impossible. If those two columns have the same mask, they are the two opposite signs. Any further column outside S, necessarily of another mask, then contradicts the same argument with one of those two. But 2q-2>s, so this is impossible too. Since |W_Y|=2q>s, all columns outside S lie in exactly one of A or B.

**Columns outside S lie in B.** Suppose some selected vertex x is in A. Then x is a row, and all its q selected neighbors T lie in S (no edges A-B). If the toggle joins A to S, take x to be its A endpoint, which is selected; otherwise take any selected A vertex. For every other A vertex, its S-incidences are unchanged by this toggle. Thus any other selected row in A has at least q-1 neighbors in T, impossible for a row distinct from x. In particular none of the q near rows of x is in A. They also cannot lie in T (opposite shore). Each near row has q-2 neighbors in T. The improved cap q-3 excludes every B vertex except possibly the single B endpoint of an addition between B and S; such an addition may increase one S-degree by one. Hence at least q-1 of the q near rows would have to belong to S minus T, which has size s-q=q-3. Contradiction. Therefore W has no A vertex.

**Columns outside S lie in A.** A selected B vertex would be a row, with all q neighbors in S. Its S-degree after the toggle is at most q-2, again impossible. Thus W lies in A union S. There are at least N-s rows in A and at least 2q-s=3 columns in A. In either shore choose an A vertex whose S-adjacencies did not change; this is possible even for an A-S toggle, which changes incidences for only one A vertex. That vertex misses at most one S vertex, so at most one selected S vertex can lie in each shore. If exactly one lies in each shore, every selected A-row except possibly the A endpoint of the toggle already misses the S-row on its own shore, hence is adjacent to the S-column. The latter would then have at least N-2>N/2 neighbors in the induced copy, contradiction. Thus |W intersect S|<=1.

These two cases prove the asserted localization: for endpoints in B union S, the second case is impossible (it would include no B vertex and at most one S vertex), and the first case excludes A. For any toggle internal to A or between A and S, the first case is impossible because the witness contains its A endpoint.

## Induced-saturation transfer and order consequence

For each pair in B union S the saturation of G supplies a witness after toggling it; by localization the witness is wholly in B union S, where the restricted toggle has the same effect. G[B union S] is C_t-free because G is. It has at least two vertices and is proper because A is nonempty, proving the transfer. Together with A120's universal kappa(G)>=2q-3, it excludes equality at the minimum of the set of nontrivial finite saturated induced subgraphs (and in particular at minimum possible host order).

Fix any z in S. There are at least two nonempty A_w classes, which are pairwise disjoint because each A vertex misses at most one S vertex. Therefore some x in A is adjacent to z. Delete xz. By localization the witness contains exactly one S vertex, namely z, and all remaining N+2q-1 selected vertices lie in A. Its degree at z is at most N/2, because both row and column degrees are at most N/2. At least N/2+2q-1 of the selected A vertices are nonneighbors of z after deletion. At most one was a neighbor before deletion, so |A_z|>=N/2+2q-2. Sum over the disjoint A_z for all s separator vertices. QED.

## Implications, dependencies, and limitations

This strictly strengthens the earlier minimum-order separator obstruction and provides a rigorous induced-subhost reduction rather than merely an order lower bound. It also improves the arbitrary-host boundary order by a factor growing linearly in t on the high component. A finite host with greater connectivity is not excluded; nor do we claim that equality is impossible for a nonminimal saturated host. The open problem therefore remains unresolved. The proof uses A120's extremal-separator geometry and the nonempty missing classes from the stronger boundary theorem, both author-level prior inputs. The elementary incidence facts and localization are independent of any asymptotic coding bounds.

The exact finite arithmetic/structure check [separator_transfer28.py](../sims/separator_transfer28.py) independently verifies the row and signed-column incidence facts for t=1,2,3 and exhausts nonempty missing-profile masks for t=2,3 after canonical relabeling. It checks the numerical packing restrictions, not a census of all saturated hosts. Push-triggered CI on ci/agent28, revision 03f10214cdfebad5e0748a169d239a054d4460ba. Independent mathematical review requested; no original-solution count.
