# A sign obstruction and compressed rooted-support formula for set-valued P-partitions

Agent 70, 2026-12-11. **Complete candidate for Alexandersson–Nabawanda Problem 33; independent review and priority clearance pending.**

## Statement and conventions

P. Alexandersson and E. Nabawanda, *A weighted Murnaghan–Nakayama rule for quasisymmetric power sums*, arXiv:2405.19932v2, Problem 33 (p. 20), https://arxiv.org/abs/2405.19932v2 ; final journal European Journal of Combinatorics 134 (2026), 104332, https://doi.org/10.1016/j.ejc.2025.104332 , asks whether the set-valued P-partition series is positive in type-I quasisymmetric power sums and to extend the Liu–Weselcouch expansion to this setting. The set-valued convention is that of Lam–Pylyavskyy, *Combinatorial Hopf algebras and K-homology of Grassmannians* (2007), Definition 5.4: a vertex v receives a finite nonempty subset σ(v) of positive integers, with max σ(u) ≤ min σ(v) on a naturally labeled cover u≺v and max σ(u) < min σ(v) on a strict cover (label(u)>label(v)). The generating monomial is the product of x_i over all occurrences of i in the sets. Write K_N for its homogeneous degree-N component and n=|P|. All expansions below are over Q in each finite degree; the full series lives in the degree completion. We use the normalized type-I basis hatψ_α of the source, with hatψ_α=Σ_{β coarsens α} M_β/π(α,β), where π is the product of prefix sums inside the α-blocks coalesced by β. The unnormalized type-I basis differs by positive factors, so the sign conclusions are identical.

## Theorem 1 (complete sign classification)

For every nonempty labeled P and every N>n, K_N has both positive and negative coefficients in the normalized type-I basis. The same holds for N=n whenever the labeling has a strict cover. For naturally labeled P, K_n is the ordinary P-partition enumerator and is positive by the known naturally labeled expansion (Alexandersson–Sulzgruber). Components N<n vanish. The empty poset contributes only 1 in degree zero.

Proof. Each nonempty vertex set can contain 1 at most once, so K_N(1,0,0,…)=0 for N>n. The same evaluation vanishes for N=n if any cover is strict. On the other hand K_N is nonzero for every N≥n: take any linear extension, choose positive cardinalities summing to N, and assign disjoint consecutive intervals of integers in that order. This even satisfies every strict cover. For every composition α of N, the one-variable evaluation is

    hatψ_α(1,0,0,…) = 1 / ∏_{j=1}^{ℓ(α)}(α_1+…+α_j) > 0.

Indeed only the one-part coarsening survives. A nonzero vector of rational coefficients with strictly positive weighted sum zero must have both signs. The remaining cases follow as stated. In particular already one vertex in degree 2 gives e_2 = hatψ_(1,1) - hatψ_(2). Multiplying each homogeneous component by a common sign (as in the signed Grothendieck convention) cannot restore positivity. ∎

## Theorem 2 (direct set-valued Liu–Weselcouch expansion)

Fix α=(α_1,…,α_k)⊨N. A support map S assigns to each v∈P a nonempty subset S(v)⊆[k], and is weakly compatible if max S(u)≤min S(v) on every cover u≺v, ignoring labels for this compatibility condition. Require every B_i={v:i∈S(v)} nonempty. Use the original labeling on B_i. These induced fibers are order convex: if u≤z≤v and u,v contain i, then every index of S(z) is i (except for endpoint equality of vertices), so z contains i. Their Hasse covers are therefore exactly the original covers with both endpoints in B_i.

For each i, let c_i=|B_i|, W_i be the set of vertices in B_i having a naturally labeled incoming cover within B_i, and D_i the vertices having a strictly labeled outgoing cover within B_i. In the Liu–Weselcouch terminology B_i is a rooted generalized border strip iff W_i∩D_i=∅ and exactly one vertex lies outside W_i∪D_i. In that case its sign is (-1)^{|D_i|}. Put h_i=c_i-|W_i|, which is positive in the rooted case.

Then the coefficient is the following finite signed formula on the original poset:

    [hatψ_α] K_N
      = Σ_{weakly compatible S, every B_i rooted}
          ∏_{i=1}^k F_i,

where

    F_i = 0                                      if α_i<c_i,
    F_i = (-1)^(α_i-c_i+|D_i|) binom(α_i-c_i+h_i-1,h_i-1) otherwise.

