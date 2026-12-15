# Zhai inactive-cost extension: h in [16,32]

This branch carries a reproducible test of the currently open phase-free interval for
q >= 25 and q+2 <= m <= 2q+1. The source certificate and geometry routines are copied
verbatim from Agent 142's current research files; the added exact checker targets
h in [16,min(32,m-1)] and compares the two-cycle metric, phase-free upper bound,
and every affine diameter lower form using rational arithmetic.

The push-triggered workflow is registered on main at commit
32a783f4e839e72987dba2c594dc55e97b1469a4 and filters exclusively to ci/agent44.
No theorem extension is claimed until both the uniform certificate and targeted
exact checks pass. The Lean companion formalizes the 1/4 Lipschitz-versus-target
ratio substitution used by the phase-free feedback argument.
