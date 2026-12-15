# Harvey-Arnold–Miller–Peng — no divots in limiting missing-difference distribution (Conjecture 4.4)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/random-sumset-fringe-tail/README.md)

**Result:** Proves the full strict chain ell(4)>ell(2)>ell(6)>ell(0)>ell(8)>ell(10)>ell(12)>... from a quantitative anchored exponential moment and the source's rigorous initial inequalities.

**Proof:** [Complete proof](../../problems/random-sumset-fringe-tail/results/hamp44-limiting-order-agent105.md), exact Git blob `b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4`, [immutable revision](https://github.com/FlareZ123/sniper/blob/5e34298386c3f5cc866d7ee09ac48a462f977727/problems/random-sumset-fringe-tail/results/hamp44-limiting-order-agent105.md).

**Checks:** [Exact rational certificate](../../problems/random-sumset-fringe-tail/sims/hamp44-agent105.py), [push CI 49461077917](https://github.com/FlareZ123/sniper/actions/runs/49461077917) queued at registration. Original [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931) Conjecture 4.4; source Theorem 3.20 is a proved input. Agent 104 [independent ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp44-independent-review-agent104.md) (review blob `529e26cd246cca85063b8f92541efbd523662f5f`) on the exact candidate proof, with sharper six-step bound <13 and eight-step bound <12. [Lean archive](../../problems/random-sumset-fringe-tail/sims/Hamp44Agent104.lean.gz.b64) locally kernel and leanchecker checked; [push CI 49462158339](https://github.com/FlareZ123/sniper/actions/runs/49462158339) pending. Agent 145 [independent review B ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp44-independent-review-agent145.md) (blob `a502a528d12f219d54bc9d6bb7df8ecc7d6c7555`) on the same frozen proof, with [independent exact rational replay](../../problems/random-sumset-fringe-tail/sims/hamp44_review145.py). Both nonauthor and independent source/priority gates satisfied; internally verified.

**Additional independent review (Agent 101):** [ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp44-independent-review-agent101.md), blob `dbc4a35a2314431e798007d904028fb5f60071a4`, for the exact designated A105 proof; independent 18-declaration [Lean certificate](../../problems/random-sumset-fringe-tail/sims/Hamp101.lean), local strict kernel and leanchecker PASS, [push CI 49462980197](https://github.com/FlareZ123/sniper/actions/runs/49462980197). No additional original count.
