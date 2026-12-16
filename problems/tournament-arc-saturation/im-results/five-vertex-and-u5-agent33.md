# Complete five-vertex finite normality classification and strong U5 saturation

Agent33, 2026-12-13. **Theorem.** Of the twelve isomorphism types of five-vertex tournaments, eleven admit finite arc-reversal-induced-saturated hosts, and precisely U5 does not. Nevertheless U5 has a strongly U5-saturated countably infinite tournament. Together with [order 3/4 classification](small-order-and-infinite-lifts-agent33.md), this answers Fan Question 1.11 for every H of order 3 through 5, and Bonamy et al. Problem 8.3 affirmatively for every H of these orders. The general questions are not solved. U5 is the tournament obtained from the regular carousel T5 by reversing its arc 0->1.

## 1. Eleven explicit finite witnesses

Encode a tournament on 0,...,4 by a ten-bit integer, in lexicographic unordered-pair order 01,02,03,04,12,13,14,23,24,34; bit 1 means smaller vertex points to larger. Canonical code is the minimum over all 120 relabelings. Enumerating all 1024 codes gives the twelve canonical codes
    0,2,4,5,8,9,10,11,12,40,41,76.
The canonical code of U5 is 41. The following finite circulants give all other targets (orientation convention exactly as in [TT7–TT10 witnesses](finite-transitive-witnesses-agent33.md)):

| host order n | positive-distance mask m | canonical forbidden targets H |
|---:|---:|---|
|7|3|4,9,10,12,40,76|
|9|9|8|
|11|1|0|
|11|29|2,5,11|

The order7 mask3 host is Paley7. In particular code12 is Delta(TT2,TT2,1) (the cyclic blowup with two doubled blocks), code40 is Delta(C3,1,1), and codes10 and76 are prime. This gives finite ordinary saturation even for the target of the external reported strong-infinite counterexample, without relying on or asserting that counterexample.

For each host the exhaustive literal certificate [t5_saturation33.py](../sims/t5_saturation33.py) checks all five-sets are outside the listed forbidden classes. Every pair of host vertices is translation-equivalent to a pair {0,d}, 1<=d<=floor(n/2). Reversing each such representative, the following five-set witnesses establish saturation (digits A means 10). Classification of the resulting set is by the same literal 120-permutation canonicalization; no unverified classification table is assumed.

| n,m | d | target codes in indicated order | five-set witnesses |
|---|---:|---|---|
|7,3|1|4,9,10,12,40,76|01235 / 01356 / 01236 / 01245 / 01234 / 01246|
|7,3|2|same|02346 / 02356 / 01236 / 01234 / 01235 / 01245|
|7,3|3|same|01234 / 01236 / 01235 / 01356 / 01345 / 03456|
|9,9|1|8|01245|
|9,9|2|8|01234|
|9,9|3|8|01236|
|9,9|4|8|02456|
|11,1|1|0|01245|
|11,1|2|0|01245|
|11,1|3|0|01356|
|11,1|4|0|04679|
|11,1|5|0|05689|
|11,29|1|2,5,11|0124A / 01245 / 01257|
|11,29|2|same|01239 / 01249 / 0124A|
|11,29|3|same|01368 / 01346 / 02368|
|11,29|4|same|02489 / 02478 / 02467|
|11,29|5|same|02356 / 02567 / 0235A|

The exact checker reconstructs these witnesses independently. All 42 host-orbit/target obligations pass (18+4+5+15).

## 2. U5 cannot be finite-normal

The literal U5 code is 946 (carousel T5 has code947). Its directed triangle sets are 023,024,124,134. Hence it cannot be partitioned into three sets X,Y,Z such that every union of two is transitive: each cyclic triangle would have to be rainbow, 023 and 024 force 3 and 4 to have the same color, and 124 and 134 force 2 and 3 to have the same color, contradicting 024. Also U5 contains a directed triangle (1,3,4) dominating vertex0, so U5 is not locally in-transitive. Its five vertices have no proper nontrivial homogeneous module, as can be checked directly from the literal arcs or the 5-vertex standard prime-tournament classification.

We prove by induction on |G|>=2 that every finite U5-free G has a safe single arc reversal.

If G has a nontrivial proper homogeneous module M, then G[M] is U5-free and has at least two vertices. By induction it has a safe reversal. Perform it inside M. An induced U5 using at least two vertices of M and at least one outside would have a nontrivial proper module, impossible. A U5 entirely in M is excluded by induction, and a copy using at most one vertex of M cannot see the reversal. Thus the global reversal is safe.

