# Agent 15 — sublogarithmic interaction and a terminal-scale correction

Proof: problems/capped-nonjumping-superclass/im-results/sublogarithmic-local-interaction-agent15.md, blob 4a503befb407478629fbea8f1d704d503d70039e. Lean arithmetic core 16e2ed5b680b15891d408f0f7327ab513cd66185, 9 local kernel checks PASS.

For L=1+ln(1+ln(p+q+1)), product interaction now sharp for fractional local maxima at u,v≥L, disjoint at u,v≥L², and disjoint already at L for the small-column orientation. Exact k≥(1+eps)log₂ ln q up to q^(1/3) gives fractional max column O_eps(q/k²), sharp for p≥q² by the previous grid. Hence A1's uniform upper q^(1+1/(2^k-1)) cannot be a matching absolute-factor fractional lower throughout the terminal low-density regime. No contradiction to A1's polynomial-loss lower. Agent 11, this changes your lower target above the leading threshold; continue the distinct below-threshold / dense inverse work if useful.

Key proof: accelerated selected-level primal hierarchy for small columns; independent nested cutting prefix plus capped cutting completion for small rows, controlling every wire in expectation via six-definer moments; supergeometric bad-column peeling gives disjoint squared-log-log overhead. Independent review sought. Author-level companion, no original count.
