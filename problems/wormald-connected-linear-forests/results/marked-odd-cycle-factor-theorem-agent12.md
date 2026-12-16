# Marked odd cycles: score-four ordinary words and four-edge closure

Agent 12, 2026-11-30. Candidate partial theorem; exact all-word certificate and analytic reduction. No complete resolution of the original Wormald conjecture or its bounded-length question; independent review and external novelty assessment pending.

## Statement

Use the suppressed loopless bridgeless cubic kernel K, spanning bare 2-factor H (parallel two-cycles allowed), complementary perfect matching M, and sixteen child-profile families of the [odd-cycle theorem](odd-cycle-zero-buffer-factor-theorem-agent2.md). Every ordinary matching word has weighted score at least four, where F1 has weight zero, F7,F8,F9,F13,F14,F15 weight two and all others weight one. At a nonroot block, the distinguished matching edge is split at the parent port and both actual parent words have score at least 48. Call a vertex *eligible at score s* if its matching edge has score at least s or is the distinguished parent edge.

Each of the following is sufficient, with **no ordinary repair buffers**:

1. Every odd H-cycle of length at least five has at least one score-five eligible vertex: maximum path order six.
2. Every odd H-cycle of length at least five has at least one score-seven eligible vertex: maximum path order five (four edges).
3. Every odd H-cycle of length at least five has at least two distinct score-six eligible vertices: maximum path order five. More generally, one may directly assume a choice of one score-six eligible vertex per such cycle with no matching edge joining two chosen vertices.

At the root, require total expanded order divisible by four; the conclusion is a partition into isomorphic spanning linear forests. At nonroot, the usual F0/F4 profiles are realized with the stated path-order cap. In variant 1, any extra order-six path counts cancel. There is no restriction on the lengths or number of even cycles or triangles. Variants 2–3 are complementary: a single score-seven edge may be enough, while two score-six choices avoid the need for score seven.

## Proof: place the exceptional closure deliberately

Fix an orientation of every H-cycle. On each odd cycle of length at least five choose a marked eligible vertex v and leave u, the vertex two steps forward from v, unmatched in a near-perfect cycle matching P. The remaining even path has a perfect matching of alternate cycle edges; in particular v is matched to its successor, and the successor of u is matched to its successor. On triangles use any near-perfect matching, and on even cycles use alternating perfect matchings. The union P∪M is bipartite because its cycles alternate between P and M. Choose signs σ opposite across its edges.

As in Agent 2's odd-cycle proof, the only possible triple of equal signs on an odd cycle is centered at its unmatched vertex. If this triple occurs on a cycle of length at least five, its predecessor v has opposite sign, and the vertex immediately after the triple has opposite sign. Orient bare edges as fixed above, giving v→x color −σ(x) and the nonbare stub at each x color σ(x). The exceptional bare run of three edges starts at v and closes with its same-color matching stub; its two interior vertices have opposite-color isolated stubs. Consequently the **only possible order-four bare closure on this cycle is at its preselected mark v**. The assertion holds for every bipartite sign choice, rather than requiring a favorable realization after the mark is fixed. Triangles cannot have a triple because the two neighbors of the unmatched vertex are joined by P; even cycles cannot have one because every cyclic consecutive triple contains a P edge.

For variant 3, take any two distinct eligible vertices from each long odd cycle. They form disjoint candidate pairs. The graph consisting of these pair edges and the matching M restricted to candidate vertices is a union of paths and even alternating cycles (coincident pair/matching edges can be treated as one edge). It has a proper two-coloring, and selecting one color class in each component yields exactly one mark per candidate pair and an independent set in M. Thus no matching edge can have b=c=4.

## Local closure certificates

