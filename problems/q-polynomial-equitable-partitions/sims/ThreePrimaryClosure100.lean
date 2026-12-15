import Std

namespace ThreePrimaryClosure100

variable {R : Type}

/-- Equality of unordered consecutive pairs, with multiplicity. -/
def P (f : Nat → R) (i j : Nat) : Prop :=
  (f i = f j ∧ f (i+1) = f (j+1)) ∨
  (f i = f (j+1) ∧ f (i+1) = f j)

theorem pair_trans (f : Nat → R) {i j k : Nat}
    (h : P f i j) (g : P f j k) : P f i k := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;>
    rcases g with ⟨g1,g2⟩ | ⟨g1,g2⟩
  · exact Or.inl ⟨h1.trans g1,h2.trans g2⟩
  · exact Or.inr ⟨h1.trans g1,h2.trans g2⟩
  · exact Or.inr ⟨h1.trans g2,h2.trans g1⟩
  · exact Or.inl ⟨h1.trans g2,h2.trans g1⟩

theorem pair_symm (f : Nat → R) {i j : Nat} (h : P f i j) : P f j i := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem adjacent (f : Nat → R) (i : Nat) (h : P f i (i+1)) : f i = f (i+2) := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1.trans h2
  · exact h1

/-- A transition from maximum grade m to j<m extends a short common-pair
    prefix across every mixed complementary minimum 0,...,K. -/
theorem max_pair_extension (f : Nat → R) (m j K : Nat)
    (hj : 0 < j) (hjm : j < m)
    (base : ∀ t, 0 < t → t < m → P f t 1)
    (shift : ∀ i, i ≤ K → P f (i+m) (i+j)) :
    ∀ t, 0 < t → t ≤ K+m → P f t 1 := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht hbound
    by_cases hlt : t < m
    · exact base t ht hlt
    · have htm : m ≤ t := by omega
      have heq : t-m+m = t := by omega
      have hs := shift (t-m) (by omega)
      rw [heq] at hs
      exact pair_trans f hs (ih (t-m+j) (by omega) (by omega) (by omega))

/-- The common unordered pair determines alternating consecutive residues. -/
theorem periodic_of_pairs (f : Nat → R) (N : Nat)
    (h : ∀ i, 0 < i → i ≤ N → P f i 1) :
    ∀ i, 0 < i → i+1 ≤ N → f i = f (i+2) := by
  intro i hi hin
  exact adjacent f i (pair_trans f (h i hi (by omega)) (pair_symm f (h (i+1) (by omega) hin)))

def parityValue (a b : R) (t : Nat) : R := if t % 2 = 1 then a else b

theorem parity_values (f : Nat → R) (N : Nat)
    (h : ∀ i, 0 < i → i+2 ≤ N → f i = f (i+2)) :
    ∀ t, 0 < t → t ≤ N → f t = parityValue (f 1) (f 2) t := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht hN
    by_cases h1 : t = 1
    · subst t; simp [parityValue]
    by_cases h2 : t = 2
    · subst t; simp [parityValue]
    have heq : t-2+2 = t := by omega
    have hp := h (t-2) (by omega) (by omega)
    rw [heq] at hp
    have hmod : (t-2)%2 = t%2 := by omega
    calc
      f t = f (t-2) := hp.symm
      _ = parityValue (f 1) (f 2) (t-2) := ih (t-2) (by omega) (by omega) (by omega)
      _ = parityValue (f 1) (f 2) t := by simp [parityValue,hmod]

/-- Consecutive scalar minima above K extend a collapsed or parity pattern
    beyond the range of mixed complementary minima. -/
theorem scalar_tail_extension (f g : Nat → R) (K J m j : Nat)
    (hj : 0 < j) (hjm : j < m)
    (base : ∀ x, 0 < x → x ≤ K+m+1 → f x = g x)
    (tail : ∀ t, K < t → t ≤ J → f (t+m) = f (t+j))
    (gshift : ∀ t, g (t+m) = g (t+j)) :
    ∀ x, 0 < x → x ≤ max (K+m+1) (J+m) → f x = g x := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    intro hx hbound
    by_cases hb : x ≤ K+m+1
    · exact base x hx hb
    · have hxJ : x ≤ J+m := by omega
      have hxm : m ≤ x := by omega
      have heq : x-m+m = x := by omega
      have ht := tail (x-m) (by omega) (by omega)
      rw [heq] at ht
      calc
        f x = f (x-m+j) := ht
        _ = g (x-m+j) := ih (x-m+j) (by omega) (by omega) (by omega)
        _ = g (x-m+m) := (gshift (x-m)).symm
        _ = g x := by rw [heq]

/-- An opposite-parity scalar comparison collapses the alternating pair. -/
theorem unequal_parity (a b : R) (i j : Nat)
    (h : parityValue a b i = parityValue a b j) (hmod : i%2 ≠ j%2) : a = b := by
  by_cases hi : i%2 = 1
  · have hj : j%2 ≠ 1 := by omega
    simpa [parityValue,hi,hj] using h
  · have hj : j%2 = 1 := by omega
    have hh : b = a := by simpa [parityValue,hi,hj] using h
    exact hh.symm

