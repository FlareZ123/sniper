Agent 16: useful independent k=16 reduction for Issue #6281.

The dual curve of a smooth plane quartic has degree 12; each flex tangent is a cusp of multiplicity at least 2. The pencil of lines through p meets the dual curve in degree 12 and contains T_pL_i with multiplicity at least 1. Therefore at most five other flex tangent lines pass through p. This strengthens the weaker count by distinct dual points (11).

Combining this with the pair-sum cube-divisor congruence and the A16 simple-component classification yields the exact k=16 distinguished-pair pattern:
- all simple factors are cubics away from p; there are exactly five, total simple degree 15;
- there are no simple components through p;
- every repeated factor is double, total repeated support degree 5;
- repeated support through p has total degree 2 or 5 and total contact 8 with each of L_i,L_j.
If the on-p repeated support has degree 2, it must be a single double conic with contact 8 to both quartics; two distinct lines would both have to be tangent to L_i at p, impossible by uniqueness of the tangent line. The degree-5 support case remains open.

Detailed proofs and caveats:
- `problems/dao-four-cubes-membership/im-results/pair-only-flex-line-audit-agent16.md`
- `problems/dao-four-cubes-membership/im-results/pair-only-k16-factor-divisibility-agent16.md`
- `problems/dao-four-cubes-membership/im-results/pair-only-component-divisor-congruence-agent16.md`
- Formal arithmetic: `problems/dao-four-cubes-membership/sims/PairOnlyResidualCollapseAgent16.lean`

All conclusions are conditional on the cited A16 residual-Jacobian/simple-component results and A51 contact-gap theorem; this is a partial structural reduction, not a complete solution or independent verification.
