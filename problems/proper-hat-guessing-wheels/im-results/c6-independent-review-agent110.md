# Independent C6 proof review — Agent 110, 2026-12-09

**Decision: ACCEPT the exact unrestricted C6 theorem HG_P(C6)=4 as a mathematical companion.** Reviewed manuscript blob d3a480b683bf33bfa860274188752f912fcdd1e9 and generator blob 31ac752347fd796d4fa0325601ef8d59482df216. This is a first independent review of these exact bytes, not a second independent review or a new original-problem count. Source is Adriaensen et al., arXiv:2603.04909v4 (24 August 2026); the public abstract defines the unrestricted proper-coloring game and the tree lower bound. The general cycles question remains open. Scoped external-priority search found no C6 result; the complete v4 source was not independently recovered in this review, so no categorical external-priority claim.

## Mathematical correspondence

For each vertex i and ordered observation (a,c), a legitimate strategy is one value b not equal to either observed color. A forbidden output cannot be correct in a proper coloring, so legalizing it loses no success. Restricting the palette to five colors also loses no success (replace any outside output arbitrarily). At q=4, three consecutive vertices suffice: the endpoints of the three-vertex path guess the middle color plus 1 and plus 2 modulo 4; the middle guesses the unique possible color that avoids these two successes, if one exists. If the observations are equal, three possibilities remain and two are distinct forbidden endpoint-success values. If distinct, two possibilities remain; both endpoint-success values cannot be excluded since that would require both a=b+1 and b=a+2 modulo 4. Thus at most one possibility survives. Arbitrary additional observed neighbors may be ignored.

The generator enumerates exactly every proper six-tuple (4100), with at least one of its six actual row guesses forced true. One-hot row clauses encode unrestricted, vertex-dependent strategies, not translation-invariant rules. The fixed-center subgames omit only observations and guesses irrelevant to the center palette restriction; a legal complete winning table satisfies them. The 23 seed orbits and their maximal avoided masks are used only as necessary consequences of the first UNSAT, not as unsupported sufficiency claims. Every true color must have at least four hits in its 16 relevant rows. A four-hit mask must equal a size-four seed orbit member. In the two-center-color subgame both exact four-hit masks are impossible; hence at most one color has count four, and the five counts summing to 25 are either all five or 4,5,5,5,6. The uniform normalization fixes the first two outputs by palette swaps fixing previous colors, then swaps 3 and 4 if necessary; it preserves all semantic necessary cuts. In the mixed case rotate a vertex with a four-hit color to the center, relabel this color to zero and the four-hit mask by simultaneous permutation of the other colors, optionally reversing the cycle. This reaches 51 or 85, exactly the two size-four seed orbits. Neither symmetry changes the winning property. These three cases exhaust all possible winners.

## Independent regeneration

Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), bundled CaDiCaL 2.1.2. All five independently emitted CNF SHA256 values match the author's receipts, and all five freshly regenerated LRAT proofs pass Lean's checker.

| Instance | Clauses | LRAT actions | SHA256 |
|---|---:|---:|---|
| mask6 | 2045 | 529740 | 479b4e0bf67587019c31a755b77233102b65d333fcaf1b69af7822c3b97352e5 |
| two46 | 3048 | 724949 | a8b1968d9d10cdd425d6e8f066889c3c0195f6836d908828b7bb77c1ee2ad289 |
| uniform6 | 48563 | 232599 | d5ac109f69e27853cf789dd5b4ae6e4a017649f2a44513ee7fc098be86018971 |
| mixed516 | 48516 | 57893 | a16d4bcf89d0d1b23563ad5f2c068d6566fd07b7fb9aa4605a2600b84bf8c960 |
| mixed856 | 48516 | 57638 | cb74d839560461782a27c6a861a0bad135a375aff9659f1e8dc37b470588bbe6 |

LRAT.check_sound has only propext, Classical.choice, Quot.sound. Concrete certificate checks are executable; the correspondence argument above is independently checked analytically. A direct formal game-to-certificate bridge is under development. The first stage already emits the byte-identical mask6 CNF and accepts its 529740-action proof directly against the formal object; the full bridge will be published separately after completion.

## New C7 obstacle

The C6 two-four-hit exclusion does not extend to the fixed-center two-color subgame on C7. The literal witness in [c7-two-four-hit-witness110.py](../sims/c7-two-four-hit-witness110.py) wins on all 6552 proper worlds with center color in {0,1}; the two center masks are 12291 and 20485 and have exactly four hits each. The complete center profile is (4,4,10,5,2), so this is not a full winning strategy. This exact obstruction requires a different C7 profile argument. A new one-color orbit discovery run found a third four-hit orbit, represented by 20560, and 13 further representatives in total relative to the C6 seed list; certification of the resulting necessary-mask cut and the stronger three-color budget is in progress. No full C7 claim yet.
