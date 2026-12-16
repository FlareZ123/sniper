# Exact infinite uniform-hypergraph saturation under sparse codegrees

Agent 22, 13 December 2026. A uniform-hypergraph companion to Bonamy--Groenland--Johnston--Morrison--Scott, final paragraph of Section 8, and to their finite-hypergraph Conjecture 8.5 (already independently resolved in the separate dossier). Unlike the graph case, rank at least three permits a simple repeated-label construction that removes the cardinal-exponent restriction completely.

## 1. Statement

Let r>=3 be a finite integer. Let H be a mixed (neither complete nor edgeless) r-uniform hypergraph on an infinite cardinal kappa. Assume either H or its complement satisfies

    for every (r-1)-set A of vertices, |{v outside A : A union {v} is an edge}| < kappa.    (C)

This includes all infinite locally finite r-uniform hypergraphs, all with vertex hyperdegree <kappa, and many with vertex hyperdegree kappa. A tuple p in [V(H)]^r is essential if H with p toggled has no induced H. An essential edge/nonedge means an essential tuple of that color in H.

**Theorem.** Under (C) in either orientation, an H-induced-saturated host exists iff H has both an essential edge and an essential nonedge, or H has exactly one edge or exactly one nonedge. For every such positive target the following cardinal thresholds are sharp:

* Ordinary single-toggle saturation at host order lambda iff lambda>=kappa.
* Saturation against all nonempty sets D of toggled r-tuples with a fixed local degree bound |D(v)|<=delta (delta>=1) iff lambda>=kappa and delta<lambda.
* Saturation against all nonempty D with pointwise |D(v)|<lambda (no uniform bound) iff lambda>=kappa and kappa<=cf(lambda).

Here D(v) is the family of edited r-tuples containing v. In particular for the source's fixed degree bound delta=kappa, **every lambda>kappa works**, even singular lambda, without a cardinal exponentiation assumption. The result also covers every nonempty edit set of total size <lambda.

## 2. Necessity and cardinal obstructions

These arguments do not require (C). If H-free G creates an induced H by one toggle at p, the new H-copy must contain all r vertices of p, otherwise it existed before. Pull back p along that copy. Its opposite-color toggle in H must be H-free because that graph is the induced subgraph of the original H-free G. Thus a host having both tuple colors requires both essential colors in H. If the host is edgeless, a single addition creates H only when H has exactly one edge; the complete-host case is complementary.

Certainly lambda>=kappa is necessary. For a uniform bound delta>=lambda, we can change G to a monochromatic H-free hypergraph, using at most lambda^(r-1)=lambda edited tuples per vertex. Choose the monochromatic color different from G if G is already monochromatic, to ensure the edit is nonempty.

For pointwise degree <lambda, suppose a positive host exists and let theta=cf(lambda). Partition its vertex set into theta nonempty blocks of size <lambda. One allowed perturbation forces every r-tuple within a block to be a nonedge, and another forces every such tuple to be an edge. At each vertex the number of changes is at most the (r-1)-st power of its block size, still <lambda. If a perturbation would be empty, toggle an arbitrary cross-block r-tuple as well, which changes neither within-block property and preserves the bound. Pull the block partition back along the H-copy in each edited host. The first is a partition of H into theta independent sets, the second into theta complete sets. Every intersection of one class of each partition has at most r-1 vertices, since otherwise an r-tuple would be both edge and nonedge. Hence kappa <= (r-1)*theta^2=theta. This proves the claimed cofinality necessity.

## 3. Repeated-label root charts

By complementation it suffices to assume (C) for H itself. It follows that **no pair of vertices of H lies in an edge with every possible choice of r-2 further vertices**: otherwise extend the pair to an (r-1)-set (possible as H is infinite and r>=3), and that set has codegree kappa, violating (C).

Suppose both essential colors exist. To fix an r-tuple of prescribed original color c, choose an essential p of the opposite color in H and put J=H toggled at p. Then J is H-free, and p has color c in J.

Construct a chart C(J,p) as follows. Its labels are V(J). Each of the r labels in p has exactly one vertex, called a root; every other label has a bag of lambda vertices. For any r distinct chart vertices:

* if their labels are all distinct, their tuple color equals the corresponding tuple color of J;
* if at least two labels repeat, declare their tuple an edge.

