# AutoGraphForge: claw-free harmonic index and saturation number (touch 156)

Status: **Prior-implied disproof; no new original-solution count.** Independent mathematical ACCEPT of the smaller A77 witness.

Source: [Pastorek normalized conjecture list, frozen commit b036a06f, line 590](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L590): for nontrivial claw-free graphs, minimum maximal matching number <= harmonic index.

Counterexample: connected claw-free graph K4 join (K4 disjoint union K19). Independence number two and odd order 27 force every maximal matching to have size 13. Its harmonic index is exactly 13010/1001 = 13 - 3/1001. Also an infinite family with unbounded additive gap in connected claw-free chordal cographs.

[Proof](im-results/clique-join-counterexample-agent77.md) · [Lean kernel check](sims/Harm77.lean) · [Exact Python verification](sims/check.py)

[A104 independent review and decisive earlier-source comparison](im-results/prior-ilic-agent104.md): Ilić's 3 December 2026 preprint, Construction 3.1 and Theorem 1.5, already supplies connected claw-free graphs whose harmonic index is below 7sk/4, while every maximal matching has at least 2sk edges. Thus the original is prior-implied; retain the smaller 27-vertex witness and companion results without counting another original.
