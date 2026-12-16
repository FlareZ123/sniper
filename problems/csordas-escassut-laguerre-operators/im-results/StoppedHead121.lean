import Std

namespace StoppedHead121

/-! Literal coefficient model of p -> (D-c)p, on rational coefficient
arrays. Finite support is certified by Degree. This file checks degree,
nonannihilation, and the inherited zero multiplicity; real-rootedness
and simplicity of new roots are proved analytically in the manuscript. -/

def Degree (p : Nat → Rat) (d : Nat) : Prop :=
  p d ≠ 0 ∧ ∀ j, d < j → p j = 0

def OrderZero (p : Nat → Rat) (l : Nat) : Prop :=
  p l ≠ 0 ∧ ∀ j, j < l → p j = 0

def mono (k : Nat) (j : Nat) : Rat := if j = k then 1 else 0

def step (c : Rat) (p : Nat → Rat) (j : Nat) : Rat :=
  ((j+1 : Nat) : Rat) * p (j+1) - c * p j

def factors : List Rat → (Nat → Rat) → (Nat → Rat)
  | [], p => p
  | c::cs, p => factors cs (step c p)

def zeros : List Rat → Nat
  | [] => 0
  | c::cs => (if c = 0 then 1 else 0) + zeros cs

private theorem cast_nz (k : Nat) (h : k ≠ 0) : (k : Rat) ≠ 0 := by
  intro e
  exact h (Rat.natCast_inj.mp (e.trans (show (0:Rat) = ((0:Nat):Rat) by decide)))

private theorem mul_nz (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  have h' := congrArg (fun x : Rat => a⁻¹*x) h
  simp only [← Rat.mul_assoc, Rat.inv_mul_cancel a ha, Rat.one_mul, Rat.mul_zero] at h'
  exact hb h'

theorem mono_degree (k : Nat) : Degree (mono k) k := by
  constructor
  · simp [mono]
  · intro j h
    simp [mono, show j ≠ k by omega]

theorem mono_order (k : Nat) : OrderZero (mono k) k := by
  constructor
  · simp [mono]
  · intro j h
    simp [mono, show j ≠ k by omega]

theorem nonzero_factor_degree (c : Rat) (p : Nat → Rat) (d : Nat)
    (hc : c ≠ 0) (hp : Degree p d) : Degree (step c p) d := by
  constructor
  · simp only [step, hp.2 (d+1) (by omega), Rat.mul_zero, Rat.sub_eq_add_neg, Rat.zero_add]
    intro h
    have hh := congrArg (fun x : Rat => -x) h
    rw [Rat.neg_neg, Rat.neg_zero] at hh
    exact mul_nz c (p d) hc hp.1 hh
  · intro j h
    simp only [step, hp.2 j h, hp.2 (j+1) (by omega), Rat.mul_zero, Rat.sub_self]

theorem derivative_degree (p : Nat → Rat) (d : Nat)
    (hp : Degree p (d+1)) : Degree (step 0 p) d := by
  constructor
  · simp only [step, Rat.zero_mul, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
    exact mul_nz _ _ (cast_nz (d+1) (by omega)) hp.1
  · intro j h
    simp only [step, hp.2 (j+1) (by omega), Rat.mul_zero, Rat.zero_mul, Rat.sub_self]

theorem inherited_order_drop (c : Rat) (p : Nat → Rat) (l : Nat)
    (hp : OrderZero p (l+1)) : OrderZero (step c p) l := by
  constructor
  · simp only [step, hp.2 l (by omega), Rat.mul_zero, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
    exact mul_nz _ _ (cast_nz (l+1) (by omega)) hp.1
  · intro j h
    simp only [step, hp.2 j (by omega), hp.2 (j+1) (by omega), Rat.mul_zero, Rat.sub_self]

theorem factors_degree (cs : List Rat) (p : Nat → Rat) (d : Nat)
    (hp : Degree p d) (hz : zeros cs ≤ d) : Degree (factors cs p) (d - zeros cs) := by
  induction cs generalizing p d with
  | nil => simpa [factors,zeros] using hp
  | cons c cs ih =>
    by_cases hc : c = 0
    · subst c
      simp only [zeros, ite_true] at hz ⊢
      cases d with
      | zero => omega
      | succ d =>
        simp only [factors]
        have h := ih (step 0 p) d (derivative_degree p d hp) (by omega)
        have he : d - zeros cs = d+1-(1+zeros cs) := by omega
        rwa [he] at h
    · simp only [zeros, ite_eq_right hc, Nat.zero_add] at hz ⊢
      exact ih (step c p) d (nonzero_factor_degree c p d hc hp) hz

theorem factors_order_short (cs : List Rat) (p : Nat → Rat) (l : Nat)
    (hp : OrderZero p l) (hlen : cs.length ≤ l) :
    OrderZero (factors cs p) (l - cs.length) := by
  induction cs generalizing p l with
  | nil => simpa [factors] using hp
  | cons c cs ih =>
    cases l with
    | zero => simp at hlen
    | succ l =>
      simp only [factors, List.length_cons]
      have h := ih (step c p) l (inherited_order_drop c p l hp) (by simpa using hlen)
      simpa only [Nat.succ_sub_succ_eq_sub] using h

/-- Even arbitrary total factor count cannot annihilate the local monomial
if the number of pure derivatives is no larger than its degree. -/
theorem no_annihilation (cs : List Rat) (k : Nat) (hz : zeros cs ≤ k) :
    factors cs (mono k) (k-zeros cs) ≠ 0 :=
  (factors_degree cs (mono k) k (mono_degree k) hz).1

/-- The good path threshold gives strictly positive degree. -/
theorem stopped_positive_degree (cs : List Rat) (k : Nat) (hz : zeros cs < k) :
    ∃ d, 0 < d ∧ Degree (factors cs (mono k)) d :=
  ⟨k-zeros cs, by omega, factors_degree cs (mono k) k (mono_degree k) (by omega)⟩

/-- If at least k-1 factors have been applied, no old multiplicity at zero
can survive among the first k-1 factors beyond a simple zero. -/
theorem first_k_minus_one_order (cs : List Rat) (k : Nat)
    (hk : 0 < k) (hl : cs.length = k-1) : OrderZero (factors cs (mono k)) 1 := by
  have h := factors_order_short cs (mono k) k (mono_order k) (by omega)
  have he : k-cs.length = 1 := by omega
  rwa [he] at h

#print axioms mono_degree
#print axioms mono_order
#print axioms nonzero_factor_degree
#print axioms derivative_degree
#print axioms inherited_order_drop
#print axioms factors_degree
#print axioms factors_order_short
#print axioms no_annihilation
#print axioms stopped_positive_degree
#print axioms first_k_minus_one_order

end StoppedHead121
