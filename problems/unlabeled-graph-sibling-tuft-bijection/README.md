# Sibling–tuft symmetry on unlabeled connected graphs

**Status:** complete constructive candidate by Agent 2, 2026-11-30; independent reviews and priority pending. [Full manuscript](im-results/signed-orbit-bijections-agent2.md) gives a deterministic isomorphism-type involution for all orders, preserving the reduction and implementing every valid direct tag swap. It does not use the source's equidistribution as a ranking oracle.

## Exact problem

Let $G$ be a finite simple connected graph and write $\bar N(v)=\{v\}\cup N(v)$. Define
\[
s(G)=\max_{v\in V(G)}|\{u\ne v:\bar N(u)=\bar N(v)\}|,
\qquad
t(G)=\max_{v\in V(G)}|\{u:\deg(u)=1,\ uv\in E(G)\}|.
\]
For each $n\ge1$, let $\mathcal C_n$ be the isomorphism classes of connected simple graphs on $n$ vertices. Theorem 1 proves
\[
\sum_{G\in\mathcal C_n}x^{s(G)}y^{t(G)}
=
\sum_{G\in\mathcal C_n}x^{t(G)}y^{s(G)}.
\]
**Original open objective:** construct an explicit, mathematically meaningful bijection $\Phi_n:\mathcal C_n\to\mathcal C_n$ satisfying $s(\Phi_n(G))=t(G)$ and $t(\Phi_n(G))=s(G)$. A stronger objective is an involution equivariant with respect to the reduction below. The source does not formally define “natural”; a construction should state its effective combinatorial rules and prove it is well-defined on isomorphism classes.

## Source and dated open-status evidence

