import Std

namespace LowBlockGroups96

def maxExp : List Nat → Nat
  | [] => 0
  | a::as => max a (maxExp as)

def coordOrder (p : Nat) : List Nat → Nat
  | [] => 1
  | a::as => Nat.lcm (p^a) (coordOrder p as)

theorem lcm_pow_max (p a b : Nat) : Nat.lcm (p^a) (p^b) = p^(max a b) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.max_eq_right h, Nat.lcm_eq_right (Nat.pow_dvd_pow p h)]
  · rw [Nat.max_eq_left h, Nat.lcm_eq_left (Nat.pow_dvd_pow p h)]

theorem coordOrder_eq_pow_max (p : Nat) (as : List Nat) :
    coordOrder p as = p^(maxExp as) := by
  induction as with
  | nil => simp [coordOrder, maxExp]
  | cons a as ih => simp only [coordOrder, maxExp, ih, lcm_pow_max]

theorem maxExp_mem (a : Nat) (as : List Nat) : maxExp (a::as) ∈ a::as := by
  induction as generalizing a with
  | nil => simp [maxExp]
  | cons b bs ih =>
    simp only [maxExp] at ih ⊢
    rcases Nat.le_total a (max b (maxExp bs)) with h | h
    · rw [Nat.max_eq_right h]
      exact List.mem_cons.mpr (Or.inr (ih b))
    · rw [Nat.max_eq_left h]
      exact List.mem_cons.mpr (Or.inl rfl)

theorem one_coordinate_attains (p a : Nat) (as : List Nat) :
    ∃ b ∈ a::as, coordOrder p (a::as) = p^b := by
  exact ⟨maxExp (a::as), maxExp_mem a as, coordOrder_eq_pow_max p (a::as)⟩

-- Complement of a stabilizer image in an elementary abelian determinant quotient.
-- If |H|=|A|*|Q| and |Q|=|S|*|Q'|, the inverse image of Q' has exactly |H:S| elements.
theorem regular_subgroup_size (a q s q' h : Nat) (hh : h = a*q) (hq : q = s*q') :
    h = (a*q')*s := by
  rw [hh,hq]
  simp [Nat.mul_comm, Nat.mul_left_comm]

#print axioms lcm_pow_max
#print axioms coordOrder_eq_pow_max
#print axioms maxExp_mem
#print axioms one_coordinate_attains
#print axioms regular_subgroup_size
end LowBlockGroups96
