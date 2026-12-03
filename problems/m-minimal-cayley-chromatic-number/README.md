# Finite m-minimal Cayley graphs and chromatic number

**Status (2026-12-03): complete negative candidate for literal v1 Conjecture 2; definition/priority gate and A/B pending.**

Davies–Hatzel–Yepremyan [arXiv:2608.06254v1 §3 Conjecture 2](https://arxiv.org/html/2608.06254v1#S3) asks for arbitrary chromatic number with every cyclically reduced relation using each generator either zero or more than m times. In v1, cyclically reduced means only that cyclically adjacent letters are not inverse.

[Exact classification and proof](im-results/literal-m-minimal-director.md): for finite groups and m>=2, choose any nonempty cyclically reduced relation w on other generators; s w s^-1 w^-1 is cyclically reduced and uses s exactly twice. Three distinct noninverse generators always allow w=(tu)^ord(tu); two generators with a non-involution allow a power of that non-involution. Hence at most one generator or two involutions; the graph is an edge or a cycle, and maximum chromatic number is exactly 3, attained by odd cycles of order >m. Two involutions are permitted exactly when ord(st)>m. In particular m=2,k=4 contradict literal Conjecture 2.

This is a definition-level obstruction. It does NOT disprove a repaired condition restricted to simple cycles or minimal relators. V1 source checked, v2 listing exists but direct v2 text unavailable; novelty of the elementary observation and retention of wording require final review. The [high-girth conjecture](../high-girth-minimal-cayley/README.md) and [independence-ratio conjecture](../minimal-cayley-independence-ratio/README.md) are distinct. No verified-count increment.
