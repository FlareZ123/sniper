import Std

/-! Core-Lean certificate for the new three-neighbour modular cancellation.
The graph-to-matrix reduction and real Schur inequalities are separate proofs.
All statements here are exact integer arithmetic, with explicit unit witnesses. -/
namespace Agent68.CubicAllPoles

theorem unit_cancel (m a u v : Int)
    (hu : m ∣ u*v-1) (h : m ∣ a*u) : m ∣ a := by
  obtain ⟨k,hk⟩ := hu
  obtain ⟨l,hl⟩ := h
  refine ⟨l*v-a*k, ?_⟩
  calc
    a = (a*u)*v - a*(u*v-1) := by grind
    _ = m*(l*v-a*k) := by rw [hl,hk]; grind

theorem offdiag_first (m A B C x y z ix iy i2 : Int)
    (ux : m ∣ x*ix-1) (uy : m ∣ y*iy-1) (u2 : m ∣ 2*i2-1)
    (h1 : m ∣ A*y+B*z) (h2 : m ∣ A*x+C*z)
    (h3 : m ∣ B*x+C*y) : m ∣ A := by
  obtain ⟨k1,e1⟩ := h1
  obtain ⟨k2,e2⟩ := h2
  obtain ⟨k3,e3⟩ := h3
  have h : m ∣ 2*A*x*y := by
    refine ⟨x*k1+y*k2-z*k3, ?_⟩
    calc
      2*A*x*y = x*(A*y+B*z)+y*(A*x+C*z)-z*(B*x+C*y) := by grind
      _ = m*(x*k1+y*k2-z*k3) := by rw [e1,e2,e3]; grind
  have hxy : m ∣ 2*A*x := unit_cancel m (2*A*x) y iy uy h
  have hx : m ∣ 2*A := unit_cancel m (2*A) x ix ux hxy
  apply unit_cancel m A 2 i2 u2
  rwa [Int.mul_comm]

theorem all_offdiagonal_zero (m A B C x y z ix iy iz i2 : Int)
    (ux : m ∣ x*ix-1) (uy : m ∣ y*iy-1) (uz : m ∣ z*iz-1)
    (u2 : m ∣ 2*i2-1)
    (h1 : m ∣ A*y+B*z) (h2 : m ∣ A*x+C*z)
    (h3 : m ∣ B*x+C*y) : m ∣ A ∧ m ∣ B ∧ m ∣ C := by
  refine ⟨offdiag_first m A B C x y z ix iy i2 ux uy u2 h1 h2 h3, ?_, ?_⟩
  · apply offdiag_first m B A C x z y ix iz i2 ux uz u2
    · rwa [Int.add_comm]
    · exact h3
    · exact h2
  · apply offdiag_first m C A B y z x iy iz i2 uy uz u2
    · rwa [Int.add_comm]
    · rwa [Int.add_comm]
    · exact h1

theorem overlap_union_gap (q1 q2 q3 : Nat)
    (h1 : q1 ≤ 411) (h2 : q2 ≤ 548) (h3 : q3 ≤ 548) :
    3*1219 > 2067+q1+q2+q3 := by omega

theorem cycle_path_gap (f q1 q2 diff : Nat)
    (hf : f ≤ 220) (hq : q1+q2+diff ≤ 1351) :
    f+q1+q2+diff < 4*1219-3286 := by omega

-- Explicit lifting of a unit witness modulo p to a unit witness modulo p².
theorem lift_unit (p r s k : Int) (h : r*s=1+p*k) :
    p*p ∣ r*(s*(1-p*k))-1 := by
  refine ⟨-k*k, ?_⟩
  calc
    r*(s*(1-p*k))-1 = (r*s)*(1-p*k)-1 := by grind
    _ = p*p*(-k*k) := by rw [h]; grind

end Agent68.CubicAllPoles
