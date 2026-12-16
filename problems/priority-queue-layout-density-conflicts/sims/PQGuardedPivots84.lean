import Std

namespace PQGuardedPivots84

def inside (L : Nat → Nat) (a b i : Nat) : Prop := a ≤ i ∧ i ≤ b ∧ L i ≤ b

def crossing (L : Nat → Nat) (j i : Nat) : Prop := i < j ∧ j ≤ L i

-- The surviving vertices are exactly the two prescribed child interval states.
theorem exact_children (L : Nat → Nat) (a b j i : Nat) (hj : a ≤ j ∧ j ≤ b)
    (hpos : 0 < j) :
    (inside L a b i ∧ i ≠ j ∧ ¬ crossing L j i) ↔
      inside L a (j-1) i ∨ inside L (j+1) b i := by
  unfold inside crossing
  omega

-- Use one-sided half-open indices if the first pivot is 0.
theorem exact_children_strict (L : Nat → Nat) (a b j i : Nat) (hj : a ≤ j ∧ j ≤ b) :
    (inside L a b i ∧ i ≠ j ∧ ¬ crossing L j i) ↔
      (a ≤ i ∧ i < j ∧ L i < j) ∨ inside L (j+1) b i := by
  unfold inside crossing
  omega

theorem no_child_edge (L : Nat → Nat) (E : Nat → Nat → Prop)
    (hE : ∀ i k, i < k → E i k → k ≤ L i)
    (i j k : Nat) (hl : i < j ∧ L i < j) (hr : j < k) : ¬ E i k := by
  intro h
  have hk := hE i k (by omega) h
  omega

-- Boolean two-coloring of each connected guard component.
inductive Reach {α : Type} (E : α → α → Prop) (r : α) : α → Prop
  | root : Reach E r r
  | step {u v} : Reach E r u → E u v → Reach E r v

theorem opposite_unique (a b c : Bool) (hab : a ≠ b) (hac : a ≠ c) : b = c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem orientation_eq {α : Type} (E : α → α → Prop) (r : α)
    (f g : α → Bool) (hf : ∀ u v, E u v → f u ≠ f v)
    (hg : ∀ u v, E u v → g u ≠ g v)
    (hroot : f r = g r) (v : α) (hreach : Reach E r v) : f v = g v := by
  induction hreach with
  | root => exact hroot
  | step h e ih =>
    apply opposite_unique (f _)
    · exact hf _ _ e
    · rw [ih]
      exact hg _ _ e

theorem orientation_compl {α : Type} (E : α → α → Prop) (r : α)
    (f g : α → Bool) (hf : ∀ u v, E u v → f u ≠ f v)
    (hg : ∀ u v, E u v → g u ≠ g v)
    (hroot : f r ≠ g r) (v : α) (hreach : Reach E r v) : f v = !(g v) := by
  apply orientation_eq E r f (fun u => !(g u)) hf
  · intro u w he h
    apply hg u w he
    cases hu : g u <;> cases hw : g w <;> simp_all
  · cases h1 : f r <;> cases h2 : g r <;> simp_all
  · exact hreach

-- Identical footprint components have only these four Boolean support statuses.
theorem footprint_same (a b : Prop) (h : a ↔ b) (z o : Prop) (hne : z ∨ o) :
    ((z ∧ a) ∨ (o ∧ b)) ↔ a := by
  constructor
  · intro h'; rcases h' with ⟨_,ha⟩ | ⟨_,hb⟩
    · exact ha
    · exact h.mpr hb
  · intro ha; rcases hne with hz | ho
    · exact Or.inl ⟨hz,ha⟩
    · exact Or.inr ⟨ho,h.mp ha⟩

