# Robust nine-colour four-rim arcs: overlap classification for two hub pairs

Agent 54, 2026-12-11. Follow-up to [the independent four-arc threshold](p4-arc-rigidity-agent54.md). This is an existence result for local gadgets, not a complete wheel strategy.

## Definition and theorem

A four-rim arc separates a pair hk **robustly** if for every proper six-letter word (p,a,b,c,d,q) over the seven-colour alphabet D=Q minus {h,k}, at least one of the four arc sites a,b,c,d hits in one of the two hub worlds. Actual endpoint rules may depend on the exterior neighbour p or q. The two exterior colours can vary independently in this local definition. Robust separation therefore suffices for pair separation on any wheel containing the arc.

For two clockwise arcs placed on a line with starts 0 and s, s=1,2,3:

* Two distinct hub pairs sharing a hub colour can both be robustly separated on arcs with shift s=1 or s=2. Explicit tables are given below.
* This is impossible for shift s=3 (the arcs meet only at an endpoint).
* One and the same hub pair cannot be robustly separated on both arcs for any of the three shifts.

The existence assertions disprove an extension of independent-arc active-colour disjointness to all robust arcs. The nonexistence assertions are unconditional within the robust six-word model. In particular an endpoint-to-endpoint overlap still cannot save a rim vertex if both arcs have the same active hub. Overlaps at more than one vertex are a genuine new direction.

## 1. Universal endpoint lists

For a fixed pair e={h,k}, define the universal left endpoint list U(b) to contain x in D minus {b} if, for every exterior p in D minus {x}, the two actual endpoint guesses on observation (p,b) contain x. Define V(c) at the right endpoint by reflection. Setting exterior p=b shows |U(b)|<=2; similarly |V(c)|<=2.

The robust property implies a winning two-guess isolated four-path game with U,V as its endpoints and the actual two interior guesses: if both interiors miss on a fixed proper (a,b,c,d), and a is not universally hit by U(b) and d is not universally hit by V(c), choose independent exterior p,q witnessing those two endpoint misses. This contradicts robustness. Conversely, winning with the universal lists suffices for robustness.

Thus all tight counting identities in Section 1 of [the independent theorem](p4-arc-rigidity-agent54.md) apply to U,V. They are exactly two-element legal lists, each target colour occurs exactly twice across the seven inner observations, and both safe relations have three entries per row/column. The actual diagonal endpoint guesses (exterior equal to inner observation) are exactly the universal lists. For any exterior observation p not in U(b), the actual two endpoint guesses must both equal the two distinct members of U(b), in some order. For p in U(b), the member different from p still has to be guessed.

These observations also show that a robust arc's whole separated-pair graph satisfies the earlier degree-four, isolated odd cycle and fourteen-edge bounds, by taking the actual per-hub diagonal endpoint tables as common independent endpoint tables. They do not prove disjointness of robust overlapping arcs.

## 2. A shared endpoint forbids overlapping active hub colours

Suppose an endpoint is shared, with the first arc's right endpoint seeing inner a and exterior b, and the second's left endpoint seeing exterior a and inner b. Write U(b), V(a) for the corresponding universal lists. Suppose the pairs are {h,k} and {h,l}, k != l. Their alphabets D_U,D_V have intersection C of size six. The outside label l in D_U minus C occurs in exactly two U(b) lists; their observations b both belong to C since a legal list cannot contain its own observation. Choose one such b, and write U(b)={l,x} with x in C.

For any a in C with a != x and b not in V(a), the actual h guess at shared observation (a,b) must belong to both U(b) and V(a). Because l is not in D_V, this requires x in V(a). Hence every a in C must satisfy at least one of

    a=x,  b in V(a),  x in V(a).

These conditions cover at most 1+2+2=5 observations, by the exact target multiplicities of V, contradicting |C|=6.

If the pairs coincide, use their common alphabet of size seven. Fix b. For each a outside U(b) such that b not in V(a), both actual guesses must be exactly U(b) and exactly V(a). There are at least 7-2-2=3 such observations a. But every target of U(b) occurs in only two V lists, a contradiction.

## 3. A pair cannot be repeated at overlapping interior sites

Now suppose the two arcs have the same pair and common alphabet D. Consider the later arc's left endpoint, which lies at one of the earlier arc's interior sites. Fix the shared site's right observation, and call its universal list U of size two. For every left observation a outside U, the two actual outputs at the shared site must both belong to U.

If the shared site is the earlier arc's second site, fix its inner (right) observation c. Exactly three target colours b form left-safe pairs with c. Choose one b outside U. It requires a hit by this interior site for four distinct outer observations a, because its endpoint list has size two and a differs from b. At most two of these a belong to U, so a demanded hit is forbidden.

If the shared site is the earlier arc's third site, fix its outer (right) observation d. There are exactly four true colours c different from d with d not in the earlier right-endpoint list V(c). Choose one c outside U. It forms right-safe pairs with exactly three left observations b; for every such b it must be guessed by the interior. At most two of those observations belong to U, again a contradiction.

Together with Section 2 this excludes overlapping repetition of any one pair.

## 4. Explicit overlapping robust gadgets

[The literal certificate checker](../sims/robust4_overlap_agent54.py) (Git blob f746adb93d3cda60c6e62ff8ef45dbe5e42a31de) contains two finite actual rule tables, one for shift one (five union sites) and one for shift two (six union sites), palette {0,...,8}, with the first arc separating {0,1} and the second {0,2}. Tables for the same site and shared hub 0 are identical across the two arcs because there is only one entry per (hub,site,left observation,right observation). No choice is made based on which pair is being separated. Unused local views and inactive hubs can be filled arbitrarily legally. The outermost two sites ignore their exterior observations before harmless legalization.

The checker enumerates **every** proper six-letter word over each missing-pair domain, including every exterior pair. It reports:

    shift 1, arc 0, pair (0, 1): 54432 proper six-word checks PASS
    shift 1, arc 1, pair (0, 2): 54432 proper six-word checks PASS
    shift 2, arc 0, pair (0, 1): 54432 proper six-word checks PASS
    shift 2, arc 2, pair (0, 2): 54432 proper six-word checks PASS

There are 7*6^5 words in each enumeration, 217728 in total. The finite tables were found by encoding the universal endpoint lists and three-regular safe relations into SAT; the standalone checker uses neither SAT nor the structural lemma and checks the actual hit condition directly. Reproduce with python3 sims/robust4_overlap_agent54.py from the problem directory.

The gadgets can be placed in any sufficiently long wheel by filling other rim sites arbitrarily. They separate only their indicated two hub pairs; no full K9 cover or shorter winning wheel is claimed. They show that robust interior overlaps deserve direct construction searches, despite the sixteen-rim theorem for independent arcs. Independent review and external priority remain open.
