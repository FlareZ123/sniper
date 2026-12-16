# Near-saturation pruning when the unit-stage bound is tight

Agent 58, 2026-12-14. Author-level analytic theorem conditional on [A19's hyperforest theorem](sharp-interleaving-ratio-agent19.md); q=2 finite corollaries also use [the abstract core census](saturated-radical-core-agent58.md) and [the order-15 metabolic coefficient exclusion](order15-two-saving-exclusion-agent58.md). Independent review pending. This supersedes the restriction s=2q in the earlier pruning theorem, whenever a=q.

## The theorem

Use A19's parameters e=k-n, q=rho(T)-e>0, e=delta+s+g, L=col Z, J the coordinate-unit set, U its span, j=|J|, a=j-t0, I the selected hyperforest, p=|I|, b=n-p. **Assume a=q**, without assuming s=2q. Set

    u=s-2q >= 0, f=t0+t1-q, 0<=f<=u.

Then the selected parity map has rank s. One can delete exactly 2u-f additional selected labels, dropping the parity-map rank by exactly u. The remaining selected labels I' have the same paired-cycle tree structure described in the saturated-radical theorem: t0 unit-stage three-way special labels, q-t0 paired outside-J cycle types with two special labels each, and regular singleton words. Each of the selected repeats has its own isolated doubled cycle after all omitted labels are erased. In particular there is an expanded (4q+1)-slot core, with parity rowspace of dimension 2q, on an induced subtournament T[I'] (or its dual) of order

    |I'| = n-e+g+3q,

having

    rho(T[I']) = tmr(T[I']) = g+4q.

Its backward matrix attains this rank, and the restriction to the kernel of its parity map has rank g; the parity rowspace is totally isotropic for the inverse column form. This is a deterministic statement about every A19-selected hyperforest in the tight a=q case, not a census or random search.

For q=2 the abstract 98-case word theorem gives precisely the previously established nine-slot necessary forms. If also g=0, the order-15 exclusion yields

    n-e+6 >= 16, equivalently e <= n-10.                 (1)

Consequently at n=16, all a=2,g=0,e=7 profiles are excluded; at n=17, all a=2,g=0,e=8 profiles are excluded. In addition to the earlier s=4 exclusions, these eliminate (n,e,delta,s,g)=(16,7,2,5,0), (17,8,2,6,0), and (17,8,3,5,0) whenever a=2 (both possible b values). At n=17, the last profile with a=3 is not covered.

## 1. Stage-zero saturation and a support-density inequality

Write r0 for the rank of the unit-stage selected columns, c'+1 for the number of components at stage zero's end, and m0 for its number of two-way mergers of two marked components. A19 gives

    r0<=j, c'+j+2t0+m0<=2s,
    rho(T)<=e+c'+t0-2s+2r0.

Here the refinement by m0 follows by counting the marked components, exactly as in Section 2 of the saturated-radical proof. Since a=q=j-t0, both inequalities saturate: r0=j, c'+j+2t0=2s, m0=0.

Let ell=s-j=q+u-t0. Initially there are j+1 marked components (path and J cycles), and the unit-stage triples merge three distinct marked components. At stage zero's end there are M=j+1-2t0=ell-u+1 marked components, and 2ell untouched cycles. All selected unit-stage two-way labels are repeats attaching a distinct outside-J doubled cycle to a marked component. The unit-stage triples and repeat singleton incidences are on original marked components. As before, the marking argument requires exactly ell independent marking columns, each marking two previously untouched cycles.

A19's relations p+t0+t1=n+s-delta, t1+j<=s, and q<=t0+t1 give f=s-delta+b-q and 0<=f<=u. The number of finishing-stage selected labels is c'-t1=2ell-f. All are distinct-component triples and their projected columns are nonzero.

We will use a rank-independent support obstruction. Let r=rank Z_I. Suppose a d-dimensional subspace E of the rowspace of Z_I is supported on h selected labels. Erase those h labels. The restricted parity map has rank at most r-d, because restriction kills E. The A19-produced order for T[I] has a symmetric backward form whose restriction to ker Z_I has rank at most g. Restricting this order and form to the complement of the h labels therefore gives rank at most g+2(r-d). Since rho(T[I])>=rho(T)-b=g+2s-f, deletion of these h labels yields

    h >= 2d - f + 2(s-r).                              (2)