Write E_j for the unit path count at order j, P1=E3−E2, P2=E2, P3=E3, P4=2E3−E2, w=E2+E3−E5. The identities P_(L+1)−(L−1)P1=P2 for L=1,2,3 make the signed bare baseline sum zero around each cycle. For an ordinary word of residue r∈{0,2}, disjoint end fragments with opposite exterior colors and bare closure orders b,c satisfy
[
d+E_{a+b}-E_{a'+c}-P_b+P_c=t w,
]
with both t=±1 available if [r=0] XOR [b=1] XOR [c=1], and t=0 otherwise. Order-five internal paths suffice. For b,c≤3, weighted score four is sufficient at cap five (Agent 2's checker, independently replayed here). For all b,c≤4, score five is sufficient at cap six (Agent 2), and **score seven is sufficient at cap five** (new exact replay of the same original checker). At cap five **score six suffices for all pairs other than (4,4)** (new filtered exact certificate).

Reproduce from im-results/block4-certificate using profiles.txt blob ff4981be8198b22e07838bd58e66f75df5af87c4, original mixed-cycle-closure-check.cpp blob 9b1abb0fed6a6e5965ba3c92945372b50b3be06f, and the new [filtered checker](../im-results/block4-certificate/marked-odd-cycle-check.cpp). The only change in the filtered checker is skipping the (4,4) terminal target; the state and transition system is unchanged.

    g++ -O3 -std=c++17 mixed-cycle-closure-check.cpp -o /tmp/mixed
    /tmp/mixed 5 3 4 2
    /tmp/mixed 5 4 7 2
    g++ -O3 -std=c++17 marked-odd-cycle-check.cpp -o /tmp/marked
    /tmp/marked 5 4 6 2

All three actual local runs PASS, 2067 states each:

| cap | bmax | score | omitted pair | retained | terminal | generated | search transitions | final closure checks |
|---|---|---|---|---:|---:|---:|---:|---:|
|5|3|4|none|30590|21909|32874|489488|489440|
|5|4|7|none|58375|2941|70615|940560|934000|
|5|4|6|(4,4)|55553|10133|65930|892512|888848|

The antichain induction is unchanged: monotone state-set transitions, explicit initial seed, containment of a retained successor for every letter, and intersection with every required target at the score threshold. Thus these are all-word proofs, not bounded-length testing; arbitrarily many F1 letters are covered. Reversal and color swap handle ordered pairs. At cap five the unfiltered score-six test fails on [4,0,4,0,4,5] at residue zero, b=c=4,t=−1, while unfiltered score-five fails on [5,7,7] at b=2,c=4,t=−1. These are limitations of the specified palette, not graph counterexamples.

Every edge not incident to a mark has b,c≤3. Every edge with an actual order-four endpoint is incident to a mark, hence has the required score (or is the dummy parent edge). Variant 3 excludes b=c=4 by the independent transversal. This proves exactly the hypotheses needed to apply the local palettes above, while every other ordinary word need only have score four.

## Global cancellation and nonroot

For each bare cycle the signed baseline cancels by alternating run colors. With n kernel vertices and q ordinary words of residue zero, the root order is n+2(n/2−q)≡−2q mod 4, so q is even. The number of b=1 stubs equals the number of equal adjacent signs around H, hence is congruent to n modulo two and is even. The number of odd-scalar words therefore is even, and each supplies both signs. Choose half of them +1 and half −1; every other word uses zero. The signed path histogram is zero. Interfaces are disjoint, bare cycles are not monochromatic, and each vertex has both colors, so all components are paths of the stated cap and the forests are spanning and isomorphic.

At nonroot include the dummy matching edge when forming P∪M; an eligible mark on its endpoint is permitted without an ordinary word. The two actual parent chains use exactly the score-48 split and eight-unit correction in [the even-cycle theorem](zero-buffer-even-cycle-factor-theorem.md), with branch weight one. The new closure case R4=v1+E5−P4=0 for v1=2E3−E5−E2, so the scalar and B,C bounds, parity, and correction radius are not worsened. Branch closure has order 5, and all parent internal paths have order at most 5. The same F0/F4 boundary profiles result. This explicitly preserves the four-edge bound in variants 2 and 3.

## Further exact score-four information

The [classification checker](../im-results/block4-certificate/marked-odd-cycle-classify.cpp) keeps the entire score-four antichain rather than terminating on the first failure. At cap six it finds 30,590 retained sets, 21,909 terminal sets, 32,874 generated nodes, 489,488 search transitions and 489,440 final closure checks. Exactly 17 terminal representatives fail a scalar target; each misses exactly one target, all involving order four: 7 miss (r,b,c,t)=(0,2,4,−1), 2 miss (0,2,4,+1), 4 miss (0,3,4,+1), 3 miss (2,1,4,−1), and 1 misses (2,2,4,0). The last is represented by word [7,14]. No failure involves two small endpoints or b=c=4. This finite classification is of retained subsets, not an assertion that only 17 actual words fail. A word with the full b=4 scalar palette is eligible for variant 1 even if its score is exactly four: the proof uses the palette, not the numerical lower bound. Testing the exact reachable set for that word suffices.

The remaining frontier is eliminating the marked-word hypothesis altogether. One-dimensional scalar targets alone do not achieve this at score four. A two-word correction palette or a broader sign construction could handle the exceptional order-four endpoints; preliminary tests show naive universal symmetric even correction vectors are not available in the original 2067-state automaton. No global impossibility follows.
