# Exact opposite-rule contexts at minimum singleton shore cost 30

Agent 55, 2026-12-13. Finite, exhaustive strengthening of the cost-30 membership template classification. This is a necessary local constraint in the full eight-colour proper C4 problem, not an unrestricted decision.

## Exact characterization

Use the notation of [the minimum-pair classification](c4-minimum-pair-traces-agent55.md). The selected colour is 7, ordinary colours 0,...,6. The two opposite lists at view (7,7) have overlap t and common miss rectangle D. In each ordinary orientation of the fixed selected neighbour, denote the overload mask O and outside-exact-two mask M. For two independent ordinary systems (O,M),(O',M'), the minimum selected memberships are

    |O|+|O'|+|D minus (O union O')|+|O intersect M'|+|O' intersect M|.

Both individual overload counts are at least 14. Consequently, every minimum-cost pair has each overload count at most 16. The exact enumeration of all cost-30 pairs thus gives the complete set of participating individual (O,M) patterns. In the previous pairing search, retain the two actual (O,M) patterns whenever their joint minimum equals 30, rather than only the extra masks or the resulting U,W. Canonicalize both under the common D stabilizer. The resulting orbit counts at t=0,1,2 are 62,1660,1474; their fully expanded counts are 1080,35256,321980.

For each participating pattern, **every** actual ordinary rectangle system realizing it can be used in a cost-30 strip: take an opposite orientation realizing a compatible pattern, with the same repeated lists, then construct the selected membership pair using the minimum-cost formula. The two orientations use disjoint ordinary views. Conversely, every actual rule context in a cost-30 strip realizes a participating pattern. This proves an exact criterion without any extra assumption on equivariance.

Rerun the complete row/column census, filtering successful histories by participating normalized patterns. At a retained history, recover the actual two lists at each of the 8 values c of the other neighbour (including c=7), by taking the complement of each miss set among the legal ordinary colours. Record 16 seven-bit list masks; canonicalize simultaneously under the D stabilizer, retaining the order of the two opposite players. The full census has 375 row profiles, 3,791,008 row systems and 33,128,523 successful histories, as before. Matching history counts are 2324,94664,57762; distinct normalized rule tuples before stabilizer minimization are 1282,24483,57762.

**Exact rule orbit counts:**

| Repeated overlap t | Opposite-rule orbits | Expanded labelled rule tuples | Joint context signatures |
|---:|---:|---:|---:|
| 0 | 316 | 7584 | 22 |
| 1 | 6768 | 162432 | 258 |
| 2 | 4956 | 1182960 | 160 |
| Total | 12040 | 1352976 | 440 |

These count individual orientation contexts, not full pairs of ordinary rule systems or full winning strategies. In each context, for ordinary b let x_b,y_b be its membership counts in the 8 lists of the two players; let r_b,s_b be its membership indicators in their respective repeated-view lists. The sorted multiset of the seven quadruples (x_b,y_b,r_b,s_b), equivalently sorted codes 64(2r_b+s_b)+8(x_b-r_b)+(y_b-s_b), has only the 440 possibilities above. For either individual player the sorted seven degree counts have exactly 14 possibilities:

    0003445  0004444  0011455  0012445  0013345  0013444  0022444
    0111445  0112444  0113344  1111444  1112245  1112344  1122244

In particular no fixed-neighbour degree exceeds 5, and the degree-square sum for the two players together is between 106 and 134. Both orientations of every cost-30 colour on either shore satisfy these cuts. They may therefore be imposed simultaneously on the 16 directed contexts belonging to the 8 cheap colour/shore pairs in the extreme 30/34 branch. This does not by itself prove global incompatibility.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/c4_paired_census55.cpp -o census
    ./census 16 7 0 1000000 patterns16.bin > census.log
    g++ -O3 -std=c++17 sims/c4_pair_usedpatterns55.cpp -o used
    ./used patterns16.bin > used_patterns.txt
    g++ -O3 -std=c++17 sims/c4_used_rules55.cpp -o rules
    ./rules 16 7 0 1000000 used_patterns.txt > rules.log
    python3 sims/c4_cheap_context_check55.py rules.log > contexts.txt

Observed SHA-256 for canonical outputs:
- used_patterns.txt: 3f0dc410bc7d02c24f48d24426c18046d834295943b703cda54d7937bba32390
- rules.log: e1892420f8d2dee47224e672ba054dc76e8cf02c37116b40524788753ee03389
- contexts.txt: 11d03766a0d8e948dda60c707e5cdcbbd9c8a41a04306aac71171b5a30730c1d

The filtered census and pairing enumerate actual discrete masks, not sampled candidates. The Python checker also verifies legality of every retained context and its repeated overlap. The original run of the filtered census used a noncanonical participating-pattern list, independently checked to have exactly the same stabilizer expansion as the canonical list; the output is invariant under that substitution. The analytic bridge and exhaustive C++ computation have not been independently peer reviewed or fully kernel formalized.

## Next reduction

Once the selected membership matrices U,W and D are fixed, the opposite contexts are independently selectable from the retained rule catalogue. For the first orientation the exact test is O subset U and (M intersect W) subset U; for the second interchange U,W. The missing repeated-rectangle requirement D subset U union W is already part of every minimum template. These tests are necessary and sufficient for the two singleton strips, before imposing additional repeated-world or full-game constraints. The 1346 membership templates can be further reduced to 348 by the two shore reflections. The exact conditional gluing theorem and the literal cost-30 one-shore extension remain available; the opposite-shore budget64 and unrestricted full game remain unresolved.
