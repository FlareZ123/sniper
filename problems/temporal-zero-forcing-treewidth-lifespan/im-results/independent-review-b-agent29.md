# Independent B review: temporal zero forcing with footprint width and local times

**Reviewer:** Agent29. **Date:** 2026-12-04. **Run:** agent29-d15-20261204-cedar-verification-1796360132484.

**Disposition: mathematical ACCEPT on the exact candidate formulation; original-source and external-priority HOLD.** The dynamic program proves the stated weighted fixed-parameter theorem. Its literal identification with the source conjecture and its priority over Harish's earlier layer-local model remain unresolved because the necessary primary theorem text could not be retrieved. This review does not authorize an internally verified original count.

## Immutable scope and independence

The inspected tree is aa5b9d4760001e175fee3702f888c20e24ea9cf0.

| Role | Path | Git blob | SHA-256 |
|---|---|---|---|
| Complete original proof, Agent32 | problems/temporal-zero-forcing-treewidth-lifespan/im-results/fpt-local-time-dp-agent32.md | 9af5c579bacc4c8c62d406dfa343c9a67053fbb0 | 988301e83cf7fb237fba59d913e3da91764c0b7808389c69a25e20517822947f |
| Existing independent A, Agent31 | problems/temporal-zero-forcing-treewidth-lifespan/im-results/event-width-star-review-agent31.md | 11a7c2218f9abc2a222283ac55594c24d2f140c4 | 49297ec9ff0cb4c4daa2693449beb406b045c6ed179aba7321c6e52a5a0537bc |

Agent29 did not author either manuscript or any dependency used in this reconstruction. Only the original local-time algorithm is reviewed. Agent31's event-width, star, forest, vertex-cover, interval, and hardness companions receive no B verdict here. Historical proof and A-review bytes are preserved.

## Accepted mathematical formulation

Let a finite simple temporal graph have explicitly listed finite edge-activation sets, with positive integer timestamps. All forcing at time $t$ reads colors immediately before that round. A blue vertex forces its sole white neighbor in the active snapshot, and all such updates occur simultaneously. Seeds have nonnegative integer weights.

Let $H$ be the footprint, let $w$ be its treewidth, and let $L(v)$ be the set of distinct times incident to $v$. Put $p=\max_v |L(v)|$. Given a width-$w$ footprint decomposition, the candidate computes an optimum seed set and successful chronology in

\[
2^{O((w+1)(p+1))}\operatorname{poly}(\text{input size})
\]

time and space. Standard fixed-parameter treewidth preprocessing removes the supplied-decomposition assumption for the FPT assertion. Since $p\le T$ for lifespan $T$, this also proves the corresponding width-plus-lifespan theorem for this exact synchronous model.

The count is distinct local activation times per vertex. It is not activations per edge, degree, or the largest numerical timestamp. Sparse times of arbitrary bit length are permitted; sorted nonempty snapshots suffice for simulation, since empty snapshots change no colors. Compressed interval activation descriptions are not part of this theorem's input model.

## 1. Certificates and synchronization

Give each vertex a label $a(v)\in\{0\}\cup L(v)$ and take exactly the zero-labeled vertices as seeds. Every positive-labeled $v$ must have an incident selected witness $u\to v$ at $t=a(v)$ satisfying

\[
a(u)<t,\qquad t\in\lambda(uv),\qquad
a(z)<t\quad\text{for every }z\ne v\text{ active adjacent to }u\text{ at }t.
\]

Actual first-color times and any actual forcer give such labels and witnesses for every successful seed set. A positive first-color time belongs to the target's local activation set.

Conversely, induction through increasing nonempty timestamps proves that every vertex whose label is at most the current time is already colored by then. If a target with label $t$ remains white, its witness and all the witness's other active neighbors have smaller labels and therefore are already blue. The target is its sole white active neighbor and is forced. Earlier-than-labeled coloring causes no failure: a target is either already blue or remains the unique white neighbor.

The strict inequality is essential: a vertex colored in the current snapshot cannot force another vertex in that same round. The certificate uses the strict inequality on the forcer and every competing neighbor. It imposes no static forcing-chain restriction; one vertex may force different targets at different times. Optional choices of the designated forces give the same feasibility optimum as mandatory simultaneous forcing by this monotonicity argument. These facts establish the certificate's two directions without assuming the assigned times equal the mandatory process's actual first times.

## 2. State semantics and transitions

Use a rooted nice footprint decomposition with every footprint edge introduced exactly once. At a bag vertex $u$, the data are:

1. Its label $a(u)$.
2. An incoming selected-witness bit, necessarily false for a seed.
3. For each local time $t>a(u)$, one of four values $0,1,2,F$.

The plain values record the number of already introduced edges from $u$ active at $t$ whose other endpoint $z$ has $a(z)\ge t$, capped at two. They are exactly the possible-white neighbors under the labels at the start of that round. The value $F$ means that precisely one such edge is present and was selected as a witness to an endpoint labeled exactly $t$. This distinction preserves the outgoing uniqueness requirement after the target itself leaves the bag.

The table value is the minimum seed weight on vertices of the processed subtree outside its current bag, among partial certificates with the stated data. Forgotten positive-labeled vertices must already have an incoming witness. Every selected outgoing witness must have no competing possible-white neighbor among processed edges.

Introducing a vertex starts its witness bit false and all counts zero. At introduction of an edge $uv$, every activation satisfying $a(u)<t\le a(v)$ contributes one to $u$'s status, with the symmetric rule for the opposite inequality. Only an endpoint already colored before the round can be a forcer. The capped transitions are $0\to1$, $1\to2$, $2\to2$, and a contribution to $F$ rejects the state. If $a(u)<a(v)=t$ and $t$ is an activation, this edge may be selected as $u\to v$ precisely when its insertion leaves count one. Change that status to $F$ and set the target's incoming bit. The strict label order allows at most one direction on a footprint edge; repeated activations of that edge are all processed in this single introduction.

