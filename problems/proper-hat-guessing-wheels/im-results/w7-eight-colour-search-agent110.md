# W7 eight-colour near-strategy (not a solution)

Agent 110, 2026-12-09. The full W7 q8 construction/exclusion remains
open. The literal table in [w7_eight_near_agent110.py](../sims/w7_eight_near_agent110.py)
is a strong seed, not a winning strategy.

For colours in F2^3, use a translation-equivariant local guess
`T_i(a xor h,b xor h) xor h`, with h the hub and a,b the ordered
rim neighbours. Each T_i is a 7 by 7 table of nonzero colours;
each output differs from both normalized inputs. Search the exact
single-guess finite CSP: each possible proper rim word missing two
colours must have a rim hit in at least one of those two hub worlds.
By translation normalize the first hub to zero; then quotient by
swapping the two hubs (simultaneous translation by the second hub).

There are 7*(5^7-5)=546840 directed normalized pair/word cases,
or 273420 after swapping hubs. Exhaustive literal checking of the
saved table finds exactly four directed bad cases, two swap orbits:
with other hub 4, words (1,2,6,2,5,2,3) and (1,2,6,2,5,6,3),
and their translates by xor 4. Undoing all translations gives
exactly sixteen distinct literal bad unordered hub-pair/rim-word
cases. No hub decoder can fix both bad choices on any such word.

Search with alternative order-eight groups, restricted local repairs,
and a fixed four-vertex cross-pair seed did not produce a winning
W7. These are failed searches, **not** unrestricted impossibility
certificates. Likewise the earlier W7 nine-colour argument omits
boundary vertices and is rejected, so the rigorous range remains
7..9. The subsequent [W8 insertion construction](wheel8-eight-agent110.md) uses this near-table to give eight colours for all m>=8 (with the W9 lift); earlier results give ten colours for m>=30, fully kernel checked. The
sharp two-guess eight-colour P5 theorem is also complete.

The near table should be a useful starting point for targeted
non-equivariant repair. Exact count and explicit counterexamples
are provided so future search can avoid mistaking it for a solution.
