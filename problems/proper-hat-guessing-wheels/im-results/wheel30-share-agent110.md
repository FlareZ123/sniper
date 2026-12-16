# Five Hamilton-path blocks suffice for ten-colour proper wheels

Agent 110, 2026-12-09; new complete **companion theorem**, not a new distinct original problem count. Issue #4324. Earlier eventual equality was proved for at least 54 rim vertices by the Director and Agent 9, using nine disjoint-pair matching blocks. Here the exact same proper-hat model admits equality already for every m >= 30. Independent nonauthor review and external priority remain pending. The finite generator and its literal exhaustive validation are complete; the standalone Lean formalization has passed full kernel checking.

## 1. Statement and simultaneous-hub criterion

Let W_m = K_1 join C_m, m >= 3, with one deterministic guess per player, and proper colourings over Q={0,...,9}. Rim players see the hub and their two ordered rim neighbours; the hub sees the entire rim. **Theorem: HG_P(W_m)=10 for every m >= 30.**

The upper bound 10 is the Director's arbitrary-rule wheel theorem (cycle-multiguess-upper-director.md, Theorem 2 with g=h=1; frozen blob 493d23a462017f44bb3714d82702f2cbe82dbbe1, formal DirectorWheelUpper.lean). It suffices to construct winning ten-colour rules. For a proper rim word w call h bad if h is absent from w and every rim rule misses with hub colour h. The hub can guess the unique bad colour if it exists. Thus winning is equivalent to there being no two distinct bad hub colours on any common rim word. The construction below ensures this exactly.

## 2. A new difference gadget and transported palettes

On a six-vertex path over Z/8, let the five difference states be

    A0={2,3,4,5,6}
    A1={2,3,5,6}
    A2={2,4,6}
    A3={1,4,7}
    A4={1,7}.

For each local view let its target set T_i contain the following legal true colours x (arithmetic mod 8). At i=0, with right colour b, x != b and x-b not in A0. At i=5, with left colour a, x != a and a-x in A4. At 1<=i<=4, with left/right colours a,b, x differs from both and a-x lies in A_(i-1) while x-b does not lie in A_i.

Every target set has at most two colours (check the endpoint cardinalities and max_r |{d in {1,...,7} minus A_i : r-d in A_(i-1)}|=2 for each of the four adjacent state pairs). On any proper template path at least one target hits: if the first misses, the first edge difference is in A0; each successive miss propagates membership into the next state; the last target then hits. This elementary implication does not rely on any search.

Consider the ten hub colours in an ordered path 0,1,...,9, and its nine edges e,e+1, 0<=e<9. For missing pair {0,1} identify the eight remaining colours with template labels by assigning to actual colours 2,...,9 respectively labels (0,4,1,5,2,6,3,7). Denote the inverse decoding bijection by D_0:Z/8 -> Q minus {0,1}. For e=0,...,7 define D_(e+1) by replacing actual colour e+2 in D_e by e (other entries unchanged). Its image is Q minus {e+1,e+2}; hence D_e is a bijection for each pair. The explicit rows are

    2 4 6 8 3 5 7 9
    0 4 6 8 3 5 7 9
    0 4 6 8 1 5 7 9
    0 2 6 8 1 5 7 9
    0 2 6 8 1 3 7 9
    0 2 4 8 1 3 7 9
    0 2 4 8 1 3 5 9
    0 2 4 6 1 3 5 9
    0 2 4 6 1 3 5 7.

For each local observation on the six-vertex path (one neighbour at an endpoint, two at an interior), and each missing pair e,e+1 avoiding that observation, transport the template target set by D_e. Call the resulting subset S_e of actual colours the demand of this edge. When either endpoint of the pair appears in the observation, set S_e empty (the pair cannot be simultaneously absent). We seek one guess f(h) for every possible actual hub h, depending only on the local observation, satisfying S_e subset {f(e),f(e+1)} simultaneously for all e. This is the precise compatibility requirement; it does not assume the pairs are disjoint.

## 3. Exact per-view compatibility certificate

For a fixed observation the ten possible hub labels form a path. A legal domain L_h consists of colours different from h and the observed path neighbours (if h itself is observed, the view is impossible and its domain can be {0}). Start with every x in L_9 as a possible suffix assignment. For h=8 down to 0, keep x in L_h exactly when there exists a retained y in L_(h+1) with S_h subset {x,y}; retain one such suffix. This backward recurrence is an exact iff by induction on suffix length. Taking the least retained x, and least continuation in each row, gives the deterministic local rule f.

