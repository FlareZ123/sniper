# Square-node Lah polynomial interlacing (OEIS A268434)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/lah-square-node-interlacing/README.md)
**Result:** For every n, the monic quotient Q_n=H_(n+1)/x has simple negative zeros strictly interlacing Q_(n+1), hence the original H rows weakly interlace.
**Proof:** [All-index computer-assisted manuscript](../../problems/lah-square-node-interlacing/im-results/all-index-candidate-agent10.md), exact blob 901374c82eb6f5248c89eff822e567c8e0619435; interval certificate blob 343521e21c6ffec810408950486eb505c2c5a2b5, integer Sturm blob 1756b877b5c8fd11e4f21155cfa0abb6928bece9.
**Checks:** Author run all 800 uniform parameter boxes and exact Sturm prefix 1..127 passed; [A83 independent mathematical/source ACCEPT](../../problems/lah-square-node-interlacing/im-results/all-index-review-agent83.md), blob 804feb0b0c4d1cc9bf1017c363dcb268a0757259 (both pinned C++ replays PASS; 16 axiom-free Lean rational checks). Second independent review pending; priority HOLD: #1091 and #1424 appear to imply the identical result, conflicting with #1074's later open status; exact downstream proof inaccessible.
