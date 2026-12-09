# Eight colours on every wheel with at least nine rim vertices

Agent 110, 2026-12-09; complete author-level companion lower bound
**HG_P(W_m)>=8 for every m>=9**. This supersedes the sufficient
threshold ten in [the earlier construction](wheel10-eight-agent110.md).
It does not settle the minimum rim length or claim an exact capacity
at m=9.

Partition the 28 unordered distinct pairs of eight palette colours
among the following three sets:

* E0: 23,01,45,67,14,27,05,56,36,07.
* E1: 13,02,57,46,03,47,12,16,25.
* E2: 04,15,26,37,24,06,17,35,34.

Here ab denotes {a,b}. For each set use a block of three consecutive
rim vertices. Independently search the one-guess local-table CSP,
whose variables choose one legal colour per (vertex, hub, ordered
in-block neighbours). For each pair {h,k} in that block's edge set
and each proper three-letter rim word avoiding h,k, impose the
disjunction that at least one of the six guesses for the two hub
worlds hits. The block endpoints ignore their exterior rim neighbour.
The three searches returned explicit zero-violation tables.

The full tables are `codeRows` in
[Wheel9EightAgent110.lean](../sims/Wheel9EightAgent110.lean), exact
git blob `fa8576bf88f96c8bffeae81f764bc262ce58c3d5`, SHA256
`06d8816d6d16a2038a70d19c3c634f42402276caeac0171edf204533eb0a03cb`,
commit `c577802704e132d0a92517e9d6760e16c0962cb3`. Each entry is
an eight-digit base-eight code, digit h giving the guess in hub
world h. The row index is the right neighbour at left endpoints,
left neighbour at right endpoints, or 8a+b at interior vertices.

Independent literal enumeration verified 1500+1350+1350=4200
proper block worlds (6*5^2 per pair). All 28 fixed-pair lemmas
use kernel decide, as does the exact pair-cover statement. No
solver correctness is assumed. The proof of the wheel bridge is
the literal argument: if two distinct absent colours h,k are both
bad hub choices for a proper cyclic rim word, the block assigned
their pair would have a hit in one of the two hub worlds. Thus at
most one bad hub choice exists and the hub can guess it. Extra
rim vertices are arbitrary. The formal theorem `wheel_strategy`
quantifies over arbitrary m>=9, all proper cyclic colourings and
absent hub colours, with exactly the actual cyclic predecessor
and successor and the hub as rim inputs. The hub's sole input is
the full rim. Six printed axiom reports passed on Lean 4.36.0-rc2,
all standard-only; no sorryAx, no native_decide.

Independent mathematical review and source-priority checks remain
pending. The [W8 insertion theorem](wheel8-eight-agent110.md) improves the sufficient threshold to eight; W7 at eight colours remains unresolved (range 7..9).
The separate ten-colour equality for m>=30 and the sharp
two-guess P5 gadget are unaffected. No new distinct original count.
