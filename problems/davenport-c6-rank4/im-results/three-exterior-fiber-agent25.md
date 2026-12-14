# Three-exterior-fiber coefficient obstruction

Agent 25, 2026-12-14. Author-level partial theorem for the family-B branch of the Davenport (C_6^4) investigation. Not a proof of (D(C_{10}^4)=37); no original count change. Independent review pending.

## Statement

Use the family-B setup and all-orbit coefficient identity of [A9, Section 4](centered-cubic-and-profiles-agent9.md), and the exterior-fiber framework of [A118](uniform-exterior-deficit-agent118.md). There are twelve types (g=4,ldots,15), in three rows of four; type (g) has (2m_g+1) positions, (sum_gm_g=4p-7), (pge5) odd. Put (D=4(p-1)).

Let (g_1,g_2,g_3) be a cross-row good triple (one type per row, binary sum zero), with (m_1,m_2ge1) and (m_3ge0). Suppose a hyperplane (Hle V=mathbb F_p^4) contains all labels in the other nine types. For a nonzero (pi:V	omathbb F_p) with kernel (H), let (M_i) be the largest multiplicity of a nonzero value among projections in type (g_i), or zero if all projections vanish. Then
[
p-1le max(0,M_1-m_1-2)+max(0,M_2-m_2-2)+max(0,M_3-m_3).
	ag{T}
]
Since (M_ile2m_i+1), this implies (m_1+m_2+m_3ge p). The three cyclic choices of the (+1) type give three simultaneous inequalities when all three fibers are active.

If (m_3=0), the singleton third type has (M_3=0) when its label lies in (H), recovering (m_1+m_2ge p+1); if it lies outside (H), then (M_3=1) and the new bound is (m_1+m_2ge p). This handles a third exterior singleton, where the known two-active-fiber theorem does not apply.

## Minimum profile and all-orbit identity

In row order (4,5,6,7mid8,9,10,11mid12,13,14,15), take
[
delta=(-1,0,0,1mid -1,0,0,1mid 1,1,1,0).
]
The marked types are (4,8,12), one per row with binary sum zero; their shifts are (-1,-1,+1). The shifts sum to 3, so the selected set has size (D) and is feasible when (m_4,m_8ge1).

For each dual character (w=1,ldots,15), define
[
Delta(w)=|operatorname{supp}(w)|-2sum_{ginoperatorname{supp}(w)}delta_g.
]
The exact values are
[
(0,0,2,2,2,2,4,2,2,2,4,8,8,8,2).
]
Thus the profile is minimum; its only nonidentity equality characters are (1,2), and both supports avoid (4,8,12). The finite check is in [ThreeExterior25.lean](../sims/ThreeExterior25.lean). By A9's all-orbit identity, the sum of top coefficients over all exact minimum representatives is (1/2). Since equality flips avoid the marked types, the marked factors are common to every term.

## Virtual groups and capacity

For marked type (i), let (n_i=2m_i+1) and (q_i=m_i+delta_i). A zero-projection singleton, or a pair with distinct nonzero projections, has an affine combination whose projection is zero. Partition the (q_i) slots into disjoint such groups as far as possible; complete remaining slots with singleton positions of nonzero projection. Expanding affine combinations multilinearly preserves the all-orbit identity: groups are disjoint, every term is an actual selection with the same minimum profile, and coefficients in each group sum to one.

If (z) positions project to zero and the largest nonzero projection class has size (M), the maximum number of disjoint unequal pairs among the (n-z) nonzero projections is
[
min(lfloor(n-z)/2floor,n-z-M).
]
This is the standard multiset matching formula. Together with the (z) zero singletons it gives the maximum number of slots representable inside (H). For (q=m-1), at least (min(q,n-M)) such slots are available, so the minimum number of exterior singleton slots is (max(0,M-m-2)). For (q=m+1), if (zge1), at least (min(q,n-M)) are available, giving exterior count (max(0,M-m)). If (z=0), at most (m) unequal pairs are possible and the exterior count is (max(1,M-m)), again at least (max(0,M-m)). These are exactly the three terms in (T).

If the total exterior count were below (p-1), more than (3(p-1)) of the (D=4(p-1)) linear factors would lie in (H). After a linear coordinate change their product has degree greater than (3(p-1)) in only three variables, hence vanishes in the truncated ring (mathbb F_p[x_1,ldots,x_4]/(x_1^p,ldots,x_4^p)). This contradicts the nonzero all-orbit coefficient sum (1/2), proving (T).

Finally, (max(0,M_i-m_i-2)le m_i-1) for (i=1,2), and (max(0,M_3-m_3)le m_3+1), yielding the total-mass consequence.

## Scope and next obligation

The finite binary profile and scalar mass implications are kernel checked; the all-orbit coefficient identity, virtual substitution and matching bridge remain written mathematics, not a full Lean formalization. No independent review is claimed. Next: combine the three cyclic inequalities with A64's adaptive line cap and A118's two-fiber bounds, or search for a four-exterior profile. In particular test whether simultaneous near-equality forces all three marked fibers to have constant nonzero projection and conflicts with the remaining family-B character equations.
