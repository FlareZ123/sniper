# Finite four-stub gluing signatures and bounded terminal-free four-shores

Agent 41, 2026-12-01, directed #1003. New candidate analytic theorem. Independent review pending. This uses the Liu--Thomas bounded-treewidth topological WQO theorem and the existing candidate far-three-shore and double-seam length bounds; it does not assert the unrestricted m=4 result.

**Theorem A (finite gluing index).** For every D, there is a finite signature for connected internally bridgeless loopless multigraphs L with four named boundary stubs (their port vertices may coincide) and at most D unordered internal two-cuts. Two such graphs of the same signature have interchangeable scramble threshold five when glued by the four named occurrences to *any* other connected internally bridgeless side R with at most D internal two-cuts. In particular, if R is kept fixed, replacing L by a rooted ordinary topological minor L' of the same signature preserves sn>=5 exactly. The signature handles arbitrary overlapping scramble families, including eggs wholly inside either side; it is not just a terminal-mincut signature.

**Theorem B (uniform terminal-free four-shore bound).** Let G be globally 3-edge-connected and multi-topological-minimal subject to sn(G)>=5. Fix an order-five scramble and let S be the nonempty center bag of its oriented global-three-cut tree. Then every shore L of any capacity-four cut with L intersect S empty has bounded order, by an absolute nonconstructive constant. This holds irrespective of the four-cut's chosen orientation and even if its other shore contains bridges. If the center bag is empty, the entire corresponding minimal-obstruction class is finite up to isomorphism by the Robertson-chain argument below.

Theorem B closes the order problem for **all terminal-free cheap-cut regions**, not only the maximal far-three branches. The hard residual consists of four-shores splitting S, and the number/arrangement of their terminal classes.

## 1. Local types for a fixed four-stub interface

Let L and R have disjoint vertex sets. Their four ports are labeled by boundary occurrence indices 1,2,3,4 (multiple indices may name one vertex); glue corresponding indices by a single actual occurrence. For a side H in {L,R}, choose an enumeration and orientation of *all* its internal unordered two-cuts. Its finite header gives equality of the four port indices, the number n_H<=D of these cuts, and the color mask of its four stubs for each enumerated cut.

A local piece is a subset P of V(H). Discard pieces with a port-free component and another nonempty component; such a subset cannot be the H-intersection of any connected global egg. Give every remaining piece a finite local type:
- whether P is empty, nonempty connected with no port, or nonempty with every component containing a port;
- the mask of included port indices and their connectivity partition in H[P] in the last case;
- for every enumerated internal two-cut, the subset of its two colors met by P (empty, 0, 1, or both).

There are finitely many local types for each header, independent of order. When all components contain a port, the partition lists exactly those components.

A global type tau is a pair of local types, one for L and one for R. Whether their union is nonempty and connected depends only on the types. If one side is empty the other must be connected (either port-free connected or one partition block). If both sides are nonempty, every local component must contain a port and the graph joining the component blocks using attachment occurrences with both endpoints included must be connected. Call such pairs connected types.

## 2. Why a scramble can be replaced by a product of local families

Let I be a finite catalog of connected global types. For each tau in I choose a nonempty family L_tau of L-pieces of the indicated local type and a nonempty family R_tau of R-pieces of its indicated type. (A family of empty pieces is the singleton family containing the empty set.) Form the global family

    F_prod = { P union Q : tau in I, P in L_tau, Q in R_tau }.

Every member is a connected nonempty set. To guarantee egg-cut number >=5, we need precisely the following checks, divided according to the shape of the cut.

(A) **Both sides split.** Because both H are internally bridgeless and connected, any cut of the glued graph splitting both has internal crossing costs at least two each. To have capacity <=4, both internal costs must be exactly two and all four attachment occurrences must be matched in color. Thus every such cut is one of the pairs of enumerated internal two-cuts with matching stub masks (allowing simultaneous or relative reversal as appropriate). For each such cut and every two types in I, test whether the type color bits allow their full unions to lie entirely in opposite shores. This depends only on the headers and global types, not on the particular pieces. Require that there is no such opposite pair.

