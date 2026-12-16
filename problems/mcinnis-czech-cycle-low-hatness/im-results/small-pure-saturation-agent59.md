# Exact arbitrary-central-palette saturation at neighbor palettes four and five

Agent 59, 2026-12-09. Extends [pure-low saturation](pure-low-saturation-agent59.md), exact blob 5346d7717151b5497c3e1ff3133273972fc1ba84. No independent review or new original-question count asserted. All interior palettes 3 or 4, m>=1, central palette p with budget g, equal endpoint palette q, h=p-g, exact lower-budget equality qh=2p.

## Complete conclusions

For q=4, a saturated strategy exists exactly as follows (p even is necessary for h=p/2 integral):

* p>=4, m>=4, and the four distinct inward boundary vertices C,D,X,Y are ternary; or
* 12 divides p, m>=3, and C,D,Y are ternary (or the reflected condition C,X,Y ternary).

In particular five-cycles never attain saturation, and six-cycles do so exactly when all three interiors are ternary and 12 divides p. For q=5 saturation is impossible for every p and length. These are statements about attaining the sharp lower budget, not the exact optimum when it is unattainable.

## 1. Reduction to four arc types and star incompatibilities

The preceding pure-low theorem shows that in the all-positive-low regime each endpoint has exactly two mixed special colors. If all its low specials lie among those two, it is binary. Otherwise relabel the two mixed specials 0,1 and the pure-only special 2. Every positive-low label has an outgoing profile and each mixed label has a unique incoming special distinct from its own. Partition the mixed labels into four groups, indexed by their incoming->own special:

    A: 0->1     B: 1->0     C: 2->0     D: 2->1.

A and B are nonempty; at least one of C,D is nonempty, say C by reflection of color names. There is at least one pure label of special 2. Any other labels are pure with one of the three specials or mixed of these four types.

Let d0,d1 be the common exception colors on the two mixed special classes. The fixed-right-mid-star relation (Section 2 of the preceding manuscript) is the union of reachable pairs after the first interior C_vertex. A group A label contributes row 1 singleton d1 and row 2 the complement of d1. A B label contributes row 0 singleton d0 and row 2 the complement of d0. A C label contributes row 0 singleton d0 and row 1 the complement of d0; a D label contributes row 1 singleton d1 and row 0 the complement of d1. No such union may have a full row, even for m=2. Consequently:

    A and B in the same star imply d0=d1;
    A and C in the same star imply d0!=d1;
    B and D in the same star imply d0!=d1.                 (1)

These constraints require actual P_bz>0, not merely possible pairings. In particular a star containing A,B,C is impossible. The same holds for A,B,D. This argument uses only the first interior's forced majority/minor rule and a common right incoming special; it does not depend on the length or further palettes.

Because a pure label exists put p=(q-1)t, t>0. Normalize deficits by t for convenience: delta_b=(t-L_b)/t, eps_z=(t-R_z)/t. Their sums are one on each side, all mixed deficits positive, pure deficits zero. Write sigma=2/q. The exact cell identity becomes

    (N_bz-P_bz)/t = sigma-delta_b-eps_z.                   (2)

Every right deficit is <=sigma by the pure row cap. If delta_b+eps_z>sigma then P_bz>0, a compulsory mid pair. If delta_b>=sigma, b is a universal mid partner of all opposite mixed labels, and the opposite side is binary by the preceding theorem. If delta_b>sigma, the opposite side has no pure label (otherwise its pure column imposes delta_b<=sigma).

Let a,b,c,d denote the sums of normalized deficits in A,B,C,D (lower-case b here is a group mass, not a label). Let n0,n1,n2 count all low labels of each special, including pure ones. A low special 0 always maps to a target of group A; its total low mass is t(n0-b-c), whereas the total mid mass of A is (q-1)t a. Similarly for special 1; special 2 is entirely pure. Hence

    (q-1)a+b+c=n0,
    (q-1)b+a+d=n1,
    (q-1)(c+d)=n2.                                        (3)

All four masses sum to one. The equations are exact over the rationals, with no asymptotic approximation.

## 2. Four labels

There must be exactly one label in A, B and C, no D label, and one pure special-2 label. Thus n0=2,n1=1,n2=1. Equation (3) gives a=1/2, b=1/6, c=1/3. The A label has delta=1/2=sigma, so it is in every right mixed star. Some star contains C (positive mid mass); it also contains A, forcing d0!=d1. Some star contains B and A, forcing d0=d1. Contradiction.

