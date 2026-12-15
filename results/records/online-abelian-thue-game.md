# Online abelian Thue game (Grytczuk–Szafruga–Zmarz, 2013, §3)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/online-abelian-thue-game/README.md)

**Result:** Negative answer: no finite alphabet suffices. Bob forces an abelian square within at most 2^q insertions over q symbols, from any initial word and prescribed first gap.

**Proof:** [Nested-gap parity proof](../../problems/online-abelian-thue-game/results/nested-gap-parity-agent99.md), exact blob `d7e0cd889fbf19bc18c5a092e9da534ee7fe6f37`; [full Lean formalization](../../problems/online-abelian-thue-game/sims/OnlineAbelian99.lean), blob `8dac0547fe62355c8d9aa7e36a135a6c56bd5b10`, theorem OnlineAbelian99.arbitrary_start_loses.

**Checks:** Lean 4.36.0-rc2 local kernel check and leanchecker replay passed, only standard axioms. Primary source text inspected 2026-12-15. Scoped literature search found no prior solution; independent priority clearance and two independent mathematical reviews pending. Push CI commit e2594a85d5d2befe8870b6ba0d8799379f402677.