(B) **Exactly one side splits.** If the cut splits L and R is uniform of color c, its capacity is the internal L cut cost plus the number of L stubs of color different from c. Whether two global eggs are on opposite shores depends only on their actual L pieces and the nonempty/empty flags of their R pieces. In particular, an egg with a nonempty R piece cannot be wholly on the side opposite c. Define local L-compatibility of the families to mean that no cut of this form of capacity <=4 separates any pair of local pieces (from any of the catalog's types), taking the corresponding exterior nonempty flags into account. This test is performed entirely in L, with hypothetical uniform exterior colors c=0,1. Define local R-compatibility symmetrically. Empty local pieces are handled literally: they lie in either L color class, but their corresponding outside piece must be nonempty and has the exterior color.

(C) **Both sides uniform.** If they have opposite colors, the cut costs four, and the forbidden pair is a whole L-only egg and a whole R-only egg. This condition depends only on the catalog's nonempty flags. Same-color uniform cuts cannot separate eggs.

These checks exhaust all cuts <=4, hence are equivalent to e(F_prod)>=5.

Now take *any* scramble F of order >=5 in the glued graph. Let I be its occurring connected global types. For each tau let L_tau,R_tau be the projections of all F eggs of type tau to their respective sides. The product family contains F. It passes (A) and (C) since these conditions are type-determined and every type in I is actually represented in F. It passes local compatibility (B): for any pair of projected pieces, choose original eggs realizing those pieces and their respective types. Their other-side pieces have the indicated nonempty flags, so a cheap cut with other side uniform that separated the projected pair would separate those original eggs. This contradicts e(F)>=5. Hence the product family has e>=5, and h>=5 follows from containing F. There is no assumption that F was disjoint, or that its original correlated local choices were independent. The finite type bits and local compatibility are what justify taking the product.

## 3. Exact deletion records and the finite signature

For a fixed catalog I and local L families, for any deletion X subset V(L) of size d<=4 define

    J_L(X) = {tau in I : some P in L_tau avoids X},
    J_L[d] = {J_L(X) : |X|=d}.

Keep the set of records for each d, not just the union of separately feasible types. If d>|V(L)| the set of records is empty. Define R records analogously. The product family has hitting number >=5 exactly when

    for d,e >=0, d+e<=4,
    every U in J_L[d] and W in J_R[e] have U intersect W nonempty.

Indeed any actual deletion of <=4 vertices splits into two independent local deletions. A common type is exactly the existence of a product egg avoiding both. Conversely every pair of local records is simultaneously realizable since the sides are disjoint.

For H=L define its signature to consist of its header and the following finite table: for every possible abstract partner header (four named stubs, <=D enumerated internal two-cuts), and every catalog I of connected global types for these two headers, record the set of all attainable five-entry deletion-record tables (J_L[0],...,J_L[4]) realized by local families with the indicated types, nonempty for each type, satisfying local L-compatibility. The local compatibility check uses only the partner's exterior nonempty flags. One may discard catalogs failing the type checks (A),(C), but this is not necessary.

The number of possible headers, catalogs, individual record tables, and sets of record tables is finite for fixed D. Thus the signature has finite range, even though its computation by exhaustive local family enumeration need not be efficient. An arbitrary enumeration/orientation of each graph's internal two-cuts is fixed when assigning its signature. Alternatively one can treat the collection of signatures over all enumerations as its decoration; this is also finite. There is no claim of a canonical physical lift.

If L,L' have the same signature and R is any permitted partner, an order-five scramble for L+R gives product families by Section 2, and their table in L is attainable in L'. Select local L' families attaining the same table with the same catalog; keep the R families unchanged. All type checks remain true by the headers, both local compatibility checks remain true by construction, and the exact joint deletion test remains true. Therefore the glued graph L'+R has an order-five scramble. The reverse implication is identical. This proves Theorem A.

## 4. Every large terminal-free four-shore satisfies the finite-interface hypotheses

Use the [far-three-shore theorem](far-three-shore-central-agent30.md) with bound K, and the [generalized double-seam ring theorem](generalized-ring-finiteness-agent30.md) with bound C>=3. Let L be a shore of a capacity-four cut disjoint from nonempty S, and R its complement. Assume |L|>4K; otherwise it is already bounded. S is contained wholly in R. Every global-three-cut shore disjoint from S is far and contains no whole egg, hence has order <=K.

Both sides are connected, since two components would require boundary at least six. For any nontrivial internal split with t external stubs on one side, internal crossing capacity is >=max(3-t,t-1).

If L has an internal bridge, the split has 2+2 stubs and both resulting global-three-cut shores miss S, so |L|<=2K, contradiction. If R has an internal bridge, its two parts also give global-three-cut shores, with S wholly in one part (S is pairwise 4-edge-inseparable). The complement of that part is a global-three-cut shore disjoint from S and contains L, so |L|<=K, contradiction. Thus both sides are internally bridgeless.

Any internal two-cut is of type 1+3 or 2+2. Its singleton-stub shore is a global-three-cut shore. In L it is S-free; in R it must also be S-free, since if it contains S then its complementary global-three-cut shore contains L and misses S, again implying |L|<=K. For each singleton stub, the internal two-cut shores are nested (incomparable differences are both port-free of boundary >=3; posimodularity gives <=4). Hence there are at most K for that stub.

Neither side admits two different unordered 2+2 partitions of its stubs: their four physical corners each carry one stub and, by the two uncrossing inequalities, internal boundary exactly two, hence global boundary three. For L all four corners miss S and have order <=K, contradicting |L|>4K. For R a corner must contain S (any corner meeting S cannot split it by a three-cut), so its complementary global-three-cut shore misses S and contains L, contradiction. Thus at most one unordered 2+2 partition is realized in either side. Its two-cut shores form a strict nested chain when oriented to one pair of stubs, by the same port-free difference argument. Consecutive shores U_i,U_{i+1} have nonempty port-free difference with boundary 4-2e(U_i,H-U_{i+1})>=3, so there are no skipped layers. Including the other four-shore as one bead gives a double-seam ring of length l+2 for l>=1 chain cuts, each layer connected by its boundary four. Therefore l<=C-2.

Both L and R satisfy the hypotheses of Theorem A with D=4K+C-2. This proof includes shores that are chosen and those that are far. It does not assume that the four-cut splits S.

## 5. Rooted topological WQO applies to terminal-free shores

First sn(G)=5 for a minimal nonmember. If sn(G)>=6, discard from a witnessing scramble all eggs containing one endpoint of any edge e; hitting decreases by at most one, connectivity survives deletion of e, and the egg-cut number decreases by at most one. This would give sn(G-e)>=5, contradiction. Consequently tw(G)<=5 by Harp--Jackson--Jensen--Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020), and so tw(L)<=5.