This excludes every nonbinary side when q=4. In the all-positive-low regime both sides are binary, and the preceding binary theorem gives m>=4, four distinct boundary ternary vertices, and the arithmetic condition h even or h odd>=3 (q divisible by four already). For p=2h this is exactly p even>=4. Its construction proves sufficiency. If a zero-low label exists, the earlier exact zero-low theorem gives precisely 12 dividing p and the one-inward-pair six-cycle family, and its reflection. These exhaust all strategies, including all mixed; m=1 is excluded unconditionally. This proves the claimed classification.

## 3. Five labels

With q=5 a hypothetical nonbinary side again needs A,B,C and a pure-2 label, plus exactly one extra label. When D is empty the possibilities for that extra label are exhausted by the following table; group masses come from (3).

| Extra label | (n0,n1,n2) | a | b | c |
| --- | --- | --- | --- | --- |
| Pure 2 | (2,1,2) | 1/3 | 1/6 | 1/2 |
| Pure 0, B, or C | (3,1,1) | 2/3 | 1/12 | 1/4 |
| Pure 1 or A | (2,2,1) | 1/3 | 5/12 | 1/4 |

In the second row A is a singleton with delta=2/3>sigma=2/5, hence universal. Its compulsory occurrence with C in some star forces d0!=d1, and its occurrence with B in another forces equality. Impossible.

In the first row C is a singleton with delta=1/2>sigma; in the third row B is a singleton with delta=5/12>sigma. In each case the opposite side has no pure labels and is binary, by the cap and universal-star conclusions of Section 1. Its binary class sizes are 2 and 3, since each size is at least two. The size-two class has total low mass p/(q-2)=4t/3 by the exact binary class identity. Its normalized deficit sum is 2-4/3=2/3, so at least one right mixed label has eps>=1/3. In both table rows there is an A label with delta>=1/6 (A has at most two labels and a=1/3), a B label with delta>=1/6, and a C label with delta>=1/4. All three are compulsory in this same star by (2), because 1/6+1/3=1/2>2/5. This violates (1).

It remains to consider the extra label D, when all A,B,C,D are singletons and the only pure label is the special-2 label. Then n0=n1=2,n2=1, and (3) gives

    c+d=1/4,   a=5/12-c/3,   b=1/3+c/3,

with 0<c<1/4. In particular a,b>1/3. Some right label has eps>=1/5 (the five deficits sum to one), so A,B are compulsory together and d0=d1 by (1). Every right mid column hosting C must then avoid A, and every one hosting D must avoid B. By (2) each column hosting C or D has eps<2/5-1/3=1/15. There can be at most two such small columns: if there were three, the total of five deficits would be strictly less than 3/15+2(2/5)=1, as all are capped at 2/5 by the pure left label. Therefore all columns hosting C,D have combined deficit <2/15, less than c+d=1/4. But their total mid capacity is (q-1)t times their combined deficit, and they must host every C,D mid occurrence, whose total is (q-1)t(c+d). Contradiction.

This exhausts the five-label nonbinary possibilities. Both sides binary would force q even, as would the already classified zero-low regime. Thus q=5 never attains saturation, including all central palettes beyond the earlier minimal-budget boundary.

## 4. Formal evidence and next frontier

[SmallPureSharp59.lean](../sims/SmallPureSharp59.lean), exact Git blob 578439cdd3c377687fe730adcfd3e135edf5f189, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): eleven named kernel PASS declarations, only propext, Classical.choice, Quot.sound or subsets. They verify the unnormalized integer equations for each table row, both-third-arcs inequalities, the binary size-two class deficit, compulsory-star threshold and the small-column capacity contradiction. The group count exhaustion and literal star semantics are analytic, not claimed end-to-end kernel checked. Both q=4 and q=5 conclusions are complete mathematical parameter classifications of saturation within this companion's hypotheses, subject to independent review and scoped novelty checks.

For q>=6 the same support/deficit constraints reduce nonbinary possibilities to four arc groups plus three pure groups. They may allow more labels per group, so the preceding pigeonhole argument does not automatically generalize. The open unrestricted odd-q case is now q>=7 at larger palettes; even q>=6 may have nonbinary short or parity-exception families. Next: solve the rational mass/support feasibility problem for those group counts, and use surviving feasible supports to target stronger path constraints or constructions. No new distinct original-problem count.
