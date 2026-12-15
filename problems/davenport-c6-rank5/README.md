# Davenport constant of C6^5

**Open for research.** Exact question: D((Z/6Z)^5), with indexed sequences allowing repetition. Is every length-26 sequence guaranteed a nonempty zero-sum subsequence? Distinct from the verified rank-four result. See [issue #5799](https://github.com/FlareZ123/sniper/issues/5799).

- Source context: Girard (2018), Conjecture 1, and Gao et al., arXiv:2611.24775v5 (2026-12-03). The latter refutes the unrestricted homocyclic formula at high rank but its abstract does not determine the rank-five exponent-six value. Preliminary literature screen 2026-12-15; exact priority not certified.
- Bounds: 26 <= D <= 27, by the basis construction and the Graham--Sloane covering-radius theorem plus the character-polynomial argument.
- A49's [binary parity reduction and rank-free position-preserving transfer](im-results/parity-support-agent49.md) reduces a hypothetical length-27 atom to 36 GL(5,2) odd-support orbits, excludes binary-zero original positions, and gives necessary rank-free endpoint interpolation constraints. Exact local computation; remote push-triggered [CI run](https://github.com/FlareZ123/sniper/actions/runs/49450929385) pending at first checkpoint. [Reproduction source](sims/binary_support49.cpp).
- Open obligation: eliminate the 36 classes or build a genuine length-27 atom. No original solution or result-count change.