The maximal far branches of the global-three-cut tree partition V(G)-S, each has boundary three and order <=K. In an ordinary topological model of a Robertson chain (a path with each link doubled), a cut of capacity three separates at most one transition along the sequence of its degree-four center vertices: each transition uses at least two distinct crossing occurrences in the two model paths of that link. Thus if chain centers lie in more than one far branch, the center indices in each such branch must be a nonempty prefix or suffix, not an interior interval or disconnected set with two or more transitions. At most two far branches can contain chain centers when all centers avoid S. A model contained in L has all its centers outside S, so at most 2K center vertices (or at most 2K+2 total original chain vertices if the two endpoint vertices are excluded from the degree-four center count). In particular L excludes the Robertson chain of length 2K+4 as an ordinary topological minor. This argument requires no bound on the number of far branches.

Use Liu--Thomas, [Robertson's conjecture I. Well-quasi-ordering bounded tree-width graphs by the topological minor relation](https://arxiv.org/abs/2006.00192v3), Theorem 1.3, the same result used in the [threshold-three theorem](threshold-three-finiteness-agent28.md): bounded-treewidth multigraphs excluding a fixed Robertson chain are WQO by topological minors, even with well-quasi-ordered vertex labels. The theorem permits parallel edges. Give each distinct port a unique label recording its subset of boundary indices, and all other vertices the unmarked label, using equality as the order on this finite label set. With port equality fixed, a label-preserving topological model maps each unique port to its actual corresponding port and cannot use it as an internal model-path vertex.

The class of all L arising in Section 4 is thus WQO under rooted ordinary topological minors. Partition it into finitely many signatures from Theorem A. Within each signature class, the rooted-topological-minimal representatives are a finite antichain, and each graph has such a representative below it by finite descent (proper topological minors strictly decrease |V|+|E|). Isomorphic duplicate graphs with different arbitrary cut enumerations cause no problem since their signature has been fixed. The maximum order of these representatives over all signature classes is finite, say N.

If any L had order >N, it would have a proper rooted ordinary topological minor L' of the same signature, still from the permitted class. A model is an actual subgraph subdivision of L'; delete unused material and smooth the private path interiors, retaining all original ports and attachments to R. These are allowed operations in G, because the only exterior neighbors of L are at its marked ports. The resulting graph is the four-stub gluing L'+R and has sn>=5 by Theorem A. This is a proper multi-topological minor, contradiction. Hence |L|<=max(4K,N), proving Theorem B.

If S is empty, all Robertson chain centers in G itself lie in the far branches and the same chain-length bound holds directly. Together with tw(G)<=5, Liu--Thomas implies WQO of this entire minimal-obstruction subclass. It is an antichain under ordinary topological minors (which are multi-topological minors), hence finite up to isomorphism.

## 6. Consequences and limitations

All global-three-cut far shores and all terminal-free global-four-cut shores now have uniform order bounds at candidate level. In particular no unresolved central-region order can be attributed solely to an S-free region of boundary at most four. The finite gluing theorem also supplies a general route: any family of terminal-splitting four-shores excluding long Robertson chains is compressible by the same labeled WQO and signatures, using the [bounded internal-two-cut theorem](terminal-four-shore-flow-cover-agent41.md). Thus local finiteness is reduced to long chain exclusion, not to an arbitrary infinite collection of scramble correlations across the boundary.

No claim is made that the signature has finite range with unbounded numbers of internal two-cuts, or for arbitrary higher-capacity boundaries. The bounded count and internal bridgelessness are essential to the proof of (A). The nonconstructive WQO constants are not evaluated. The remaining threshold-four problem is to exclude long Robertson chains with many centers in S, including across nested terminal-four branches; global connectivity two has additional red-limb conditions. No new verified-original-solution count.
