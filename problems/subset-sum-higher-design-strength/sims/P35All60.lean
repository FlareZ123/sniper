import Std.Tactic

theorem modNine1 (n u : Int) (hn : n % 3 = 0) (hu : u % 3 = 0) :
    n*n-18*n*u+21*n+20*u*u-30 ≠ 0 := by
  obtain ⟨a, ha⟩ : ∃ a : Int, n = 3*a := ⟨n/3, by omega⟩
  obtain ⟨b, hb⟩ : ∃ b : Int, u = 3*b := ⟨u/3, by omega⟩
  intro h
  rw [ha,hb] at h
  clear ha hb hn hu
  have h' : 9*(a*a-18*a*b+7*a+20*b*b) = 30 := by grind
  omega

theorem modNine2 (n u : Int) (hn : n % 3 = 0) (hu : u % 3 = 0) :
    3*n*n-22*n*u+21*n+20*u*u-30 ≠ 0 := by
  obtain ⟨a, ha⟩ : ∃ a : Int, n = 3*a := ⟨n/3, by omega⟩
  obtain ⟨b, hb⟩ : ∃ b : Int, u = 3*b := ⟨u/3, by omega⟩
  intro h
  rw [ha,hb] at h
  clear ha hb hn hu
  have h' : 9*(3*a*a-22*a*b+7*a+20*b*b) = 30 := by grind
  omega

theorem firstMargins (m : Nat) (hm : 243 ≤ m) :
    588*384 < m^3 ∧ 4608*46080 < m^4 ∧ 25*256*40320 < 4*m^4 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h4 := Nat.pow_le_pow_left hm 4
  omega

theorem digitMargins (m : Nat) (hm : 135 ≤ m) :
    900^2 < m^3 ∧ 18000^2 < m^5 ∧ 28800^2 < m^5 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h5 := Nat.pow_le_pow_left hm 5
  omega

theorem terminal3 (f : Nat) (hf : 4 ≤ f) :
    5*3^f-1 > 66*f+36 := by
  obtain ⟨a, rfl⟩ : ∃ a, f=4+a := ⟨f-4, by omega⟩
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.add_succ, Nat.pow_succ]; omega

theorem terminal5 (f : Nat) (hf : 4 ≤ f) :
    3*5^f-1 > 330*f+240 := by
  obtain ⟨a, rfl⟩ : ∃ a, f=4+a := ⟨f-4, by omega⟩
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.add_succ, Nat.pow_succ]; omega

def lead (l C : Nat) : Nat := ((List.range 17).map (·+1)).countP (fun i =>
  i%3 != 0 && ((4+9*l+27*40-i*((9*C+1)/2))%27) ≤ 17-i)

theorem doubleTruncation :
    (lead 0 1,lead 0 3,lead 0 5) = (4,3,5) ∧
    (lead 1 1,lead 1 3,lead 1 5) = (5,3,4) ∧
    (lead 2 1,lead 2 3,lead 2 5) = (3,6,3) := by decide

#print axioms modNine1
#print axioms modNine2
#print axioms firstMargins
#print axioms digitMargins
#print axioms terminal3
#print axioms terminal5
#print axioms doubleTruncation
