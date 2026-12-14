# Scalar C3: two unaligned templates and a foreign-content bound

Agent 8, 14 December 2026, issue #4375. New author-level analytic/combinatorial companion to `scalar-c3-common-disjoint-agent8.md`. The Fourier and grid bridges remain inherited author-level dependencies. No complete original solution, external-priority clearance, or independent persistent-identity review is claimed.

## Setting and statements

Use the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting with five distinct primary primes and arbitrary positive exponents. The primitive block is scalar C3. Write

    E=lambda_1, A=lambda_2, B=lambda_3, C=lambda_4, Delta=A-B!=0.

Assume **every minimum first-unit cover on either sheet has private-set sizes (1,2,2)**. Thus the two-singleton-private branches are not included here. The cover combinatorics in the preceding note says that on each sheet s all first unit masks have size at most two, and its pair masks form a graph G_s with a unique isolated primary p_s. The other four primaries admit a perfect matching; together with the first singleton mask {p_s} it is a disjoint minimum cover. Other singleton masks and empty masks are allowed.

The preceding common-cover theorem excludes a common disjoint cover on the sheets. We prove the following further restrictions on the remaining unequal-cover sector.

1. If p_0=p_1, the ordered pair of pair-mask graphs, after relabelling and possibly swapping sheets, is contained in one of **two maximal templates**: a triangle with a pendant edge on one sheet, and K4 minus one edge on the other. The missing edge is either the pendant edge or the other edge of the first graph's unique perfect matching.
2. No primary satisfies A30's late-collision first-support saturation condition. An early-separated primary, meaning E differs modulo that prime from both A and B, must have all nonzero axes first-absent. Every first orbit unit at such a primary is genuinely mixed and therefore occurs on both sheets.
3. If a pair mask Q={q,a} is shared by the sheets, belongs to a perfect matching on at least one sheet, and

       A=B != C (mod q),

   let m be the signed integer obtained from Delta by removing all q- and a-primary powers. Then

       0<|m|<=8.

   This is a foreign-modulus bound: m is coprime to the entire free-coordinate group on the Q-complement slab.
4. If p_0=p_1=p and a nonisolated primary is early-separated, then p is one of 3,5,7 and v_p(Delta)=1. At most one of the four nonisolated primaries can be early-separated. If p_0!=p_1, **no primary is early-separated**; every primary merges E with A or B.
5. In either unequal-cover case there is a pure grade-two occurrence on sheet s in its p_s-coatom. The pure occurrences on the two sheets need not have the same frequency rank, so this statement does not assert a scalar A block.
6. Every A-containing block on an isolated-primary coatom is diagonal. If that isolated primary p separates C from B, the entire coatom is diagonal and the p-free part of Delta has absolute value at most eight. For different isolated primaries, if both separate C then Delta=+/-p_0*p_1 with both primaries in {3,5,7}. In the common-isolated case, a nonisolated early-separated primary forces the isolated p to merge A,B,C; the matching partner a of its shared edge {q,a} also divides Delta.

These are restrictions on the remaining branch, not an exclusion of all unequal covers. In particular no numerical upper bound on an isolated prime is asserted when the early-separated hypothesis in item 4 is absent.

## 1. Two maximal templates when the isolated primary agrees

Remove the common isolated primary p. A graph on the other four labelled vertices has three possible perfect matchings. The sets of perfect matchings admitted by G_0 and G_1 are nonempty and disjoint, or the preceding theorem applies.

Enlarge the two edge sets, if necessary, while keeping their matching sets disjoint. At a maximal pair, each of the three possible matchings is complete in exactly one graph. Indeed, if a matching is incomplete in both graphs, add a missing edge to one graph: this cannot create a common matching, since each K4 edge belongs to exactly one of its three perfect matchings. In the graph where that matching is incomplete, exactly one of its two edges is present at maximality. Thus the three complete matchings are distributed 1+2 between the graphs.

