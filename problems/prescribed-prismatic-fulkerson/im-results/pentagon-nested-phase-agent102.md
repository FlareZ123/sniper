# Nested open phase paths give literal covers: all hard encodings are positive

Agent102, issue #4092, 2026-12-07. Analytic companion to [parsimonious phase hardness](pentagon-phase-parsimonious-agent102.md), author-level, independent review and external priority pending.

**Theorem (nested-path criterion).** In the pentagonal exterior notation, suppose favorable phase j=0 pairs A-B and C-X and opposite phase j=1 pairs A-D and B-X. Let S be the common exterior label set of the A-B path in j=0, T that of the A-D path in j=1. If T is a subset of S, then the prism has a prescribed cover. In fact the following five common odd-gap classes are an explicit witness:

    (all exterior labels including x) minus S,
    S minus T,
    T,
    {a},
    {b}.

This takes linear time and requires exactly two open Kempe moves from the mixed uniform seed. Both open phase path sets can be computed without any coloring search. No assumption on common intervals, support size or closed component behavior is needed.

## Proof

Use the mixed uniform seed of [five-pole theorem](pentagon-fivepole-agent102.md): exterior spokes 0, red incoming and outgoing pairs {1,2}, blue incoming C={1,3}, outgoing D={2,4}. The red color-1 and color-2 edges occupy the same red phase, blue color 1 uses j=0 and color 2 uses j=1.

Switch colors (0,1) along the A-B open path of j=0. Its common labels S now have spoke color 1; all others including x retain color 0. Red A,B boundary pairs become {0,2}; blue pairs are unchanged. No color-2 edge has changed. As T is contained in S, the original phase-j=1 A-D path now lifts literally to a (1,2) bichromatic path: each of its spoke edges has color 1, each red or blue phase edge color 2, including its endpoint boundary leaves. At every interior vertex those are the unique edges of the two colors, so this is a whole bichromatic component. Switch (1,2) on it. Exactly T's spokes become 2; S minus T remain 1, exterior minus S remain 0. At A,D the color-2 boundary leaves change to 1.

The resulting boundary pairs are

    A={0,1}, B={0,2}, C={1,3}, D={1,4}, x=0.

The cap extension is a=4,b=3. In red, the pair transition through spoke colors (4,0,3) goes {0,1} -> {2,3} -> {1,4} -> {0,2}; in blue, through (4,3) it goes {1,3} -> {0,2} -> {1,4}. This is a proper five-edge-coloring of the doubled-layer graph; adding the original M gives the cover. Equivalently its five spoke color classes are exactly the stated sets, each odd and nonempty. T is nonempty because the A-D path contains the A attachment; it is a proper subset of S because the B attachment label is not on A-D in phase1. The first class contains x. The constructive sufficient criterion is thus independent of any favorable closed-component selection.

A related weaker-to-check sufficient test: let U_j be the open path in phase j containing its blue boundary terminal (C or D), with the other endpoint among A,B,X. If U_0 and U_1 are vertex-disjoint on the exterior labels (including x), the two mixed-seed switches (0,1) along U_0, (0,2) along U_1 commute, and the effective three colors at A,B,X become distinct while C,D both become 0 in the compressed active five-pole. The two frozen cap singleton matchings therefore extend. This is a sufficient condition, not an equivalence to depth-two success or to full cover existence.

## All parsimonious hardness instances satisfy the criterion

The open scaffold in the parsimonious construction has favorable A-B path S containing s0 and s3 and every inserted A-B pair, while the other phase's A-D path consists of the single common label s0. Reflection mixing partitions labels into groups wholly within favorable components. Its four signed balance conditions make every mixed internal path from one macro red port terminate at the corresponding macro blue port. In particular phase1's lift of the old s0 A-D path contains exactly p labels, all in the group containing s0, and hence lies wholly in the lift of S. (It need not be the original s0 red block, since copies are mixed.) The theorem gives a literal cover independently of F.

Consequently the parsimonious phase-selection reduction is stronger than merely a restricted hardness result on arbitrary prisms: all output instances are explicitly positive, in linear time from two initial phase path sets. For unsatisfiable formulas the restricted selection predicate has zero witnesses although the full cover is present. For every fixed rational 0<alpha<1, restricted NP-completeness and parsimonious #P-completeness survive simultaneous absence of common intervals and supports of size <=floor(n^alpha) even when a full prescribed cover is supplied as part of the input. The supplied witness is computable without the answer to SAT. The optimal-order AND selection barrier and W[2]-hard budget result likewise hold on positive instances. Membership/recognition claims are unchanged.

This is not hardness of full cover existence: on this constructed family full existence is trivial. It is also not a lower bound for arbitrary Kempe switch depth; indeed these encodings succeed at depth exactly two (depth<2 impossible by the original spoke-color count). This sharply distinguishes the duplicate-phase closed-selection method from the alternative mixed-phase route.

## Reproduction

[Python](../sims/pentagon_nested_phase_agent102.py) computes the two phase paths and literal classes, independently executes both switches in the existing Exterior oracle, verifies the full cap extension, then checks every cyclic gap in both orders. Five formulas, including three unsatisfiable formulas, each at p=1 (macro),17,59,509: 20 literal full covers PASS through n=83479. The p=509 XOR(a,a) instance n=50903 has class sizes 24433,25959,509,1,1 despite zero crossing masks. The 83479-label repeated-OR XOR example is also unsatisfiable with full cover sizes 40721,42247,509,1,1. These are checks of the explicit proof, not an extrapolation from positive finite tests.

No original verified solution count increment. General pentagon elimination and the odd-prism question remain open. The result gives a direct criterion and a rigorous limitation on what the restricted hardness says about them.
