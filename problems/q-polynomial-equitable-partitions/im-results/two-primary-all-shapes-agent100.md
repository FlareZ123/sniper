# Complete exclusion of a separated two-primary component at arbitrary exponents

Agent 100, 15 December 2026. Author-level analytic result for #5561. Independent review and scoped external priority remain open; no original-conjecture count.

## Statements

Let X be a rational-first odd full-Q bicirculant as in the dossier for Liu Conjecture 1.2. If the first-support hypergraph (edges given by nonzero primary coordinates) has any separated component with exactly two distinct odd primaries and at least one other component, then X is Schur closed or admits the equitable grid of the conjecture, **at arbitrary positive prime exponents and all first/later block shapes**.

This closes the complete 2+4 split on six primaries, including repeated primes, axis-present support, and arbitrary nonunit delayed blocks. Together with A14's singleton theorem, A100's three-pair theorem, and A1's axis-free six-primary theorem, the only unresolved disconnected six-primary split is now **axis-present 3+3**. Connected support remains a separate frontier.

The proof also establishes two arbitrary-component-size results. If a separated complementary CRT group D has only mixed nonzero first blocks, then U_C divides A2 for every other separated group C, where U_C=product of p^ceil(e/2) for the primaries of C and A2=lambda_2-lambda_4. Under that same hypothesis on D, the primitive block in C cannot be scalar C2; nor can it be mixed immediate M2 if C has any coordinate-spanned local block with a sheet minimum two. These statements require neither component to be two-primary.

## 1. Exact inputs and notation

Assume a counterexample (neither Schur closure nor grid). Use the pinned analytic inputs from [A14 disconnected-primary gap](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md) (blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964), its isolated-component predecessor (blob 9861875131e7f137b31f539a7ae112038a3682de), and [A100 three-pair components](three-pair-components-agent100.md) (blob 57784a76b4eba67187149b7b603510025564228e). In particular all eigenvalues lambda_i are distinct integers. Local sheet minima add across separated groups. An earliest mixed line at grade i fills by i+2; if some minimal factor upgrades at degree two, the line fills at i+1. A coordinate-spanned local earliest block (pure line or full plane) makes every combined block there coordinate-spanned with integral oriented sheet labels at their additive sheet minima. All primary-axis blocks, at every nonzero primary order, have one of the five types:
    M1, M2, C1, C2, P_s(1,2),
where Mi is mixed immediate at grade i, Ci is full scalar at grade i, and P_s denotes an oriented pure first with the other sheet reaching grade two. Every sheet reaches every primary-axis frequency by degree two.

For P=p^e, switching p-coordinate zero to exact order p at a fixed complementary frequency gives trace congruence modulo P and unordered pair congruence modulo M_p=p^ceil(e/2). Consecutive shifted matches (a,b)~(c,d), (b,c)~(d,e) imply a=c, b=d in the residue ring. At a coordinate-spanned complementary local background the individual oriented diagonal differences are divisible by P. At an arbitrary p-coordinate switch the unordered eigenpair, and integral oriented diagonals when both endpoints diagonal, agree modulo p. Retaining a primitive frequency on all h primaries of C while changing a zero complementary frequency to any other gives trace difference at most 2^h Q_D, where Q_D is the complementary order, and integral single-diagonal difference at most 2^(h-1) Q_D. These are exact Fourier bounds from A14 and A1.

We additionally use [shallow-unit components](shallow-unit-component-agent100.md) (blob 8f3f2ae11c61074c0b33c62412988be014be5157) and [two-primary mixed-first components](two-primary-mixed-components-agent100.md) (blob 173f78f13ecaf9cb4b6b3b32034b021be449d986), canonical main commit c018b51c4d7b4b8bab5b0cc4d8162cf94beb3044. The former excludes any separated CRT group whose unit-bearing local blocks all have types M1/M2/C2, arbitrary complementary group and nonunit shapes. The latter excludes every separated two-primary group with only mixed nonzero first blocks, and excludes primitive local first support of any shape in every separated component. Its final two-arm residue argument was formalized in [TwoPrimaryMixed100.lean](../sims/TwoPrimaryMixed100.lean) (blob 01db6253e270dcd55ea949daaac5da3acd3a4029).

Two different components containing coordinate-spanned nonzero firsts are impossible by A100's full-power A1/trace-energy theorem. Thus in a surviving split with C a two-primary component, C must contain a coordinate-spanned first and every first in its complement D is mixed. There is no primitive local first in C. By separate unit cover on each sheet, a primitive C frequency reaches both sheets by grade two. Hence its earliest block is either scalar C2 or mixed immediate M2. A mixed earliest line at any unit-bearing target is immediate: some first factor in a minimal word is unit-bearing and upgrades at degree two by A14. A pure/full factor would have supplied a pure vector, contradicting the earliest mixed line.

