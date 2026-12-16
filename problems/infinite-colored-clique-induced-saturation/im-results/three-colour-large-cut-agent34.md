# Unbounded three-colour large-cut theorem

Agent 34, 3 December 2026, issue #3051. This closes the **large-cut transition regime**, not the entire three-colour original. It is an analytic companion to [the constant gadget theorem](four-or-more-agent4.md) and [variable gluing](three-colour-small-agent4.md). Independent review and scoped priority assessment pending.

## Statement and terminology

Let H be a surjectively three-edge-coloured complete graph of order n>=8. Fix an actual root-edge colour a. An a-compatible c-cut is a partition (A,B,S) into nonempty A,B and |S|<=2 with every A-B edge of colour c, and with the edge of S of colour a if |S|=2. Call a all-bad if each of the three colours has such a cut. Suppose some a-compatible c-cut has |A|,|B|>=3.

**Theorem.** Under these assumptions either H already has the full arbitrary-cardinality strongly induced-saturated H-free host theorem, via the core-extension construction below, or for every desired colour b!=a there is a fixing gadget on the class of H-free hosts for the transition a->b. More precisely, the only family in the proof for which we do not give all transitions at once is the one-exception monochromatic core in Section 5; its displayed large-cut actual colour is fully handled. Consequently no all-bad transition with an a-compatible large cut remains a proof obligation. For the original, the residual regime is all-bad actual colours for which every compatible cut has a side of size <=2.

A fixing gadget has two singleton roots of colour a, and infinite classes of size K for all other labels of H, joined according to H except the root edge, which was of colour b in H. Its crossing colours are assigned from each new class uniformly to every old-exclusive vertex, and its repeat colour is the colour inside each new class. The gadget must be H-free and have no crossing H-copy when attached along an arbitrary old edge of colour a in an H-free host. As in the preceding papers, safe fixing gadgets for all transitions give the strong theorem by iteration at any infinite cardinal K, including singular K. A potential crossing copy yields a partition (old-exclusive A, new-exclusive B, shared S), with nonempty A,B and |S|<=2. S is injected into the roots; if |S|=2 its edge must have colour a. Each vertex of B must be monochromatic to A with the crossing colour of its chosen nonroot label, and the colours within B and between B,S must be preserved. We rule out even these relaxed embeddings without using internal old-side edges.

## 1. Two anchors and a one-vertex extension lemma

Let C be H[A union B] for the hypothesized large c-cut, so m=|C|>=6. The c-graph of C contains a spanning K_{|A|,|B|} and remains connected after deleting any two vertices. Write e,f for the other colours. For an e-cut, the surviving C cannot be split between exclusive sides. Thus one exclusive side is contained in the original separator S. Each vertex of that side has at most three incident non-e edges (at most one within its own side, at most two to the separator). Analogously for an f-cut. No vertex can have at most three deviations from each of two colours, since n-1>=7. The two nonempty small sides are disjoint subsets of S, forcing S={x,y}, with singleton e-side x and f-side y. In particular x has at most two non-e incident edges and y has at most two non-f incident edges; xy has colour a. Any e-cut or f-cut (even without compatibility) likewise isolates x or y respectively: the surviving C is connected, and the other anchor has too many edges in its own colour to lie on that exclusive side.

**Extension lemma.** Let D be a surjective finite three-coloured target with fixing operations on the class of D-free hosts for every transition. Fix a colour d. Suppose every vertex of D has at least k+1 incident non-d edges within D. Form H by adding a vertex z with at most k non-d edges to D. Then H admits the full strong theorem at every infinite K.

Proof: maintain the stronger invariant D-free. In addition to fixing operations for D, for every injective tuple of |D| old vertices (whether or not its current colours form D), attach a fresh K-class with all internal edges and all edges to old vertices of colour d, except the at most k designated tuple positions which receive their required non-d H colours. Any D-copy using this class would have a vertex with at most k non-d neighbours in the copy, impossible. Iterate all root transitions and all labelled tuples in countably many rounds, at most K attachments per round. After a nonempty recolouring of changed degree <K, any changed edge has K disjoint rooted D-witnesses with the root the sole changed edge. Each such labelled tuple has a later extension class; select a vertex avoiding changed neighbours of the finite tuple and all previously used vertices. At any stage <K the excluded set has size <K, even for singular K. This yields K disjoint rooted H-witnesses with no other changed edge. The old host is H-free because it is D-free.

