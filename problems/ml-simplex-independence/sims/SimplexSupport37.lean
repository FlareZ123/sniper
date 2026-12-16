import Std

namespace SimplexSupport37

-- All finite domain sizes, not just 3 -> 4. Delete one codomain value.
def deleteValue {n : Nat} (a x : Fin (n+1)) (h : x ≠ a) : Fin n :=
  ⟨if x.val < a.val then x.val else x.val-1, by
    have hv : x.val ≠ a.val := fun e => h (Fin.ext e)
    split <;> omega⟩

theorem deleteValue_inj {n : Nat} (a x y : Fin (n+1))
    (hx : x ≠ a) (hy : y ≠ a) (h : deleteValue a x hx = deleteValue a y hy) : x = y := by
  have hxv : x.val ≠ a.val := fun e => hx (Fin.ext e)
  have hyv : y.val ≠ a.val := fun e => hy (Fin.ext e)
  have he := congrArg Fin.val h
  simp only [deleteValue] at he
  apply Fin.ext
  split at he <;> split at he <;> omega

theorem fin_injection_bound {m n : Nat} (f : Fin m → Fin n)
    (hf : ∀ i j, f i = f j → i = j) : m ≤ n := by
  induction n generalizing m with
  | zero =>
    by_cases hm : m = 0
    · simp [hm]
    · have h := (f ⟨0, by omega⟩).isLt
      omega
  | succ n ih =>
    cases m with
    | zero => omega
    | succ m =>
      let g : Fin m → Fin n := fun i => deleteValue (f 0) (f i.succ) (by
        intro e
        have := congrArg Fin.val (hf i.succ 0 e)
        simp at this)
      have hg : ∀ i j, g i = g j → i = j := by
        intro i j h
        have e := hf i.succ j.succ (deleteValue_inj (f 0) (f i.succ) (f j.succ) _ _ h)
        exact Fin.ext (by have he := congrArg Fin.val e; simp at he; exact he)
      have hh := ih g hg
      omega

-- Abstract support formulation: `uses i j` means output i has positive exponent
-- on input coordinate j. Only nonzero patterns matter.
def alive {m n : Nat} (uses : Fin n → Fin m → Prop) (s : Fin m → Prop) (i : Fin n) : Prop :=
  ∀ j, uses i j → s j

def sole {m n : Nat} (uses : Fin n → Fin m → Prop) (s : Fin m → Prop) (i : Fin n) : Prop :=
  alive uses s i ∧ ∀ k, alive uses s k → k = i

theorem sole_vertex {m n : Nat} (uses : Fin n → Fin m → Prop)
    (hv : ∀ j, ∃ i, alive uses (fun k => k = j) i)
    {s : Fin m → Prop} (hs : ∃ j, s j) {i : Fin n} (hi : sole uses s i) :
    ∃ j, sole uses (fun k => k = j) i := by
  obtain ⟨j, hj⟩ := hs
  obtain ⟨k, hk⟩ := hv j
  have lift : ∀ l, alive uses (fun z => z = j) l → alive uses s l := by
    intro l hl z hz
    have e := hl z hz
    simpa [e] using hj
  have e := hi.2 k (lift k hk)
  refine ⟨j, ?_, ?_⟩
  · simpa [e] using hk
  · intro l hl
    exact hi.2 l (lift l hl)

theorem dirac_cardinality {m n : Nat} (uses : Fin n → Fin m → Prop)
    (hv : ∀ j, ∃ i, alive uses (fun k => k = j) i)
    (h : ∀ i, ∃ s : Fin m → Prop, (∃ j, s j) ∧ sole uses s i) : n ≤ m := by
  classical
  have H (i : Fin n) : ∃ j, sole uses (fun k => k = j) i := by
    obtain ⟨s, hs, hi⟩ := h i
    exact sole_vertex uses hv hs hi
  let f : Fin n → Fin m := fun i => Classical.choose (H i)
  have hf (i : Fin n) : sole uses (fun k => k = f i) i := Classical.choose_spec (H i)
  apply fin_injection_bound f
  intro i j e
  have h1 := (hf i).1
  have h2 := (hf j).2
  rw [e] at h1
  exact h2 i h1

-- Independent categorical factors have product of (1+a) vertices versus
-- one plus the sum of a dimensions.
def catProduct : List Nat → Nat
  | [] => 1
  | a :: as => (a+1)*catProduct as

def catDimension : List Nat → Nat
  | [] => 0
  | a :: as => a+catDimension as

theorem catProduct_ge (as : List Nat) : 1+catDimension as ≤ catProduct as := by
  induction as with
  | nil => decide
  | cons a as ih =>
    simp only [catProduct, catDimension]
    calc
      1 + (a + catDimension as) ≤ (a+1)*(1+catDimension as) := by
        have hm : catDimension as ≤ (a+1)*catDimension as := by
          simpa using Nat.mul_le_mul_right (catDimension as) (show 1 ≤ a+1 by omega)
        rw [Nat.mul_add]
        simp only [Nat.mul_one]
        omega
      _ ≤ (a+1)*catProduct as := Nat.mul_le_mul_left _ ih

theorem two_factors_strict (a b : Nat) (as : List Nat) (ha : 0 < a) (hb : 0 < b) :
    1+catDimension (a::b::as) < catProduct (a::b::as) := by
  simp only [catDimension, catProduct]
  have hp := catProduct_ge as
  have hab := Nat.mul_pos ha hb
  have h1 : a + b + 1 < (a+1)*(b+1) := by
    rw [Nat.mul_add, Nat.add_mul]
    simp
    omega
  have h2 : 1+(a+(b+catDimension as)) < (a+b+1+1)*(1+catDimension as) := by
    have hm : catDimension as ≤ (a+b+1+1)*catDimension as := by
      simpa using Nat.mul_le_mul_right (catDimension as) (show 1 ≤ a+b+1+1 by omega)
    rw [Nat.mul_add]
    simp only [Nat.mul_one]
    omega
  calc
    _ < (a+b+1+1)*(1+catDimension as) := h2
    _ ≤ ((a+1)*(b+1))*(1+catDimension as) := Nat.mul_le_mul_right _ (by omega)
    _ ≤ ((a+1)*(b+1))*catProduct as := Nat.mul_le_mul_left _ hp
    _ = _ := Nat.mul_assoc ..

-- Fully generic dimensional obstruction for a product of categorical factors.
theorem categorical_no_surjection (a b : Nat) (as : List Nat) (ha : 0 < a) (hb : 0 < b)
    (uses : Fin (catProduct (a::b::as)) → Fin (1+catDimension (a::b::as)) → Prop)
    (hv : ∀ j, ∃ i, alive uses (fun k => k = j) i) :
    ¬ (∀ i, ∃ s, (∃ j, s j) ∧ sole uses s i) := by
  intro h
  have H := dirac_cardinality uses hv h
  have H' := two_factors_strict a b as ha hb
  omega

#print axioms fin_injection_bound
#print axioms dirac_cardinality
#print axioms catProduct_ge
#print axioms two_factors_strict
#print axioms categorical_no_surjection

end SimplexSupport37