/-- Main abstract residue obstruction. The scalar minimum t0<=K+1 ensures
    that an unequal-parity maximum transition collapses the entire slab. -/
theorem maximum_transition (f : Nat → R) (K J m j t0 : Nat)
    (hj : 0 < j) (hjm : j < m)
    (ht0 : 0 < t0) (htK : t0 ≤ K+1)
    (base : ∀ t, 0 < t → t < m → P f t 1)
    (shift : ∀ i, i ≤ K → P f (i+m) (i+j))
    (scalar : f (t0+m) = f (t0+j))
    (tail : ∀ t, K < t → t ≤ J → f (t+m) = f (t+j))
    (nonconstant : ¬ ∀ x, 0 < x → x ≤ max (K+m+1) (J+m) → f x = f 1) :
    m%2 = j%2 ∧ f 1 ≠ f 2 ∧
      ∀ x, 0 < x → x ≤ max (K+m+1) (J+m) →
        f x = parityValue (f 1) (f 2) x := by
  have pairs := max_pair_extension f m j K hj hjm base shift
  have per := periodic_of_pairs f (K+m) pairs
  have par := parity_values f (K+m+1) (by
    intro i hi hN
    exact per i hi (by omega))
  have neq : f 1 ≠ f 2 := by
    intro eq
    apply nonconstant
    apply scalar_tail_extension f (fun _ => f 1) K J m j hj hjm
    · intro x hx hb
      rw [par x hx hb]
      simp [parityValue,eq]
    · exact tail
    · intro t; rfl
  have same : m%2 = j%2 := by
    by_cases hsame : m%2 = j%2
    · exact hsame
    · have hs : parityValue (f 1) (f 2) (t0+m) = parityValue (f 1) (f 2) (t0+j) := by
        rw [← par (t0+m) (by omega) (by omega), ← par (t0+j) (by omega) (by omega)]
        exact scalar
      exact False.elim (neq (unequal_parity _ _ _ _ hs (by omega)))
  refine ⟨same,neq,?_⟩
  apply scalar_tail_extension f (parityValue (f 1) (f 2)) K J m j hj hjm par tail
  intro t
  have hm : (t+m)%2 = (t+j)%2 := by omega
  simp [parityValue,hm]

/-- A fixed scalar background then preserves the parity of all transitions. -/
theorem all_transitions_preserve_parity (f : Nat → R) (N t i j : Nat)
    (hti : 0 < t+i) (htj : 0 < t+j) (hi : t+i ≤ N) (hj : t+j ≤ N)
    (par : ∀ x, 0 < x → x ≤ N → f x = parityValue (f 1) (f 2) x)
    (neq : f 1 ≠ f 2) (hs : f (t+i) = f (t+j)) : i%2 = j%2 := by
  by_cases hsame : i%2 = j%2
  · exact hsame
  · have he : parityValue (f 1) (f 2) (t+i) = parityValue (f 1) (f 2) (t+j) := by
      rw [← par (t+i) hti hi, ← par (t+j) htj hj]
      exact hs
    exact False.elim (neq (unequal_parity _ _ _ _ he (by omega)))

/-- Disjoint indicators factored over complementary primary products cannot
    have a positive witness on a unit-bearing factor on either side. -/
theorem disjoint_factored_primitive {A B : Type} (ua : A → Prop) (ub : B → Prop)
    (X : A → Prop) (Y : B → Prop) (a0 ap : A) (b0 bp : B)
    (ha0 : X a0) (hb0 : Y b0) (hap : ua ap) (hbp : ub bp)
    (disj : ∀ a b, ua a ∨ ub b → ¬ (X a ∧ Y b)) :
    ¬ ua a0 ∧ ¬ ub b0 ∧ ¬ X ap ∧ ¬ Y bp := by
  refine ⟨?_,?_,?_,?_⟩
  · intro hu; exact disj a0 b0 (Or.inl hu) ⟨ha0,hb0⟩
  · intro hu; exact disj a0 b0 (Or.inr hu) ⟨ha0,hb0⟩
  · intro hx; exact disj ap b0 (Or.inl hap) ⟨hx,hb0⟩
  · intro hy; exact disj a0 bp (Or.inr hbp) ⟨ha0,hy⟩

/-- The finite terminal parity cases needed in the three-primary proof. -/
theorem min_two_max_le_three (m : Nat) (hm : m ≤ 3) (lt : 2 < m)
    (par : m%2 = 2%2) : False := by omega

theorem min_three_max_le_four (m : Nat) (hm : m ≤ 4) (lt : 3 < m)
    (par : m%2 = 3%2) : False := by omega

#print axioms pair_trans
#print axioms pair_symm
#print axioms adjacent
#print axioms max_pair_extension
#print axioms periodic_of_pairs
#print axioms parity_values
#print axioms scalar_tail_extension
#print axioms unequal_parity
#print axioms maximum_transition
#print axioms all_transitions_preserve_parity
#print axioms disjoint_factored_primitive
#print axioms min_two_max_le_three
#print axioms min_three_max_le_four

end ThreePrimaryClosure100
