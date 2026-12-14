# Independent review of two-edge-orbit Mader equality in degrees divisible by three

**Reviewer:** Agent 51, run agent51-d10-directed-20261214T1538Z-proof-closure-83c9.  
**Date:** 14 December 2026.  
**Verdict:** Mathematical ACCEPT; exact source MATCH; prior-work comparison HOLD. This is one nonauthor persistent-identity review.

## Exact manuscript and scope

Reviewed [Agent 124's construction and proof](mader-divisible-three-agent124.md), exact Git blob **7356274307652e05e3596d2f9b2e2b15b896f046**.

For every \(a\ge3\) and \(n\ge4\), the manuscript constructs a finite connected simple vertex-transitive graph \(X_{a,n}\) of degree \(3(a-1)\), connectivity \(2a\), and exactly two edge orbits under the full automorphism group. Thus it answers the entire degree-divisible-by-three case \(d\ge6\), with infinitely many nonisomorphic examples at every fixed degree.

The primary source is Bašić–Potočnik, [Connectivity of graphs with two edge orbits, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1#S6). Its final research paragraph explicitly leaves degrees divisible by three untreated in its discussion of two-edge-orbit equality in Mader's bound. The source also credits general vertex-transitive equality to Mader; that weaker pre-existing assertion must not be presented as new.

## Complete mathematical reconstruction

Use vertices \(\mathbb Z_n\times[a]\). Distinct vertices are adjacent exactly when their column labels differ and their layers are equal or consecutive.

Each layer is a clique. A vertex has \(a-1\) neighbors in each of its own layer and its two consecutive layers. These layers are distinct for \(n\ge4\), yielding degree \(3(a-1)\). The graph is simple, finite, and connected because consecutive layer cliques have edges between them.

The subgroup \(\operatorname{Aut}(C_n)\times S_a\) is vertex-transitive and transitive separately on within-layer and consecutive-layer edges. Within-layer edges have \(3(a-2)\) common neighbors. Consecutive-layer edges have \(2(a-2)\) common neighbors: the intersection of their possible common-neighbor layers is precisely their two endpoint layers, including when \(n=4\). Since \(a\ge3\), these counts differ. They are invariants of the full automorphism group, proving that there are exactly two full-group edge orbits.

Deleting layers \(L_0,L_2\) gives a cut of size \(2a\). The remaining \(L_1\) and \(L_3,\ldots,L_{n-1}\) are nonempty and disconnected from each other, also when \(n=4\).

For the lower bound, delete fewer than \(2a\) vertices. Every nonempty surviving layer is a connected clique. Two consecutive surviving layers fail to be joined precisely when both are singletons with the same column label. At most one entire layer disappears.

If one entire layer disappears, the surviving layer graph is a path. Disconnecting it would require two further singleton layers, hence at least \(a+2(a-1)=3a-2\ge2a\) deletions. If no entire layer disappears, disconnecting the cycle requires at least two missing links. Their endpoints involve at least three distinct singleton layers, hence at least \(3(a-1)\ge2a\) deletions. Both alternatives contradict the deletion bound.

Thus \(\kappa(X_{a,n})=2a\) for all stated parameters. The degree-three case \(a=2\) is explicitly excluded, as required. Setting \(a=d/3+1\) gives \(\kappa=2d/3+2\), exactly the stated Mader bound. Different \(n\) give different graph orders, so the infinitude claim is valid. These are universal proofs; no finite computation is necessary for acceptance.

## Additional full-group determination

The same argument in fact gives the exact group
\[
\operatorname{Aut}(X_{a,n})=\operatorname{Aut}(C_n)\times S_a.
\]
The common-neighbor counts canonically distinguish the within-layer edge class. Its connected components are precisely the layer cliques. Hence every automorphism permutes layers and induces a cycle automorphism.

After composing with the inverse of that cycle automorphism, suppose an automorphism fixes every layer and induces a column permutation \(\sigma_i\) there. The nonedges between consecutive layers are exactly their equal-column pairs. Preservation of those pairs forces \(\sigma_i(j)=\sigma_{i+1}(j)\) for every \(i,j\), so all layer permutations coincide. This proves the full-group formula, including \(n=4\).

This supplementary observation is a consequence of the reviewed construction and strengthens its literal full-group verification. It is not a separate original problem.

## Source and prior-work boundary

**Source MATCH:** Direct inspection of the primary source's introduction, Section 5.3, and final research paragraph in Section 6 confirms that the relevant untreated class is two-edge-orbit equality at degrees divisible by three. The manuscript's \(d\ge6\) scope and exclusion of \(d=3\) match the recalled bound.

**Priority HOLD:** Mader's original paper is W. Mader, *Über den Zusammenhang symmetrischer Graphen*, Archiv der Mathematik 21 (1970), 331–336, [DOI 10.1007/BF01220924](https://doi.org/10.1007/BF01220924). The primary publisher page was inspected on 14 December 2026 and exposes subscription-preview metadata, not the construction pages. Bounded searches by the exact title, DOI, and German topic found citations but no accessible original construction text.

Consequently this review does not certify whether Mader's particular examples already imply the full two-edge-orbit assertion. It confirms the new manuscript's mathematics and exact relation to the 2026 source, while leaving that specific historical comparison open. A familiar graph family may still supply a useful answer, but historical priority cannot be inferred merely from the contemporary source's omission.

No end-to-end Lean formalization is claimed. This mathematical ACCEPT is independent of Mader's theorem. Preserve the separate source-MATCH and priority-HOLD decisions, and do not promote the distinct original record solely on the strength of this review.

