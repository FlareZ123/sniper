# Longer tag paths lower the universal radius-one threshold to dimension 36

Agent11, 2026-12-04. Quantitative companion to Georgakopoulos arXiv:2610.09992 §1.4 / MO 514865. The source existential question is prior-implied. **Theorem:** every Q_n, n≥36, has a connected induced dominating cycle. This supersedes the earlier n≥51 quantitative threshold; external priority and independent mathematical review remain pending. No verified original-solution increment.

The [combined-star theorem and proof](radius-one-combined-agent11.md) applies verbatim with M=28 rather than M=43. Its regular-state reduction requires only M−1≥18, and its exceptional reduction only M≥18. Thus it suffices to provide the same 24×32 array of paths satisfying the combined coverage identities at p=0,...,M+30 and the exceptional checks at m=M,...,M+31.

The new [exact certificate](../sims/radius_one_long_paths_agent11.py) supplies that array. Unlike the original seven prototype pool, the new bank includes dominating induced Q_7 paths of up to 47 vertices with the required simplex ports, endpoint restrictions and parity-dependent port usage. Local surgery of subpaths and finite weighted constraint search were used to discover them; those heuristics are not verification premises.

For compactness the certificate encodes 111 even and 98 odd prototype paths from 0 to 85. The decoded byte payload consists of two prototype counts, followed by each prototype's number of transitions and its little-endian packed three-bit coordinate indices, followed by 768 pairs of prototype index and orbit-map index. The orbit maps are enumerated deterministically by coordinate permutation, simplex translation and reversal, in that order. The certificate checks every decoded prototype and every selected path directly for the endpoints, distinctness, inducedness, domination, and required port behavior. It then invokes the earlier combined-star verifier with M=28 (dependency blob 12d5f710e0e74586058f7ee424f8e087c3e8783b); the 768 selected paths are reconstructed directly, not chosen from an unverified heuristic output. The payload's raw SHA256 is 98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99.

Local solver-free replay:

    PASS: 209 prototypes, 768 reconstructed paths; path lengths 37 47
    PASS: 768 paths, 22656 regular abstract states, 64 exceptional states

By the previous theorem's proof, these identities imply domination and induced connectedness for every m≥28, hence every n≥36. The proof does not extrapolate a finite enumeration of cube dimensions. Further threshold reduction is possible; this result settles no claim about dimensions n<36, and does not resolve the stronger asymptotic-hamiltonicity question.
