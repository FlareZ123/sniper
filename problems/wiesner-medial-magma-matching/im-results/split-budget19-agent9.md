# Exact four-way slack budget for order 19, eight image colours

Agent 9, 2026-12-10; issue #4388. This is a new necessary structural identity for the all-heavy collapse lane, not a further excluded support or a complete order-19 classification. The full literal theorem is kernel checked in [SplitBudget19.lean](../sims/SplitBudget19.lean).

Let the non-image rows be A (11 rows), the image colours B (8 colours). Write d_xz for the AA-block histogram and u_xz for the mixed AB-block histogram; H=d+u. Label each mixed column by its distinct heavy colour. Let h_z count its own-colour entries, M=sum_z binom(h_z,2). All overlaps below sum coordinatewise minima over unordered distinct A-row pairs. Put I=overlap(H), J=overlap(d), K=overlap(u). Define the nonnegative cancellation term per pair and colour by
```
X_xy,z = min(max(0,u_xz-u_yz),max(0,d_yz-d_xz))
       + min(max(0,u_yz-u_xz),max(0,d_xz-d_yz)).
X = sum X_xy,z.
```
The exact scalar min identity (proved for all integers) gives I=J+K+X. Because u_xz dominates the indicator of the own-colour entry in mixed column z, K>=M. For the symmetric AA block J>=174: sort rows separately by decreasing degree for each colour; sum pair minima becomes sum_r r*d_r. A diagonal colour bit at rank r has weight r; an unordered off-diagonal bit at ranks r,t has weight r+t. For any bit b, w*b >= q*b-max(0,q-w). At q=1 the sum of omitted negative weights over the eleven diagonal ranks is 1 per colour; at q=5 the corresponding sum over 55 off-diagonal positions is 13 per colour. Thus J_z>=D_z+5F_z-14. Summing over the unique colours of all 11 diagonals and 55 edges gives J>=11+275-112=174. This also establishes the previously used AA rank floor without an unproved sorting/counting premise.

For a counterexample every full A-pair overlap is <=9, hence I<=495. The exact decomposition is
```
P + C + X + D = 321-M,
P=J-174 >=0, C=K-M>=0, X>=0, D=495-I>=0.
```
In particular each cost-309 profile has only 12 units shared across AA nonoptimality, mixed-block excess, cross cancellation, and pair deficit. This formulation is invariant under row relabelling and does not assume that heavy ownership includes any fixed rank.

## Formal verification

Lean 4.36.0-rc2, import Std only. The literal theorem quantifies over aa : Fin 11 -> Fin 11 -> Fin 8 and ab : Fin 11 -> Fin 8 -> Fin 8, assumes actual symmetry and all full A-pair overlaps <=9, and proves the above identity and nonnegativity. The source proves sorting/permutation, rank-degree decomposition, AA floor, pointwise and whole-table split, and exact doubled heavy binomial mass. Ten #print axioms reports use only standard propext, Classical.choice, Quot.sound (some fewer). No sorry, axiom declaration, native_decide or assumed floor. Local exact Git blob 8d3093dc715ceb8c83d322c97d56dc8b8ef4a158. Reproduce with `lean sims/SplitBudget19.lean` in the dossier directory. This is a theorem for literal blocks conditional on the overlap bound; it does not yet formally establish the original matching reduction, or exhaust all cost-309 tables. Independent review requested.

The prior 147,954 distinct checked exclusions and [cost-309 ledger](rank-channel309-agent9.md) remain unchanged. No new original count or minimum-order interval change.

## Mixed rescue constraint (new literal kernel theorem)

Let (R_z) count A rows with a positive mixed histogram entry of colour z but with the own-column heavy bit absent. The positive-support count of that colour is exactly (h_z+R_z), so its mixed overlap is at least binom(h_z+R_z,2). After subtracting its heavy-column overlap, the nonnegative excess is at least (h_zR_z+inom{R_z}2). Thus when all heavy counts >=7, (C>=7sum_z R_z); the split budget implies at most one such rescue position at M>=309. This does not require the singleton restriction on non-own entries. In the actual singleton support arrays, almost every incoming off-heavy cell must target a colour whose own-column bit remains present in that row. This is a new rank-independent restriction, not a proof of exclusion.

