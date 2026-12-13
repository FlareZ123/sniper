import Std.Tactic

theorem scalarPolynomial (p n u a : Int) :
  n*((a*a-a)*n+2*a*(u-a)+p*(-a*a+a*p-2*a*u+2*a-p*u+u)) +
    2*p*(a*a-p*a+(p-1)*u*u) =
  (n-2*p)*(a*(a-1)*(n-p-u+a)+(p-a)*(p-a-1)*(u-a))-
    2*p*(p-1)*(u-a)*(n-p-u+a) := by grind

def foreign (p d a n u : Nat) : Bool :=
  let L : Int := ((a:Int)^2-a)*n+2*a*((u:Int)-a)+p*(-(a:Int)^2+a*p-2*a*u+2*a-p*u+u)
  let F : Int := n*L+2*p*((a:Int)^2-p*a+(p-1)*u*u)
  F % (d*d : Nat) != 0

theorem modNineSeven : ∀ a : Fin 6, ∀ n : Fin 3, ∀ u : Fin 3,
    foreign 7 3 (a.val+1) (3*n.val) (3*u.val) = true := by decide
theorem modTwentyFiveSeven : ∀ a : Fin 6, ∀ n : Fin 5, ∀ u : Fin 5,
    foreign 7 5 (a.val+1) (5*n.val) (5*u.val) = true := by decide
theorem modSevenFive : ∀ u : Fin 7, (2*u.val*u.val)%7 != 3 := by decide

theorem firstSevenMargins (m : Nat) (hm : 147 ≤ m) :
  1656*384 < m^3 ∧ 8640*46080 < m^4 ∧ 49*256*40320 < 4*m^4 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h4 := Nat.pow_le_pow_left hm 4
  omega

theorem digitSevenMargins (m : Nat) (hm : 243 ≤ m) :
  1764^2 < m^3 ∧ 35280^2 < m^5 ∧ 56448^2 < m^5 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h5 := Nat.pow_le_pow_left hm 5
  omega

theorem terminal37 (f : Nat) (hf : 4 ≤ f) :
  3*7^f-1 > 616*f+448 := by
  obtain ⟨a, rfl⟩ : ∃ a, f=4+a := ⟨f-4, by omega⟩
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.add_succ, Nat.pow_succ]; omega

theorem terminal57a (f : Nat) (hf : 3 ≤ f) :
  7*5^f-1 > 150*f+80 := by
  obtain ⟨a, rfl⟩ : ∃ a, f=3+a := ⟨f-3, by omega⟩
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.add_succ, Nat.pow_succ]; omega

theorem terminal57b (f : Nat) (hf : 3 ≤ f) :
  5*7^f-1 > 308*f+168 := by
  obtain ⟨a, rfl⟩ : ∃ a, f=3+a := ⟨f-3, by omega⟩
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.add_succ, Nat.pow_succ]; omega

#print axioms scalarPolynomial
#print axioms modNineSeven
#print axioms modTwentyFiveSeven
#print axioms modSevenFive
#print axioms firstSevenMargins
#print axioms digitSevenMargins
#print axioms terminal37
#print axioms terminal57a
#print axioms terminal57b
