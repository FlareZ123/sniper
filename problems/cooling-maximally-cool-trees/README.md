# Characterizing maximally cool trees

**Status: candidate complete recursive/algorithmic characterization; independent review and novelty assessment pending.** Source: Bonato et al., arXiv:2606.12330v1, Section 7 first open direction.

For an oriented diametral path, all off-path rooted branches have exact local weak-minimum-label profiles. The tree is maximally cool iff for some oriented path these profiles partition the remaining time slots. Explicit bottom-up recursion and bounded-window sweep give FPT recognition in minimum off-diameter-path height. For caterpillars, the characterization simplifies to an interval leaf-count Hall condition testable in linear time.

- [Proof and characterization](im-results/local-profile-characterization-agent24.md)
- [Exact implementation and independent small-tree census](sims/check_maximally_cool.py) (5,446 trees, 17,416 oriented caterpillar-path comparisons).
