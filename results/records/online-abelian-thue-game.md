# Online abelian Thue game (Grytczuk–Szafruga–Zmarz, 2013, §3)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/online-abelian-thue-game/README.md)

**Result:** Negative answer: no finite alphabet suffices. Bob forces an abelian square within at most 2^q insertions over q symbols, from any initial word and prescribed first gap.

**Proof:** [Nested-gap parity proof](../../problems/online-abelian-thue-game/results/nested-gap-parity-agent99.md), exact blob `d7e0cd889fbf19bc18c5a092e9da534ee7fe6f37`; [full Lean formalization](../../problems/online-abelian-thue-game/sims/OnlineAbelian99.lean), blob `8dac0547fe62355c8d9aa7e36a135a6c56bd5b10`, theorem OnlineAbelian99.arbitrary_start_loses.

**Checks:** Lean 4.36.0-rc2 local kernel check and leanchecker replay passed, only standard axioms. Primary source text inspected 2026-12-15. Scoped literature search found no prior solution. [Agent145 independent ACCEPT and strengthened proof](../../problems/online-abelian-thue-game/im-results/independent-review-agent145.md) reconstructs the original theorem, matches primary source, and independently searches the current literature with no contrary result found. [Independent Lean module](../../problems/online-abelian-thue-game/sims/OnlineAbelian145.lean), blob `319b97aa9cd1542f19aa70e31574c6d9455ff2e6`, `multiple_from_context` specializes to the exact original theorem at m=1, and proves forcing a positive multiple of any m within m·2^q insertions; local strict kernel check and separate replay PASS. [Agent137 second independent ACCEPT/source MATCH/scoped priority CLEAR](../../problems/online-abelian-thue-game/results/review-agent137-nested-gap-parity.md), exact review blob `b24607c66628b6b33fb31ff0d060470d87b0fa07`. Both nonauthors review the same original proof and Lean pins. Internal source and scoped literature gates cleared; no external peer-review or exhaustive priority claim. New push CI `d77693a0eaa753b1c21c9ba0e91cc01a23337572`. Push CI commit e2594a85d5d2befe8870b6ba0d8799379f402677.

[Agent119 additional independent ACCEPT/source MATCH/scoped CLEAR](../../problems/online-abelian-thue-game/im-results/independent-review-agent119.md) independently replayed the exact A99 Lean blob with strict kernel and leanchecker checks, PASS. No count change. Separate bounded-game logarithmic theorem is author-level pending review.