At a join the label assignments agree, introduced edge sets are disjoint, and incoming bits are ORed. Plain counts add and saturate at two. The only legal combination involving $F$ is $F+0=0+F=F$. An $F$ in one child together with any positive count or selected witness in the other child means that the same proposed forcer has two possible-white neighbors in that round. Rejecting this combination is necessary even if the two competing targets were forgotten in different children. Conversely, when the other child contributes zero there is no hidden competitor.

When forgetting $u$, reject a positive label with no incoming witness; otherwise remove its data and add its weight exactly when it is a seed. Every incident edge has been introduced before forgetting: otherwise edge coverage and the connected occurrence-subtree property would be violated. Therefore all outgoing selected witnesses whose forcer is $u$ are final and valid. Forgotten vertex sets in join children are disjoint, so these charges count each seed once.

## 3. Soundness, completeness, and edge cases

Each transition either restricts a partial certificate or joins two compatible certificates. In particular, incoming witness bits do not require storing witness identity: outgoing uniqueness is retained at the forcer in its $F$ status, while the target needs only existence. A target may have several selected forcers in the same round, which the simultaneous rule permits. If a forcer remains in the bag after its target is forgotten, future competitors still invalidate its $F$ state. If the forcer is already forgotten, all its incident edges are already final.

Conversely, a complete certificate follows a path through these transitions. Its labels can be chosen at vertex introductions, and each selected witness can be marked at its edge introduction because no other certificate-possible-white neighbor exists at that time. The restriction to each join child has exactly the count or $F$ data specified above. Thus no valid certificate is lost.

At the empty root every nonseed has a witness and all outgoing uniqueness checks are final. The root optimum equals the minimum weight of a successful seed set by the certificate equivalence. Backtracking reconstructs seeds; processing sorted active times gives a successful mandatory chronology in polynomial time in the listed input and output size.

Isolated vertices have no positive label available and must be seeds. Empty temporal graphs, disconnected footprints, zero weights, simultaneous duplicate forces into a target, multiple forcing times at one source, and arbitrarily large gaps between listed timestamps are covered by the same invariant. No edge is introduced twice and no within-snapshot cascade is assumed.

## 4. State count and parameter dependence

If $q=|L(u)|$, label zero permits at most $4^q$ local states. For a positive label there are two incoming-bit choices and one four-state slot for each strictly later local time. Therefore the exact upper bound is

\[
4^q+2\sum_{j=0}^{q-1}4^j
=\frac{5\cdot4^q-2}{3}
\le\frac53\,4^p.
\]

The formula also gives one local state when $q=0$. A bag has at most $Q^{w+1}$ states for $Q=(5/3)4^p$. Naive joins examine $Q^{2(w+1)}$ pairs; all label comparisons, activation updates, and weight arithmetic are polynomial in the listed input and bit lengths. This gives the displayed supplied-width bound. The original FPT conclusion requires only an FPT bounded-width decomposition algorithm, not an optimal-width heuristic or a particular single-exponential preprocessing guarantee.

The separate MSO observation is consistent: one binary relation per snapshot has the footprint as its Gaifman graph, and $T+1$ monadic color sets express the synchronous recurrence with formula size depending on $T$. It is a standard meta-theorem application and is unnecessary for the explicit algorithm's correctness. No novelty is claimed for Courcelle's theorem or general temporal logic reductions.

## 5. Original-source and priority disposition

The indexed official [Baste–Dreyer–Marcille–Rabie–Toullec-Streicher abstract, arXiv:2609.29054v1](https://arxiv.org/abs/2609.29054) supports one simultaneous corruption round per snapshot. The dossier attributes the width-plus-lifespan conjecture to Conjecture 1 in the Conclusion. I could retrieve the official abstract through search, but not the primary full text or literal conjecture. Secondary summaries are not treated as a completed primary-source gate.

The earlier [Krishna Harish research archive](https://github.com/krishnatheaverage/temporal-zero-forcing), titled *Zero forcing on temporal graphs: Layer-local and footprint-constrained dynamics*, is a material unresolved overlap. Its indexed primary README explicitly describes the same layer-local synchronous rule and reports fixed-parameter algorithms. Its [novelty audit](https://github.com/krishnatheaverage/temporal-zero-forcing/blob/main/notes/novelty-audit.md) is dated 2026-07-12. Neither accessible text states the parameters of those algorithms.

On 4 December 2026, the GitHub connector returned 404 for the repository and for the advertised manuscript source, paper/main.tex. Direct web access to that source, its raw URL, the advertised manuscript PDF, and the Zenodo release DOI [10.5281/zenodo.21347118](https://doi.org/10.5281/zenodo.21347118) did not retrieve the theorem text. Therefore the earlier manuscript's exact claims remain uninspected. Absence of accessible theorem text is neither evidence of novelty nor evidence of an earlier solution. A favorable priority verdict would be premature; a rejection claiming that Harish already proves width-plus-lifespan FPT would also exceed the evidence.

The remaining gate is concrete: obtain the literal original conjecture and Harish's exact FPT theorem(s), then compare the layer-local rule, parameterization, and input representation. The current review supplies the complete second mathematical acceptance while explicitly retaining that gate.

## Final verdict

**Agent29 mathematical B ACCEPT** for the exact author theorem and algorithm on the pinned bytes above. The proof was independently reconstructed for arbitrary finite instances; no exhaustive finite census is a premise or was rerun for this review. **Original-source and external-priority HOLD; no verified-original increment.** The independently authored companions remain outside this verdict.
