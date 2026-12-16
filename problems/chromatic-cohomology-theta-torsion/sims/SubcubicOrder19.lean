import Std

namespace SubcubicOrder19

def budget (d : Nat) : Nat := 2^d-1

def high (ell d : Nat) : Nat := (ell+1)*budget d-1

def low (ell d : Nat) : Nat := (ell+1)*budget d

theorem budget_step (d : Nat) : budget (d+1) = 2*budget d+1 := by
  have h : 0 < 2^d := Nat.pow_pos (by decide : 0 < 2)
  unfold budget
  rw [Nat.pow_succ]
  omega

theorem budget_pos {d : Nat} (hd : 1 <= d) : 1 <= budget d := by
  cases d with
  | zero => omega
  | succ d => rw [budget_step]; omega

theorem budget_mono {d e : Nat} (h : d <= e) : budget d <= budget e := by
  induction h with
  | refl => exact Nat.le_refl _
  | @step e h ih => rw [budget_step]; omega

theorem low_pos (ell : Nat) {d : Nat} (hd : 1 <= d) : 1 <= low ell d := by
  have h := budget_pos hd
  have hh := Nat.mul_le_mul_left (ell+1) h
  simp at hh
  unfold low
  omega

theorem high_low (ell : Nat) {d : Nat} (hd : 1 <= d) : high ell d + 1 = low ell d := by
  have h := low_pos ell hd
  unfold high low at *
  omega

theorem high_base (ell : Nat) : high ell 1 = ell := by simp [high, budget]

theorem low_step (ell d : Nat) : low ell (d+1) = 2*low ell d + ell+1 := by
  unfold low
  rw [budget_step, Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc]
  rw [Nat.mul_comm (ell+1) 2, Nat.mul_assoc]
  omega

theorem high_step (ell d : Nat) : high ell (d+1) = ell+2*low ell d := by
  change low ell (d+1)-1 = _
  rw [low_step]
  omega

theorem cost_mono {ell d e : Nat} (h : d <= e) : low ell d <= low ell e ∧ high ell d <= high ell e := by
  have h' := Nat.mul_le_mul_left (ell+1) (budget_mono h)
  unfold low high; omega

theorem two_child_order {ell d u v n : Nat} (hu : low ell d <= u)
    (hv : low ell d <= v) (hn : ell+u+v <= n) : high ell (d+1) <= n := by
  rw [high_step]; omega

theorem high_descent {m D k a : Nat} (hD : 1 <= D) (hk : k-1 = (m-2)-(D-1)-1)
    (ha : (m-2)-(D-1) <= a-1) (ha1 : 1 <= a)
    (hmid : D+1 <= k ∧ k+1 <= m-D) : k = m-D-1 ∧ m-D <= a := by omega

theorem centroid_order {ell L n w : Nat} (hell : 3 <= ell)
    (hn : n < ell+3*L) (hw : 2*w <= n+2) : w < ell+2*L := by omega

theorem central_three_order {ell j i u v w n : Nat} (hji : j <= i)
    (hu : low ell i <= u) (hv : low ell i <= v) (hw : low ell i <= w)
    (hn : ell+u+v+w <= n) : ell+3*low ell j <= n := by
  have h := (cost_mono (ell:=ell) hji).1
  omega

theorem degree_three_formula (ell j : Nat) : ell+3*low ell j = (ell+1)*(3*budget j+1)-1 := by
  unfold low
  rw [Nat.mul_add, Nat.mul_one]
  rw [← Nat.mul_assoc 3 (ell+1) (budget j)]
  rw [Nat.mul_comm 3 (ell+1), Nat.mul_assoc]
  omega

theorem primitive_formula (ell j : Nat) : ell+2*low ell j = (ell+1)*budget (j+1)-1 := by
  rw [← high_step]
  rfl

theorem residual_incidence {q t r : Nat} (ht : 2 <= t) (hr : 2 <= r)
    (h : r*q <= (r-2)*(q+t-2)) : 2*q <= (r-2)*(t-2) := by
  have ht' : q+t-2 = q+(t-2) := by omega
  have hr' : r = (r-2)+2 := by omega
  rw [ht', Nat.mul_add] at h
  have he : r*q = (r-2)*q+2*q := by
    calc
      r*q = ((r-2)+2)*q := congrArg (fun z => z*q) hr'
      _ = (r-2)*q+2*q := Nat.add_mul _ _ _
  omega

#print axioms budget_step
#print axioms budget_pos
#print axioms budget_mono
#print axioms low_pos
#print axioms high_low
#print axioms high_base
#print axioms low_step
#print axioms high_step
#print axioms cost_mono
#print axioms two_child_order
#print axioms high_descent
#print axioms centroid_order
#print axioms central_three_order
#print axioms degree_three_formula
#print axioms primitive_formula
#print axioms residual_incidence

end SubcubicOrder19