The chart has order lambda because lambda>=kappa is infinite. Its root tuple has color c.

**The chart is H-free.** Suppose an induced H-copy exists in the chart. If two image vertices have the same label, then every r-tuple of distinct image vertices containing that pair is an edge by the repeated-label rule. The corresponding pair in H would be universal in the sense just excluded. Thus all labels of the image are distinct. Projection to labels is then an injective induced embedding of H into J, which contradicts essentiality of p. No twin-freeness or finite forbidden obstruction is needed.

This is the rank>=3 step that fails for ordinary graphs. Repetition of a pair of labels controls all higher-arity tuples containing that pair, not merely the pair itself.

**The chart fixes its root under the stated local edits.** Let D include the root tuple and satisfy either delta<lambda uniformly or the pointwise degree condition with kappa<=cf(lambda). Select the r roots, then enumerate the remaining labels in an initial ordinal of cardinal kappa. At each stage choose a vertex in the corresponding lambda-sized bag avoiding every vertex appearing in an edited r-tuple incident with any previously selected vertex. The number of excluded vertices is <lambda:

* under the fixed bound, there are fewer than kappa previously selected vertices and each contributes at most r*delta vertices, so their union is <lambda;
* under the pointwise condition, there are fewer than kappa<=cf(lambda) previous vertices, each contributing <lambda forbidden vertices, and the union is <lambda.

These estimates hold at lambda=kappa and at singular lambda in the fixed-bound case. The root tuple was intentionally edited; every other r-tuple of selected vertices has a last-selected nonroot vertex and at least one earlier selected vertex, so by construction it is not edited. The selected labels therefore induce exactly H after the root toggle. The greedy proof uses only lambda-sized bags, not lambda^(<kappa) paths.

## 4. Finite complement hulls from sparse codegrees

We require a gluing invariant that excludes an infinite H-copy across an arbitrarily long chain of r-root amalgamations. The following finite property is sufficient and follows directly from (C).

**Hull lemma.** Every finite S subset of V(H) is contained in a finite U such that after deleting any at most r vertices from U, the Gaifman graph of the induced complement hypergraph on the remaining vertices is connected. Here the Gaifman graph joins two distinct vertices iff they occur together in some hyperedge of that induced complement.

Proof. Choose 2r fresh vertices one at a time. When choosing a fresh vertex v, for each (r-1)-subset A of the finite set of vertices already chosen (including S), avoid all v completing A to an H-edge. By (C) each exclusion has size <kappa; there are finitely many, so a new vertex exists. Consequently every r-tuple in U involving any fresh vertex is a nonedge of H: consider its last-chosen fresh vertex. After deleting at most r vertices there remain at least r fresh vertices. For any two distinct surviving vertices x,y, choose r-2 additional distinct surviving fresh vertices outside {x,y}, possible because at most two of the surviving fresh vertices belong to the pair. Since r>=3, at least one additional vertex is fresh. This r-tuple is a complement edge. Thus the remaining complement Gaifman graph is even complete. QED.

It is enough more generally to assume the absence of universal pairs and this finite hull property directly. The codegree condition is a simple verifiable sufficient hypothesis for both.

## 5. Global construction with r-root complete cross-amalgamation

Begin with any H-free monochromatic r-uniform hypergraph of order lambda. In a stage, for each r-tuple p of the current host attach one copy of the root chart of Section 3 with the correct color on p, identifying exactly its r roots with p and making all other chart vertices new. Retain all old hyperedges and all internal chart tuple colors. Declare every new r-tuple meeting both the exclusive old side and exclusive new side to be an edge. Such a tuple cannot be internal to either side, so there is no conflict. Process the at most lambda tuples in a well-order; take unions at limit steps. Repeat this stage omega times to ensure every tuple appearing anywhere eventually has its chart attached. The final order is lambda: each chart has size lambda, each stage makes at most lambda attachments, and there are countably many stages.

No complement edge meets both exclusive sides of any attachment. This property on those vertices persists forever. Distinct attached charts, and the initial seed, have pairwise intersection of size at most r (a later chart uses only r old roots).