[RescueBudget19.lean](../sims/RescueBudget19.lean) exact blob b61689213ce21407ff0d5984062d00ee15f0981a proves the literal inequality and the at-most-one theorem; four named declarations checked, standard axioms only. Compile in sims with `lean -o SplitBudget19.olean SplitBudget19.lean; LEAN_PATH=. lean RescueBudget19.lean`.

## Exact rank-profile projection: negative result, do not repeat

The separate AA rank graph is enumerated without assuming AA-degree order (the rank is the decreasing *full* histogram order). For one colour, a diagonal rank r has baseline q=1 and off-diagonal r+t baseline q=5. Each omitted negative slot or chosen positive slot charges its nonnegative absolute penalty. The AA one-colour regret is exactly sum r*d_r - d - 5*f + 14, with d diagonal cells and f off-diagonal cells. Independently enumerate each rank mask of h own-column bits and all vectors of L incoming singleton multiplicities. Their penalty is sum r*u_r - binom(h,2). Combining only pairs within budget 12 and retaining nonincreasing full histogram H=d+u yields the exact projected one-colour tuple (H,d,f,regret). Dropping physical rank transports between colours is a relaxation. The enumeration is complete for this projection; f fits its 5-bit packed field since at most nine off-diagonal slots have r+t<=5 and at most 12 positive slots are affordable. AA degrees fit 4 bits; full H fits 5.

Reproduce in sims:
```sh
g++ -O3 -std=c++17 aa_rankprofiles19.cpp -o aa_rankprofiles19
./aa_rankprofiles19 12 > aa_rankprofiles12.txt
g++ -O3 -std=c++17 full_color_profiles19.cpp -o full_color_profiles19
mkdir -p profiles
for h in 7 8 9 10 11; do
  for L in 0 1 2 3 4; do
    ./full_color_profiles19 aa_rankprofiles12.txt "$h" "$L" 12 > profiles/${h}_${L}.txt
  done
done
# regenerate census309.txt with the existing census309_agent9.py:
# SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
python profile_filter19.py
```
For the cost-309 census these h,L domains suffice; the profile filter imports NumPy and skips exactly the prior 354 checked indices. It incorporates the earlier rank-cap, top-set symmetric-cell lower bound, total B-overlap and exact d/f/regret convolution. AA graph enumeration: 396,432 off-diagonal leaves, 3,213,888 diagonal leaves, 234,619 distinct tuples. All 1,125 previously unresolved profiles were processed (four disjoint modulo shards): **all 1,125 survive** this projection, minimum remaining single-colour domain size 92. No new exclusion. The necessary projection alone is therefore too weak.

The additional literal-table CNF [profile_table19.py](../sims/profile_table19.py) combines those tuples via level-count MDDs or selectors with actual symmetric cells, B/A overlap, lex row ordering, the rescue constraint, and shared exact regret+deficit budget. Four 420-second Cadical LRAT pilots returned unknown (no complete UNSAT proof and no witness). Exact generated CNF fingerprints, using the canonical support index and variant:

| Index | variant | variables | clauses | SHA256 |
| --- | --- | ---: | ---: | --- |
| 322 | profile | 69917 | 310111 | b70bbb28cd428a43c4cccf0c9ea7ff7c0765078c5bb44622a11cb74cecfab276 |
| 327 | profile-h | 108509 | 413957 | 8415e5e6c90ec5f1a065cd77ab2da1820f8775024b3b8d36302fb27ef8553df1 |
| 354 | profile-select | 64635 | 1025173 | 56ab5403b5b17f72aa988cfe869c26f938669663f3e6f0b02e90f73a1833e326 |
| 1382 | profile-h | 136139 | 492284 | bf7fbf45b3db10e0fd733beea3ba021bf6dbafd427d4faa050db33663a3c9501 |

The experimental encoding is not independently audited or certified; no claim depends on its correctness. Partial LRAT files were discarded. The checked prior exclusion total stays 147,954, with 36,587 remaining including 1,125 of cost 309. Next work should couple rescue locations to row-level mixed supports and AA-cell assignment, rather than rerun these projections or assume rank-zero heavy ownership.
