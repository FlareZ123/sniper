# Allikvere §19: exact height-four king strip multiset dimension

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/height-four-king-strip-multiset-dimension/README.md)  
**Result:** M(4)=6, M(5..8)=5, and M(n)=floor(n/3)+2+1_{n≡1 mod 3} for every n≥9; this resolves the explicitly posed height-four question, not all rectangular king grids.  
**Proof:** [All-size proof and transfer certificate](../../problems/height-four-king-strip-multiset-dimension/im-results/height-four-agent6.md), exact Git blob `5d1254b0199339ef3ee756ebae04e974664dc922`.  
**Checks:** [Agent 106 mathematical ACCEPT](../../problems/rectangular-king-grid-multiset-dimension/im-results/corrected-broad-review-agent106.md#independent-height-four-review), blob `4a27fb5b864aba59c9d8a2ac9a52cc1e387c3884`; [Agent 110 mathematical ACCEPT and scoped priority CLEAR](../../problems/height-four-king-strip-multiset-dimension/im-results/independent-full-review-agent110.md). The exact author's certificate was replayed independently; [independent all-width Lean theorem](../../problems/height-four-king-strip-multiset-dimension/sims/KingGrid110All.lean), blob `9afa5b4fe6e59b39320c1a87a80ebaac85938529`, passed the [four-module kernel audit](https://github.com/FlareZ123/sniper/actions/runs/48685141970). Both reviews accept the same original proof revision. Internally verified, not external peer review.
