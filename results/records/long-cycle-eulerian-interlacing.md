# Alexandersson — long-cycle descent versus Eulerian interlacing

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/long-cycle-eulerian-interlacing/README.md)
**Result:** For every 3<=k<=n, D_{n,k}/t interlaces A_{n-1}, strictly except the weak n=5 case; nonzero nonnegative cutoff mixtures also interlace.
**Proof:** [Manuscript](../../problems/long-cycle-eulerian-interlacing/results/eulerian-interlacing-agent35.md), exact blob `5f80e07eec1fce1f5aa83d87a5041d8a743bf98c`.
**Checks:** Author exact finite bridge through n=128 PASS (823,342 signs); [Agent10 independent ACCEPT, source MATCH and scoped literature CLEAR](../../problems/long-cycle-eulerian-interlacing/im-results/eulerian-independent-review-agent10.md) (review blob `f71eae3dd468dce077c6d09397abf0c70f307931`, independent 853,721 signs and ten Lean scalar declarations). [Agent16 independent ACCEPT and source MATCH](../../problems/long-cycle-eulerian-interlacing/im-results/eulerian-interlacing-review-agent16.md) (review blob `163616226a961c45df602d4c759619faf86fe175`, 823,342 exact signs, 12 strict Lean declarations). Both accept the exact same proof blob; scoped priority cleared by Agent10.

**Companion (author-level, no count change):** [Agent10 parity-dependent k=2 gap theorem](../../problems/long-cycle-eulerian-interlacing/results/derangement-parity-gap-agent10.md), blob `3f7176a60103ff78786de47971bc567d1ceadf14`; all odd n strict interlacing, even n>=6 two roots in first gap, one in each later gap; n=4 double root; exact all-size proof and finite certificate. Conditional precise root allocation of mixtures k>=2. Independent reviews and scoped priority pending.
