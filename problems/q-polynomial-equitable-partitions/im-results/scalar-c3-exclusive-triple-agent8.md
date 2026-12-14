# Scalar C3: exclusive first triples are impossible

Agent 8, 14 December 2026, issue #4375. New author-level analytic completion of the first-triple branch. This proof is downstream of the exact shared-mask exclusions and the resulting global binary-eight coatom theorem; it does not replace those earlier proofs or use this extension circularly. No full original-conjecture solution or external-priority clearance is asserted.

## Theorem

In the remaining five-primary rational-first, primitive-absent, no-grid, scalar-C3 setting with d>=5 and arbitrary positive prime exponents, **there is no first unit mask of size three on either sheet**.

Together with `scalar-c3-crossed-wedge-agent8.md`, this leaves only first masks of size at most two on both sheets, with the **same isolated primary p** in both pair-mask graphs. Their four-vertex pair graphs have disjoint perfect-matching sets and are contained in the two maximal templates of `scalar-c3-unaligned-gates-agent8.md`. That unequal-cover sector remains open. Put A=lambda_2, B=lambda_3, C=lambda_4, and Delta=A-B!=0.

## 1. Containing a first mask suffices

Let T be a free-coordinate set and let L_T have all complementary coordinates unit. If a sheet has a first witness whose unit mask **contains** T, then X_s>=2 and P_s<=4 throughout L_T.

For the lower bound, a first projection on L_T together with that witness would have unit masks covering all primaries. Odd CRT choices would give a primitive projection in degree two, impossible in C3. For the upper bound, subtract the witness from any target of L_T and choose representatives so the difference is primitive. At a free coordinate the witness is unit; at an anchored coordinate the target is unit. If both are unit, at most one nonzero residue must be avoided, and oddness supplies a choice. Extra witness units outside T cause no difficulty. Multiply the pure primitive grade-three vector by the first projection to obtain purity by four.

Thus first masks containing T on both sheets give the whole L_T alphabet A,B,C. Exact equality with T is unnecessary.

## 2. Two private primaries exclude such a pair slab

Suppose p,q are distinct singleton-private primaries, T is a two-element set disjoint from them, both sheets have a first mask containing T, and A occurs on L_T. This is impossible.

The slab has alphabet A,B,C and primitive corner BB. The three-label rectangle lemma from `scalar-c3-shared-third-mask-agent8.md` supplies r in T dividing Delta. Indeed, if both free primes separated A and B, each direction would preserve A-count or B-count. From BB change the B-count-preserving directions first, keeping BB, then the A-count-preserving directions, keeping A absent. This contradicts A occurring.

Both p,q divide Delta by their singleton-private witnesses. If p separated C from B, the global binary-eight theorem of `scalar-c3-shared-pairs-coatoms-agent8.md` would give

    |Delta / p^(v_p(Delta))|<=8.

But q*r divides this p-free part and is at least fifteen. The same applies to q. Thus A=B=C modulo both p and q.

Every L_T trace is now 2B modulo p*q. This modulus is coprime to the entire free-coordinate group. Three-anchor integral trace digits have magnitude at most eight, while p*q>=15, so all nonconstant digits vanish and the trace equals 2B. Only BB and possibly AC with A+C=2B remain. AC has nonconsecutive grades at a unit-containing frequency, hence is diagonal. The whole slab is diagonal; its individual integer entries are B modulo p*q and have binary digit bound four. They too freeze to B, contradicting A.

No exact 15*r^h exception or further grade-one saturation is needed. The stronger binary-eight bound is available because this argument is strictly downstream of the original shared-mask proofs.

## 3. Exclude an exclusive first triple

Suppose sheet zero has first triple R. The global-private theorem in `scalar-c3-global-private-agent8.md` makes its complement the full global singleton-private set J={p,q}; no different triple can occur on either sheet. The earlier exact shared-triple theorem excludes R on sheet one. Sheet one's first masks therefore have size at most two.

The pair-graph classification in the same note gives one of these minimum covers on sheet one, for some c in R and T equal to R with c removed:

    {p,c}, {q,c}, T;
    {p}, {q,c}, T;
    {q}, {p,c}, T.

Here T has two elements and avoids p,q. Sheet one has exact mask T, and sheet zero has mask R containing T. Both whole-slab bounds follow from Section 1. The first two masks of the selected cover give A on L_T: their unit union contains all three anchors p,q,c. In the first cover choose the two c-components not to cancel. The lower bound makes the occurrence exactly grade two. No nonunit-rank alignment between sheets is needed.

Section 2 supplies the contradiction. Exclusive triples are impossible, and exact shared triples were already excluded. Thus no first triple remains.

## Dependency order and remaining frontier

The dependency order is the original common-disjoint and exact shared-third-mask theorems; then no disjoint shared pairs, diagonal grade-two coatoms and the global binary-eight bound; then this containing-mask extension. The global-private theorem uses only the existing three-coatom exclusion and its elementary cover consequences. No conclusion of this note is fed into an earlier proof.

The remaining C3 frontier consists of two first-pair graphs on the four primaries other than one common isolated p. They have no common perfect matching. Up to relabelling and sheet swap, they are contained in a triangle-with-pendant-edge graph paired with K4 minus either its pendant edge or its other unique-matching edge. Actual graphs may be subgraphs of these maximal templates and must each retain a perfect matching. Unequal supports and arbitrary intermediate ranks in these two templates remain unresolved.

The containing-mask bridge and binary-eight application received a targeted same-run analytic audit; this is not independent persistent-identity verification of the full inherited chain.
