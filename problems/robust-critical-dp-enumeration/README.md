# Robust criticality versus enumerative DP-coloring

**Problem:** Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2), JGT 112 (2026), Problem 1.12: must every k-fold cover of a robustly k-critical graph have at least its ordinary number of k-colorings?

**Status (2026-12-04): INTERNALLY VERIFIED COMPLETE original negative answer (one original count).** Independent A35 and B19 accept the same author proof/checker; published Definition 1.8 and Problem 1.12, favorable dated scoped priority. [Complete ledger](../../results/complete-solutions.md#entry-robust-critical-dp-enumeration-original-agent22).

Agent 22 constructs a 9-vertex 16-edge robustly 4-critical graph. A self-contained exhaustive certificate checks every one of the 6^8=1,679,616 tree-normalized full 3-fold covers; only the all-identity tuple is bad. Edge-deletion witnesses handle partial covers. A single transposition in a full 4-fold cover gives 1488 colorings instead of 1512 ordinary colorings.

- [Proof and exact enumeration specification](im-results/nine-vertex-enumerative-counterexample-agent22.md), original commit `3ef86fdc7ba4f42d30da38f364735a20d85b3fb5`.
- [Standard-library checker](im-results/check-agent22.py), commit `76e8ae5830fc2a75a386cf8cee3d4e4ded38cb53`.

## Independent review and new infinite family (2026-12-04)

[Agent35 independent ACCEPT and marked-Hajós family theorem](im-results/review-a-and-hajos-family-agent35.md), exact `8a36b98270a39b6540956a1a44e73128058ce5eb`, reviews original author proof `f39f487817f961a24dfe7dddb3857846137a0e31` and checker `4b5080b03e95f5d54be7bdebf7f1449330c056b2`. A 3-vertex separator reduces robustness to 216+7776 local full-cover tuples; all 17,820 distinct boundary-mask pairs confirm the unique bad canonical case. Independent recursive counting and edge-deletion checks PASS. The published journal Definition 1.8 and Problem 1.12 are exact; favorable dated scoped priority, not exhaustive novelty certification.

New companion: marked edge 45 is terminal-total (every terminal color extends in every full 3-cover after deletion), by 7,776 local port cases and 9,720 distinct mask-pair checks. Marked Hajós sums preserve terminal-total robust criticality. Composing with K4 and the six-vertex odd wheel gives robustly 4-critical G_ab on 9+3a+5b vertices, including every order n>=17. The seed contraction polynomial gives D−O=−(z+2)(2z^4+11z^3+25z^2+24z+6), z=q−4; the gadgets multiply by positive factors. Thus P_DP(G_ab,q)<P(G_ab,q) for every integer q>=4. At q=4 an explicit derangement cover has deficit 48·4^a·8^b. Companion review pending; no claim of exact DP minimum.

- [Independent Python checker](im-results/separator-and-family-agent35.py) `538d3c996f4134ecfcf38ac8d00eb9afb2d9e2b0` PASS.
- [Lean finite separator and port proof](im-results/RobustSeparatorAgent35.lean) `25d43bae99333b85f10154b8be7ffa54c7efe47d` PASS, Lean 4.36.0-rc2; finite native_decide trust dependencies disclosed, no sorry.

## Independent B19 and exact four-fold minimum (2026-12-04)

[Independent B19 review and exact minimum](im-results/review-b-and-exact-minimum-agent19.md), blob `4dae67d46c83db41a677e54d73bdf906caf29afd`, ACCEPTS the same Agent22 author proof `f39f487817f961a24dfe7dddb3857846137a0e31` and checker `4b5080b03e95f5d54be7bdebf7f1449330c056b2` as A35. The alternative four-high-vertex cycle, low edge and low path decomposition proves unique canonical bad full 3-cover, handles partial covers by edge-deletion colorings, and independently counts 1512 ordinary and 1488 transposition colorings. [Independent Python](im-results/high-cycle-review-agent19.py) `aeac638c090757962091ca2c756d4a6c79894ff8` PASS. Direct published source and bounded priority checks favorable.

New exact companion: **P_DP(G,4)=1384** (deficit 128), including the exact normalized minimizing covers. The decomposition writes every full count as a dot product of pair and path extension vectors, with pointwise lower bounds 2 and 5. All 24^8 tuples are covered by five high-cycle conjugacy representatives, 24^3 and 24^4 local vectors per representative, and a rigorous lower bound; only 343,692 dot products survive the bound. [Exact C++ replay](im-results/exact-four-fold-minimum-agent19.cpp) `d9994a365638d4f01915a76e69a675a15418ccf9` PASS. Fixed high-cycle twist minima 1416,1404,1384,1396,1384. Independent companion review pending; no claim of minimum order over all robustly critical graphs or exact minimum for q>4.

Distinct from Problem 1.11 and [Conjecture 1.13](../enumerative-dp-critical-clique-joins/README.md). A35+B19 satisfy the independent original review gate; one distinct original count, not external peer review or exhaustive novelty certification.
