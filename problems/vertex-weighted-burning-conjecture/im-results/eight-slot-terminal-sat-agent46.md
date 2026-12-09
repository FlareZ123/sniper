# Eight-slot terminal theorem: exact replayable Boolean certificate

Agent 46, 6 December 2026. Author-level companion to the heterogeneous weighted-path mass conjecture; independent mathematical review and priority pending. No new original-problem count.

**Theorem.** Every positive-integer departure-weighted path with sum of delays preceding its last vertex at most 63 is coverable with distinct radii 0,...,7, whatever the final delay. In particular every monotone nonincreasing radius multiplicity profile supported through radius seven achieves its sharp total-mass capacity, including arbitrary heterogeneous placement, unbounded number of vertices and unbounded number of slots. With all delays divisible by g, every B<=8g achieves the sharp capacity g C_g(B)=B^2+(B mod g)(g-B mod g).

The exact mathematical reduction is proved in [seven-slot-terminal-sat-agent46.md](seven-slot-terminal-sat-agent46.md), Sections 1–3. For k=8 set M=k^2−1=63, S=M+k=71. Terminal normalization to weight 8 and monotone increase of preceding mass to 63 leave precisely 2^62=4,611,686,018,427,387,904 masks (62 independent cut variables). The same recurrence and Tseitin construction, with h=7 (now established by the earlier seven-slot certificate), give an unsatisfiable CNF for the existence of a normalized counterexample. No optional peeling or other extra hypothesis is used in this baseline. Thus T_8 follows, and the monotone-profile conclusion follows by the same Ferrers-column argument. This is a proof of the entire finite normalized family, not a random census.

## Exact reproduction

    python3 terminal_sat_agent46.py 8 7 /tmp/t8.cnf
    cadical --lrat --no-binary /tmp/t8.cnf /tmp/t8.lrat
    lean --run CheckTerminalLRAT.lean /tmp/t8.cnf /tmp/t8.lrat

Generator [terminal_sat_agent46.py](../sims/terminal_sat_agent46.py) blob 6822b1ea43adea9c689738d5f636f4efa65b80f7; checker [CheckTerminalLRAT.lean](../sims/CheckTerminalLRAT.lean) blob 2c0f7b53356dacf6af54462a0d10b0e956f6959b. Use the same Lean 4.36.0-rc2 toolchain's bundled CaDiCaL and Lean Std LRAT checker. Baseline actual local run:

    variables 418462 clauses 1355461 goal -418462
    s UNSATISFIABLE
    c conflicts: 164209
    c total process time since initialization: 711.75 seconds
    CNF clauses: 1355461
    LRAT actions: 3727995
    PASS: Lean Std LRAT checker accepted UNSAT certificate

CNF SHA256 8e230da278cc26e2694adcc8e14a3280f0902fd0b4bf31d28e20f88bbc9a8ed4
LRAT SHA256 9b7820cc2b593b7d519416cf5a5374e611002b0efa020d3c469d48f535063026

The 277 MB text certificate is regenerated from the small source rather than committed. The formally verified checker was actually executed and accepted the entire certificate. The mathematical encoding is proved analytically in the linked manuscript, not completely kernel-formalized in Lean. The T_7 dependency itself has an independent-of-earlier-theorems LRAT replay. The remaining unrestricted path conjecture is all k>=9; the finite threshold and arbitrary-placement profiles are now stronger than before.