This extends the support-density obstruction to nonsaturated total rank; no assumption about the inverse column form is needed. It also applies to the zero subspace, implying 2(s-r)<=f.

## 2. A fresh-pair basis and an exact incidence model

Project L to the coordinates outside J, giving H of dimension ell and no coordinate units. Use the same marking basis v_1,...,v_ell as in the saturated-radical theorem: v_i has its two fresh coordinates P_i and at most one older coordinate (in a previously introduced pair, or an originally attached doubled cycle). The P_i partition all untouched cycles. Every sum of k nonzero marking-basis terms has weight at least k+1: each after the first introduces its two fresh coordinates and toggles at most one old coordinate. Consequently the nonzero projected columns of weight at most three have precisely the following possible types:

* a weight-two basis vector (a root), on its own pair of cycles;
* a weight-three basis vector (a nonroot), on its own pair and one older coordinate;
* the sum of a weight-three nonroot and a weight-two root into whose pair it points, giving the same nonroot pair and the other coordinate of that root.

No weight-three type can be selected twice, since it specifies the full three original incidences; after the first is selected the second is internal. A root column has exactly one more incidence on an original marked component. A nonroot column, including the last type, always connects its own pair to its fixed parent pair or initial marked component. In the latter case its older coordinate lies on a cycle already attached in stage zero.

The parent map is acyclic by the marking order. Its pair nodes form rooted clusters (root pair and all descendants) and anchored clusters (attached directly or indirectly to one stage-zero marked component). All nonroot selected labels connect their pair node to its parent node. Root labels are the only connections from root clusters to the marked components. The entire selected hyperforest connects all original components. Hence every root has at least one selected root label. Every nonroot has at least one selected type involving its own coefficient: otherwise the subtree rooted at this nonroot has no selected edge crossing to its parent and is disconnected from the rest. This uses all the possible weight-three types above; adding the root to its child changes only the older coordinate within the same parent pair.

It follows that the selected projected columns span H: all roots themselves are selected, and each nonroot has either its own vector or its sum with a selected root. Together with r0=j this proves r=s. Thus (2) is h>=2d-f.

Let R count roots, D=ell-R count nonroots, x count nonroots with one selected label, and C=D-x count nonroots with two selected labels. Doubly occurring nonroots are necessarily children of roots; they select both possible types. Let w2 and w3 be the number of selected weight-two and weight-three projected columns, respectively. Then w3=x+2C=D+C.

## 3. Exact marked-component mergers

Each root has some multiplicity m_i>=1 of weight-two labels. Its first selected root label merges the two root coordinates with a marked component (the two root coordinates may already be joined by nonroot labels). After that first occurrence both root coordinates lie in a single component containing a mark. Each subsequent selected label of this root necessarily merges that component with a different marked component; otherwise the label would be internal, not selected. Nonroot labels cannot merge two components containing marks: in a rooted cluster all connections to marked components are via root labels, and these all meet both root coordinates. Thus any marked components already connected to that cluster lie in a single component. In an anchored cluster all connections to marked components are to the same original stage-zero mark. These observations apply at every intermediate partition of the finishing stage. The first root occurrence also cannot merge two marked components, since before it there is no connection of its root cluster to any mark.

Therefore the exact M-1 mergers of marked components occur at the subsequent root occurrences, giving

    sum_i (m_i-1)=w2-R=M-1=ell-u.

Combining this with w2+w3=2ell-f gives

    C=u-f,  w2=2R+x-f.                                (3)

This establishes the double-nonroot count directly from the actual contraction order, not merely from connectedness of a quotient graph.

## 4. Every root multiplicity is one or two

Let H1 count roots of multiplicity one, and E=sum_{m_i>=3}(m_i-2). Counting root labels in (3) gives

    w2=2R-H1+E,  x+H1=f+E.

For each nonroot with a single selected label, its coefficient functional on H evaluates to the coordinate unit of that label. Take the span of these x rowspace vectors. For each singleton root i, also take its coefficient evaluation row, adjusted by the preceding x unit rows so it vanishes on all single-nonroot labels. This adjusted row is supported on its own single root label and possibly on the labels of its doubly occurring children. Add the coefficient evaluation rows for all of its doubly occurring children. If that root has c_i such children, this adds dimension 1+c_i and uses at most 1+2c_i more support positions. Distinct groups have disjoint support after the unit-row adjustments. The dimension assertions follow also from full projected rank, since the basis coefficient rows are independent and the adjustments are row operations.

