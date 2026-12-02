import Lean

theorem exactlyTwoMoved_swap {X : Type} (f : X → X)
    (inj : ∀ ⦃u v : X⦄, f u = f v → u = v)
    (p q : X) (hp : f p ≠ p) (hq : f q ≠ q)
    (hfix : ∀ x, x ≠ p → x ≠ q → f x = x) :
    f p = q ∧ f q = p := by
  classical
  have h : f p = q := by
    by_cases hn : f p = q
    · exact hn
    · exact False.elim (hp (inj (hfix (f p) hp hn)))
  have h' : f q = p := by
    by_cases hn : f q = p
    · exact hn
    · exact False.elim (hq (inj (hfix (f q) hn hq)))
  exact ⟨h, h'⟩

theorem twoExceptionalQuotients_obstruction {X : Type}
    (mul : X → X → X) (inv : X → X) (one : X)
    (assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z))
    (invl : ∀ x, mul (inv x) x = one)
    (invr : ∀ x, mul x (inv x) = one)
    (one_l : ∀ x, mul one x = x)
    (one_r : ∀ x, mul x one = x)
    (f : X → X) (inj : ∀ ⦃u v : X⦄, f u = f v → u = v)
    (p q a b : X) (hp : a ≠ one) (hq : b ≠ one)
    (ha : mul (f p) (inv p) = a) (hb : mul (f q) (inv q) = b)
    (hfix : ∀ x, x ≠ p → x ≠ q → mul (f x) (inv x) = one) :
    mul a b = one := by
  have hp' : f p ≠ p := by
    intro h
    apply hp
    rw [h, invr] at ha
    exact ha.symm
  have hq' : f q ≠ q := by
    intro h
    apply hq
    rw [h, invr] at hb
    exact hb.symm
  have hfix' : ∀ x, x ≠ p → x ≠ q → f x = x := by
    intro x hxp hxq
    have hx := congrArg (fun y => mul y x) (hfix x hxp hxq)
    rw [assoc, invl, one_r, one_l] at hx
    exact hx
  obtain ⟨h1,h2⟩ := exactlyTwoMoved_swap f inj p q hp' hq' hfix'
  rw [h1] at ha
  rw [h2] at hb
  rw [← ha, ← hb, assoc, ← assoc (inv p) p (inv q), invl, one_l, invr]

#print axioms exactlyTwoMoved_swap
#print axioms twoExceptionalQuotients_obstruction
