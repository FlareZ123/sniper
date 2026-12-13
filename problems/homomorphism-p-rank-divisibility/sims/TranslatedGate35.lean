import Std

/-! Supporting kernels for translated exclusive gates. The field
hypotheses are explicit operations and solvability laws, so the cone
lemma is polymorphic. The finite-group and graph construction is prose. -/
namespace TranslatedGate35

variable {F : Type} (z : F) (add mul : F → F → F)
  (C : F → F → Prop)

/-- A proper scalar-invariant cone containing both axes cannot contain a
translated union of the axes unless its translating vector is zero. -/
theorem proper_cone_cross
    (axes : ∀ a, C a z ∧ C z a)
    (scale : ∀ r x y, r ≠ z → (C (mul r x) (mul r y) ↔ C x y))
    (solveMul : ∀ a b, a ≠ z → b ≠ z → ∃ r, r ≠ z ∧ mul r a = b)
    (solveAdd : ∀ a b, ∃ t, add a t = b)
    (zeroAdd : ∀ a, add z a = a)
    (x₀ y₀ : F) (blocked : ¬ C x₀ y₀) (u v : F) :
    (∀ a, C (add u a) v ∧ C u (add v a)) ↔ u = z ∧ v = z := by
  have hx : x₀ ≠ z := by
    intro h
    apply blocked
    rw [h]
    exact (axes y₀).2
  have hy : y₀ ≠ z := by
    intro h
    apply blocked
    rw [h]
    exact (axes x₀).1
  constructor
  · intro h
    constructor
    · by_cases hu : u = z
      · exact hu
      exfalso
      obtain ⟨r, hr, hru⟩ := solveMul x₀ u hx hu
      obtain ⟨a, ha⟩ := solveAdd v (mul r y₀)
      have hc := (h a).2
      rw [ha, ← hru] at hc
      exact blocked ((scale r x₀ y₀ hr).mp hc)
    · by_cases hv : v = z
      · exact hv
      exfalso
      obtain ⟨r, hr, hrv⟩ := solveMul y₀ v hy hv
      obtain ⟨a, ha⟩ := solveAdd u (mul r x₀)
      have hc := (h a).1
      rw [ha, ← hrv] at hc
      exact blocked ((scale r x₀ y₀ hr).mp hc)
  · rintro ⟨rfl, rfl⟩ a
    simpa only [zeroAdd] using axes a

/-- Nonzero selector permits all translations along each coordinate axis. -/
theorem selector_cross
    (axes : ∀ a, C a z ∧ C z a)
    (scale : ∀ r x y, r ≠ z → (C (mul r x) (mul r y) ↔ C x y))
    (solveMul : ∀ a b, a ≠ z → b ≠ z → ∃ r, r ≠ z ∧ mul r a = b)
    (solveAdd : ∀ a b, ∃ t, add a t = b)
    (zeroAdd : ∀ a, add z a = a)
    (mulZero : ∀ r, mul z r = z)
    (x₀ y₀ : F) (blocked : ¬ C x₀ y₀) (u v r : F) (hr : r ≠ z) :
    (∀ a, C (add u (mul a r)) v ∧ C u (add v (mul a r))) ↔
      u = z ∧ v = z := by
  constructor
  · intro h
    apply (proper_cone_cross z add mul C axes scale solveMul solveAdd zeroAdd x₀ y₀ blocked u v).mp
    intro a
    by_cases ha : a = z
    · rw [ha, ← mulZero r]
      exact h z
    · obtain ⟨s, _, hs⟩ := solveMul r a hr ha
      simpa only [hs] using h s
  · intro h a
    exact (proper_cone_cross z add mul C axes scale solveMul solveAdd zeroAdd x₀ y₀ blocked u v).mpr h (mul a r)

/-- The mask for a full cone (J=1), or a proper cone (J=0). -/
theorem mask_dichotomy (J : Int) (hJ : J = 0 ∨ J = 1) (b : Bool) :
    J + (1-J)*(if b then 1 else 0) = (if J = 1 ∨ b = true then 1 else 0) := by
  rcases hJ with rfl | rfl <;> cases b <;> decide

/-- A unit coefficient permits interpolation at X=p; the remaining
    difference is divisible by X-p in a polynomial representative.
    Here q-k*h=(X-p)*l is the exact monic-division identity. -/
theorem interpolation_split (X p q k h l : Int)
    (hdiv : q - k*h = (X-p)*l) :
    (X-1)*q = (X-1)*k*h + (X-1)*(X-p)*l := by
  have hq : q = k*h + (X-p)*l := by omega
  rw [hq,Int.mul_add,Int.mul_assoc,Int.mul_assoc]

/-- The first rank-at-least-two polynomial. -/
theorem W2 (X p : Int) : X*X - 1 - (p+1)*(X-1) = (X-1)*(X-p) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.add_mul]
  rw [Int.mul_comm p X]
  omega

/-- The triangular recurrence for W_k under X-power extension. -/
theorem W_recurrence (X p xk S : Int) :
    X*(xk-1-S*(X-1)) + S*(X-1)*(X-p) = X*xk-1-(1+p*S)*(X-1) := by
  grind

/-- A residual constant killed by p-1 vanishes at every p-power residue.
    The divisibility premise is the geometric-sum identity. -/
theorem final_constant (X p e M : Int)
    (hX : ∃ t, X-1 = (p-1)*t) (he : M ∣ (p-1)*e) : M ∣ (X-1)*e := by
  obtain ⟨t, ht⟩ := hX
  obtain ⟨a, ha⟩ := he
  refine ⟨a*t, ?_⟩
  rw [ht, Int.mul_assoc, Int.mul_comm t e, ← Int.mul_assoc, ha, Int.mul_assoc]

/-- Unit normalization can be cancelled in the residual cyclic equation. -/
theorem cancel_unit (d k e inv M t s : Int)
    (hunit : k*inv = 1+M*t) (hzero : d*k*e = M*s) : M ∣ d*e := by
  have h : (d*k*e)*inv = M*(s*inv) := by rw [hzero, Int.mul_assoc]
  have heq : (d*e)*(k*inv) = (d*k*e)*inv := by ac_rfl
  rw [← heq, hunit, Int.mul_add, Int.mul_one, ← Int.mul_assoc,
    Int.mul_comm (d*e) M, Int.mul_assoc] at h
  refine ⟨s*inv-d*e*t, ?_⟩
  rw [Int.mul_sub]
  omega

end TranslatedGate35

#print axioms TranslatedGate35.proper_cone_cross
#print axioms TranslatedGate35.selector_cross
#print axioms TranslatedGate35.mask_dichotomy
#print axioms TranslatedGate35.interpolation_split
#print axioms TranslatedGate35.W2
#print axioms TranslatedGate35.W_recurrence
#print axioms TranslatedGate35.final_constant
#print axioms TranslatedGate35.cancel_unit