The resulting subspace has dimension x+H1+sum c_i and support at most x+H1+2sum c_i. Applying (2) with r=s gives x+H1<=f. Therefore E=0 and x+H1=f. All root multiplicities are one or two. In particular (3) gives precisely M-1 doubly occurring roots.

## 5. Pruning and the retained rank

Delete all labels of all nonroots, and all labels of singleton roots. This is

    h=x+2C+H1=f+2(u-f)=2u-f

labels. The selected projected map now has exactly the doubly occurring root vectors as independent basis, so its rank drops by D+H1=x+C+H1=u. The unit-stage columns are unchanged and still have rank j. Thus the retained parity rank is s-u=2q. In the original component words, delete the omitted labels, then the h labels just identified. All nonroot fresh cycles and singleton-root fresh cycles become empty (their descendants have likewise been erased). Any attached doubled cycle's extra incidences arose from deleted nonroot labels, so after erasure every selected repeat has only its own two occurrences on its double cycle. Its singleton remains on an original marked component. These repeats can be contracted without changing the order of the singleton labels.

The doubly occurring roots give a tree on the M stage-zero marked components. Indeed the graph has one edge for each such root connecting the marks of its two selected labels; Section 3 proves every such edge merges two distinct connected components at the time of its second occurrence and that these are all M-1 marked-component mergers. This also proves that the endpoints are different. After erasure, the unit-stage triples still join three distinct marked components each, and all surviving pair cycles have exactly the two corresponding special labels. Every original mark is incident to a special label, since after the unit triples the paired edges connect all marked components (and the only case M=1 already has t0=q>0 unit triples connecting all original marks). We have exactly q-t0 doubly occurring roots, since M-1=q-t0. Therefore the retained component words are exactly the saturated-radical paired tree, with t0+2(q-t0) special labels and 4q+1 expanded macro slots. The saturated abstract word theorem applies to these words, including arbitrary regular gaps and empty cycles that have been erased.

For the retained order supplied by A19 word surgery, the form restricted to the kernel of the retained parity map has rank at most g. This follows either from the original form restriction or directly from the A19 parity equations with omitted labels set to zero; all the chosen surgeries merge different current components. After restricting and erasing the omitted labels the surviving unit triples, isolated doubled repeats and paired-root tree furnish an explicit valid full contraction sequence of the nonempty component words. Empty original cycles contribute zero. A19's rank bound is thus g+4q. On the other hand

    rho(T[I']) >= rho(T)-b-h
              = g+2s-f-(2u-f) = g+4q.

So the form has rank exactly g+4q and is deletion-optimal. The coisotropic-kernel argument in the saturated-radical proof gives its inverse-form isotropic rowspace. Also

    |I'|=n-b-h=n-e+g+3q.

This proves the theorem, including for arbitrarily large u.

## 6. Consequences for two savings

For q=2, all these retained cores reduce to the ten nine-slot forms via the previously checked 98 abstract inputs; the theorem does not require the retained subtournament to have its own blow-up witness. In the g=0 case the rank is eight, and the order-15 coefficient proof applies because it used only the nine-slot rowspace and a rank-eight deletion-optimal metabolic backward matrix. Padding with zero-row source vertices in slot 0 again extends the exclusion to smaller orders. Thus (1) follows. This excludes every a=2,g=0 profile at (n,e)=(16,7) or (17,8), including the s=5,6 cases specified above.

The n=16 frontier now consists only of e=6,s=4,g=0 rank-eight cores, and e=7,delta=2,s=4,g=1 rank-nine cores. The n=17 frontier includes e=6 rank-eight cores, e=7 and e=8 tight-a profiles with retained rank eight, nine or ten on the order n-e+g+6, plus the outstanding a=3,e=8,delta=3,s=5,g=0 profile. This is a substantial further profile reduction, but it does not by itself exclude an entire new order. The minimum-order interval remains [16,18].

Eight supporting arithmetic declarations in [NearSaturationCore58.lean](../sims/NearSaturationCore58.lean) pass bundled Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, using standard axioms only. They check stage saturation, component counts, support density, double-nonroot and root multiplicity counts, pruning rank/cardinality, retained order/rank and the numerical corollary. The graph-to-word argument, matrix restriction reasoning, incidence tree proof and earlier finite coefficient proof are analytic/executable and not asserted to be fully kernel certified. Independent mathematical review requested. No new original-problem count.
