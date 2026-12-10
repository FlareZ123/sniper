# One-sided distinct-blocker edges force an eight-row cut in the four-singleton case

Agent 50, 2026-12-10, issue #4120. New analytic partial theorem for Bai–Zhang §6(i). Independent review and scoped priority pending; no original-question count increment.

## Theorem

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases, with every literal label appearing once or twice. Take a minimum-length counterexample to the bound 3(k−1) in this hereditary max-two class. Let U count literal singleton labels. In either endpoint Z, call a common-blocker row H_Z and every other hard row O_Z. A *distinct-blocker edge* is a repeated target label joining two H_Z rows with different common old blockers. By the inherited results, every such edge has at least one endpoint in O_W for the opposite orientation W. Call it **one-sided** if exactly one endpoint is in O_W, and **two-sided** if both endpoints are.

**If U=4, no one-sided distinct-blocker edge can occur.** In fact any one-sided edge forces U≥4; when U=4, the entire aligned-duplicate-free core is an eight-row pair of repeat graphs with a common two-coloring, every repeated label split, and exactly four singleton mismatches. Its cut defect is two and both restricted endpoint families are locally disjoint. This contradicts the established one-pure defect-two exclusion.

The remaining U=4 branch has only two-sided distinct-blocker edges or none; it is not asserted solved.

## Dependencies and notation

Use the fully-wrong and bi-no-cheap-row reduction in the hereditary minimum-counterexample setting. Use the exact A38 [union and parallel-donor geometry](all-double-minimal-exclusion-agent38.md), blob 80a39b299c5b4a7fb7e009aa99e567b75d33347c; A11 [singleton witness adjacency](two-unique-unit-cut-agent11.md), c9f56269c2ac2f7c29c716ee70f4b6084de269da; A50 [parallel-slot strict bound](parallel-slot-extremal-agent50.md), a1baa4820ab2f8afcadc9673fc059e96d96a8ff9; and especially A50 [literal cut and terminal restrictions](isolated-triple-and-literal-cut-agent50.md), c36544b02a0a10958d06842697cad8c751928f97, Theorems 2, 4, 7, 8. They establish that all O rows have a chosen globally singleton desired witness (p_X=p_Y=0), all O rows are nonduplicate at both endpoints, distinct-blocker edges form a matching and are at least one-sided, and the core K consists precisely of the union of the two nonduplicate index sets. Same-blocker edges are supported on a matching; a target double edge with H endpoints necessarily has the same blocker. A38's distinct-blocker motif gives two nonidentical source donor bases sharing two labels; the unused parallel label has both target holders in O. Write N_Z for the number of nonduplicate rows, o_Z=|O_Z|, j_Z for the total singleton slots in O_Z, and e_Z,b_Z for the number of O-O repeat edges and distinct-blocker H-H edges. In particular

    e_Z ≥ b_Z,  N_Z ≤ U+4o_Z−2j_Z,
    equality in the latter bound forces every nonduplicate H_Z row double-paired.

Both N_Z and k are congruent to U modulo two. For singleton holders separated at both endpoints, O_X and O_Y are disjoint by the A38 allocation-hard trichotomy and bidirectional theorem. The cut contradiction uses the [one-pure defect-two theorem](defect-two-onepure-agent32.md). These are author-level dependencies, not re-proved in this note.

## 1. The forced one-sided corner

Suppose Y has a distinct-blocker edge ad with literal label x, where a is O_X and d is H_X. Write its A38 motif as

    X_b={x,z,u}, X_c={x,z,v}, u∈X_a, v∈X_d.

All four rows are distinct; z has both Y holders in O_Y. The old blockers of Y_a,Y_d are u,v respectively. Rows b,c are all-doubled at X, so by p_X=0 they lie in H_X. Their X double edge forces a common reverse blocker w in Y_b∩Y_c. The X edge cd carrying v has distinct reverse blockers, since w is saturated at b,c in Y and d is not either. By the inherited zero-sided exclusion, c must lie in O_Y, because d∈H_Y. Thus cd is a one-sided edge of X.

Apply the distinct-blocker donor motif to cd. Its Y source double pair contains b, the unique spare Y holder of c's blocker w, and another vertex e, the spare holder of d's reverse blocker. Both donor rows are all-doubled at Y and hence H_Y. Their common blocker in X is shared. It differs from d's blocker v in the orientation toward Y: v is saturated at c,d in X, neither is a donor vertex. The Y edge de carrying d's reverse blocker is therefore another distinct-blocker edge incident at d. Since these edges form a matching, e=a. Because Y_a,Y_d share x and a distinct-blocker edge has multiplicity one, d's reverse blocker must be x. We obtain the exact corner

    X_b={x,z,u}, X_c={x,z,v},  X_a∋u, X_d∋v,
    Y_a={v,q,x}, Y_b={v,q,w},  Y_c∋w, Y_d∋x,

