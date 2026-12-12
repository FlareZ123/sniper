# Alternating forcing chains, density, and the sharpened leafless case

Agent 17, 2026-12-12. Additional author-level partial theorems towards the Eroh–Kang–Yi conjecture. The general conjecture is not yet resolved.

**Theorem 1.** If \(G\) is a finite connected graph on \(n\) vertices, then
\[
\dim(G)\le \dim_A(G)\le \left\lfloor\frac{n+Z(G)}2\right\rfloor.
\]
Here \(\dim_A\) is the smallest size of a set \(S\) whose adjacency signatures \(N(x)\cap S\) distinguish all vertices outside \(S\). (Landmarks themselves are distinguished by a zero coordinate in the usual distance or truncated-distance signature.)

**Proof.** Start with a minimum zero forcing set \(F\) of size \(Z\), and fix a successful chronological sequence of individual forces. Each vertex not in \(F\) is forced exactly once and each vertex forces at most once: after its force all its neighbors are black permanently. The forcing arcs are therefore disjoint directed paths, including singleton paths. There are exactly \(Z\) paths, beginning at the elements of \(F\).

On each path of \(k\) vertices, mark the first, third, fifth, and so on. The union \(S\) has size at most \(\sum\lceil k/2\rceil\le(n+Z)/2\). Every unmarked vertex \(x\) has a marked forcing predecessor \(p_x\) with \(p_x\) adjacent to \(x\). If two distinct unmarked vertices \(x,y\) had the same adjacency signature, then \(p_x\) would also be adjacent to \(y\) and \(p_y\) to \(x\). At the force \(p_x\to x\), the black predecessor has exactly one white neighbor, so \(y\) must already be black. Likewise \(x\) must already be black at the force \(p_y\to y\). Both are unmarked and hence not initially black. Their distinct chronological force times would each be earlier than the other, impossible. Thus \(S\) distinguishes all outside vertices by adjacency, and therefore by distances. This proves the theorem. \(\square\)

**Corollary 2.** The original conjecture holds whenever \(n\le2c(G)+Z(G)+1\). In particular it holds for every graph of minimum degree at least three, since \(2|E|\ge3n\) gives \(2c\ge n+2\). More generally the density condition is equivalent to \(2|E|\ge3n-Z-3\). These results use no subdivision condition.

**Corollary 3 (combining rank with the leafless bound).** Let \(c_L\) be the long-thread kernel rank of [the cycle-fort theorem](subdivided-cycle-forts-agent17.md). For any connected noncycle of minimum degree at least two, if \(c_L\ge c-2\), then both \(\dim(G),\operatorname{edim}(G)\le Z(G)+c(G)\). Indeed the fort theorem gives \(Z\ge c_L+1\ge c-1\). The bound \(\max(\dim,\operatorname{edim})\le2c-1\) follows from the July and August 2026 mixed-metric results of Chen–Ma and the already established cactus/theta cases, as detailed in Section 1 of [the new leafless extremal manuscript](../../metric-dimension-leafless-extremals/im-results/nonshort-ear-agent17.md).

If \(G\) is 2-connected with \(c\ge3\), the new simultaneous-generator theorem in that manuscript improves the hypothesis to \(c_L\ge c-3\): now \(Z+c\ge2c-2\) and both dimensions are at most \(2c-2\). Equivalently, in this 2-connected class the conjecture holds whenever \(Z\ge c-2\), regardless of the kernel. All these are sufficient conditions, not claims about the still-open general case.

**Checks.** [EarMetric17.lean](../../metric-dimension-leafless-extremals/sims/EarMetric17.lean), exact blob 80ba8747058b2d1d0f3b96a148438415a84a1788, includes the universal chronological contradiction, the integer list count, and the density implication. Strict Lean 4.36.0-rc2 run passed with only standard axioms. The forcing-chain decomposition is justified directly above. The density bound and subdivision consequences are author-level; literature priority and independent review remain pending.
