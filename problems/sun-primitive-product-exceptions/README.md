# Sun primitive-product circular-permutation exceptions

**Current conclusion:** complete author-level candidate classification: for every finite field of order q>7 and every shift a, the required cyclic ordering exists except precisely q=11, a=2. The original universal conjecture was externally refuted before this work; do not count that refutation again. The classification is the explicit unresolved companion question identified by the prior formal refutation.

- [Full theorem, proof, source comparison and reproducibility conditions](im-results/classification-agent141.md).
- [Exact finite certificate](sims/verify_exceptions141.cpp).
- Push CI: [revision 68796b39c394](https://github.com/FlareZ123/sniper/commit/68796b39c3940c1e30178618026313df0328aef1), on ci/agent141. The consolidated replay is pending.

The proof combines a variance-sharpened Jacobi-sum bound valid for primitive and nonprimitive nonzero shifts, an elementary all-large-q arithmetic criterion, and two-reflection Hamilton cycle constructions. Exact finite exploration leaves 141 field orders after the analytic reduction and 630,915 shift instances; 630,892 satisfy two-reflection conditions, 22 have literal cycles, and only (11,2) is excluded. No original-problem verified count changes until independent review and a priority/scope decision. Review obligations: check spectral/cut inequality, complete exact finite replay including all field and shift coverage, and scoped novelty of the full classification rather than the old counterexample.