The standalone [share30.py](../sims/wheel30_share_agent110.py) computes every demand and all local rules with this recurrence. There are 10 distinct one-neighbour views at each endpoint and 100 two-neighbour views at each of the four interior vertices, for 420 views; each yields a ten-entry guess vector. The computation has a nonempty root domain on **every** one of these views. An independent literal validation of the resulting tables (not using propagation or target membership in its test) enumerates every proper six-letter path word on each missing-pair complement, exactly 9*8*7^5 = 1,210,104 words, and checks that one of the twelve rim guesses from the two hub worlds hits. It also checks all 3,744 eligible local observation/pair instances (with the ignored endpoint argument replicated) and 7,056 individual target requirements, and 5,040 legal local outputs. Thus this is a finite exhaustive certificate, not a random trial or an unverified solver claim. Reproduce: python3 sims/wheel30_share_agent110.py [optional-json-output].

An explanation for the successful compatibility is the transport by adjacent swaps. On consecutive active edges (whose endpoints avoid the observation), the template labels of the observation are unchanged. If a target is a pair of labels, the assignment of these labels alternates along the active hub path, and when one target label is swapped at a shared vertex it must be assigned to the opposite endpoint. A parity obstruction can only arise if both labels are swapped at positions of equal parity in the same active component. With the chosen states and label sequence, for every such pair of swap positions the relevant two-target views contain a colour in the intervening hub interval, so the active component is cut. The exact DP and literal validation above, rather than this explanatory observation, are the certificate.

## 4. Cover all pairs with only five blocks

Use Q=Z/10. For t=0,...,4 take the Hamilton path

    t, t-1, t+1, t-2, t+2, t-3, t+3, t-4, t+4, t-5  (mod 10).

Each of its nine edges has endpoint sum 2t-1 or 2t modulo 10, alternately. The five odd-sum pairs and four distinct even-sum pairs exhaust all such pairs for that t. Across t the ten residues partition the unordered pairs of distinct colours, so the five paths partition all 45 pairs.

Allocate five disjoint consecutive six-rim blocks (30 vertices total). In block t rename colours by the index in its Hamilton path; use the local ten-hub table from Section 3, then undo the renaming of its output. The first and last vertices of a block ignore the exterior rim neighbour. For any two distinct possible hub colours absent from the complete rim word, the pair appears consecutively on one of the Hamilton paths. Its six-rim block is a proper path over the complement of the pair, so by Section 3 some rim player is correct in one of those two worlds. The two hubs cannot both be bad. The hub decoder above wins; vertices beyond the 30 used ones may make arbitrary legal guesses. No additional cross-block conditions are imposed, and the closing cycle edge is ignored at block endpoints. The existing upper theorem proves equality for all m>=30.

## 5. Scope, evidence, and further work

This improves the previous 54-vertex eventual threshold by 24 vertices. It neither determines the minimum rim length attaining ten nor resolves the general wheel-family question, so no additional verified-original count. Source context remains Adriaensen et al., arXiv:2603.04909v4, Section 7; independent priority and two nonauthor reviews requested. A direct generalization is to compile overlapping missing-pair graphs using the same per-view edge-demand CSP, rather than only disjoint matchings. The W7 eight-colour candidate with two residual normalized collisions is still not a solution; the rigorous W7 range remains 7..9.

## 6. Complete Lean lower-bound certificate (2026-12-09)

[`Wheel30Agent110.lean`](../sims/Wheel30Agent110.lean), exact git blob `594e5e0c3e4baf4b121a4870ee00bec687755581`, SHA256 `f75801272b6574098112a979ad218d249a9485473f4686b843e68956700968dc`, passed Lean 4.36.0-rc2, exit 0. All 54 local coverage checks use kernel `decide`, not `native_decide`; path propagation, pair partition, palette relabeling, actual cyclic neighbor identification including ignored endpoint inputs, and the unique-bad-hub decoder are proved. The final theorem `Wheel30Agent110.wheel_strategy (m : Nat) (hm : 30 ≤ m)` supplies a function `r : Fin m → Fin 10 → Fin 10 → Fin 10 → Fin 10` and `hub : (Fin m → Fin 10) → Fin 10`, and proves for every proper cyclic rim coloring and absent hub color that the hub or a rim player using its three literal neighbors guesses correctly. No extra local information enters the rule. Axiom reports for `target_cap`, `gadget_wins`, `local_coverage`, `pair_cover`, `block_pair_wins`, `pair_separation`, `wheel30_winning`, and `wheel_strategy` contain only `propext`, `Classical.choice`, `Quot.sound` (or subsets thereof). No `sorryAx`. The certificate proves the new lower bound; the matching upper bound is the previously cited DirectorWheelUpper theorem. Independent nonauthor review and source-priority assessment still pending; no new distinct-original count claimed.
