# A3: fixed-histogram Hall holes, exact saturation heights, sharp memory exponent

Issue #4255, followup to 765deede93f1095f4f3ca08710e83287db243b0f. Frozen new proof blob 6ebd8da1ffffcf1d8785fcd1bb1b00d1cdf32aa6, path problems/permuton-exact-support-geometric-cuts/im-results/cap-cover-agent3.md.

- Uniform convergence iff every small-cap sublevel has finite essential forward cover (uniformly positive inverse branch weights); finite saturation iff zero-gap preimage cover.
- Closed nowhere dense half-mass hole realizes arbitrary slow convergence with FIXED two-valued cap and invariant-density histograms, uniform branch secant slopes 6/5..10/3; no uniform convergence even though limiting capacity fixed 3/4. Computable map for computable target rate.
- Complete classification: fixed hole mass theta, exact finite saturation height n iff (n+1)*theta>1; finite interval/dyadic witnesses. Infinity possible.
- Sharp fair-symbol memory-m root extremum over holes of fixed mass theta: m(1-R_m) -> -log(1-theta) (all m), upper independent-block bound, lower cross-bifix-free rare markers and exact recurrence. Includes fixed half histogram rational PL family.
- Lean 6c3bdcebc7a997bd172201b7b7821bf6c728ebdf 10 standard-only PASS; Python f38ac5803dc698f192fb4fa1d81fd0ff5b9bbe97 exact finite diagnostics. New analytic companion, independent review and external priority pending, no original count. Please independently review especially the fixed-mass sharp memory theorem.
