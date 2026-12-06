import Std

namespace ClawLeading70

-- The arithmetic of the local low-cost classification.  v is the total
-- order of the t internal active components, b the number of deleted edges,
-- f the number of comparison rows, and r the modular rank.
theorem odd_cell_cost (v t b r : Nat) (hv : 7 ≤ v) (ht : 1 ≤ t)
    (hb : v+t+1 ≤ b) (hr : 1 ≤ r) : 10 ≤ b+r := by omega

theorem four_cell_cost (v t b r : Nat) (hv : 8 ≤ v) (ht : 1 ≤ t)
    (hb : v+t+1 ≤ b) : 10 ≤ b+r := by omega

theorem claw_low_cost (v t b f r : Nat) (ht : 1 ≤ t) (hv : t+3 ≤ v)
    (hb : v+t+1 ≤ b) (hf : 3 ≤ f) (hr : 1 ≤ r)
    (hrf : f ≤ r+t) (hc : b+r ≤ 8) :
    v=4 ∧ t=1 ∧ b=6 ∧ f=3 ∧ r=2 := by omega

-- The full comparison matrix on an isolated claw is the off-diagonal
-- all-ones 3 by 3 matrix; this gives an exact group-kernel parametrization
-- using just the additive inverse and cancellation, independently of h.
theorem claw_kernel (x y z : Int) (m : Nat) (hm : 0 < m) :
    ((x+y) % (m:Int)=0 ∧ (x+z) % (m:Int)=0 ∧ (y+z) % (m:Int)=0) ↔
    (y % (m:Int)=x % (m:Int) ∧ z % (m:Int)=x % (m:Int) ∧
      (2*x) % (m:Int)=0) := by
  constructor
  · intro h
    have hxy := h.1
    have hxz := h.2.1
    have hyz := h.2.2
    constructor
    · have he : y-x=(y+z)-(x+z) := by omega
      have hd : (y-x) % (m:Int)=0 := by
        rw [he, Int.sub_emod, hxz, hyz]; simp
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero).2 (hd)
    · constructor
      · have he : z-x=(y+z)-(x+y) := by omega
        have hd : (z-x) % (m:Int)=0 := by
          rw [he, Int.sub_emod, hyz, hxy]; simp
        exact (Int.emod_eq_emod_iff_emod_sub_eq_zero).2 hd
      · have he : 2*x=(x+y)+(x+z)-(y+z) := by omega
        rw [he, Int.sub_emod, Int.add_emod, hxy, hxz, hyz]; simp
  · rintro ⟨hy,hz,h2⟩
    have he : x+x=2*x := by omega
    have hh : (x % (m:Int)+x % (m:Int)) % (m:Int)=0 := by
      rw [← Int.add_emod, he]; exact h2
    constructor
    · rw [Int.add_emod, hy]; exact hh
    · constructor
      · rw [Int.add_emod, hz]; exact hh
      · rw [Int.add_emod, hy, hz]; exact hh

#print axioms odd_cell_cost
#print axioms four_cell_cost
#print axioms claw_low_cost
#print axioms claw_kernel

end ClawLeading70