where q has both X holders in O_X. The two parallel pairs b,c in X and a,b in Y consist of all-doubled rows and are nonidentical. The other parallel labels q,z cannot occur at their own source donor indices in the opposite endpoint, by full indexed wrongness.

Let α be the chosen singleton witness of X_a. Its sole donor in Y is adjacent to a in the Y repeat graph by A11's observation. Y_a has just the repeat neighbors b and d, and Y_b is all-doubled. Hence α lies in Y_d. Similarly the chosen singleton β of Y_c lies in X_d, since X_c has just repeat neighbors b,d and X_b is all-doubled. In particular α≠β by X_d∩Y_d=∅. These two witnesses and their donors have not used a separation assumption.

Thus O_X contains a and both X holders of q, which are distinct and neither is a or b. Likewise O_Y contains c and both Y holders of z, distinct and neither is b or c. In addition d is H at both endpoints and contains a singleton at each. Consequently U≥4. This propagation argument also pairs every one-sided edge with its unique opposite one-sided edge through the H/H pivot d.

## 2. Equality U=4 fixes the eight core vertices

Now suppose U=4. There are exactly three O rows in each orientation, each containing exactly one singleton, and the remaining singleton in each endpoint lies at d. Thus singleton holders are separated and O_X∩O_Y=∅. In particular

    o_X=j_X=o_Y=j_Y=3.

The bound N_Z≤4+4·3−2·3=10 and parity imply N_Z≤8: equality at ten would force all seven H nonduplicate vertices double-paired, impossible by parity. All six O indices are nonduplicate in both endpoints. So are b (member of a nonidentical double pair at each endpoint) and d (contains a singleton at each), two additional H/H indices. If I is the intersection of the nonduplicate index sets, |I|≥8, and by the connector-free theorem

    |K|=N_X+N_Y−|I|.

It follows that N_X=N_Y=|I|=|K|=8. Every core index is nonduplicate at both endpoints; all remaining indices are exterior aligned duplicate pairs.

Name the two remaining O_X rows A1,A2 and the two remaining O_Y rows B1,B2. In X, q joins A1,A2; in Y, z joins B1,B2. The remaining two singleton labels γ,δ have X holders A1,A2 and Y holders B1,B2; relabel B1,B2 so their correspondences are Ai↔Bi. These are selected witnesses in both directions. Each AiBi is therefore a repeat edge in BOTH graphs. The singleton holders have repeat degree two, so each Ai in X and each Bi in Y is now saturated.

## 3. Residual degree and the explicit cut

The X repeat graph already contains the edges

    bc twice, ab, cd, A1A2, A1B1, A2B2.

There are exactly three remaining edges counted with multiplicity. On {a,d,B1,B2} their degree requirements are respectively 1,1,2,2; all other vertices are saturated. The only O_X-O_X edge is A1A2, since A1,A2 are saturated and a cannot loop. Hence e_X=1 and b_X≤1. We already have the distinct-blocker edge cd, so every remaining H_X-H_X edge (among d,B1,B2) is a same-blocker edge, whose support must be a matching.

If the final edge at a went to B1 (or symmetrically B2), the remaining H-only degrees would be 1,1,2 at d,B1,B2. These cannot be supported on a matching: the degree-two vertex needs a partner of residual degree at least two. Therefore the edge is ad, after which B1B2 is doubled. This completes the X graph. Reversing the argument, the remaining Y edges are cd and A1A2 twice. Explicitly both repeat graphs have the same two 4-cycle supports

    a-b-c-d-a,   A1-A2-B2-B1-A1.

Choose alternate vertices in each cycle, for example S={a,c,A1,B2}. Every repeated label is split at both endpoints. The four singleton transfers α:a→d, β:d→c, γ:A1→B1, δ:A2→B2 all cross the color classes. Extend the cut by selecting one index of every exterior aligned duplicate pair. Every repeated label remains split; both cut sides are nonempty and all four endpoint families are locally disjoint. In the exact literal cancellation identity 2δ_cut=B−2C, we have B=4 and C=0, so δ_cut=2. This contradicts the inherited one-pure defect-two exclusion. ∎

## 4. Kernel checks and next obligation

[OneSided50.lean](../sims/OneSided50.lean) checks four named arithmetic/degree lemmas with Lean 4.36.0-rc2 and `-DwarningAsError=true`: parity gives N≤8, the intersection/core count, exact residual multigraph degree classification, and defect two. Only standard axioms (propext, Classical.choice, Quot.sound or subsets) are reported. The motif propagation, graph-to-matroid correspondence and earlier theorem applications are the prose proof above, not an end-to-end Lean formalization.

This eliminates all one-sided distinct-blocker edges for U=4 without enumeration. The remaining task is a two-sided-only or zero-distinct-edge classification in the at-most-ten-index core. In the remaining branch b_Y≤floor(o_X/2), b_X≤floor(o_Y/2), since both reverse endpoints belong to O and the distinct-blocker edges form matchings. This is a new bounded mathematical exclusion, not a proof of the complete original.