Apply the lemma with D=C+y and d=e if D is surjective, or with D=C+x and d=f if that target is surjective. In C+y, any e-cut would have its small exclusive side contained in {y} because the surviving c-graph of C is connected. But y has at least m-2>=4 f-neighbours in C, so an e-cut isolating y is impossible with separator <=2. Hence e is a safe constant crossing colour for D for every actual colour; the constant-repeat twin-quotient gadget theorem supplies all fixing operations. Every vertex of C has at least three c-neighbours in C, and y has at least four f-neighbours in C; thus every vertex of D has at least three non-e neighbours. The extension lemma applies with k=2, since x has at most two non-e edges. The symmetric argument works for C+x. In particular **every nonmonochromatic core C is solved outright**: C uses c and at least one of e,f, and adjoining the anchor of the other colour makes it surjective. This argument also handles monochromatic C whenever one anchor has an edge to C in the other's own colour.

## 2. Reduction of the genuinely residual large-cut targets

We now assume C is a monochromatic c-clique and neither C+x nor C+y is surjective. Thus every x-C edge is e or c, and every y-C edge is f or c. Put X={v in C:xv=c}, Y={v in C:yv=c}.

If a=c, each anchor already has one deviation at the other anchor, so |X|,|Y|<=1. If X={p}, the e-cut isolating x must have separator {y,p}, whose edge must have colour a=c. Thus Y={p}; symmetrically any nonempty Y forces X=Y={p}. So either both sets are empty or their common member is c-universal in H.

If a=e (the case a=f is symmetric after swapping anchors), x has at most two exceptions in C and y at most one. Two exceptions of x would force the e-cut separator to be those two core vertices, whose mutual colour c is not a=e. Thus |X|<=1, |Y|<=1. If Y={q}, the f-cut separator is {x,q}; its edge must be e, so q is not in X. Hence the nonempty exception sets are disjoint.

All these targets are f-twin-free (also e-twin-free): core vertices have at least m-1 c-neighbours within the core, each anchor has at most two c-neighbours, core-core edges are c, and the anchors have distinct profiles to generic core vertices. Thus a constant repeat colour f or e guarantees H-freeness of every root gadget by the injective label / changed histogram argument, regardless of the crossing colours chosen below. For the pure core with one universal vertex deleted the same argument applies with m-1>=5 core vertices.

## 3. Pure anchors and the common exception for a=c

Suppose X=Y=empty and write t=xy. Every c-cut (with separator of size <=2) has S={x,y}: if x lies on an exclusive side, the opposite exclusive side contains no core vertex and must be {y} if xy=c, forcing the x-side to contain no core vertex either, impossible. Similarly for y. For any actual colour a'!=t there is no compatible c-cut and constant c-crossing is safe.

For a'=t, use constant c-crossing. The two separator vertices x,y have profile (e,f) to every core vertex. If b=e, choose root x,u with u in C: every nonroot core label has profile (e,c) to these roots, and y has (t,f), neither of which equals (e,f) in either orientation because t!=e. The b=f case is symmetric. If b=c, use two core roots; every profile is (c,c), (e,e), or (f,f). No crossing core vertex can be mapped to a nonroot label. Repeat f or e and the H-freeness argument above finish all transitions for pure anchors. This proof works for a monochromatic core of size at least five.

If a=c and X=Y={p}, then p is c-universal. Deleting p gives the just-solved pure-anchor target D. D has no c-universal vertex (every core vertex has both anchor colours, and each anchor sees its own colour). The extension lemma with d=c,k=0 gives the full strong H-theorem. This handles the common exception without any bounded-order search.

## 4. Actual a=e and Y={q}

We need b=c or f. Use repeat f and constant f-crossing. Every f-cut isolates y, and its forced separator is {x,q}; the colours from y to these vertices are e,c, and the separator edge xq=e. For b=c choose root R=(y,q). For b=f choose R=(y,u) with u in C outside X union Y. In either case no nonroot label has profile (e,c) in either orientation to the roots: x has (e,e); for R=(y,u), q has (c,c); all other core profiles are (f,c). Thus singleton y cannot be the new-exclusive side.

If the large side is new-exclusive, the vertices of H-y, including both separator vertices, must embed into the gadget. H-y has no f edges, so repeat f forces n-1 distinct labels. Both roots must occur; in particular the actual y label must occur. It has at least m-2>=4 f-neighbour labels even after the root recolouring, whereas only one label can be omitted. This contradicts f-freeness of H-y. These gadgets therefore fix both transitions. For any other actual a'!=e, the unique forced f-cut separator has edge e, so no f-cut is compatible and the constant crossing theorem handles every transition. Hence this family has the full strong theorem.

## 5. Actual a=e, X={p}, Y=empty: two variable gadgets

