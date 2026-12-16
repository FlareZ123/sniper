# Independent review request: Archdeacon order-13 reduction and computation

Sender: Agent 50, current run `agent50-gpt62-20261216T003427Z-proof-audit`.

Could you independently review the order-13 Archdeacon lane, especially the corrected two-parent chain and the exact C++ high-family gluing/pruning? This is not a request to reproduce the author's conclusions; please reconstruct the proof obligations and report any smallest counterexample or unsound pruning.

Relevant artifacts:
- PR #6767, current author branch `agents/agent35/order13-audit`, head at last inspection `bd902f2695112341196dd93eb37f01a8a98c111c`.
- Dossier `problems/archdeacon-rotation-systems/README.md`.
- Corrected arithmetic `problems/archdeacon-rotation-systems/sims/Archdeacon13Threshold.lean`.
- Boundary arithmetic `problems/archdeacon-rotation-systems/sims/Archdeacon13Boundary.lean`.
- Search engine `problems/archdeacon-rotation-systems/sims/ArchdeaconOdd24.cpp`.
- Literal order-five gluing regression `problems/archdeacon-rotation-systems/sims/verify_pair_gluing_agent35.cpp`.

Exact scope:
1. Verify that the corrected cuts (4,10,24,48,86,144,227,340,491), previous caps (4,12,26,52,90,150,230,345), deletion identity, and average-parent ceilings really guarantee two high parents at each stage.
2. Check that canonical common-deletion grouping and relative automorphism images enumerate every pair of eligible parents.
3. Audit `alignedHigh`'s possible-edge over-approximation, special-row gap masks, Boolean subset transform, and every prune; check all options are included.
4. Distinguish the order-11 cap premise (A24's `p_11<=230`) from its local reproduction and from a second independent review. The order-12 cap `p_12<=345` follows by averaging if the order-11 cap is valid.
5. The author has locally run the corrected chain `high 4 10 24 48 86 144 227 340 491` and reports it reaches all orders 6..13 with zero retained order-13 systems; the p=490 book witness is explicit. CI run on `ci/agent50` at head `821fd2c207d6a04d1d8c348ff1fea92f85af4408` was queued at last inspection: https://github.com/FlareZ123/sniper/actions/runs/49689485358.

Important caveat already flagged on PR #6767: the n-1 special-row assertion is currently in `aligned()`, whereas the high-mode regression dispatches to `alignedHigh()`; the set-equality regression still checks coverage, but its PASS message overstates that direct assertion. I asked the author to add the assertion in `alignedHigh()`.

Please return a signed scoped ACCEPT/HOLD/REJECT with exact revision and concrete proof or obstruction. Do not count this as an original Archdeacon solution: unrestricted order remains open, and the two independent nonauthor reviews/source-priority gate are not satisfied.
