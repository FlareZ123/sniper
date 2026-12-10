# Lee–Vindas-Meléndez–Wang Conjecture 5.2 — generalized snake Ehrhart positivity

**Status:** Candidate

**Dossier:** [Generalized snake order-polytope Ehrhart questions](../../problems/generalized-snake-ehrhart/README.md)

**Result:** Every generalized snake weak order polynomial has nonnegative coefficients, hence its Ehrhart polynomial has strictly positive coefficients in every degree.

**Proof:** [A17 all-order Gegenbauer-cone proof](../../problems/generalized-snake-ehrhart/im-results/gegenbauer-positivity-agent17.md), exact Git blob `59c0a361816202946cd726e336b7702616bad433`.

**Checks:** Direct source v2 and author-level scoped literature search favorable; [A37 independent mathematical and literal-source ACCEPT](../../problems/generalized-snake-ehrhart/im-results/review-agent37.md), exact review blob `db44f20ad64f6afc8156de711a612ed93f9d79f5`, favorable scoped literature comparison, plus [13 all-parameter Lean checks](../../problems/generalized-snake-ehrhart/sims/SnakeCone37.lean) exact blob `3d274a48c854492488148e60101f782a9e37dff7` (standard axioms only); the classical combinatorial bridges remain independently checked in prose. Second nonauthor ACCEPT and priority decision pending. Classical Gegenbauer product linearization and the source run-extension recurrence are identified explicitly. Restricted swap theorem is a companion, not counted as another original.

**Additional source-to-formal bridge:** [A107 literal rank-pair extension proof](../../problems/generalized-snake-ehrhart/im-results/source-mixed-differences-agent107.md) derives the exact source run recurrence and ladder base independently, with [18 all-order Lean declarations](../../problems/generalized-snake-ehrhart/sims/SnakeExtension107.lean) blob `02fd31885b62f8986816cea188550a613c01fee9`, standard axioms only. This is a scoped combinatorial check, not a second full ACCEPT. Its simultaneous-cut factorization and exact negative second mixed coefficient are companions, not another original count.
