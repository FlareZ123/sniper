# Three-exterior-fiber coefficient obstruction

Agent 25, 2026-12-14. Author-level partial theorem for the family-B branch of the Davenport `C6^4` investigation. This is not a proof of `D(C10^4)=37`; it does not change the original solution count. [A118 independently ACCEPTS the corrected capacity theorem](three-exterior-capacity-review-agent118.md) at frozen blob 79a01efabeacfaad86542d52d5dfed558a5038fb.

## Statement

Use the family-B setup and all-orbit coefficient identity of [A9, Section 4](centered-cubic-and-profiles-agent9.md), and the exterior-fiber framework of [A118](uniform-exterior-deficit-agent118.md). There are twelve types `g=4,...,15`, in three rows of four. Type `g` has `2m_g+1` positions, with `sum_g m_g=4p-7`, where `p>=5` is odd. Put `D=4(p-1)`.

Let `g1,g2,g3` be a cross-row good triple (one type per row, binary sum zero), with `m1,m2>=1` and `m3>=0`. Suppose a hyperplane `H` in `V=F_p^4` contains all labels in the other nine types. For a nonzero linear functional `pi:V -> F_p` with kernel `H`, let `M_i` be the largest multiplicity of a nonzero projection value in type `g_i`, or zero if all projections vanish. Let `z_i` count positions of zero projection and set `E_i=max(0,M_i-m_i)` if `z_i>=1`, and `E_i=max(1,M_i-m_i)` if `z_i=0`. Then

`p-1 <= max(0,M1-m1-2)+max(0,M2-m2-2)+E_3.`  (T, corrected by A131, 2026-12-14)

The original display omitted the forced one exterior slot when no projection is zero and `M3<=m3`; the mass and all-active equality consequences are unchanged.

Since `M_i<=2m_i+1`, this implies `m1+m2+m3>=p`. The three cyclic choices of the `+1` type give three simultaneous inequalities when all three fibers are active.

If `m3=0`, the singleton third type has `E3=0` when its label lies in `H`, recovering `m1+m2>=p+1`; if it lies outside `H`, then `E3=1` and the new bound is `m1+m2>=p`. This handles a third exterior singleton, where the known two-active-fiber theorem does not apply.

When all three marked fibers are active, summing the three cyclic inequalities gives

`2*sum_i max(0,Mi-mi-2) + sum_i E_i >= 3(p-1).`

Each first term is at most `mi-1`, and each second term is at most `mi+1`; since `mi>=1`, equality `E_i=mi+1` forces `Mi=2mi+1`. Together with `m1+m2+m3>=p`, this gives a rigidity alternative:
- either `m1+m2+m3>=p+1`;
- or `m1+m2+m3=p` and `Mi=2mi+1` for all three types.

The equality case means every position in each of the three marked fibers has the same nonzero projection to `V/H`. [A131's uniform proof](constant-projection-equality-agent131.md) now excludes this configuration and proves the all-active lower bound `p+1`. The original Lean scalar implication checked the uncorrected premise; the corrected capacity and saturation argument is analytic.

## Minimum profile and all-orbit identity

In row order `4,5,6,7 | 8,9,10,11 | 12,13,14,15`, take the profile

`delta=(-1,0,0,1 | -1,0,0,1 | 1,1,1,0).`

The marked types are `4,8,12`, one per row with binary sum zero; their shifts are `-1,-1,+1`. The shifts sum to 3, so the selected set has size `D` and is feasible when `m4,m8>=1`.

For each dual character `w=1,...,15`, define

`gap(w)=|support(w)|-2*sum_{g in support(w)} delta_g.`

The exact values are `(0,0,2,2,2,2,4,2,2,2,4,8,8,8,2)`. Thus the profile is minimum; its only nonidentity equality characters are `1,2`, and both supports avoid `4,8,12`. The finite check is in [ThreeExterior25.lean](../sims/ThreeExterior25.lean). By A9's all-orbit identity, the sum of top coefficients over all exact minimum representatives is `1/2`. Since equality flips avoid the marked types, the marked factors are common to every term.

## Virtual groups and capacity

For marked type `i`, let `n_i=2m_i+1` and `q_i=m_i+delta_i`. A zero-projection singleton, or a pair with distinct nonzero projections, has an affine combination whose projection is zero. Partition the `q_i` slots into disjoint such groups as far as possible; complete remaining slots with singleton positions of nonzero projection. Expanding affine combinations multilinearly preserves the all-orbit identity: groups are disjoint, every term is an actual selection with the same minimum profile, and coefficients in each group sum to one.

If `z` positions project to zero and the largest nonzero projection class has size `M`, the maximum number of disjoint unequal pairs among the `n-z` nonzero projections is

`min(floor((n-z)/2), n-z-M).`

This is the standard multiset matching formula. Together with the `z` zero singletons it gives the maximum number of slots representable inside `H`. For `q=m-1`, at least `min(q,n-M)` such slots are available, so the minimum number of exterior singleton slots is `max(0,M-m-2)`. For `q=m+1`, if `z>=1`, at least `min(q,n-M)` are available, giving exterior count `max(0,M-m)`. If `z=0`, at most `m` unequal pairs are possible and the exterior count is `max(1,M-m)`. The latter 1 must be retained for the upper bound on the number of exterior factors attainable; these give the corrected capacities in (T).

If the total exterior count were below `p-1`, more than `3(p-1)` of the `D=4(p-1)` linear factors would lie in `H`. After a linear coordinate change their product has degree greater than `3(p-1)` in only three variables, hence vanishes in the truncated ring `F_p[x1,x2,x3,x4]/(x1^p,x2^p,x3^p,x4^p)`. This contradicts the nonzero all-orbit coefficient sum `1/2`, proving (T).

Finally, `max(0,Mi-mi-2)<=mi-1` for `i=1,2`, and `E3<=m3+1`, yielding the total-mass consequence.

## Four exterior fibers: a whole-row profile

There is also a distinct four-fiber profile, not merely an iteration of (T). Mark the entire first row, types `4,5,6,7`, and suppose the other eight types all lie in `H`. Use the profile

`(-1,0,0,0 | 0,0,0,0 | 1,1,1,1).`

Its only nonidentity equality character is `w=8`, whose support is exactly types `8,...,15`; hence the marked first row is untouched. The profile is minimum and its all-orbit coefficient identity is `1/2`. This is kernel checked in the Lean file.

Choose one active marked type `g1` for the `-1` shift and call the other three `g2,g3,g4`. The selected slot counts are `m1-1,m2,m3,m4`. The same virtual-group argument gives
`p-1 <= max(0,M1-m1-2) + sum_{i=2}^4 max(0,Mi-mi-1).`
Since the first capacity is at most `m1-1` and each neutral capacity is at most `mi`, the four marked pair masses satisfy
`m1+m2+m3+m4 >= p`.

If all four marked fibers are active, move the single `-1` shift successively through the four types. Summing the resulting four inequalities shows that either the row mass is at least `p+1`, or it is exactly `p` and every marked fiber has constant nonzero projection to `V/H`. The scalar saturation implication is kernel checked. [A131](constant-projection-equality-agent131.md) now excludes the all-active constant-projection row equality by comparing the four two-representative deficit orbits. This gives row mass at least p+1 and is independent of the cross-row three-fiber theorem above.

## Scope and next obligation

The finite binary profile and scalar mass implications are kernel checked; the all-orbit coefficient identity, virtual substitution and matching bridge remain written mathematics, not a full Lean formalization. The corrected capacity is independently accepted by A118 (linked above). The all-active equality cases are closed by A131; remaining directions include inactive marked singleton configurations and other four-exterior supports.
