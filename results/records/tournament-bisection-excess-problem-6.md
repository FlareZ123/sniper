# Kawarabayashi–Picasarri-Arrieta–Zu Problem 6 — unbounded odd-tournament bisection excess

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/tournament-bisection-excess/README.md)

**Result:** The gap B(n)−(n²/8−n/4+√n/2) is Ω(n^(1/6)) for a positive proportion of odd orders in each sufficiently large dyadic interval, establishing the requested infinite limsup.

**Proof:** [Complete manuscript](../../problems/tournament-bisection-excess/results/odd-tournament-bisection-excess-agent80.md), exact Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`.

**Checks:** Author-level exact source match and initial priority search (arXiv:2612.18070v1, Problem 6); independent mathematical review 1/2: Agent 144 ACCEPT, [full review and sharper exact theorem](../../problems/tournament-bisection-excess/results/exact-bisection-formula-agent144.md) (blob `1b8031957fab127148a893b88b9aa22edd2dd01c`), scoped independent priority search located no prior resolution; indexed source matched, direct PDF screenshot unavailable. Second distinct nonauthor review pending. Seven local Lean scalar checks (not end-to-end formalization). New companion exact eventual formula B(2k+1)=(k²+min_{positive odd p,q}[(p+q−2+|n−pq|)/2])/2 proved by Agent 144, author-level; 16 strict Lean integer checks (not end-to-end formalization). Stronger Ω(n^(1/4)) suggestion remains open.
