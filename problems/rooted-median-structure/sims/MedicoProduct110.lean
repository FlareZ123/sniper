import Std

namespace MedicoProduct110

def mb (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def med {I : Type} (a b c : I → Bool) : I → Bool := fun i => mb (a i) (b i) (c i)

def splice {I : Type} (keep : I → Bool) (x y : I → Bool) : I → Bool :=
  fun i => if keep i then x i else y i

@[simp] theorem mb_left (x y : Bool) : mb x x y = x := by cases x <;> cases y <;> decide
@[simp] theorem mb_mid (x y : Bool) : mb x y x = x := by cases x <;> cases y <;> decide
@[simp] theorem mb_right (x y : Bool) : mb x y y = y := by cases x <;> cases y <;> decide

/-- The guarded update, starting at y and repeatedly mixing with the fixed z. -/
def batch {I : Type} (roots : List (I → Bool)) (y z : I → Bool) : I → Bool :=
  match roots with
  | [] => y
  | r :: rs => med r (batch rs y z) z

theorem batch_mem {I : Type} {R C : (I → Bool) → Prop}
    (closed : ∀ r x y, R r → C x → C y → C (med r x y))
    (rs : List (I → Bool)) (roots : ∀ r ∈ rs, R r) {y z : I → Bool}
    (hy : C y) (hz : C z) : C (batch rs y z) := by
  induction rs with
  | nil => exact hy
  | cons r rs ih =>
    exact closed r _ z (roots r (by simp))
      (ih (fun u hu => roots u (by simp [hu]))) hz

theorem batch_agree {I : Type} (rs : List (I → Bool)) (y z : I → Bool)
    (i : I) (h : y i = z i) : batch rs y z i = z i := by
  induction rs with
  | nil => exact h
  | cons r rs ih => simp [batch, med, ih]

theorem batch_hit {I : Type} (rs : List (I → Bool)) (y z : I → Bool)
    (i : I) (h : ∃ r ∈ rs, r i = z i) : batch rs y z i = z i := by
  induction rs with
  | nil => simp at h
  | cons r rs ih =>
    obtain ⟨u, hu, he⟩ := h
    rcases List.mem_cons.mp hu with hru | hru
    · subst u
      simp [batch, med, he]
    · have htail := ih ⟨u, hru, he⟩
      simp [batch, med, htail]

theorem batch_take {I : Type} (rs : List (I → Bool)) (y z : I → Bool)
    (i : I) (h : ∀ r ∈ rs, r i = y i) : batch rs y z i = y i := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    have hr := h r (by simp)
    have htail := ih (fun u hu => h u (by simp [hu]))
    simp [batch, med, hr, htail]

/-- Reset one unprotected coordinate while preserving protected coordinates
    and all coordinates already agreeing with the target. -/
theorem resetOne {I : Type} {R C : (I → Bool) → Prop}
    (coords : List I) (complete : ∀ i, i ∈ coords) (keep : I → Bool)
    (vary : ∀ i b, ∃ r, R r ∧ r i = b)
    (rootSplice : ∀ r s, R r → R s → R (splice keep r s))
    (closed : ∀ r x y, R r → C x → C y → C (med r x y))
    (z y : I → Bool) (hz : C z) (hy : C y) (c : I) (hc : keep c = false) :
    ∃ w, C w ∧ w c = y c ∧
      (∀ i, keep i = true → w i = z i) ∧
      (∀ i, z i = y i → w i = y i) := by
  classical
  obtain ⟨s, hs, hsc⟩ := vary c (y c)
  let r : I → (I → Bool) := fun i => Classical.choose (vary i (z i))
  have hr : ∀ i, R (r i) ∧ r i i = z i := fun i => Classical.choose_spec (vary i (z i))
  let rs := coords.map (fun i => splice keep (r i) s)
  have hR : ∀ u ∈ rs, R u := by
    intro u hu
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hu
    exact rootSplice _ _ (hr i).1 hs
  refine ⟨batch rs y z, batch_mem closed rs hR hy hz, ?_, ?_, ?_⟩
  · apply batch_take
    intro u hu
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hu
    simp [splice, hc, hsc]
  · intro i hi
    apply batch_hit
    refine ⟨splice keep (r i) s, List.mem_map.mpr ⟨i, complete i, rfl⟩, ?_⟩
    simp [splice, hi, (hr i).2]
  · intro i hi
    rw [batch_agree rs y z i hi.symm, hi]

/-- Repeated one-coordinate reset. -/
theorem resetMany {I : Type} {R C : (I → Bool) → Prop}
    (coords : List I) (complete : ∀ i, i ∈ coords) (keep : I → Bool)
    (vary : ∀ i b, ∃ r, R r ∧ r i = b)
    (rootSplice : ∀ r s, R r → R s → R (splice keep r s))
    (closed : ∀ r x y, R r → C x → C y → C (med r x y))
    (todo : List I) (z y : I → Bool) (hz : C z) (hy : C y) :
    ∃ w, C w ∧
      (∀ i, keep i = true → w i = z i) ∧
      (∀ i ∈ todo, keep i = false → w i = y i) ∧
      (∀ i, z i = y i → w i = y i) := by
  induction todo generalizing z with
  | nil => exact ⟨z, hz, fun _ _ => rfl, by simp, fun _ h => h⟩
  | cons c cs ih =>
    cases hc : keep c with
    | true =>
      obtain ⟨w, hw, hp, ht, ha⟩ := ih z hz
      refine ⟨w, hw, hp, ?_, ha⟩
      intro i hi hf
      rcases List.mem_cons.mp hi with h | h
      · subst i; simp [hc] at hf
      · exact ht i h hf
    | false =>
      obtain ⟨v, hv, hvc, hkeep, hagree⟩ :=
        resetOne coords complete keep vary rootSplice closed z y hz hy c hc
      obtain ⟨w, hw, hp, ht, ha⟩ := ih v hv
      refine ⟨w, hw, ?_, ?_, ?_⟩
      · intro i hi; exact (hp i hi).trans (hkeep i hi)
      · intro i hi hf
        rcases List.mem_cons.mp hi with h | h
        · subst i; exact ha c hvc
        · exact ht i h hf
      · intro i hi; exact ha i (hagree i hi)

/-- Exact factor splicing theorem: no assumption that a whole factor has
    complementary root labels. Only coordinate variation and root products. -/
theorem splice_mem {I : Type} {R C : (I → Bool) → Prop}
    (coords : List I) (complete : ∀ i, i ∈ coords) (keep : I → Bool)
    (vary : ∀ i b, ∃ r, R r ∧ r i = b)
    (rootSplice : ∀ r s, R r → R s → R (splice keep r s))
    (closed : ∀ r x y, R r → C x → C y → C (med r x y))
    (x y : I → Bool) (hx : C x) (hy : C y) : C (splice keep x y) := by
  obtain ⟨w, hw, hp, ht, _⟩ :=
    resetMany coords complete keep vary rootSplice closed coords x y hx hy
  have he : w = splice keep x y := by
    funext i
    cases hi : keep i with
    | false => simpa [splice, hi] using ht i (complete i) hi
    | true => simpa [splice, hi] using hp i hi
  simpa [he] using hw

/-- Arithmetic: the cost of sharing a nontrivial fiber across factors. -/
theorem two_sum_le_prod (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) : a+b ≤ a*b := by
  have h1 : b ≤ 2*(b-1) := by omega
  have h2 : 2*(b-1) ≤ a*(b-1) := Nat.mul_le_mul_right _ ha
  have h3 : a*b = a+a*(b-1) := by
    have he : b = 1+(b-1) := by omega
    calc a*b = a*(1+(b-1)) := congrArg (a*·) he
         _ = a+a*(b-1) := by simp [Nat.mul_add]
  omega

theorem two_sum_lt_prod (a b : Nat) (ha : 3 ≤ a) (hb : 2 ≤ b) : a+b < a*b := by
  have h1 : b+1 ≤ 3*(b-1) := by omega
  have h2 : 3*(b-1) ≤ a*(b-1) := Nat.mul_le_mul_right _ ha
  have h3 : a*b = a+a*(b-1) := by
    have he : b = 1+(b-1) := by omega
    calc a*b = a*(1+(b-1)) := congrArg (a*·) he
         _ = a+a*(b-1) := by simp [Nat.mul_add]
  omega

theorem prod_pos_of_two (xs : List Nat) (h : ∀ x ∈ xs, 2 ≤ x) : 1 ≤ xs.prod := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    have htail := ih (fun x hx => h x (by simp [hx]))
    simp only [List.prod_cons]
    exact Nat.le_trans (by omega : 1 ≤ a) (by simpa using Nat.mul_le_mul_left a htail)

theorem active_sum_le_prod (xs : List Nat) (h : ∀ x ∈ xs, 2 ≤ x) : xs.sum ≤ xs.prod := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    cases xs with
    | nil => simp
    | cons b bs =>
      have hb := h b (by simp)
      have ht : ∀ x ∈ bs, 2 ≤ x := fun x hx => h x (by simp [hx])
      have hp := prod_pos_of_two bs ht
      have hprod : 2 ≤ (b::bs).prod := by
        simp only [List.prod_cons]
        exact Nat.le_trans hb (by simpa using Nat.mul_le_mul_left b hp)
      simp only [List.sum_cons, List.prod_cons] at ih ⊢
      have hs := ih (fun x hx => h x (by simp [hx]))
      exact Nat.le_trans (Nat.add_le_add_left hs a)
        (two_sum_le_prod a ((b::bs).prod) ha hprod)

/-- Product minus sum is coordinatewise nondecreasing for positive factors. -/
theorem replace_factor (a b p : Nat) (hab : b ≤ a) (hp : 1 ≤ p) :
    b*p+a ≤ a*p+b := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
  have hd : d ≤ d*p := by simpa using Nat.mul_le_mul_left d hp
  simp only [Nat.add_mul]
  omega

theorem replace_factor_strict (a b p : Nat) (hab : b < a) (hp : 2 ≤ p) :
    b*p+a < a*p+b := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt hab)
  rw [hd] at hab ⊢
  have hx : 1 ≤ d := by omega
  have hy : d*2 ≤ d*p := Nat.mul_le_mul_left d hp
  simp only [Nat.add_mul]
  omega

#print axioms batch_mem
#print axioms batch_hit
#print axioms batch_take
#print axioms resetOne
#print axioms resetMany
#print axioms splice_mem
#print axioms two_sum_le_prod
#print axioms two_sum_lt_prod
#print axioms active_sum_le_prod
#print axioms replace_factor
#print axioms replace_factor_strict

end MedicoProduct110