## 2. Unit-bearing prefix witnesses

The following works on either sheet of any separated group. Let x be a local frequency with a unit in primary q and let its sheet minimum be l. In a shortest sheet word for x some first factor has unit q; place it first. Independently adjust the q-coordinate of each factor within its Galois orbit (keeping all other coordinates unchanged) so every nonempty prefix remains unit q. At each step a nonunit preserves the current unit, and a unit can avoid the one cancelling residue modulo the odd prime. The adjusted final target has the same order tuple as x and hence the same sheet minimum l. Every prefix of length j has exact sheet minimum j, otherwise shortening it shortens the final word.

If a prefix at grade j is mixed earliest, both its sheet minima are j and all its own shortest prefixes (on the adjusted word) must be mixed earliest: replacing a prefix by a pure vector from a pure/full earliest block would yield a pure vector at the final mixed earliest line. Equivalently a shorter sheet prefix is impossible on either sheet. Every such mixed prefix is immediate because it is unit-bearing. In particular any unit-bearing mixed minimum >=2 supplies an M2 witness, and any unit-bearing sheet minimum >=3 supplies either an M2 witness or a coordinate-spanned block with a sheet minimum three (take the unit-bearing prefix of length three; if mixed, its length-two prefix is M2).

## 3. Half-primary A2 divisor supplied by an all-mixed-first complement (arbitrary C)

Assume every nonzero local first block in D is mixed, with no restriction on exponents or on later blocks. Then both sheet minima coincide everywhere in D, since every nonzero first monomial projects simultaneously on both sheets. Thus its unit-bearing types are Mj or Cj, and scalar first C1 is impossible. Separation supplies M1. The shallow-unit theorem forces some unit-bearing minimum at least three. In particular a local minimum three exists. If D has no M2 witness, the unit-bearing prefix argument at that high target gives C2 and C3 (a mixed length-two or mixed length-three prefix would give M2).

Fix primary P=p^e in C and let u be its order-p axis frequency. We prove M_p|A2, where A2=lambda_2-lambda_4.

### D has M2

Use D M1 and M2 backgrounds (available at nonzero D frequencies). 
- If u is M1 or pure P_s(1,2), the D M2 pair (2,3) changes to (3,4), giving full-P divisibility of A2 by trace.
- If u is M2, D M1 and M2 give (1,2)~(3,4) and (2,3)~(4,5) modulo M_p. Shifted overlap gives M_p|A2.
- If u is C2, D M2 changes to scalar C4, so root matching gives M_p|A2.
- If u is C1, D M2 changes to scalar C3, giving full-P divisibility of lambda_2-lambda_3 by trace. Choose any D block with minimum three (whether mixed immediate, mixed delayed, or scalar). Adding C1 makes scalar C4, so root matching modulo M_p gives lambda_3 congruent lambda_4. Together these give M_p|A2.

### D has no M2

The preceding prefix argument gives C2 and C3. If u has both sheet minima one (M1 or C1), these scalar backgrounds shift respectively 2->3 and 3->4, so oriented full-P diagonal differences give P|lambda_2-lambda_3 and P|lambda_3-lambda_4. If u has a sheet minimum two (M2, C2, P_s), the C2 background on that sheet shifts 2->4, giving P|A2. This exhausts the five types.

Consequently
    U_C | A2,    U_C = product_(p in C) p^ceil(e/2).
No assumption on C local firsts or primitive shape was used.

## 4. Full-outside strengthening and primitive scalar obstruction

Write h for the number of primaries of C. At each primary P in D its order-p axis is M1, M2, or C2, since D has only mixed firsts and all sheet minima equal. The previous section gives U_C|A2.

If C has primitive M2 and **any coordinate-spanned block with a sheet minimum two**, every outside P divides A2. For outside M1 compare the primitive M2 trace with its M3 product (grades (2,3)->(3,4)); for outside M2/C2 compare the coordinate-spanned sheet of minimum two with its shifted minimum four, using full-P oriented divisibility. Therefore U_C Q_D | A2. Retaining C primitive and adding D M1 gives 0<|A2|<=2^h Q_D, contradicting U_C>=3^h>2^h. Thus primitive M2 forbids all local coordinate-spanned sheet minima two.

If C has primitive C2, suppose C has either an M2 anywhere or a coordinate-spanned block with a sheet minimum three. At every outside M2/C2 axis the primitive C2 scalar background shifts 2->4, giving P|A2. At an outside M1 axis use C's M2 if available (trace shift A2); otherwise use the primitive C2 and the coordinate-spanned sheet of minimum three, shifting 2->3 and 3->4 to obtain the two full-P adjacent differences. Again U_C Q_D|A2. Adding D's low-grade seed M2 or C2 to primitive C2 gives scalar C4. The Fourier bound now gives 0<2|A2|<=2^h Q_D, a contradiction.