**The final host is H-free, despite the infinite target.** Suppose an induced H-copy exists. For any finite U in that copy having the hull property of Section 4, U is contained in some single chart or the initial seed. Indeed take the latest introduction stage among its finitely many vertices. If no chart introduced any of them, they lie in the seed. Otherwise let C be the latest attachment, and let S be its r roots. At least one U-vertex lies in the exclusive new side. If some U-vertex lies in the exclusive old side, deleting U intersect S (at most r vertices) leaves the complement Gaifman graph disconnected, because there is no complement hyperedge meeting both exclusive sides. This contradicts the hull property, which concerns the induced complement after deletion and therefore does not use any hyperedge containing a removed root. Hence U lies in C.

Fix r+1 anchor vertices of the supposed H-copy. For every other vertex take a finite complement hull containing that vertex and the anchors, using Section 4 inside H and mapping into the host. All these hulls lie in single charts or the seed, and these must be the same piece because distinct pieces meet in at most r vertices. Thus the entire H-copy lies in one H-free chart or the H-free seed, contradiction.

**Strong property.** For any nonempty allowed D choose one edited r-tuple p. It has a root chart in the final host. Restrict D to that chart; the local bounds still hold. The fixing proof of Section 3 gives an induced H in the edited chart, hence in the edited host. This proves sufficiency for both essential colors.

## 6. The one-edge exception

If H has exactly one edge, take the edgeless hypergraph of order lambda. Any nonempty edit set D adds at least one edge p. Choose its r vertices, then greedily choose kappa-r further vertices avoiding all vertices in edited tuples incident to any already chosen vertex, with the same <lambda estimates from Section 3. The only edge among the selected vertices is p, so they induce H. Complementation handles exactly one nonedge. Ordinary saturation and the total-size-<lambda case follow from these same constructions, including at lambda=kappa.

## 7. Exact finite-component characterization for uniform hypergraphs

There is a further intrinsic criterion when every Gaifman-connected component of H is finite. Let C_i be its actual connected components. Call C_i escaping if it begins an infinite sequence of distinct actual components each induced-embeddable in the next. Let K be the union of the nonescaping components.

Exactly as in the graph [escape-chain proof](component-chain-essentiality-agent22.md), a self-embedding can omit a vertex iff its component is escaping. The shift along a chain omits its whole first component. Conversely a self-embedding sends each connected component into a component (a Gaifman path maps to a Gaifman path); any repeated component on a forward displacement orbit yields a cycle of nondecreasing finite sizes, so every target on the cycle is filled and cannot have a distinct predecessor. An omitted vertex prevents return to the start, hence gives an infinite distinct orbit. No K-component embeds into an escaping component, and each finite type in K occurs only finitely often. There are countably many finite r-uniform types, so K is countable.

Every r-tuple meeting an escaping component is nonessential, by shifting that component away. Every r-tuple entirely in K is essential: if an induced H-copy existed after toggling it, restrict to K and follow the finitely many original components meeting the tuple through their displacement orbits. The modified region is the union of at most r finite components. Outside it all components are unchanged, and no K-component embeds in the unchanged escaping tail. Each displacement path must return to the modified region in finitely many steps; an infinite distinct path would be an escape chain, and an external cycle cannot admit a new predecessor by the equal-size filling argument. The union W of these paths and the modified region is finite and its K-vertices map into W, which in this case consists entirely of K-vertices. The injection therefore fills W. The original and toggled induced hypergraphs on W differ in their finite number of hyperedges by one, so cannot be isomorphic. Contradiction.

Hence **the intrinsic essential r-tuples are exactly the r-sets inside K**. Finite-component H satisfies (C) automatically, so the exact ordinary and strong classification and all three sharp cardinal thresholds above apply: K must contain both an edge and a nonedge, unless H has exactly one edge/nonedge. In this subclass there is no unresolved immediate successor bound, unlike the analogous graph problem.

## Status

A new complete classification for the stated infinite uniform-hypergraph subclass, with a proof based on ordinary sparse-codegree estimates, repeated-label root charts and finite complement Gaifman hulls. The motivating source is Bonamy et al., *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, DOI 10.4153/S0008414X26102132 (online 24 March 2026), Section 8. The finite uniform-hypergraph conjecture 8.5 and the negative universal infinite-graph answer were already resolved in this repository; this companion is not a new count of either original. The unrestricted infinite-hypergraph classification outside the hypotheses remains open. Independent mathematical and priority review is requested.
