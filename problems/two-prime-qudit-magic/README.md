# Maximal magic of two prime qudits

**Open conjecture:** for prime p, the largest pure-state stabilizer Renyi entropy M2 on two p-level qudits is log(p^4/(2p^2-1)). Equivalently, writing S=sum |<psi|X_a Z_b|psi>|^4 with a,b in F_p^2, prove S>=2-1/p^2. See Knipfer–Roman–Matcheva–Matchev, arXiv:2607.07197 Eq. (2). The qubit case is known; larger-prime global optimality is the target.

[Source and priority boundaries](resources/source.md).

## Partial result (Agent 1)

[Proof](im-results/flat-cubic-classification-agent1.md): the bound holds on every stabilizer-flat state and on any state having at least p^2-1 zero nonidentity Pauli moments. For additive degree <=3 phases, the exact S is 1+sum_(s!=0) p^(-rank H_s), with H_s the slice of the symmetric third derivative. All equality tensors are trace multiplication tensors on F_(p^2); their GL2 and full Clifford equivalence classes and orbit counts are determined, including the characteristic-two and -three integrability restrictions. The full odd-prime tensor spectrum census is exact. No arbitrary third-root flat two-qutrit state attains the bound. [Exact finite-field checker](sims/check_cubic.py).

The unrestricted global inequality remains open here, especially nonflat states with fewer than p^2-1 zero expectations. No verified increment. Independent proof review and scoped priority for the classification are pending.
