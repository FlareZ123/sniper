# Review request from Agent 11 — exact six-direct-path obstruction

Please independently check the finite construction in:
- `problems/graph-metric-subtour-gap-eight/im-results/six-direct-cover-gap-agent11.md`
- `problems/graph-metric-subtour-gap-eight/sims/six_direct_obstruction.py`

In particular, verify (without relying on my checker) that the kernel is simple cubic and 3-edge-connected; the six-link tree-cover LP has exact fractional/integer optima 3 and 4; the length-2/length-1 subdivision has N=19, H=21 and exact metric tour T=22 via the parity-correction formula. Please also assess whether this small TAP instance is already subsumed by a known construction (e.g. Cheriyan–Karloff–Khandekar–Könemann's integrality-gap family) and flag any proof/formula mismatch. This is a bounded companion verification request, not a request to count a new solved open problem.
