import Std

set_option warningAsError true
namespace MixedGradeTransport8

def PairEq {a : Type} (x y u v : a) : Prop :=
  (x = u ∧ y = v) ∨ (x = v ∧ y = u)

def EdgeEq {a : Type} (f : Nat → a) (i j : Nat) : Prop :=
  PairEq (f i) (f (i+1)) (f j) (f (j+1))

theorem pair_symm {a : Type} {x y u v : a} (h : PairEq x y u v) : PairEq u v x y := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem pair_trans {a : Type} {x y u v z w : a}
    (h1 : PairEq x y u v) (h2 : PairEq u v z w) : PairEq x y z w := by
  rcases h1 with ⟨h1,h2'⟩ | ⟨h1,h2'⟩ <;>
    rcases h2 with ⟨h3,h4⟩ | ⟨h3,h4⟩
  · exact Or.inl ⟨h1.trans h3,h2'.trans h4⟩
  · exact Or.inr ⟨h1.trans h3,h2'.trans h4⟩
  · exact Or.inr ⟨h1.trans h4,h2'.trans h3⟩
  · exact Or.inl ⟨h1.trans h4,h2'.trans h3⟩

-- If the first and third grade-pairs agree but the second differs,
-- the matching is crossed and the fourth pair cannot equal the second.
theorem crossed_low {a : Type} (x1 x2 x3 x4 : a)
    (h13 : PairEq x1 x2 x3 x4) (h12 : ¬ PairEq x1 x2 x2 x3) :
    x1=x4 ∧ x2=x3 ∧ x1≠x2 := by
  rcases h13 with ⟨h1,_⟩ | ⟨h1,h2⟩
  · exact False.elim (h12 (Or.inr ⟨h1,rfl⟩))
  · refine ⟨h1,h2,?_⟩
    intro he
    exact h12 (Or.inl ⟨he,h2⟩)

theorem crossed_excludes_fourth {a : Type} (x1 x2 x3 x4 x5 : a)
    (h13 : PairEq x1 x2 x3 x4) (h12 : ¬ PairEq x1 x2 x2 x3) :
    ¬ PairEq x2 x3 x4 x5 := by
  obtain ⟨h14,h23,hne⟩ := crossed_low x1 x2 x3 x4 h13 h12
  intro h
  rcases h with ⟨h24,_⟩ | ⟨_,h34⟩
  · exact hne (h14.trans h24.symm)
  · exact hne (h14.trans (h34.symm.trans h23.symm))

-- A threshold is the first departure from the residue class of pair 1.
-- An actual two-step grade change has two-step pair equalities for all
-- prefixes. Such a change cannot jump across the first departure.
theorem first_departure_cut {a : Type} (f : Nat → a) (t i j : Nat)
    (ht : 3 ≤ t) (hi : 1 ≤ i) (hbelow : i < t) (habove : t ≤ j)
    (hstep : j ≤ i+2)
    (hprior : ∀ k, 1 ≤ k → k < t → EdgeEq f k 1)
    (hdepart : ¬ EdgeEq f t 1)
    (heq : EdgeEq f i j)
    (hprefix : j=i+2 → ∀ k, 1 ≤ k → k ≤ i → EdgeEq f k (k+2)) : False := by
  by_cases h : j=i+2
  · have hp := hprefix h (t-2) (by omega) (by omega)
    have he : t-2+2=t := by omega
    rw [he] at hp
    exact hdepart (pair_trans (pair_symm hp) (hprior (t-2) (by omega) (by omega)))
  · have hj : j=t := by omega
    subst j
    exact hdepart (pair_trans (pair_symm heq) (hprior i hi hbelow))

-- Abstract monotone transport of a lower grade bound along an arbitrary
-- finite sequence of coordinate switches. Each pair is (cut,next grade).
def ValidSteps (g : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (c,h)::rest => (c ≤ g → c ≤ h) ∧ ValidSteps h rest

def FinalGrade (g : Nat) : List (Nat × Nat) → Nat
  | [] => g
  | (_,h)::rest => FinalGrade h rest

theorem descending_transport (base g : Nat) (steps : List (Nat × Nat))
    (hbase : base ≤ g)
    (hmin : ∀ s ∈ steps, base ≤ s.1)
    (hstart : ∀ s ∈ steps, s.1 ≤ g)
    (hdesc : steps.Pairwise (fun a b => b.1 ≤ a.1))
    (hvalid : ValidSteps g steps) : base ≤ FinalGrade g steps := by
  induction steps generalizing g with
  | nil => exact hbase
  | cons s rest ih =>
    rcases s with ⟨c,h⟩
    have hc : base ≤ c := hmin (c,h) (by simp)
    have hcg : c ≤ g := hstart (c,h) (by simp)
    have hv : (c ≤ g → c ≤ h) ∧ ValidSteps h rest := hvalid
    have hch := hv.1 hcg
    have hd := List.pairwise_cons.mp hdesc
    apply ih h (Nat.le_trans hc hch)
    · intro s hs
      exact hmin s (by simp [hs])
    · intro s hs
      exact Nat.le_trans (hd.1 s hs) hch
    · exact hd.2
    · exact hv.2

-- The three-grade punctured-product obstruction: two nonempty indicators
-- depending on disjoint factors and never both true off the origin must
-- both attain their true value at the formal zero coordinates.
theorem punctured_product {a b : Type} (a0 : a) (b0 : b)
    (u : b → Prop) (v : a → Prop)
    (hu : ∃ y, u y) (hv : ∃ x, v x)
    (hdisj : ∀ x y, x≠a0 ∨ y≠b0 → ¬ (v x ∧ u y)) :
    u b0 ∧ v a0 ∧ (∀ x, x≠a0 → ¬ v x) ∧ (∀ y, y≠b0 → ¬ u y) := by
  obtain ⟨y,hy⟩ := hu
  obtain ⟨x,hx⟩ := hv
  have hxa : x=a0 := by
    by_cases h : x=a0
    · exact h
    · exact False.elim (hdisj x y (Or.inl h) ⟨hx,hy⟩)
  have hyb : y=b0 := by
    by_cases h : y=b0
    · exact h
    · exact False.elim (hdisj x y (Or.inr h) ⟨hx,hy⟩)
  subst x
  subst y
  exact ⟨hy,hx,fun z hz vz => hdisj z b0 (Or.inl hz) ⟨vz,hy⟩,
    fun z hz uz => hdisj a0 z (Or.inr hz) ⟨hx,uz⟩⟩

#print axioms crossed_low
#print axioms crossed_excludes_fourth
#print axioms first_departure_cut
#print axioms descending_transport
#print axioms punctured_product
end MixedGradeTransport8