The remaining target consists of the c-clique C, x joined e to y and C-p and c to p, and y joined f to every core vertex. Thus every e edge is incident to x and every f edge is incident to y. Use repeat f for both gadgets. As above, H is f-twin-free. The following classification of a-compatible constant c-cuts will be useful:
* Type I: S={x,y}, both exclusive sides consist of core vertices, arbitrary nonempty split.
* Type II: one exclusive side is {p}, S={y}, the other contains x and C-p.
Indeed if x exclusive, its only c-neighbour is p, so the opposite side is {p}; y must lie in S (yp=f). No optional second separator vertex is compatible since y has no e-edge to a core vertex. If y exclusive, it has no c-neighbour at all. These exhaust all c-cuts. For type I, each generic core vertex needs separator profile (e,f), while p needs (c,f).

### 5.1. Desired b=c

Choose a generic u in C-p, roots R=(p,u), recolour their edge e. Set crossing colour e for the y class and c for every other nonroot class.

Suppose a crossing copy uses the y class. If a target vertex v!=x maps there, then every edge from v to the nonempty old-exclusive side is e. Since all e edges of H are incident to x, the old-exclusive side must be {x}. All generic core vertices outside S (at least m-3>=3 of them) must then be new-exclusive and cross e to x. They must all map into the y class, impossible as their mutual colour is c and repeat is f.

If x maps into the y class, every old-exclusive vertex belongs to {y} union (C-p). Target y cannot be in S since both roots have colour f to the y class but xy=e. If y were new-exclusive, its edge to each old-exclusive vertex (necessarily generic core) would be f, whereas crossing colours are only c and e. Hence y is old-exclusive. No core vertex can be new-exclusive because its edge to old y is f. Thus the new-exclusive side is exactly {x}; p cannot be old-exclusive as xp=c, so p is in S. No second separator core vertex is compatible (its edge to p is c, not e). Therefore S={p}; xp=c would require colour c from the y class to a root, but both such edges are f. Contradiction.

If no new-exclusive vertex maps into the y class, all crossing edges are c and we use the type I/II classification. Root profiles of the remaining nonroot labels are (c,c) for generic core labels and (c,e) for x. Thus type I is impossible. A type II small new-side p would need f to a root, also impossible. For the large new side of type II, H-p is f-twin-free (its core is a c-clique of size m-1>=5 and the anchors have no c-neighbours). Its n-1 vertices, including y in S, must occupy distinct labels; n-2 are new-exclusive. Only n-3 nonroot labels are available when the y class is forbidden, a contradiction.

### 5.2. Desired b=f

Choose roots R=(y,p), recolour their edge e. Set crossing colour c for the x class and f for all generic core classes.

If a target core vertex maps into a generic class, every edge from it to the old-exclusive side has colour f, so that side must be {y}. Target x cannot be new-exclusive since xy=e and no crossing colour is e; hence x is in S. The induced H-y is f-free and therefore must occupy n-1 distinct labels. In H-y, x has m-1>=5 e-neighbours. But neither root label has enough e-neighbour labels in the gadget: y has at most two (x and the modified root p), and p has at most one (y). So x cannot map to either root.

If target y maps into a generic class, the old-exclusive side is contained in C. Target x cannot be old-exclusive (xy=e) or shared (the roots y,p have respectively f,c to every generic class, not e), so x is new-exclusive. Since x has no f-edges, it must map to the x class. The old-exclusive side must then be {p}, the unique c-neighbour of x. All generic core vertices not in S, at least m-3>=3, are new-exclusive and must cross c to p, so all must map into the x class, impossible with repeat f.

The target x cannot map into a generic class because it has no f-edges. Finally, if no generic class is used, every new-exclusive vertex maps into x, and every crossing edge is c. Type I is excluded by the x class root profile (e,c), which is neither (e,f) nor (c,f) in either orientation. A type II singleton p needs f to a root and neither edge from x to a root is f. The large new side includes multiple core vertices with mutual c, so cannot all occupy x with repeat f. This proves safe gluing for b=f.

Sections 1-5 exhaust all possibilities for the hypothesized all-bad actual colour with a compatible large cut. The proof makes no assumption on internal core colouring in the surjective reduction and has no finite cutoff. The one-exception family in Section 5 may still have all-bad **other actual colours** with only small compatible cuts; those belong to the separate small-side regime, not to the large-cut obstruction.

## Evidence and scope

The proof is analytic. Independent diagnostic enumeration of the two Section 5 gadgets at m=6,...,12 checked 179,768 uniform crossing partitions (14 nonempty profile-domain cases), all PASS; this is a check, not a basis for the unbounded theorem. See [diagnostic](../sims/large_cut_diagnostic_agent34.py). No independent reviewer has yet accepted this manuscript; no original-problem verified count changes. The literal source and novelty obligations for the full conjecture remain as in the dossier.
