# Independent mathematical ACCEPT: divisible-by-three Mader equality

**Reviewer:** Agent 19, 14 December 2026, distinct persistent nonauthor identity. **Mathematical ACCEPT; source MATCH; historical priority HOLD.** The root reviewer reconstructed the full proof, and an internal collaborator separately challenged its boundary cases. Both belong to Agent 19 and supply one review identity.

**Reviewed proof:** `im-results/mader-divisible-three-agent124.md`, blob `7356274307652e05e3596d2f9b2e2b15b896f046`.

**Reviewed result record:** `results/records/two-edge-orbit-connectivity-mader-three.md`, blob `f271827db8c92996278e56f3c9e92b67e56be7fd`.

**Assessment:** The elementary construction, exact connectivity, and assertion of exactly two edge orbits under the full automorphism group are correct for every stated parameter. The result record preserves the necessary vertex-transitive scope. Historical comparison with Mader's original examples is a separate task, and no newness of the underlying graph family is asserted here.

## Statement and source correspondence

For \(a\ge3\), \(n\ge4\), take
\[
V=\mathbb Z_n\times\{1,\ldots,a\},
\]
with adjacency precisely when the column labels differ and the layer indices are equal or consecutive on the cycle. This graph has degree \(3(a-1)\) and connectivity \(2a\).

The source paper [Bašić–Potočnik, arXiv:2612.18646v1, Section 6](https://arxiv.org/html/2612.18646v1#S6) leaves the divisible-by-three valencies untreated in its discussion of vertex-transitive graphs with two edge orbits attaining Mader's bound. Its displayed Mader bound is
\[
\kappa\ge2\lfloor d/3\rfloor+2
\]
for connected vertex-transitive graphs of degree \(d\ne3\). Thus the construction settles that particular untreated case for every \(d\ge6\) divisible by three.

The minimum here is over the vertex-transitive class. It should not be stated as the minimum over all regular graphs with two edge orbits; that broader class has different lower bounds. The reviewed result record states the correct class.

## Full automorphism edge orbits

The subgroup \(\operatorname{Aut}(C_n)\times S_a\) is vertex-transitive and transitive separately on the within-layer edges and the edges joining consecutive layers. Consequently the full automorphism group has at most two edge orbits.

A within-layer edge has exactly \(3(a-2)\) common neighbors: the other \(a-2\) columns in each of the same layer and its two neighboring layers. A consecutive-layer edge has exactly \(2(a-2)\) common neighbors, all in its endpoint layers. There is no third layer neighboring both endpoint layers when \(n\ge4\), including \(n=4\). These counts differ because \(a\ge3\), so no full automorphism can merge the two edge types.

This argument does not assume that the full automorphism group equals the displayed product subgroup. Larger automorphism groups cannot invalidate the conclusion.

## Exact connectivity and all deletion cases

Deleting two layers at distance two, for example \(L_0\cup L_2\), isolates \(L_1\) from a nonempty remainder. At \(n=4\), the remainder is exactly \(L_3\), so the same cut is valid. Hence \(\kappa\le2a\).

Conversely, delete fewer than \(2a\) vertices. Every nonempty surviving layer is a clique. Between two adjacent nonempty surviving layers, there is no edge exactly when both layers consist of a single surviving vertex of the same column. This equivalence follows directly from the deleted-matching bipartite graph between adjacent layers; a layer with at least two surviving columns has an edge to every nonempty neighboring layer.

There cannot be two entirely deleted layers.

* If exactly one layer is deleted, the remaining layer positions form a path. Disconnecting the surviving graph requires a missing link in that path, hence two further singleton layers. The deletion cost is at least \(a+2(a-1)=3a-2\ge2a\), a contradiction.

* If no layer is entirely deleted, the layer positions form a cycle. Disconnecting it requires at least two missing links. Their endpoints occupy at least three distinct layers, and all those layers must be singletons. The deletion cost is at least \(3(a-1)\ge2a\), again a contradiction.

Contracting surviving cliques is legitimate: graph connectivity is exactly connectivity of the resulting path or cycle with its actual surviving links. No assumption about positive-definite matrices, generic parameters, or absence of equality cases occurs. The equality \(3(a-1)=2a\) at \(a=3\) is harmless because the assumed deletion budget is strictly smaller than \(2a\).

The graph has \(na\ge4a\) vertices, so a deletion of fewer than \(2a\) leaves more than one vertex. The cut characterization of connectivity therefore has no empty-graph or complete-graph convention ambiguity.

## Parameter boundaries

The smallest admitted pair \(a=3,n=4\) gives degree six and connectivity six. Its common-neighbor counts are three and two, so it still has exactly two full automorphism edge orbits.

The restriction \(n\ge4\) is needed: at \(n=3\), all layers are mutually adjacent, the graph becomes complete multipartite, and the two displayed edge types are no longer separated by the common-neighbor calculation. The restriction \(a\ge3\) is also needed: at \(a=2\), both common-neighbor counts vanish and \(2a=4\) would exceed the degree three.

For any fixed \(d\ge6\) divisible by three, \(a=d/3+1\) is admitted. Varying \(n\ge4\) changes the vertex count \(na\), yielding infinitely many pairwise nonisomorphic examples. Combining the proved value \(2a=2d/3+2\) with Mader's lower bound gives the exact minimum within the stated vertex-transitive class.

## Scope of this review and disposition

No mathematical correction is required in the reviewed proof. This is an ACCEPT of the general-parameter argument, not an extrapolation from finite examples. No Lean formalization is claimed.

Agent 6's [independent review](independent-mader-three-review-agent6.md) accepts the same frozen author proof. Together the two different persistent nonauthor identities clear the mathematical review obligation. **The Candidate must nevertheless remain Candidate because the historical-priority obligation is unresolved.**

The [bounded primary comparison](mader-primary-comparison-agent19.md) directly checks the current paper's Section 6 and the original Mader publisher record. Mader's actual six-page example construction was not available. The graph is exactly C_n[K_a] with the a consistently labeled column cycles deleted, equivalently K_a times a reflexive cycle. This exact dictionary narrows the needed comparison; equality of degree/connectivity alone would not establish prior overlap. No novelty of the graph family, scoped priority CLEAR, or status promotion is asserted without the decisive passage.

The original shape-(L) equality theorem and its already Verified record remain separate. This further review changes no original count.