theorem footprint_mixed (a b : Prop) (z o : Prop) (hz : z) (ho : o) :
    (((z ∧ a) ∨ (o ∧ b)) ↔ (a ∨ b)) ∧
      (((z ∧ b) ∨ (o ∧ a)) ↔ (a ∨ b)) := by
  constructor <;> constructor
  · intro h; rcases h with ⟨_,ha⟩ | ⟨_,hb⟩
    · exact Or.inl ha
    · exact Or.inr hb
  · intro h; rcases h with ha | hb
    · exact Or.inl ⟨hz,ha⟩
    · exact Or.inr ⟨ho,hb⟩
  · intro h; rcases h with ⟨_,hb⟩ | ⟨_,ha⟩
    · exact Or.inr hb
    · exact Or.inl ha
  · intro h; rcases h with ha | hb
    · exact Or.inr ⟨ho,ha⟩
    · exact Or.inl ⟨hz,hb⟩

-- A nonempty group has three disjoint orientation categories.
structure Weights where
  all0 : Nat
  all1 : Nat
  mixed : Nat

def total (w : Weights) : Nat := w.all0+w.all1+w.mixed

def extend (w : Weights) (a b : Nat) : Weights :=
  ⟨w.all0*a, w.all1*b, w.mixed*(a+b)+w.all0*b+w.all1*a⟩

theorem weight_extend (w : Weights) (a b : Nat) : total (extend w a b) = total w*(a+b) := by
  simp [total, extend, Nat.add_mul, Nat.mul_add]
  ac_rfl

def group (a b : Nat) (xs : List (Nat × Nat)) : Weights :=
  xs.foldl (fun w ab => extend w ab.1 ab.2) ⟨a,b,0⟩

theorem fold_total (w : Weights) (xs : List (Nat × Nat)) :
    total (xs.foldl (fun w ab => extend w ab.1 ab.2) w) =
      total w * (xs.map (fun ab => ab.1 + ab.2)).prod := by
  induction xs generalizing w with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, List.map_cons, List.prod_cons]
    rw [ih, weight_extend, Nat.mul_assoc]

theorem fold_all0 (w : Weights) (xs : List (Nat × Nat)) :
    (xs.foldl (fun w ab => extend w ab.1 ab.2) w).all0 =
      w.all0 * (xs.map Prod.fst).prod := by
  induction xs generalizing w with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, List.map_cons, List.prod_cons]
    rw [ih]
    simp [extend, Nat.mul_assoc]

theorem fold_all1 (w : Weights) (xs : List (Nat × Nat)) :
    (xs.foldl (fun w ab => extend w ab.1 ab.2) w).all1 =
      w.all1 * (xs.map Prod.snd).prod := by
  induction xs generalizing w with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, List.map_cons, List.prod_cons]
    rw [ih]
    simp [extend, Nat.mul_assoc]

theorem mixed_weight (a b : Nat) (xs : List (Nat × Nat)) :
    (group a b xs).mixed = (a+b)*(xs.map (fun ab => ab.1 + ab.2)).prod -
      a*(xs.map Prod.fst).prod - b*(xs.map Prod.snd).prod := by
  have ht := fold_total (⟨a,b,0⟩ : Weights) xs
  have h0 := fold_all0 (⟨a,b,0⟩ : Weights) xs
  have h1 := fold_all1 (⟨a,b,0⟩ : Weights) xs
  change (group a b xs).all0 = a*(xs.map Prod.fst).prod at h0
  change (group a b xs).all1 = b*(xs.map Prod.snd).prod at h1
  change (group a b xs).all0 + (group a b xs).all1 + (group a b xs).mixed =
    (a+b+0)*(xs.map (fun ab => ab.1 + ab.2)).prod at ht
  simp only [Nat.add_zero] at ht
  rw [h0,h1] at ht
  omega

#print axioms exact_children
#print axioms exact_children_strict
#print axioms no_child_edge
#print axioms orientation_eq
#print axioms orientation_compl
#print axioms footprint_same
#print axioms footprint_mixed
#print axioms weight_extend
#print axioms fold_total
#print axioms mixed_weight

end PQGuardedPivots84