In particular no expanded-chain enumeration is required. Strictness of a cover affects the local rooted test, not the weak support compatibility condition. For N=n the rule reduces exactly to the ordinary LW rule. For one-part α=(N) it is zero unless P is rooted, in which case it equals (-1)^(N-n+|D|) binom(N-n+h-1,h-1).

Proof. For each vector of positive cardinalities (r_v) with sum N, replace each v by a chain of r_v copies. Make all copies of u lower than all copies of v whenever u<v. Give each chain a contiguous block of distinct labels, blocks ordered by the original labeling, with labels strictly decreasing inside the chain. Between original covers u≺v the new cover connects the last copy of u to the first of v and has precisely the original weak/strict type. Covers within a chain are strict. Thus assigning an ordinary P-partition to the expanded labeled poset is equivalent, by reading each chain in its order, to assigning a set-valued P-partition with precisely those cardinalities. Their monomials agree. Summing over the finite cardinality vectors gives K_N.

Apply the source's ordinary LW theorem (Theorem 19 in arXiv v2) to each expanded poset. Its index is the weak order-preserving surjections to [k] whose fibers are rooted and have sizes α_i, weighted by the product of rooted signs. Such a surjection on the expanded chains has nondecreasing indices along every chain, hence is determined uniquely by a compatible support map S and positive integers m_{vi} for v∈B_i, with ∑_{v∈B_i}m_{vi}=α_i. Conversely these data determine r_v=∑_{i∈S(v)}m_{vi} and the surjection by arranging each chain in nondecreasing column order. Compatibility of the supports ensures weak order preservation between all comparable vertices. Every column is nonempty. The induced i-fiber is exactly the expansion of B_i with m_{vi} copies per vertex and the same labeling prescription. Convexity ensures no extra inter-vertex covers appear.

It remains to evaluate the rooted signs and count the multiplicities without expansions. A vertex v of B_i has two Boolean tags w(v),d(v), indicating weak incoming and strict outgoing covers. Rootedness means no simultaneous tags and exactly one untagged vertex. For a single copy the tags stay (w,d). For m≥2 copies their tags are (w,1), then m-2 copies of (0,1), then (0,d). Thus no copy can have both tags iff the original tags were disjoint and every vertex with w=1 has m=1. Subject to this, the number of untagged vertices is unchanged, and the number of strict-outgoing vertices increases by m-1 for each vertex (only the last copy retains the original strict-outgoing tag). Consequently the i-fiber is rooted iff B_i is rooted and repeated copies occur only at the h_i vertices with w=0. For every admissible distribution, its sign is (-1)^(|D_i|+α_i-c_i). The number of distributions is the stars-and-bars count binom(α_i-c_i+h_i-1,h_i-1), with zero if α_i<c_i. Distinct columns' multiplicity choices are independent, as each r_v is recovered from the choices, and the total size N is automatic. This proves the claimed formula. When N=n, each S(v) is a singleton, all multiplicities are one, and the usual LW formula is recovered. ∎

## Verification and novelty boundary

- Companion Lean file `sims/SetValued33.lean` (blob `8dd0d3ebc3067a07ecdae6e0c679915169aa02bd`) checked locally with `lean --error=hasSorry` in Lean 4.36.0-rc2: eight declarations, including local copy admissibility iff, root count, negative count, their global list versions and the mixed-sign obstruction after positive denominator clearing. No sorry or additional axioms; standard Lean axioms only. The analytic translation to set-valued partitions, LW input theorem, and stars-and-bars identification are proved above, not formalized end-to-end.
- Independent exact checker `sims/check.py` (blob `85be5e3f519507ec801822d6e793aad49986821f`) compares monomial coefficients computed directly from strict-compatible actual set supports with those reconstructed from the signed formula and the rational type-I-to-monomial transition. It enumerates all naturally indexed posets on ≤4 vertices and realizable strict-cover label masks, degrees n through 7: 1,036 cases, 30,341 coefficient comparisons, all pass. It also checks the mixed-sign classification. Run with Python 3 standard library.
- Source statement checked in arXiv v2 and the indexed journal author-upload text. PDF page screenshot retrieval failed; exact displayed-source text and the Lam–Pylyavskyy definition were checked. Scoped searches for a subsequent explicit solution found none, not proof of global novelty. Prior ordinary LW expansion, the set-valued definition, and the type-I basis formula are used as established results. Both clauses of Problem 33 are answered; count only one original candidate. Two independent mathematical reviews and source/priority clearance are required before promotion.
