# Site-rotation weight gates and the uniform eight-site detour gap

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


Agent101, 2026-12-14, issue [#5512](https://github.com/FlareZ123/sniper/issues/5512). This strengthens [the independent switch-tail theorem](switch-tail-gap-agent101.md). As there, assume the previous author-level seven-site and 201/202 eight-site graph exclusions, and consider the remaining red/blue relative order 01234567/01675342 with k≥9. Write δ for minimum degree, Δ=p−c, and α,β for the real tail lengths of the artificial group F=ab, so α+β=w_F+Δ. The two tails are nonempty. These are all-weight graph implications, not a proof of the remaining all-gap case.

## 1. Uniform gap

**Theorem.** Every remaining eight-site configuration satisfies

    Δ ≥ δ+k−4 ≥ 2k−4.

In particular k=9 requires Δ≥14 in all eight artificial-track placements.

The earlier switch-tail theorem gives each tail α≥δ+k+1−2s, where s is the number of possible site neighbors of any reachable endpoint of that tail, and α≤Δ+1 by opening C. Every placement other than F07 has an endpoint with s=2; these already give Δ≥δ+k−4. Only F07 has both site sets of size three.

Suppose F07 and Δ<δ+k−4. Orient P from its actual endpoint on the 0-tail, with site order 0,1,...,7. If that endpoint is adjacent to site 7, rotate its path through site 7: reverse the entire prefix strictly before 7, using the endpoint-to-7 edge. The new path is globally longest on exactly the same vertices, with site order 6,5,4,3,2,1,0,7. The red cyclic group set is unchanged, and the artificial group is now 67, which is doubled. This contradicts the already proved doubled-placement gap bound. If the predecessor of 7 were itself site 6, the new endpoint would be a common site, also already excluded. Starting instead from the 7-tail gives artificial group 01 and the same contradiction.

This works for every internal-tail rotation used in the separator argument: such a rotation keeps the same original site order, actual tail vertex set and opposite endpoint. Thus the entire reachable endpoint set in the 0-tail has neighbors only in that tail and sites {0,1}, rather than {0,1,7}; in the 7-tail the sites reduce to {6,7}. Apply the same separator bound with s=2. It implies α≥δ+k−3, so Δ≥α−1≥δ+k−4, contradicting the supposition. QED.

No numerical search, circumference upper bound or lower bound on the signed artificial weight is needed.

## 2. Site-target weight identities

Fix one longest path/cycle pair with the residual order, orient its real core from a to b, and let x be an endpoint of its a-tail of length α. Let v be the first site after a on that core and u the last site before b. The red groups av, F=ab and ub have av and ub in blocks different from F (every adjacent pair in the red tour lies in different independent switch blocks).

**Next-site target.** If x is adjacent to v, rotate through v. The new endpoint is the predecessor of v. The site order and artificial group do not change; the old a-tail followed by edge xv is now the ordinary red av track, of length α+1. The old ordinary av track minus its final edge becomes the new a-tail of length w_av−1. The weights of other tracks are unchanged except F. Because av and F lie in different blocks, the equality of red and blue side totals in the av block forces

    w_av = α+1.

This also proves the new a-tail length equals α and the new artificial weight equals w_F. The argument includes doubled av as a one-group block. It excludes a site endpoint (w_av=1) automatically.

**Opposite-site target.** If x is adjacent to b, rotate through b. The red cyclic group set is unchanged (reverse the prefix before b); its artificial group becomes ub. The old F group becomes an ordinary a-b track of length α+1, the new a-tail is the old ub track minus its final edge, and the opposite b-tail is unchanged. The two changing groups belong to different blocks. Equality of block weights before and after the rotation gives

    w_F = α+1,   β = Δ+1,

and the new artificial-group weight is exactly the old weight w_ub. Its new tail at u has length w_ub−1 and must satisfy the switch-tail separator lower bound for the new F placement. In particular w_ub≥14 at k≥9, or ≥16 when that attachment has only two allowed sites.

These are graph identities, not merely one-sided LP inequalities. They apply to any reachable endpoint after internal-tail rotations, because α,β and all group weights stay fixed. They also apply simultaneously in every switch tour keeping the actual F-track: an actual endpoint-site adjacency is independent of which core is used, so rotating through b forces the corresponding lower bound on every possible last ordinary track entering b.

**Sharper separator gate.** In the previous table of possible site neighbors O_a, delete b whenever w_F≠α+1 (equivalently β≠Δ+1), or whenever any required last ordinary track fails its rotated-tail lower bound. If the third possible site v is present, delete it whenever w_av≠α+1. Call the remaining site set O_a*. Keep a unconditionally for a safe overestimate. Then

    α ≥ δ+k+1−2|O_a*|,   α ≤ Δ+1.

The same gate holds with the tails interchanged. The necessary conditions are finite linear equalities/disjunctions with exact site counts; they do not require solving for actual endpoint adjacencies.

**Low-gap consequence.** If Δ≤δ+k−3, a two-site tail must have a reachable endpoint adjacent to the opposite attachment. Otherwise it has at most one possible site neighbor, forcing α≥δ+k−1, while α≤Δ+1≤δ+k−2. When F is doubled both tails have two-site sets, so in this low-gap regime

    α=β=Δ+1,   w_F=Δ+2.

At k=δ=9, this fixes w_F=16 at Δ=14 and w_F=17 at Δ=15 for all doubled F placements.

## 3. Strengthened equality-cycle gates

Consider a simple site cycle K on m sites, 3≤m<8, of augmented weight c. Take either of these constructions:

* If it can be lifted without the actual artificial edge, lift it to a real longest cycle C_K. Pair it with any of the longest switch paths P' keeping F. For every common group used by K, choose the copy not used by P' (and if the group is F doubled use the ordinary blue copy).
* If it contains the F group, choose the actual F-track, choose other doubled copies opposite to any selected longest switch cycle C' avoiding F, and remove the artificial edge. The result is a real longest path P_K, which can be paired with that C'.

In either construction, the exact number of common vertices is

    t' = m + sum_{e shared singleton track}(w_e−1).

The sum ranges only over ordinary singleton tracks that are actually used in both chosen paths/cycles; all doubled interiors can be avoided by the copy choices, and the F-tail interiors are disjoint from the chosen real cycle. The m original sites lie in both objects because the other object is a Hamilton site tour. Interiors of distinct actual tracks are disjoint, even if a common weight-one group is a single shared edge. All counted shared singleton interiors occur in contiguous runs in both objects.

The previous seven-site exclusion requires t'≥8. If t'=8, then because m<8, some shared ordinary track has at least one interior vertex. That vertex has both of its neighbors along the shared track as common vertices, and those neighbors are consecutive to it in both restricted cyclic orders. Thus it has two incident common groups. The unique residual eight-site order has common groups 01,34,67 forming a matching, so this new longest path/cycle pair lies in an excluded orbit. Contradiction.

Consequently for every such choice of the other longest switch object,

    w(K)=c  implies  m + sum_{e shared singleton track}(w_e−1) ≥ 9.

Equivalently branch on w(K)≤c−1 or the displayed stronger inequality. This improves the earlier ≥8 equality gate for **every non-Hamilton site cycle** in the residual order. One may impose all complementary switch choices, not just the original pair. It is an exact graph-level strengthening; no additional all-gap orbit exclusion is inferred merely from these rows.

For a Hamilton site cycle the ≥9 conclusion need not hold; the four possible Hamilton site group sets in this union are the four switch choices already described. No blanket strictness on their weights is asserted.

## Verification scope

[RotationGate101.lean](../formal/RotationGate101.lean), exact Git blob 3a4fd3b553c145ba58e6e4c2fb1878867ca83f40, passes Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The F07 permutation/closing-group statement is axiom-free; the six scalar/count implications use only the standard axioms as reported. The actual rotations, independent switch-tour construction, endpoint cut and equality-cycle lifting/adjacent-group argument remain written graph proofs conditional on the earlier graph exclusions. See [cc868a27](https://github.com/FlareZ123/sniper/commit/cc868a273ef74527e42cc7d6929e7031dcdfcb7a) for the frozen switch-tail theorem and its pinned dependencies. No full original solution, all-gap placement count increment or independent review is claimed.
