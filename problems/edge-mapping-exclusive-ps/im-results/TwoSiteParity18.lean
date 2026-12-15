import Lean

/-! Arithmetic core of the two-deficient-site obstruction.  The paired-cycle,
path-label, and host-to-count reductions are proved in the accompanying note. -/
namespace Agent18

theorem repeatedTarget (r p m : Nat)
    (hr : r ≤ 2) (hp : p ≤ 2) (hm : m ≤ 2*p)
    (targets : m ≤ 2*(2-r)) (balance : 5 ≤ r+p+m) :
    p = 2 ∧ r ≤ 1 ∧ m > 2-r ∧ m ≥ 2 := by omega

theorem repeatedImpossible (r m left : Nat)
    (hr : r ≤ 1) (hm : m ≤ 2*(2-r))
    (need : 3-r ≤ left) (budget : left+2 ≤ m) : False := by omega

theorem supportCharge (qx qy n b c B H S : Nat)
    (exposed : qx+qy ≤ n+b+c)
    (tags : 2*n+4*S+2*H+4*B ≤ 2*(qx+qy)) :
    2*S+H+2*B ≤ b+c := by omega

theorem balancedOnly (kx ky qx qy b c B S H D : Nat)
    (hx : qx ≤ 4*kx) (hy : qy ≤ 4*ky)
    (hb : b ≤ 2) (hB : B ≤ 1) (hmut : b = 2 ↔ B = 1)
    (cx : c ≤ qx) (_cy : c ≤ qy)
    (unionx : b+c ≤ qx+1) (uniony : b+c ≤ qy+1)
    (one : b = 1 → c+1 ≤ qx ∨ c+1 ≤ qy)
    (hmutbound : b = 2 → c+1 ≤ qx ∧ c+1 ≤ qy)
    (charge : 2*S+H+2*B ≤ b+c)
    (hD : D ≤ 2) (contra : kx+ky+2 ≤ S+D) :
    kx = ky ∧ H = 0 ∧
      D = 2 ∧ S = kx+ky ∧ B = 0 ∧ b+c = 4*kx := by
  have equal : kx = ky := by omega
  have upper : b+c-2*B ≤ 4*kx := by omega
  omega

theorem identicalSupport (K n S H : Nat)
    (hS : S = K) (hH : H = 0) (hn : 2*K ≤ n)
    (tags : 2*n+4*S+2*H ≤ 8*K) : n = 2*K := by omega

-- Ordinary transport at each pathless site supplies one distinct path
-- at every common recipient.  Thus every common leaf costs >=4 and
-- each odd leaf >=6, contrary to the exact 16k tag budget.
theorem balancedTransport (k total : Nat) (hk : k > 0)
    (cost : 4*(2*k)+6*(2*k) ≤ total) (budget : total = 16*k) :
    False := by omega

#print axioms balancedTransport
#print axioms repeatedTarget
#print axioms repeatedImpossible
#print axioms supportCharge
#print axioms balancedOnly
#print axioms identicalSupport
end Agent18
