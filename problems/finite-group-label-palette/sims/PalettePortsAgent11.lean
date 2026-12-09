import Std.Tactic

theorem residueTranslateInjective (q x a b : Nat)
    (hx : x < q) (ha : a < q) (hb : b < q)
    (h : (x+a)%q = (x+b)%q) : a=b := by
  have hh := Nat.add_mod_eq_add_mod_right (q-x) h
  have hxa : x+a+(q-x) = a+q := by omega
  have hxb : x+b+(q-x) = b+q := by omega
  rw [hxa,hxb] at hh
  simpa [Nat.add_mod, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using hh

theorem nonzeroFirstLabel (q x b : Nat) (hx : x < q)
    (hx0 : 0 < x) (hb : b < q) : (x+b)%q ≠ b := by
  intro h
  have h' : (b+x)%q = (b+0)%q := by
    rw [Nat.add_comm b x, h, Nat.add_zero, Nat.mod_eq_of_lt hb]
  have := residueTranslateInjective q b x 0 hb hx (by omega) h'
  omega

theorem portGadget (q x y z w : Nat)
    (hx : x < q) (hx0 : 0 < x)
    (hy : y < q) (hz : z < q) (hyz : y ≠ z) :
    ∃ b, (b = y ∨ b = z) ∧ (x + b) % q ≠ w ∧ (x + b) % q ≠ b := by
  by_cases he : (x+y)%q = w
  · refine ⟨z, Or.inr rfl, ?_, nonzeroFirstLabel q x z hx hx0 hz⟩
    intro hz'
    exact hyz (residueTranslateInjective q x y z hx hy hz (he.trans hz'.symm))
  · exact ⟨y, Or.inl rfl, he, nonzeroFirstLabel q x y hx hx0 hy⟩

theorem digitSeparation (p a b u v : Nat)
    (h : a % p ≠ b % p) : a + p*u ≠ b + p*v := by
  intro hEq
  have hh := congrArg (fun x : Nat => x % p) hEq
  rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left] at hh
  exact h hh

theorem baselineElimination (q t a b : Nat) : (b + q*t*a)%q = b%q := by
  rw [Nat.mul_assoc, Nat.add_mul_mod_self_left]

#print axioms residueTranslateInjective
#print axioms nonzeroFirstLabel
#print axioms portGadget
#print axioms digitSeparation
#print axioms baselineElimination
