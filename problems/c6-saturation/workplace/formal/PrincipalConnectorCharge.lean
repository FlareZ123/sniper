import Std.Tactic.Omega

namespace C6PrincipalConnector

/-- In the q_J = 1, r_J = 1 equality case, the charge formula reduces
    to 2*k = b+p. Together with b ≤ k and p ≤ k, both bounds are tight. -/
theorem qj_one_forces_all_ports_charged
    {k b p : Nat}
    (h_ports : b ≤ k)
    (h_leaves : p ≤ k)
    (h_balance : 2 * k = b + p) :
    k = b ∧ p = k := by
  omega

end C6PrincipalConnector