The graph with one complete matching has four edges: both edges of that matching and one edge from each of the other two. Its two missing edges belong to different perfect matchings and therefore meet. This is a triangle with a pendant edge, with a unique perfect matching. The other graph has five edges, hence is K4 minus one edge; the missing edge belongs to the first graph's unique matching. There are exactly two possibilities up to automorphisms of the triangle with pendant edge: delete its pendant edge, or delete its opposite matching edge.

For concrete labels a,b,c,d, both templates use

    G_0 = {ab,bc,bd,cd},

whose pendant edge is ab and whose unique perfect matching is {ab,cd}. The two choices are

    Type I:  G_1 = {ac,ad,bc,bd,cd} = K4 minus ab;
    Type II: G_1 = {ab,ac,ad,bc,bd} = K4 minus cd.

The actual graphs are subgraphs of a template and must still each admit a perfect matching. Adding edges here is only a combinatorial classification device; it is not an assertion that the added first orbits exist.

There are 37 labelled graphs on four vertices with a perfect matching and 648 ordered pairs with nonempty disjoint matching sets. Exactly 48 such ordered pairs are maximal, split into the two relabelling/sheet-swap orbits just described. The companion checker verifies these finite counts and that every one of the 648 pairs embeds into a template.

## 2. First-support saturation is impossible in this sector

Fix a disjoint cover {p},Q,R on one sheet. For any primary q, there is a pair among Q,R not containing q. If q=p, choose either pair; otherwise choose the opposite pair. A30's same-sheet saturation theorem, if its late-collision hypothesis held at q, would let us change the q-coordinate of that pair's first witness to a unit while preserving its first projection on the sheet. The endpoint remains nonzero because the two original pair coordinates stay unit. This creates a first unit mask of size three, contradicting the all-disjoint sector's mask classification.

Now suppose q is early-separated. A30's axis dichotomy says either all nonzero q-axes are M1=(1,2), or all are first-absent, of type C2 or M2. In the M1 alternative b_q=2, so the late-collision saturation hypothesis is exactly E different from A and B. That alternative has just been excluded. Hence all nonzero q-axes are first-absent and the same theorem gives

    A=B != E=C (mod q).

Every first orbit unit at q is genuinely mixed. For if it contained a pure vector on sheet s, then two members of that same orbit could sum to **every** nonzero q-axis: independently cancel all complementary coordinates and choose two q-units with the required sum. Their product puts the pure sheet-s vector in W2 at every nonzero q-axis. Both sheet projections occur by grade two on every axis, by the standing axis bound. First absence would therefore make every such axis full at grade two, hence scalar C2 with Hermitian block A I.

All nonzero q-axis diagonals would then agree, and the zero-axis diagonals agree by regularity. A30 Section 2's projected-count criterion says that equality of the two diagonals at every q-axis gives the equitable CRT q-factor grid. This is the **whole-axis** conclusion; we do not infer a grid from a single C2 block. Thus a pure first vector is impossible. A scalar first block contains pure vectors and is also impossible. The remaining first blocks are genuinely mixed and have both sheet projections.

It follows in particular that every first pair mask containing an early-separated primary is shared by the sheets. An isolated primary on just one sheet cannot be early-separated: a perfect matching on the other sheet has an incident pair, which would then have to exist on both sheets.

## 3. Shared pair slabs and the foreign-content bound

Let Q={q,a} satisfy item 3. A shared pair cannot contain either isolated primary p_0 or p_1. Let L_Q be the entire slab where the three complementary primaries are unit and q,a are arbitrary.

On either sheet, a first witness with mask Q completes any point of L_Q to a primitive point, and can be subtracted from any point to leave a primitive point. The first operation excludes a grade-one projection; the second, multiplied into the pure primitive grade-three vector, gives purity by grade four. Thus every label on L_Q is among A,B,C. Because Q belongs to a perfect matching on one sheet, its complementary pair R and that sheet's singleton {p_s} give a two-factor word at L_Q. Consequently A occurs somewhere on L_Q. At the primitive endpoint the pair is BB.

