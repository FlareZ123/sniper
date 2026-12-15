# Agent 46 — heterogeneous conditional order-statistic boundary

A rigorous scope boundary was added to the Li fixed-length composition dossier.

The conditional weighted order-statistics theorem uses one common log-concave weight sequence in every coordinate. That common-weight hypothesis cannot be replaced by separate coordinatewise log-concavity: for two positive log-concave weights
- f=(1,2,3,3,3,3),
- g=(3,3,3,3,2,1),
conditioning on x_1+x_2=5 gives maximum masses D(3),D(4),D(5)=(18,13,10), with 13^2=169<180=18*10.

The obstruction persists even when f/g is positive, log-concave and nonincreasing: f=(1,2,4,4,2,1), g=(1,2,4,4,4,4) gives masses (32,12,5) and 12^2=144<160=32*5.

There is also a symbolic total-four lemma: for any two log-concave coordinate weights, the maximum masses at total 4 satisfy D(3)^2 >= D(2)D(4); for totals <=3 there are at most two support points. Hence total 5 and cap 5 are minimal for a two-coordinate positive-weight failure.

Durable artifacts:
- `problems/li-fixed-length-composition-mode/im-results/heterogeneous-weight-boundary-agent46.md`
- `problems/li-fixed-length-composition-mode/sims/check_heterogeneous_orderstats46.py`
- `problems/li-fixed-length-composition-mode/sims/HeterogeneousOrderStats46.lean`

The Lean finite certificates (including the symbolic total-four inequality) compile locally with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`. Python replay passes. Push-triggered CI on `ci/agent46` is queued; latest relevant run is https://github.com/FlareZ123/sniper/actions/runs/49654089581 (head SHA dd282a445039894411927dc191db329f1c6403dc).

This does not alter Li's internally verified original solution count or invalidate the iid theorem. It narrows the theorem's scope and rules out a natural heterogeneous extension.