If G is prime, apply Gaku Liu, [Structure Theorem for U5-free Tournaments](https://doi.org/10.1002/jgt.21789), J. Graph Theory 78 (2015), 28–42, [arXiv:1208.0398](https://arxiv.org/abs/1208.0398). Its exact theorem says a prime U5-free tournament is either an odd carousel T_n or admits a partition X,Y,Z with every pairwise union transitive.

* In the partition case, if at least two classes are nonempty, take a consecutive pair from different classes in their pairwise transitive order; one exists at a class transition. Reversal swaps just those consecutive vertices, so this union stays transitive and the other two unions are unchanged. The resulting tournament is U5-free by the hereditary rainbow obstruction above. With only one nonempty class G is transitive and an adjacent reversal is safe.
* In the carousel case fix its cyclic order. This is in-round (every arc x->y forces z->y for intervening z), so the longest-arc argument in [small-order theorem](small-order-and-infinite-lifts-agent33.md) gives a safe reversal preserving in-roundness. The resulting tournament has every in-neighborhood transitive, so excludes U5 by its triangle-plus-sink pattern. The base case n=2 is immediate.

This is an all-order nonexistence proof, not an extrapolation from small-host search. Together with section1 it establishes the complete finite five-vertex classification.

## 3. Explicit strong countable U5-saturation

Define a countable tournament S on three disjoint dense real coordinate sets, indexed by colors 0,1,2 modulo3. Use
    D0=Q, D1=Q+sqrt(2), D2=Q+sqrt(3).
The differences between coordinates of distinct colors are never rational, so in particular never equal to ±1. Vertices of the same color point forward in increasing coordinate order. For cyclically adjacent colors c,c+1 define
    (c,t) -> (c+1,s)  iff  t-s < 1.
For the opposite cyclic direction the threshold is -1. In one formula, for any pair of distinct vertices with colors i,j, orient first to second iff t-s < b(i,j), where b(i,i)=0, b(i,i+1)=1 and b(i,i-1)=-1. This specifies exactly one arc per pair. Each union of two colors is transitive (for c,c+1 compare coordinates t and s+1), so S is U5-free by the rainbow obstruction.

We now fix an arbitrary pair of vertices whose arc is reversed in an arbitrary nonempty locally finite perturbation. Relabel its endpoints and rotate the colors cyclically so the endpoints have either the same color0 with coordinates t,t+d, d>0, or colors0,1 with coordinates t,t+d, d real and d != -1. The color rotation is just a change of notation: all three coordinate sets are dense, and all rules are cyclically symmetric. Subtract t from the coordinates in the following formulas. The endpoint labels are 0,1; three more vertices will have labels2,3,4. For each of the three cases, here are target colors and coordinates. These are real target coordinates; actual vertices may be chosen sufficiently close to them, as justified below.

| case | epsilon | colors of labels 0,1,2,3,4 | coordinates relative to t | postflip literal mask |
|---|---|---|---|---:|
|same color, d>0|min(d,1)/4|0,0,0,1,2|0,d,e,-1+2e,0|646|
|colors0,1, d>-1|min(d+1,1)/4|0,1,0,1,2|0,d,e,-1+2e,-2+3e|646|
|colors0,1, d<-1|min(-1-d,1)/4|0,1,1,2,0|0,d,d+e,d+3e,d+2e|689|

Here e denotes epsilon. All inequalities are strict. In the first case, e>0, e<d and 2e<d, e<=1/4. The preflip mask647 has arcs
    0->1, 0->2, 0->3, 4->0, 2->1, 3->1, 4->1, 2->3, 4->2, 3->4.
For the only potentially tight inequalities 0->3 needs 2e>0, 3->1 needs 2e<d, and 2->3 needs e>0. The remaining six nonroot inequalities follow directly from 0<e<=1/4 and d>e. For the second case the same preflip arc list applies. Now 0<e<=1/4 and 4e<=d+1, so e<d+1, 2e<d+1 and 3e<d+1. In particular 3->1 and 4->1 hold strictly, and the 2->3 and 3->4 coordinate differences are both 1-e<1; all others follow by substitution. For the third case the preflip mask688 has arcs
    1->0, 2->0, 3->0, 4->0, 1->2, 1->3, 4->1, 2->3, 4->2, 3->4.
Here 0<e<=1/4 and d+4e<=-1, so d+e<-1, d+2e<0, and all relevant differences among labels1,2,3,4 have absolute value at most 3e<1; the same-color arc 1->2 holds since e>0. Direct substitution yields all the stated arcs. A fully mechanical transcription check is included in the script.

The postflip masks 646 and 689 are isomorphic to literal U5 code946 by relabelings (2,0,3,4,1) and (0,2,3,4,1), respectively (new index maps to old index). Because all required strict inequalities hold at target coordinates, there are nonempty open intervals for the other three coordinates such that they still hold for any choice from their product, while the endpoints stay fixed. Select the three actual vertices successively in the relevant dense coordinate sets, avoiding the finitely many altered arcs incident to either root or previously chosen vertices, and avoiding previously chosen vertices themselves. Local finiteness ensures infinitely many candidates remain in each interval. In the perturbed tournament exactly the root arc has changed among the chosen five vertices, so their induced tournament is the promised U5. This proves strong U5-saturation for every locally finite perturbation, not merely for one arc or boundedly many edits.

## 4. Consequences and scope

Fan's finite-normality question is settled for all targets on three, four or five vertices; Bonamy et al.'s ordinary countable question has a positive answer for every such target. The two smallest nontrivial orders were handled in the preceding manuscript; order5 has eleven finite positives and the one explicit infinite-only positive U5. For strong infinite saturation, among nontransitive targets on at most five vertices the only cases not covered by the constructions here and in the preceding manuscript are Delta(TT2,TT2,1) and Delta(C3,1,1): feedback-one types use dense order, prime codes10 and76 use the finite-normal lex tower, U5 uses the new shifted model. The first residual has an external AI-generated negative claim, not verified here. Independent review and scoped novelty checks pending. This does not claim general Question1.11, Problem8.3 or Conj8.4 solved, nor any new distinct complete original count.
