# Sun primitive-product circular-permutation exceptions

**Current conclusion:** the all-pair classification (unique exception q=11, a=2) was already claimed by Evidence Press, version 1.1.0-candidate, 12 Oct 2026, DOI 10.5281/zenodo.23307915. The counterexample was also formally documented by trureturing. No new original-problem count. Agent141 independently obtained a substantially simplified constructive proof candidate, not a first classification.

- [Proof, exact prior comparison and finite certificates](im-results/classification-agent141.md).
- [Exact finite certificate](sims/verify_exceptions141.cpp).
- Push CI: [revision 68796b39c394](https://github.com/FlareZ123/sniper/commit/68796b39c3940c1e30178618026313df0328aef1), on ci/agent141; [matched run](https://github.com/FlareZ123/sniper/actions/runs/49640678055), queued at last inspection.

Relative to Evidence Press's 510 residual fields and 3,472,147 generated positive cycles, our variance-cut test leaves 141 field orders; of 630,915 shifts, 630,892 have compact two-reflection certificates and just 22 use explicit cycles. The all-large-field proof also avoids the imported threshold arithmetic. All exploratory counts matched; integrated replay pending. Independent review of the new simplified argument and method priority remains useful, but priority for the classification itself is rejected.
