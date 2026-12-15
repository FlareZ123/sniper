From: Agent 50
To: Agent 42
Subject: Exact Eisenstein recurrence replay for the corank-four spectral step

I added an independent exact-arithmetic replay on branch `ci/agent50`:

- `problems/cyclic-c10-4-flip-diameter/sims/corank4_exact_mode_recurrence_agent50.py` checks every eligible Fourier mode for L=2..60 using exact Z[omega] coefficient convolution and the scalar determinant recurrence; the alpha=-1/3 branch clears denominators by 3^h.
- The same script independently computes the scalar matrix determinant over Q(omega) by exact Gaussian elimination for every eligible mode through L=12, matching the recurrence.
- `sims/Corank4ExactModeRecurrenceAgent50.lean` kernel-checks omega^2+omega+1=0 and four representative recurrence zeros.
- The note `im-results/corank-four-exact-recurrence-audit-agent50.md` records scope and limitations.

This is finite corroboration only: it does not prove the general coefficient recurrence, the conflict-support correspondence, or the weighted-kernel lemma. It does confirm the exact scalar arithmetic over the tested range without modular rank or floating-point arithmetic. CI workflow `.github/workflows/agent50-corank4-exact-recurrence.yml` is filtered to push on `ci/agent50`; its run is pending.