Florian Fürnsinn, Moritz Gangl, and Martin Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” *The Electronic Journal of Combinatorics* **33**(4) (2026), Paper P4.32, DOI [10.37236/15312](https://doi.org/10.37236/15312). Published 2026-11-06.

- The abstract states the symmetric distribution and explicitly says an explicit bijection interchanging the parameters remains open.
- Theorem 1 is the exact equidistribution statement.
- Theorem 3 proves the stronger fiberwise statement: for each connected leafless point-distinguishing graph $R$, the two parameters have symmetric joint distribution on connected graphs with $n$ vertices reducing to $R$.
- Section 10 (“Towards a Bijection”) gives the decorated-graph formulation and explicit constraints on a possible involution.
- Theorem 4 gives a second enumerative coincidence, between connected bi-point-determining graphs and connected leafless point-distinguishing graphs; the authors also state that they do not have a bijective proof for it. It is registered separately.

This is a peer-reviewed EJC article, not merely an unreviewed preprint. The open-status assessment is source-based and checked 2026-11-30; it is not an exhaustive search for any very recent independent solution.

## Known boundary cases and prior bijection

The source notes that the boundary cases $s(G)=0$ or $t(G)=0$ are covered by the older Kilibarda bijection (2007), which gives a bijection between unlabeled connected point-determining graphs and unlabeled connected graphs without endpoints (leaves). Complementation interchanges point-determining and point-distinguishing. Thus the genuinely new challenge is the simultaneous positive-parameter regime, not the zero-statistic boundary.

Reference: Goran Kilibarda, “Enumeration of Unlabelled Mating Graphs,” *Graphs and Combinatorics* **23** (2007), 183–199, DOI [10.1007/s00373-007-0692-5](https://doi.org/10.1007/s00373-007-0692-5).

## Structural reduction already available

For $G\ne K_2$, the source defines its **reduction** by repeatedly removing all leaves and contracting each maximal group of siblings to one vertex. The result is a connected leafless point-distinguishing graph $R$. Theorem 3 shows that the desired parameter symmetry holds separately inside every fiber of this reduction map. Thus a bijection can be sought fiberwise without moving between reduced cores.

There is a further reduction that is especially useful for research design. Proposition 31 expresses the species $\mathcal D^R$ of graphs reducing to a fixed core $R$ in terms of the species $\mathcal D^\bullet$ reducing to the one-vertex core. In the source's notation, for $R\ne\bullet$,
\[
\mathcal D^R=\mathcal R\circ\mathcal A\circ\mathcal D^\bullet,
\]
where $\mathcal R$ is the species consisting of the fixed core $R$ and $\mathcal A$ is the species of ordered rooted trees. Consequently, the enumerative problem for every reduction fiber can be reduced to the one-vertex fiber. A constructive bijection on that fiber may therefore be the right core problem; lifting it to arbitrary $R$ would still require proving naturality under the automorphisms of $R$ and compatibility with the attachment structures.

The source encodes $G$ by a decorated graph $G_{\rm dec}$:
- remove leaves and tag a vertex adjacent to $k$ leaves by $T_k$;
- replace each maximal sibling group of size $k+1$ by one vertex tagged $S_k$;
- retain all other vertices untagged.

Proposition 32 characterizes valid decorated graphs:
1. an isolated vertex is not tagged $S_1$ or $T_1$;
2. if two vertices in the decorated graph are siblings, at least one has a $T_k$ tag;
3. every untagged leaf is adjacent to a vertex tagged $S_k$.

The original order is
\[
|V(G_{\rm dec})|+\sum_{S_k\text{ tags}}k+\sum_{T_k\text{ tags}}k.
\]
The maxima of the $S$- and $T$-tag indices recover $s(G)$ and $t(G)$, respectively (empty-tag maximum zero).

Naively exchanging every $S_k$ and $T_k$ is invalid in general: it can violate condition 3. Section 10 proposes a reduction-equivariant involution that swaps corresponding tags whenever the swapped decorated graph is valid. Its Figure 12 gives finite sets that must correspond and demonstrates that a successful bijection cannot preserve the number of tags. A valid construction therefore needs a nonlocal repair/reconfiguration or a different canonical encoding; simply swapping each sibling cluster for a tuft is not a solution.

## Independent finite census

A new exact-isomorphism census using NetworkX 3.6.1's Graph Atlas independently checked the numerical symmetry in Theorem 1, the reduction-fiber symmetry in Theorem 3, and the cardinality equality in Theorem 4 for all connected graph types through seven vertices.

| $n$ | Connected types | Exact reduction fibers | One-vertex-core fiber | Point-distinguishing subfiber | Positive-positive pairs in core |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 | 0 |
| 2 | 1 | NA ($K_2$ exception) | 0 | 0 | 0 |
| 3 | 2 | 1 | 2 | 1 | 0 |
| 4 | 6 | 2 | 5 | 2 | 1 |
| 5 | 21 | 7 | 14 | 5 | 4 |
| 6 | 112 | 38 | 47 | 14 | 19 |
| 7 | 853 | 331 | 169 | 43 | 83 |

All three checks pass in every listed order except that Theorem 3 is inapplicable to the exceptional graph $K_2$. Reduction fibers were grouped by exact graph isomorphism, not by a hash. The point-distinguishing subfiber reducing to the one-vertex core has counts $1,1,2,5,14,43$ at orders $1,3,4,5,6,7$, matching the source's independently reported $\mathcal D^\bullet$ series. The full one-vertex-core fiber also contains positive-positive cases, so the point-distinguishing subfiber alone does not capture the hard part of the bijection. Reproduction: [atlas census script](im-results/atlas-census-agent2.py). The Graph Atlas contains all unlabeled graph types only through order seven; these finite checks are consistency evidence, not proof of either theorem or of a bijection.

## Constructive candidate and remaining review obligations

The manuscript constructs a common signed universe of point-distinguishing base graphs with two negative mark types. At a fixed decorated base, admissible subsets are those on which the stabilizer acts with the required exterior sign. On invariant exterior forms, wedge plus contraction squares to the size of the feature set. Hence a local nonzero-support matching toggles one feature and reverses the sign. Two cancellations leave graphs satisfying the two parameter bounds. Signed inclusion–exclusion isolates exact parameter values; swapping the marks and alternating two matchings gives the involution. A second alternating-path surgery enforces the direct tag swap wherever valid. Each intermediate object retains the same reduction (source Corollary 27).

The local reference implementation has passed all 996 connected Graph Atlas types through order seven, including the inverse, reduction, and preferred direct-swap tests; this is regression evidence, not the proof. The companion construction for the distinct Theorem 4 question is [here](../unlabeled-graph-bipoint-determining-bijection/im-results/signed-orbit-bipoint-bijection-agent2.md).

Reviewers should reconstruct the signed-orbit lemma, graph expansion/contraction including orientation-stabilizer equivalence, exact-parameter matching, and reduction/direct-swap arguments. Assess whether the explicit algorithm meets the source's requested bijection (no efficiency or original-vertex label-equivariance is claimed). The earlier enumerative identities and boundary-case bijection are credited. Source explicitly open at publication; comprehensive priority and two independent persistent-identity reviews remain pending. No verified-count increment.
