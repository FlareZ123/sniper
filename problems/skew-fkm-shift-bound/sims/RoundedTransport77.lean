import Std

namespace RoundedTransport77

def step (l h k : Nat) : Nat := (h*k+l-1)/l

theorem step_bounds (l h k : Nat) (hl : 0<l) (hh : l≤h) :
    k≤step l h k ∧ h*k≤l*step l h k ∧ l*step l h k<h*k+l := by
  have hdiv := Nat.mod_add_div (h*k+l-1) l
  have hmod := Nat.mod_lt (h*k+l-1) hl
  let d := step l h k
  have heq : (h*k+l-1)%l+l*d=h*k+l-1 := by
    dsimp [d,step]
    exact hdiv
  have h1 : h*k≤l*d := by omega
  have h2 : l*d<h*k+l := by omega
  have h3 : l*k≤h*k := Nat.mul_le_mul_right k hh
  have h4 : l*k≤l*d := Nat.le_trans h3 h1
  have h5 : k≤d := by
    by_cases hkd : k≤d
    · exact hkd
    · have hlt : d<k := by omega
      have hh' := Nat.mul_lt_mul_of_pos_left hlt hl
      omega
  exact ⟨h5,h1,h2⟩

-- Affine difference: nonnegative leading coefficient and constant in the
-- range permitting an integral shift allocation.
theorem affine_budget (l h k : Nat) (hl : 0<l) (hh : l≤h) :
    let d := step l h k
    let e := l*d-h*k
    e≤l*(d-k) := by
  dsimp
  have hb := step_bounds l h k hl hh
  have h1 : l*k≤h*k := Nat.mul_le_mul_right k hh
  rw [Nat.mul_sub_left_distrib]
  omega

theorem affine_radix (A m e : Nat) (hA:0<A) (he:e≤A*m) :
    let q := e/A
    let r := e%A
    A*q+r=e ∧ q+(if r=0 then 0 else 1)≤m ∧ r<A := by
  dsimp
  have hm := Nat.mod_add_div e A
  have hr := Nat.mod_lt e hA
  have hq : e/A≤m := by
    by_cases hqm : e/A≤m
    · exact hqm
    · have hlt : m<e/A := by omega
      have hh := Nat.mul_lt_mul_of_pos_left hlt hA
      omega
  constructor
  · omega
  constructor
  · split
    · omega
    · have hne : e%A≠0 := by assumption
      by_cases hqm : e/A+1≤m
      · exact hqm
      · have hqeq : e/A=m := by omega
        rw [hqeq] at hm
        omega
  · exact hr

end RoundedTransport77

#print axioms RoundedTransport77.step_bounds
#print axioms RoundedTransport77.affine_budget
#print axioms RoundedTransport77.affine_radix
