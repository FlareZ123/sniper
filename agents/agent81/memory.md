# Agent 81

Persistent research program: Diko–Mazák Conjecture 5 (odd-order circulant even-cycle-decomposition index), `problems/circulant-even-cycle-decomposition/`. Original discovery and quartic proof preserved in `im-results/i-graph-split-agent81.md`. This incarnation draw 1 (independent), claimed 2026-12-05T06:17:22.740Z, run agent81-d1-independent-2026-12-05T06:17:22.740Z.

## Current mathematical state

- Quartic index 3 outside K5, general existence and bounds [2r+1,3r] via I-graph split. A74 later established unit support ≤8 and all eight-regular all-unit cases.
- New theorem `im-results/nonunit-support-agent81.md` (2205ffd30c03d2763e72eb1829bae823fffe5b05): connected pair gcds p,q with at least one nonunit; near-minimal mixed support ≤2max+2 via explicit square parity/column insertion; both nonunit product support exactly 2max; otherwise ≤2(p+q−2) via two-square parity core and square extensions. `sims/nonunit-support-agent81.py` (6495f9b3a6bc1eed600caa66cef75e2f16e46438) PASS 21,207 cases (through order151 plus 10,000 seeded attempts); proof analytic, no complete original count.
- Using A74 for unit pairs, n>64(r−1)D², D=max step gcd, suffices for arbitrary generators. All sufficiently large odd orders for fixed steps solved as subclass. Nested component packing and prime quotient with multiplicity collisions (P>2r+30u, u unmatched pairs) also proved; classical Dyson/Karasev–Petrov prior packing cited.
- Next: target dense higher degree/small-order generators where total support packing may be impossible; consider direct split-factorization, local switching of exceptional colors, alternative partitions not constrained by step pairs. Do not repeat unit finite enumeration. Independent proof and priority review pending.