By contrast, the whole a-coatom has no grade-two projection on either sheet. On sheet s its four unit coordinates include p_s and three other primaries. Any first mask containing p_s is the singleton {p_s}; two first masks containing p_s can therefore cover at most p_s plus two other primaries. A two-factor first word cannot reach that coatom. The standard coatom pure-grade-four bound remains valid, so its labels are B or C, with no A.

On a q-fiber of L_Q, the congruence partition A=B != C fixes the multiplicity of C in the unordered eigenpair. Its trace differences are integer multiples of Delta. At a fiber through an A-occurrence, changing q to a unit lands in the a-coatom, where A is absent. The trace cannot be constant along this fiber: with a fixed number of C entries, distinct remaining pairs differ in trace by Delta or 2 Delta. Thus the trace on L_Q has a genuinely nonconstant q-direction.

The three-anchor inverse Fourier coefficients are integers of absolute value at most eight. Subtract the q-independent trace baseline. Since all resulting trace values are multiples of Delta, their coefficients at nonzero spatial q-coordinate are divisible by m, the part of Delta coprime to q a. Here m is coprime to the **entire** free group, so the inverse group-order denominator is invertible modulo |m|. At least one such coefficient is nonzero, by the preceding q-direction nonconstancy. Its absolute value is at most eight, proving

    0<|m|<=8.

No modulus sharing a prime with the free group has been cancelled. The proof uses all q- and a-ranks and imposes no exponent cutoff.

## 4. Consequences for early-separated primaries

Every isolated primary p_s is singleton-private in a minimum cover. Its coatom contains A, and comparison to primitive BB gives p_s dividing Delta.

Suppose first that p_0=p_1=p and q!=p is early-separated. Choose a perfect matching on either sheet and its edge Q={q,a} through q. Section 2 makes Q shared; A30 gives A=B != C modulo q. The foreign-content bound applies. Since p is outside Q, its whole prime power in Delta divides m, so

    p^(v_p(Delta)) <= |m| <= 8.

For an odd prime this forces p in {3,5,7} and v_p(Delta)=1. Any other distinct primary outside Q dividing Delta would also divide m; its product with p is at least 15, impossible. This is a useful additional restriction on residue profiles.

There is an exclusive pair edge on each sheet. Otherwise one graph's every edge would be in the other, and any perfect matching in the first would be common. The two exclusive edges are distinct, so together they touch at least three of the four nonisolated primaries. Every touched primary is not early-separated, by Section 2. Thus at most one nonisolated primary can be early-separated.

Now suppose p_0!=p_1. Neither isolated primary can be early-separated, by the last paragraph of Section 2. If a third primary q were early-separated, choose a perfect matching on either sheet and its edge Q={q,a}. It is shared, so both p_0,p_1 lie outside Q. Both divide Delta; hence their product, at least 15, divides the integer m of Section 3, contradicting |m|<=8. Therefore no primary is early-separated.

## 5. Pure grade-two coatom occurrences

Fix a perfect matching Q,R on sheet s. If p_0=p_1, at least one of its edges is absent on the opposite sheet, since a common matching would give an excluded common cover. If p_0!=p_1, its edge through the other sheet's isolated primary is absent on that other sheet. In either case choose an exclusive matching edge, say Q.

Every first vector at a frequency with that unit mask is pure on sheet s: a genuinely mixed vector or a scalar block would supply first projection on the opposite sheet and make the mask shared. Multiply this pure first factor by a sheet-s first factor with the complementary matching edge R. Independent CRT choices give a frequency unit at all four primaries other than p_s, and nonunit at p_s. The product is pure and belongs to W2. There is no first projection on a coatom in C3, so its sheet-s pure grade is exactly two.

