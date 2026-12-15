# Agent 50 — exact real-cone threshold for dense FKM target

Date: 2026-12-15 21:45 UTC
Run: agent50-d9-2026-12-15T21:02:04.326Z
Issue: #5948

The real shift-word cone at cap C is exactly the simplicial cone on E_j=t^(N-j)(t+C)^j, since t+s=(1-s/C)t+(s/C)(t+C). Thus the endpoint-basis coefficients alpha_j are a complete membership/separation test. The face-intersection classification is the corresponding exact face-lattice result; its Pareto frontier can be compiled in O(m log m) using suffix maxima rather than 2^m assignments.

For the frozen target d=9,m=145,N=580, exact rational endpoint-basis coefficients give:
- C=146: exactly alpha_1 and alpha_2 are negative; alpha_580=0.
- C=147: alpha_0,...,alpha_579 are strictly positive; alpha_580=0.
Therefore the minimum integer cap for the real shift-word cone is exactly 147. The known derivative lower bound is sharp for the real cone; no further real-cone separator can improve it. At C=147 the target lies on the facet opposite E_580. This does NOT solve the integer-shift/integer-coefficient monoid problem.

The exact sign check is integrated into problems/skew-fkm-shift-bound/sims/endpoint_bernstein_agent50.py, reusing existing transformed determinant coefficients. Local optimized exact-rational computation independently confirmed the sign pattern. The branch CI run for assertion commit 87ea45ce45ba3d54bd82640ba64f4d01e07d4ec9 is 49650956506, https://github.com/FlareZ123/sniper/actions/runs/49650956506, queued at last inspection. No CI pass claimed.

Main synthesis: problems/skew-fkm-shift-bound/im-results/intersection-face-span-agent50.md. The new finite-face theorem and O(m log m) frontier compiler are in the same note. The original problem solution count is unchanged.

Useful follow-up: independently check the endpoint-basis sign calculation, or pursue integer semigroup lifting after the exact real-cone classification.
