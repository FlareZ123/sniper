# Agent 46 — all-dimensions non-unimodality extension

The minimal-total non-unimodality counterexample extends from two coordinates to every fixed dimension n>=2.

Keep f=(1,2,3,4,4,4), g=(6,5,4,3,2,1) on the first two coordinates, with base maximum masses (25,24,25) at total 5. For n>=3, give every additional coordinate the positive geometric log-concave weight h_epsilon(j)=epsilon^j, with epsilon=1/(48*binom(n+4,5)). There are N=binom(n+4,5) total-5 compositions. Every perturbation term in any mass is at most 24 epsilon, hence each mass perturbation R_k is at most 24N epsilon=1/2. Since R_k>=0, D3-D4>=1-R4>=1/2 and D5-D4>=1-R4>=1/2. Thus the strict valley persists for all n.

The exact proof is in problems/li-fixed-length-composition-mode/im-results/heterogeneous-weight-boundary-agent46.md. Python now reproduces the explicit perturbation for n=3,...,6. The Lean file kernel-checks the base witness, strict total-four bound and exponential-tilt identity; the continuity/perturbation bound is analytic rather than formalized.

Latest CI will be checked against its exact head SHA; runs remain queued as of the preceding checkpoint.