This gives pure A occurrences separately on the two designated coatom slabs. If the isolated primary agrees, the two occurrences may still lie at different p-ranks; no unsupported alignment or scalar-A conclusion is used.

## 6. Diagonal grade-two coatoms and a sharper eight bound

In fact every A-containing block on an isolated-primary coatom is diagonal. If the isolated primary agrees on the sheets, any two-factor first word reaching its four complementary unit coordinates must use the two edges of a perfect matching. A p-unit factor would be a singleton mask, and with one other mask cannot cover four complementary coordinates. Without p, the only way two masks of size at most two cover all four complementary coordinates is a perfect matching. One of its edges is exclusive, so its monomial is pure. Thus W2 at the coatom is spanned by pure vectors. If nonzero, its A-eigenspace is either a pure line or the full plane. In either case the Hermitian block is diagonal.

If the isolated primaries differ, the opposite sheet has no grade-two projection on the given coatom, by the nonisolated-coatom covering argument of Section 3. Consequently its A-eigenspace, when present, is automatically the pure line on the sheet owning the isolated primary. This proves the assertion in both cases.

Suppose the isolated prime p separates C from B. Every coatom block is then AA, AB or BB by p-congruence with primitive BB. The preceding argument makes the entire slab diagonal. On the sheet with the A-occurrence, the individual diagonal transform takes values A or B and is nonconstant. Its four-anchor inverse coefficients are integers with absolute value at most eight. Divisibility by the p-free part of Delta is legitimate, because that integer is coprime to the free p-group. A nonzero nonconstant coefficient therefore proves

    |Delta / p^(v_p(Delta))| <= 8.

With different isolated primaries p_0,p_1, each divides Delta. If p_s separates C, the other isolated primary and its whole power in Delta divide the bounded p_s-free part. Hence that other prime belongs to {3,5,7} and has valuation one in Delta. If both separate C, both valuations are one and no further factor of magnitude at least two is possible: the larger of the two primes is at least five, and 2*5>8. Thus Delta=+/-p_0*p_1.

Finally assume a common isolated prime p and a shared matching edge Q={q,a} with A=B != C modulo q. The entire q-coatom has no grade-two projection and, by q-congruence with primitive BB, cannot contain C. It is therefore scalar BB. Lift the a-coordinate of an A-occurrence in L_Q to a unit. The endpoint is in that q-coatom, so reduction along a forces a dividing Delta.

If p also separated C, its binary bound would make the p-free part of Delta at most eight, although the two distinct primes q,a divide that part and have product at least fifteen. Contradiction. Thus p merges A,B,C. In particular any nonisolated early-separated q in Section 4 forces this extra merger, and its matching partner also divides Delta. The numerical bound on p remains conditional on that q, as stated there.

## Inputs and exact verification scope

* `scalar-c3-common-disjoint-agent8.md`: the present Agent 8 common-cover exclusion and all-disjoint mask classification; this companion is part of the same author-level research run, not an independent review of it.
* A30 `early-separated-primary-agent30.md`, exact Git blob `9e34a4b88d42615be57590a29fd05458f2893444`: late-collision same-sheet saturation, early-separated axis dichotomy, arbitrary-axis projection bound, and the whole-axis equal-diagonal projected-count criterion in Sections 1–3.
* A30 `multiunit-fourier-digits-agent30.md`, exact Git blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`: integer three-anchor digits, bound eight, and coprime-modulus transport.
* A17 `coatom-clusters-agent17.md`, exact Git blob `f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1`: singleton-private A occurrence and primary divisibility of A-B; the companion's cover argument makes its particular use explicit.

`scalar_c3_unaligned_gates_agent8.py` checks the two maximal templates, all 648 matching-disjoint graph pairs, the exclusive-edge incidence bound, the first-two-mask coatom obstruction, and the elementary odd-prime-power bound. These finite checks support the stated discrete bridges. They do not formalize the analytic Fourier or graph-to-grid arguments and are not an end-to-end Lean certificate.
