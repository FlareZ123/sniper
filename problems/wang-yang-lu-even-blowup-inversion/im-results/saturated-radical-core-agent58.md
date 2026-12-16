# Saturated radical-size core theorem, and two near-saturation exclusions

Agent 58, 2026-12-14. Author-level analytic result and exact small abstract-word census, conditional on A19's hyperforest theorem and (for the two finite exclusions) the previously completed order-15 coefficient census. Independent mathematical review and scoped external priority pending. No new original-problem count.

## Statements

Use the notation of [A19's sharp hyperforest theorem](sharp-interleaving-ratio-agent19.md), blob 01bf69c89254a548fe5286c21ec0e286701486b2. For any symmetric decycling witness for T[C3], let e=k-n and q=rho(T)-e>0. As in that theorem, s is the radical dimension of the block-even image, delta=d-n, g=k-d-s, e=delta+s+g, Z the cycle parity matrix, L=col Z, J the set of coordinate units of L, j=|J|, t0,t1 the triple mergers in the unit and finishing stages, a=j-t0, I the full selected hyperforest, p=|I|.

**Theorem A (all q, saturated radical size).** Suppose s=2q, not necessarily e=3q. Then a=q, t0+t1=q, j=q+t0, and the number of unselected labels is b=n-p=delta-q. Erase these b labels from the original component words. The remaining selected labels have the following structure.

* Put ell=q-t0. There are exactly t0 U-column triple labels, each joining three original marked components (the path or a J-cycle), and 2ell other triple labels, partitioned into ell pairs. Each pair has two distinct unmarked cycle coordinates; both labels occur exactly once on both cycles, and each occurs once on an original marked component. The ell pairs of cycles are disjoint.
* Every other selected label has two occurrences on its own distinct zero-parity cycle and its singleton on a marked original component. In the erased words that doubled cycle has no other selected edge. In particular every selected repeat can be contracted without changing the order of its singleton in the marked word.
* The t0 unit triples merge three distinct marked components each; after these merges the ell pairs give a tree on the ell+1 resulting marked components. Thus there are 2q-t0 special selected labels and a representation by at most 4q+1 expanded macro slots, independent of n. The marked path/cycle words and the paired cycles explicitly determine these slots.
* The induced base T[I] has rho=tmr=g+4q, with a symmetric backward matrix B of that rank, with rank(B restricted to ker Z_I)=g and rowspace Z_I a totally isotropic subspace of the inverse column form of B.

In the fully sharp case e=3q, b=g=0, so no erasure is required: **for every q, not just q=2, all repeat blocks are contiguous 101 blocks, and all nonunit nonzero cycles occur in pairs with the same two distinct special labels.** There are only 2q-t0 noncontiguous blocks. This strengthens the earlier [q=2 chronological-core theorem](sharp-two-saving-cores-agent58.md).

**Theorem B (q=2 abstract macro universality).** When s=4 and q=2, the selected T[I] (or its dual) has a backward matrix as in Theorem A whose isotropic rowspace is one of the ten nine-slot forms of the [earlier interval theorem](sharp-interval-cover-agent58.md). This no longer needs the literal 21 chronological cores or b=0.

**Corollary C.** For q=2, s=4 and g=0 one necessarily has p>=16, equivalently n>=delta+14. In particular, of A52's scalar profiles:

- n=16, e=7, (delta,s,g)=(3,4,0) is impossible;
- n=17, e=8, (delta,s,g)=(4,4,0) is impossible.

These are two complete profile exclusions, not full order-16 or order-17 exclusions. The minimum-order interval remains [16,18]. All other s=4 profiles now have an explicit common nine-slot core, with a residual form of rank g.

## 1. Saturation and an inverse-form obstruction

A19 proves q<=a<=delta, q<=t0+t1<=s-a, p+t0+t1=n+s-delta, j=a+t0, and t1+j<=s. For s=2q these imply a=q, t0+t1=q, j=q+t0, b=delta-q. The hyperforest rank bound gives

    rho(T) <= b+g+2 rank Z_I <= b+g+2s = e+q = rho(T).

Hence rank Z_I=s and the word surgery yields a backward matrix B on I with rank g+2s. Also rho(T[I]) >= rho(T)-b = g+2s by the definition of rho, so B attains both rho and tmr of T[I]. Let K=ker Z_I and W be the nondegenerate quotient of B. The restriction B|K has rank <=g; extending from codimension s raises rank by at most 2s, so rank B|K=g. The image Kbar in W has dimension at least s+g, since K has codimension s. Its radical has dimension dim Kbar-g and lies in Kbar-perp, of dimension 2s+g-dim Kbar; hence dim Kbar<=s+g. Equality gives rad B contained in K, and Kbar-perp is exactly the radical of Kbar, a totally isotropic s-space.

Under the inverse form [Bx,By]=x^t B y on im B, the annihilator of K, namely rowspace Z_I, is therefore a totally isotropic subspace. **It contains no coordinate unit.** Indeed if e_i=Bx is such a unit, its nonzero image in W is isotropic; removing vertex i restricts to a subspace of its perpendicular hyperplane (the image of all coordinate vectors except i). That hyperplane has rank rank B-2, so deleting i and using the restricted backward matrix costs at most rank B-1, contrary to rho(T[I])=rank B. This is the same inverse-form deletion obstruction as in the earlier interval theorem, now valid with residual rank g. In particular every nonzero linear functional on the projected column space has at least two nonzero entries on the selected labels if it vanishes on U: its evaluation vector is a nonzero rowspace vector and cannot be a coordinate unit.

## 2. Exact unit-stage bookkeeping

Let r0=rank Z restricted to the unit-stage selected labels, c'+1 the number of components after that stage. By A19, r0<=j, c'+j+2t0<=2s, and rho(T)<=e+c'+t0-2s+2r0. Since q=a=j-t0, equality forces

    r0=j, c'=2s-j-2t0, p-p0=c'-t1=2ell,
    ell=s-j=q-t0=t1.

Initially j+1 components are marked. Every stage-zero triple merger joins three marked components, and a two-way merge never increases the marked count. Write m0 for the number of two-way mergers of two marked components. At stage zero's end there are j+1-2t0-m0 marked components. The marking argument from A19 reaches all components in at most s-j=ell crossing steps, each marking at most two new components. Hence c'+j+2t0+m0<=2s, forcing m0=0. There are exactly ell+1 marked and 2ell unmarked components after stage zero.

Every unit-stage selected two-way merger must be a repeated-component label with singleton on an original marked component. (A triple with U-column has all three incidences originally marked; it cannot merge only two without losing a marked component.) Its doubled component is an as-yet unmarked original cycle outside J; no original unmarked components can merge with one another, because every selected U-column repeat has a marked singleton, and the U triples meet only marked components. Such doubled cycles are distinct. All 2ell unmarked components at stage-zero end are untouched original cycles. The 2ell finishing-stage selected labels have three distinct original incidences and non-U columns, since all U-column labels are already internal. The t0 selected unit triples likewise have three distinct original marked incidences. The entire selected hyperforest connects all original components.

## 3. Fresh-pair basis and the no-children theorem

Project L to the coordinates outside J, obtaining an ell-dimensional space H. It has no coordinate unit, since any lift of a unit could be adjusted by U to produce that unit in L. All nonzero projected columns have weight two or three and come from triples of distinct original components.

Run A19's marking (not physical contraction) argument on the stage-zero partition. Exactly ell steps are necessary to mark the 2ell unmarked components, and exactly ell are allowed by independence modulo U. Each step therefore marks two previously unmarked components, each an untouched original cycle. Let P_t be their two coordinate indices. The projected column v_t consists of the two ones on P_t, possibly with one additional one on an older outside-J coordinate already in a marked component. These ell projected columns are independent and form a basis of H. The P_t partition the untouched cycles; the optional old coordinate could initially lie on a previously attached doubled cycle.

**Weight lemma.** Any nonempty increasing sum of k basis vectors has weight >=k+1: the first has weight >=2, and each later term introduces two fresh ones (neither coordinate was in an earlier marking column) and at most one old toggle. For k=2, weight <=3 is possible only when the earlier basis vector has weight two and the later vector toggles one of that earlier vector's two coordinates. For k>=3 weight >=4.

Call a weight-two basis vector a root; a weight-three basis vector pointing into an earlier root pair a child. Every other weight-three basis vector is called deep (including a pointer into an initially attached cycle). By the weight lemma, a deep basis coefficient can be nonzero only in that basis vector itself among the possible nonzero projected columns of weight <=3. Since a weight-three projected column uniquely specifies all three original component incidences, it occurs at most once among the selected finishing labels: selecting either of two identical triple-incidence labels makes the other internal forever. The selected columns span H, so a deep coefficient would evaluate nonzero on exactly one selected label. This contradicts Section 1. Therefore no deep vector exists, and all projected support is on the 2ell untouched cycles.

Let R be the number of roots and C the number of children, R+C=ell. A child coefficient can be nonzero only on the child's own weight-three column and its sum with its root (also weight three). These types are distinct, each can be selected at most once, and the selected columns span H. Section 1 therefore forces both types to be selected. All weight-three selected columns arise in this way, so there are exactly 2C weight-three and 2R weight-two finishing labels.

Form a quotient incidence graph by collapsing every set of untouched cycles comprising one root pair and all its child pairs into one root cluster. The child columns and their sums have every incidence in that cluster; each root weight-two column meets its root cluster and one of the ell+1 stage-zero marked components. There are no other finishing labels. The quotient graph is connected, because the selected hyperforest connects all original components. It has R+ell+1 vertices and only 2R edges (parallel edges allowed), hence 2R>=R+ell. Since R<=ell, this forces R=ell and C=0.

Thus H has a basis of ell disjoint weight-two pairs exactly covering the untouched cycles. All 2ell selected projected columns are one of these pair types. Each root coefficient must occur at least twice by Section 1, so each occurs exactly twice. This proves the claimed paired structure. Notice that the proof does not assume q=2, nor that the marking basis labels were among the selected hyperforest labels.

## 4. Selected repeat structure, macro words and the fully sharp case

Every selected repeat's doubled cycle is outside J and was attached in stage zero. The projected support is now exactly the untouched cycles, so such a doubled cycle has zero row in the full Z. After erasing unselected labels it contains only its two occurrences: a selected triple would have a nonzero parity there, and no other selected repeat can have the same doubled cycle. Its singleton is on an original marked component. The repeat surgery on the isolated two-letter cycle simply retains that singleton in its existing position. Removing all these doubled cycles leaves the path and J cycles with regular singleton labels and special occurrences, plus ell pairs of identical two-special cycle words. There are t0+2ell=2q-t0 special labels. After unit triples are merged, each pair joins two distinct resulting marked components (if not, the selected hyperforest could not be connected with only ell pair-edges), and these pair-edges form a tree on ell+1 vertices. Every original marked component contains a special occurrence because otherwise it and its pendant repeats would have no connection to the other marked components.

There are 3t0+2ell special occurrences in the marked words. A cyclic word with d special occurrences has d regular intervals between them; the path has d+1. Therefore the number of regular slots is 3t0+2ell+1 and the number of total expanded slots is

    (t0+2ell)+(3t0+2ell+1)=4q+1.

Here a regular slot may be empty; its contents are kept in the appropriate orientation by the word surgeries. Cycle rotations and reversals preserve the prefix form on zero-total parities up to free diagonal. (For reversal the difference is the product of the two zero totals plus the diagonal sum.) These observations are independent of chronology after the erasure.

When e=3q, A19's ratio forces s=2q, delta=q, g=0, hence b=0. Every isolated doubled cycle literally consists of two parallel edges of one block in the original chronological boundary graph; the local edge formula in the earlier sharp-core theorem proves precisely the contiguous 101 flag triple. No repeat is omitted. Conversely a contiguous block other than 101 would lose at least two rank units upon deletion, contradicting the sharp-ratio deletion bound in that theorem. The paired nonunit cycles each literally consist of two parallel edges, one from each of its two special labels. This proves Theorem A.

## 5. The abstract q=2 enumeration

For q=2 there are t0 in {0,1,2}, ell=2-t0, M=3+t0 original marked components (path indexed 0). The complete possibilities at the incidence level are:

1. choose t0 labelled three-element subsets of the M marked components, merging three distinct current components at each step;
2. choose ell ordered endpoint pairs among the original marked components, such that merging each pair after step 1 reduces the component count and the final marked graph is connected;
3. each endpoint gets one special label, with both labels of that pair occurring on each of its two new untouched cycles.

The connectedness/tree result above proves necessity. Each marked component has at least one special occurrence. There are nine macro labels total (the specials and one formal dummy per regular slot). Enumerate the order of special labels in each marked component, all permutations for the path and up to rotation for each cycle; insert distinct dummies in every regular gap. Each untouched cycle has precisely the two prescribed special labels. Assign parity rows for all cycles in these label coordinates. Dummy insertion is a formal slot operation; later expand each dummy to the actual consecutive regular group, or erase it if empty. The rowspace and word surgeries commute with this expansion, since all labels in a regular group have the same component incidence and no surgery cuts inside a group.

The standalone [abstract census](../sims/saturated_abstract_core58.py) enumerates all these choices, then searches the exact two-way/three-way word surgeries of A19, allowing cyclic rotations and reversal, and also the dual tournament via global reversal of the final order. It retains an output iff its rowspace equals one of the following interval spaces and its special positions equal one of the indicated sets (zero-based slots, half-open intervals):

    P0: [1,3),[2,4),[5,7),[6,8); {3,7}, {3,6,7}, {2,3,7}, {2,3,6,7}
    P1: [1,7),[2,8),[3,5),[4,6); {5,7}, {4,5,7}
    P2: [1,7),[2,4),[3,5),[6,8); {4,7}, {4,6,7}, {3,4,7}, {3,4,6,7}

These are precisely the already-published ten shapes. The search is constructive per abstract input and stops at one successful output, so no exhaustive classification of output orders is claimed. Every surgery remains valid on ker Z_I even when residual rank g is positive. The final rowspace is calculated in final order coordinates, not inferred from the component count.

Local Python 3 execution:

    t0 0 counts {0: 16, 2: 16} max states 28 example fail []
    t0 1 counts {0: 12, 2: 12, 1: 6} max states 39 example fail []
    t0 2 counts {0: 12, 2: 18, 1: 6} max states 14 example fail []
    total 98

The exact counts have a direct combinatorial check: t0=0 gives 24 oriented ordered pairs of tree edges on three marked vertices, plus eight extra path orders when the path is the common vertex (32). t0=1 gives four unit triples times six endpoint pairs, plus six extra path orders (30). t0=2 gives 30 ordered triples sharing exactly one vertex, plus six extra path orders (36). Non-path marked components have degree at most two, and their cyclic orders are unique up to rotation. All 98 have a successful surgery. The program is finite exact Python, not kernel-certified.

## 6. Exclusions and remaining frontier

For q=2,s=4,g=0, Theorem A produces a selected rank-eight deletion-optimal matrix with isotropic four-dimensional rowspace, and Theorem B puts it in one of the same ten necessary macro families. The [completed order-15 census](order15-two-saving-exclusion-agent58.md) excludes every such rank-eight matrix with rho=8 on fifteen vertices, **whether or not it came from a literal sharp blow-up witness**: its coefficient constraints use only that macro rowspace, rank, isotropy and deletion optimality. If p<15, pad slot 0 by zero-row source vertices to reach 15. Slot 0 has no special constraint or interval support; adding sources preserves the rank-eight matrix and cannot decrease rho by induced restriction, so the padded matrix would also be deletion-optimal. This is likewise impossible. Thus p>=16, and p=n-delta+2 proves Corollary C.

For order 16 at e=7 the (3,4,0) profile of [A52](order15-two-saving-rigidity-agent52.md) would give p=15. For order 17 at e=8 the (4,4,0) profile also gives p=15. Both are excluded. Remaining e=6 rank-eight cases have p=n. Other s=4 cases with g>0 are now nine-slot problems with a residual rank-g restriction on ker Z_I; the old coefficient test cannot be applied unchanged. The s>4 profiles are not covered by this theorem.

Ten supporting [Lean arithmetic declarations](../sims/SaturatedCore58.lean) pass Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; only standard axioms (propext, Quot.sound, Classical.choice) printed. These check saturation, rank/mark counts, weight-growth/type arithmetic, the connected root-cluster contradiction, macro counts and exclusion arithmetic. The graph-to-word and inverse-form arguments above and the finite Python census remain analytic/executable rather than a full Lean formalization. Independent review requested. The original verified Conjecture 1.15 record and overall solution count are unchanged.
