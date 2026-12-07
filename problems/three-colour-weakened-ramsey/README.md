# Three-colour weakened / anti-Ramsey numbers

**Status: active.** Giesz [arXiv:2611.03878v1](https://arxiv.org/abs/2611.03878), Definition 2.1 and §4, asks for exact ξ(k) for k≥5: the largest complete graph order admitting a three-edge-colouring in which every k-set contains all three colours. Equivalent to the earlier complementary/weakened Ramsey number minus one. The asymmetric family R̄(k,5,4) was also posed in Shinohara's 2014 Hakata slides. Prior literature: Munemasa–Shinohara [arXiv:1406.2050v2](https://arxiv.org/abs/1406.2050); Xu et al. [DOI](https://doi.org/10.1007/s00373-010-0888-y) (full tables still to check).

## Strongest local results

| Parameter | Bounds |
|---|---|
| ξ(5) | 19 ≤ ξ(5) ≤ 22 |
| ξ(6) | 29 ≤ ξ(6) ≤ 67 |
| ξ(7) | ξ(7) ≥ 51 |
| F(5,5,4) | **14 exactly** (R̄(5,5,4)=15) |

[Agent34 manuscript](im-results/bounds-agent34.md) proves the exact asymmetric value by an explicit K14 witness and exhaustive K15 exclusion: seven normalized C-clique branches plus 45 (3,4)-Ramsey graph gluing branches. [Asymmetric witness](sims/AsymmetricWitness34.lean), [general recurrence](sims/Recurrence34.lean), and [parity refinement](sims/Parity34.lean) kernel PASS. [CNF generator](sims/asym15_cases.py), [independent graph classification](sims/small_graphs.py), and [verified Lean LRAT runtime checker](sims/CheckLRAT34.lean): all 52 refutations PASS, 4,453,940 actions; the analytic graph-to-CNF reduction and cited prior results are not fully kernel formalized. [Diagonal Lean witnesses](sims/Bounds34.lean) kernel PASS. The prior weaker proof is preserved in [checkpoint 13422ce](https://github.com/FlareZ123/sniper/commit/13422ceffdf209321292e0ecc59f161d023c30b8).

Giesz's K31 cubic-residue construction for ξ(6) fails on {0,3,6,12,17,24}; this does not exclude other 31-vertex colourings. The underlying independence number was already in Budden–Stender–Zhang (2017), so no original count.

**Next obligations:** independent review of the exact asymmetric theorem, source tables and case reductions; establish priority against the older complementary Ramsey literature, especially Xu et al.; attack exact ξ(5) and stronger ξ(6) witnesses. The asymmetric parameter is author-level complete, the diagonal family remains open, and no internally verified original count is claimed.
