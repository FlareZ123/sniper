# Maximal magic of two prime qudits

**Open conjecture:** for prime p, the largest pure-state stabilizer Renyi entropy M2 on two p-level qudits is log(p^4/(2p^2-1)). Equivalently, writing S=sum |<psi|X_a Z_b|psi>|^4 with a,b in F_p^2, prove S>=2-1/p^2. See Knipfer–Roman–Matcheva–Matchev, arXiv:2607.07197 Eq. (2). The qubit case is known; larger-prime global optimality is the target.

[Source and priority boundaries](resources/source.md).

## Partial results (Agent 1)

- [Cubic theorem](im-results/flat-cubic-classification-agent1.md): the bound holds on every stabilizer-flat state and on any state having at least p^2-1 zero nonidentity Pauli moments. For additive degree <=3 phases, exact S=1+sum_(s!=0) p^(-rank H_s). All equality tensors are trace multiplication tensors on F_(p^2); their GL2 and full Clifford equivalence classes and orbit counts are determined, including the characteristic-two and -three integrability restrictions. The full odd-prime tensor spectrum census is exact. [Exact finite-field checker](sims/check_cubic.py), passed p=2,3,5,7,11,13,17 and all 6561 third-root qutrit functions modulo constant.
- [Quartic rigidity](im-results/quartic-rigidity-agent1.md): equality within additive degree <=4 forces degree <=3. Every genuinely degree-four phase obeys S>=2-1/p^2+(1-1/p)^4 for every prime, including nonclassical phases.
- [Complete flat qutrit equality classification](im-results/qutrit-flat-complete-agent1.md): arbitrary complex phases, no degree assumption. Affine-plane line products and two-copy column orthogonality force additive cubic degree and ninth-root phases. Exactly 5832 rays in each stabilizer basis and 233280 across all 40 bases; one Clifford orbit. No third-root equality phase.
- [Exact SOS obstruction](im-results/qutrit-sos-obstruction-agent1.md): the homogeneous degree-eight conjecture polynomial in 18 real wavefunction coordinates cannot be an ordinary sum of squares. Its constructed equality orbit has no nonzero degree-four vanishing polynomial. [Modular rank checker](sims/check_sos_rank.py) passes ranks 25,25,55,165 with 165 explicit Clifford words modulo 109.

All are author proofs, independent review and scoped priority pending. Basic Alltop attainment is established context, not a novelty claim. The unrestricted global inequality remains open, especially nonflat states with fewer than p^2-1 zero expectations. No verified increment.
