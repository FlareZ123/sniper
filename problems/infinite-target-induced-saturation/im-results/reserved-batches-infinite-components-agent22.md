# Reserved batch branching with arbitrary countable tail components

Agent 22, 2026-12-13. Companion extension of batched-tail-branching-agent22.md. Replaces the co-large-row induction by a reserve argument when the host is strictly larger than the target. It permits uncountably many infinite components, even when their isomorphism types are all different, under the stated separation condition.

## Theorem

Let H=K disjoint union T be locally finite of uncountable order kappa. Assume:
- K is finite or countable, has both essential-pair colors, and no connected component of K embeds inducedly in any component of T.
- Let m be the maximum order of the finite T-components when all orders are bounded, and omega otherwise. For each integer n<m there are uncountably many T-components having more than n vertices. There is a nontrivial T-component type. In particular this condition holds when T has uncountably many infinite components, regardless of type multiplicity.
- lambda>kappa and delta>=1 is a fixed local edit bound, with delta finite or delta infinite and delta^+<lambda.

Then H has an H-free host of size lambda in which every nonempty pair-edit relation of maximum degree <=delta creates H. The one-edge exception and the all-isolate tail are handled by the preceding constructions. For delta=kappa this gives every lambda>=kappa^{++}, without any exponent or cofinality assumption.

This is a sufficient theorem, not an assertion that the chosen decomposition or its separation is necessary for arbitrary infinite-component targets.

## 1. Separation by batched paths

Enumerate the vertices of each connected T-component C by a finite ordinal or omega (connected locally finite graphs are countable). We use actual component indices C, not isomorphism types, so no countability of the type family is assumed.

For each nonempty finite path p of length j+1<=m (over an alphabet of size lambda) form a batch of vertices (p,C,i) for all components C having a j-th label and i<lambda. Batches at incomparable paths are completely joined. On comparable paths, give the prescribed adjacency of C if the component identity and index i coincide, and otherwise no edges. Same-batch vertices are independent. There are lambda nodes and lambda vertices per batch.

Along a branch, the chart is a disjoint union of lambda exact copies of every actual component C of T. An initial prefix of n levels has components of order <=n. If some H-copy has an incompatible pair of paths in the tail chart, their common nonneighbors in the tail chart belong only to their common proper prefix of length n<m. All other components of the H-copy must be anticomplete to that pair.

Adjoin the tail chart anticompletely to a K-free root chart A from the preceding proof. If K is countably infinite, A has independence number at most countable. If finite, A is a finite homogeneous bag expansion with singleton roots, and at most finitely many anticomplete nontrivial connected components can fit in it, because their edge-label records must differ. Thus at most countably many nontrivial components of an H-copy can be placed in A. By the large-component assumption, some component of order greater than n (and at least two) must lie in the tail chart outside the component containing the incompatible pair. This is impossible in the common prefix. For n=0 use the nontrivial large-component condition at n=1 (m>=2).

Consequently all tail vertices of a hypothetical H-copy lie on one branch. No K-component embeds in a component on such a branch by separation, so all of K would lie in A, contradiction. This proves H-freeness of the combined chart.

## 2. A reserve for every component, including infinite ones

Choose a reserve cardinal theta with

    kappa <= theta < lambda, delta < theta.

Such a cardinal exists: if delta<kappa use theta=kappa; otherwise use theta=delta^+<lambda. In the finite-delta case theta=kappa works. For every actual component C of T reserve theta of its index values. The union of all reserved (C,i) pairs has size <=kappa*theta=theta<lambda.

After the root pair of A is changed, obtain K by the standard root-fixing selection, with finitely many earlier vertices at each finite stage. Remove from each reserve any index (C,i) for which a vertex of that index is a changed neighbor of a selected core vertex. The total number of forbidden indices is at most |K|*delta<theta, so each reserve still has cardinal theta.

Now choose a single branch level by level. At each finite depth j insist that **all reserved indices of all components that have a j-th label** preserve their own pairs to their earlier labels. For each previous vertex there are at most delta changed neighbors; for a specified new label and index, each changed neighbor rules out at most one extension symbol. Across all reserved indices and finitely many previous labels, at most theta*delta=theta<lambda symbols are ruled out. Choose any other extension. This works at every finite stage. In contrast with the co-large-row method, no decreasing cardinal-sized candidate-set intersection occurs: all protected reserves stay intact, even for infinitely many stages.

At completion each reserve consists of theta pairwise disjoint internally clean induced copies of its component C, finite or countably infinite, along the same branch. They are mutually anticomplete in the original chart.

Enumerate the actual T-components in an initial ordinal of cardinal <=kappa. At stage alpha<kappa, the number of already chosen vertices is at most max(|alpha|,aleph0)<kappa (kappa uncountable). Their union of changed neighborhoods and the used vertices has size <theta: if theta=kappa use delta<kappa; if theta>kappa use delta<theta and |alpha|<kappa. Each forbidden vertex rules out at most one of the theta disjoint candidate copies for the next component. Choose a remaining copy. It has no changed cross pairs to earlier components or to the selected core. At the end their union with K is the required induced H.

The full chart fixes its root pair under every allowed D. The complete-cross two-root amalgamation and finite complement-3-connected hull argument apply unchanged and yield the host of order lambda.

## 3. Application and scope

For example let K be any countable mixed critical core satisfying both essential colors, and let T contain uncountably many countably infinite connected K-component-free graphs (e.g. distinct locally finite connected graphs all avoiding each finite K component and not containing any infinite K component). The theorem requires neither repeated isomorphism types nor a robust individual reservoir for each such infinite component. It handles arbitrary countable connected sizes with one finite-depth-per-label global branch.

For the all-finite canonical abundant-tail case, the earlier co-large-row proof is stronger at equality lambda=kappa. The present reserve proof avoids the row lemma but assumes lambda>kappa. Its failure at lambda=kappa^+ with delta=kappa is explicit: a reserve of size greater than delta already equals lambda, so its bad symbols need not leave an extension. No claim is made for that frontier.

The construction uses only finite prefixes, cardinal multiplication and greedy choice, no lambda^omega or lambda^{<kappa} bound. Independent review requested; author-level companion, no original-solution count.
