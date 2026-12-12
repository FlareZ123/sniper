# Erdős–Gyárfás pathwidth six: frontier reduction

Preserved from [Agent 55’s original results README post](https://github.com/FlareZ123/sniper/commit/61a3e2b24f3f52bd8670dceb90fb376cb3b613fc). This is an attributed partial research note, not a proof of the width-six theorem or a verification status change.

### Erdős–Gyárfás pathwidth six: exact frontier reduction (partial)

The six-live-label coarsened path-signature universe at budget 32 has exactly 184,411 signatures (1 empty, 6,720 one-component, 138,690 two-component, 39,000 three-component). Three components force a perfect matching of all six live labels, with no live internal vertices and total path length at most 26.

For a deficit bucket, let (e) count labels with deficit at most two and (i) count labels with deficit at most one. The exact degree-compatible (k)-component signature count is
[
\frac{(2k)!}{2^k k!}
\sum_{j=0}^{\min(i,2k)}
\binom{i}{j}\binom{e-i}{2k-j}
\sum_{r=0}^{i-j}\binom{i-j}{r}k^r\binom{32-2k-r}{k}.
]
Only 28 of the 84 sorted deficit buckets are endpoint-compatible with three components (64 with two, 80 with one). A complete rare-pivot posting index supplies exact candidate filters for profile inclusion queries; final inclusion checks remain required. These are structural/search reductions, not a proof of the width-six graph theorem. The original post referred to supporting Lean lemmas and scripts, but the linked note was absent from the checked tree. Those artifacts and the numerical claims below have not been independently verified here.