We are left, in the primitive C2 case, with no M2 and no coordinate-spanned sheet minimum three in C. Section 2 then forces all unit-bearing sheet minima <=2. The only possible unit-bearing shapes are M1, C1, P_s(1,2), C2. A pure earliest block is diagonal with unequal sheet minima, and the same-minimum block is mixed or scalar; there are no delayed unit-bearing mixed blocks.

The unit-bearing local domain is connected under single-coordinate changes (preserve a unit anchor, transfer it by inserting another unit before deleting it). A unit-bearing first occurs by separation; primitive C2 also occurs. Therefore some primary r admits a one-coordinate transition between a first shape M1/C1/P_s and C2, with both endpoints unit-bearing. Write f_i=lambda_i mod r. The local pair congruence gives f1=f2. At any D block of common minimum t, its product with C2 is scalar grade t+2; its product with the first shape contains grade t+1 (the other grade is t+1 or t+2; M1 makes a mixed product immediate, and pure/full firsts yield diagonal products). Pair congruence gives f_(t+1)=f_(t+2) for every t=1,...,J where J is the largest D minimum. Every such t exists by shortest-word prefixes. Hence f1,...,f_(J+2) all coincide.

Every global block on the r-unit slab is now within this collapsed range: C's unit-bearing sheet minima are <=2, all its mixed firsts are immediate, and coordinate-spanned factors give additive diagonal labels. The trace digit lemma forces exact trace constancy on the slab. This is impossible because an r-unit first in C exists and adding D M1 shifts its trace: C1 goes 2lambda_1->2lambda_2; M1/P_s goes lambda_1+lambda_2->lambda_2+lambda_3. Thus primitive C2 is impossible for arbitrary C whenever D has only mixed firsts.

## 5. Primitive M2 with a two-primary coordinate-spanned C: translation invariance

Now C consists of exactly p^a q^b. Its primitive block must be M2 by section 4. The same section shows no coordinate-spanned local block has either sheet minimum two. In particular the axis types P_s and C2 are excluded at every nonzero order in C. Axis C1 is not yet excluded.

No coordinate-spanned first can have a unit coordinate. Indeed such a first h projects purely on some sheet (if full, choose either pure projection). It cannot be primitive, so its unit coordinate is in exactly one of p,q. On that same sheet choose a first orbit with unit at the other primary. Choose representatives to have primitive sum, possible independently in the odd CRT factors (in fact neither orbit is primitive). Their product supplies a nonzero pure vector in W2 at the primitive tuple, contradicting its mixed earliest line. Thus every unit-bearing first is M1, and all coordinate-spanned firsts lie in the all-nonunit subgroup.

Let H be the additive subgroup generated by all coordinate-spanned first frequencies in C. It lies in the all-nonunit subgroup. If g is one such first and h is any unit-bearing first M1, then h+g is still unit-bearing. A pure first projection at g times the mixed first at h yields a pure vector in W2 at h+g. If there is no first support there, its earliest block is coordinate-spanned with a sheet minimum two, forbidden. If there is first support, it must be mixed M1 by the preceding paragraph. Therefore h+g is again M1. Since -g is also a coordinate-spanned first, iteration yields
    h+u is M1 for every unit-bearing first h and every u in H.          (5.1)

Any shortest sheet word for a unit-bearing local target has a unit-bearing first factor. If another factor is coordinate-spanned, absorb that frequency into the unit-bearing first by (5.1); the replacement still projects on the chosen sheet and shortens the word. Hence all factors of any such shortest word are mixed, so the two sheet minima coincide at every unit-bearing target. Moreover the common minimum is invariant under translation by H: absorb an arbitrary u in H into the unit-bearing first factor of a shortest word to get the upper bound, and use -u for the reverse bound. Both targets remain unit-bearing since H is all-nonunit. This argument does not assert equal sheet minima at nonunit targets.

As in the mixed-first theorem, both sheet minima at any unit-bearing C frequency are <=3 (take a unit-covering first on the chosen sheet with the desired unit coordinate, then a primary-axis correction reached in <=2). The possible unit-bearing shapes are precisely among M1, M2, M3, C3, since all firsts there are mixed and no coordinate-spanned grade-two sheet exists. If there is no grade-three unit-bearing shape, the shallow-unit theorem applies. Thus a high unit-bearing shape exists. The p-unit and q-unit arms each contain M1 and meet at the primitive M2.

## 6. The outside blocks are all mixed

This is exactly the primitive M2 / higher-unit-bearing-minimum comparison of [two-primary mixed-first components, section 5](two-primary-mixed-components-agent100.md). Its proof uses only the unit-bearing C shapes and the two-arm transitions, not the shape of any nonunit first. For completeness: if r is either prime of C, an M1-to-primitive-M2 comparison on the opposite unit arm gives f1=f3, and adding D mixed minima i=1,...,K gives f_(i+1)=f_(i+3), alternating through K+3. Here f_i=lambda_i mod r and K is the largest mixed D minimum, at least one. A diagonal D sheet at minimum t gives f_(t+1)=f_(t+2); the earliest such t is <=K+1, so if any diagonal exists all residues through max(K+3,J+2) coincide (J is the largest D sheet minimum). Prefixes supply diagonal witnesses for t>K.

If some M3 occurs on an arm, compare it with primitive M2 for that arm's changed prime r, at D mixed maximum K, extending collapse to K+4. If J>K, comparison at the diagonal maximum sheet J also extends to J+3. If there are only scalar C3 high shapes, choose a C3 arm; the initial collapse covers all mixed-D products and the J+3 extension at diagonal maximum covers the rest. In all cases a high arm gives complete residue collapse on the entire r-unit slab, contradiction by the digit lemma and the change from an r-unit M1 to its product with D M1. Thus D has only mixed earliest blocks at all nonzero local frequencies.

## 7. Final two-arm contradiction, including nonunit scalar axes

The residue argument is the abstract theorem two_arm_exclusion in the pinned [TwoPrimaryMixed100.lean](../sims/TwoPrimaryMixed100.lean), already locally checked. Its premises: both C unit arms contain M1 and the common primitive M2; their other shapes may be M3 or C3. For each prime r, at fixed unit in the other coordinate, comparing every type on the opposite arm with primitive M2 and any mixed D minimum i (or D=0) gives the pair congruences. No slab can have constant unordered residue pair, since that would give constant trace residues and violate the trace digit lemma. The only remaining premise is that a scalar C3 on either unit arm, after zeroing its unit coordinate and adding D M1, must compare to one of mixed grade pairs (1,2), (2,3), (3,4) modulo that arm's unit prime.

To establish that premise here, let c=(x,y) be C3 with q-coordinate y unit, p-coordinate x nonunit. Zeroing y gives the p-axis (x,0). At nonzero x its shape is M1, M2, or C1 by section 5; if x=0 it is the zero frequency. Crucially, C1 is impossible: the axis frequency (x,0) would be a coordinate-spanned first, hence in H, and translation invariance of the unit-bearing minimum would give
    3 = l(c) = l(c-(x,0)) = l(0,y) <= 2,
contradiction. Thus the dropped axis is zero/M1/M2. Its product with D M1 gives exactly (1,2), (2,3), or (3,4); the C3 product is scalar grade four. The symmetric argument holds for a p-unit C3. This verifies the last premise.

For clarity, the abstract contradiction is as follows. Modulo p the M1-to-M2 comparison on the q-unit arm makes all consecutive pairs through grades K+3 equal as unordered multisets to (f1,f2); M3 on that same arm extends through K+4. If C3 occurs on the q-unit arm, its comparison at D M1 makes that pair scalar. To avoid a constant p-unit slab, M3 must then occur on the p-unit arm, extending the q-modulus consecutive-pair chain through K+4. That q-pair must be nonscalar or the q-unit slab is constant. But the axis-drop comparison just proved matches a nonscalar consecutive pair with scalar grade four, impossible. Hence no C3 on either arm. With only M1/M2/M3, the existence of an M3 on either arm extends the corresponding modulus's chain enough to make its entire unit slab constant (and without M3 the shorter chain already suffices). Contradiction.

This completes the full two-primary-component theorem. There are no assumptions on whether the first support contains primary axes, on the number or magnitude of repeated exponents, or on first-block shapes at all-nonunit frequencies.

## 8. Formal verification and frontier

[TwoPrimaryAllShapes100.lean](../sims/TwoPrimaryAllShapes100.lean) checks the finite root/trace residue case analysis establishing the new half-primary A2 bridge, the full-outside bridge, the translation invariance/axis-drop inference, and the finite short-gap contradiction. The complete last-arm contradiction is checked in the prior pinned TwoPrimaryMixed100.lean. These are exact abstract Lean certificates, not a complete formalization of graph/Fourier premises, unit-orbit prefix construction, or the cited analytic results. Strict local checks and push-triggered CI evidence are recorded in the dossier; independent mathematical review and scoped external priority remain open.

For six distinct odd primaries, all disconnected splits except 3+3 are now excluded at author level (singleton by A14, 2+2+2 by A100, 2+4 here). The axis-free 3+3 case is already excluded by A1, leaving axis-present 3+3. Any such surviving component must lack primitive first support. If one component has coordinate-spanned firsts, the other has all mixed firsts; the former's primitive block cannot be C2, nor M2 with a local coordinate-spanned sheet minimum two, and it has at least two repeated primaries lacking a joint first cover. No original-conjecture resolution or count is claimed.
