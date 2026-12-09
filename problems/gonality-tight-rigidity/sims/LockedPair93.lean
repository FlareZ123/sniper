import Std

namespace LockedPair93

variable {V : Type} [DecidableEq V]

-- A repeated neighbor list encodes multiplicity. Symmetry is not needed for
-- the local comparison lemma; the mathematical degree argument uses a graph.
def coeff (nbr : V → List V) (D f : V → Int) (v : V) : Int :=
  D v + ((nbr v).map (fun w => f w - f v)).sum

def Effective (nbr : V → List V) (D f : V → Int) : Prop :=
  ∀ v, 0 ≤ coeff nbr D f v

def RankOne (nbr : V → List V) (allowed : (V → Int) → Prop) (D : V → Int) : Prop :=
  ∀ x, ∃ f, allowed f ∧ Effective nbr D f ∧ 1 ≤ coeff nbr D f x

def RankTwo (nbr : V → List V) (allowed : (V → Int) → Prop) (D : V → Int) : Prop :=
  ∀ x y, ∃ f, allowed f ∧ Effective nbr D f ∧
    1 + (if x = y then 1 else 0) ≤ coeff nbr D f x ∧ 1 ≤ coeff nbr D f y

def Closed (allowed : (V → Int) → Prop) : Prop :=
  (∀ f c, allowed f → allowed (fun v => f v + c)) ∧
  (∀ f g, allowed f → allowed g → allowed (fun v => max (f v) (g v)))

def Locked (nbr : V → List V) (allowed : (V → Int) → Prop) (D : V → Int)
    (u v : V) : Prop :=
  ∀ f g, allowed f → allowed g → Effective nbr D f → Effective nbr D g →
    f u - f v = g u - g v

def removeTwo (D : V → Int) (u v : V) (x : V) : Int :=
  D x - (if x = u then 1 else 0) - (if x = v then 1 else 0)

-- A pointwise comparison of integer sums.
theorem sum_map_le (xs : List V) (f g : V → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ as, f x ≤ g x := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

theorem coeff_shift (nbr : V → List V) (D f : V → Int) (c : Int) (v : V) :
    coeff nbr D (fun w => f w + c) v = coeff nbr D f v := by
  unfold coeff
  have h : (fun w => f w + c - (f v + c)) = (fun w => f w - f v) := by
    funext w
    omega
  rw [h]

theorem coeff_max_left (nbr : V → List V) (D f g : V → Int) (v : V)
    (h : g v ≤ f v) : coeff nbr D f v ≤ coeff nbr D (fun w => max (f w) (g w)) v := by
  unfold coeff
  have hh : max (f v) (g v) = f v := Int.max_eq_left h
  simp only [hh]
  have hs := sum_map_le (nbr v) (fun w => f w - f v)
    (fun w => max (f w) (g w) - f v) (by intro w _; have := Int.le_max_left (f w) (g w); omega)
  omega

theorem coeff_max_right (nbr : V → List V) (D f g : V → Int) (v : V)
    (h : f v ≤ g v) : coeff nbr D g v ≤ coeff nbr D (fun w => max (f w) (g w)) v := by
  have hm := coeff_max_left nbr D g f v h
  simpa only [Int.max_comm] using hm

theorem max_effective (nbr : V → List V) (D f g : V → Int)
    (hf : Effective nbr D f) (hg : Effective nbr D g) :
    Effective nbr D (fun w => max (f w) (g w)) := by
  intro v
  by_cases h : g v ≤ f v
  · have := coeff_max_left nbr D f g v h
    have := hf v
    omega
  · have := coeff_max_right nbr D f g v (by omega)
    have := hg v
    omega

theorem coeff_removeTwo (nbr : V → List V) (D f : V → Int) (u v x : V) :
    coeff nbr (removeTwo D u v) f x =
      coeff nbr D f x - (if x = u then 1 else 0) - (if x = v then 1 else 0) := by
  unfold coeff removeTwo
  omega

-- The exact universal statement used by the paper. If two vertices are
-- locked in the effective class, the same admissible potential system
-- yields rank one after removing one chip at each. No finite search.
theorem locked_pair_rank_one (nbr : V → List V) (allowed : (V → Int) → Prop)
    (D : V → Int) (u v : V) (huv : u ≠ v)
    (hc : Closed allowed) (hr : RankTwo nbr allowed D)
    (hl : Locked nbr allowed D u v) : RankOne nbr allowed (removeTwo D u v) := by
  intro x
  obtain ⟨f, hf, hef, hfu, hfx⟩ := hr u x
  obtain ⟨g, hg, heg, hgv, hgx⟩ := hr v x
  let g' : V → Int := fun w => g w + (f u - g u)
  have hg' : allowed g' := hc.1 g _ hg
  have heq : ∀ w, coeff nbr D g' w = coeff nbr D g w := by
    intro w
    exact coeff_shift nbr D g _ w
  have heg' : Effective nbr D g' := by intro w; rw [heq]; exact heg w
  have hu : f u = g' u := by dsimp [g']; omega
  have hv : f v = g' v := by
    have hh := hl f g hf hg hef heg
    dsimp [g']; omega
  let h : V → Int := fun w => max (f w) (g' w)
  have ha : allowed h := hc.2 f g' hf hg'
  have he : Effective nbr D h := max_effective nbr D f g' hef heg'
  have hU : coeff nbr D f u ≤ coeff nbr D h u := coeff_max_left nbr D f g' u (by omega)
  have hV : coeff nbr D g v ≤ coeff nbr D h v := by
    rw [← heq v]
    exact coeff_max_right nbr D f g' v (by omega)
  have hX : 1 ≤ coeff nbr D h x := by
    change 1 ≤ coeff nbr D (fun w => max (f w) (g' w)) x
    by_cases hfxg : g' x ≤ f x
    · have hhh := coeff_max_left nbr D f g' x hfxg
      omega
    · have hhh := coeff_max_right nbr D f g' x (by omega)
      rw [heq] at hhh
      omega
  have hU1 : 1 ≤ coeff nbr D h u := by split at hfu <;> omega
  have hV1 : 1 ≤ coeff nbr D h v := by split at hgv <;> omega
  refine ⟨h, ha, ?_, ?_⟩
  · intro w
    rw [coeff_removeTwo]
    by_cases hwu : w = u
    · subst w
      simp [huv]
      omega
    · by_cases hwv : w = v
      · subst w
        simp [Ne.symm huv]
        omega
      · simp [hwu, hwv]
        exact he w
  · rw [coeff_removeTwo]
    by_cases hxu : x = u
    · subst x
      simp [huv] at hfu ⊢
      omega
    · by_cases hxv : x = v
      · subst x
        simp [Ne.symm huv] at hgv ⊢
        omega
      · simpa [hxu, hxv] using hX

-- If a vertex u is universally occupied in the effective system, a single
-- representative with a second chip at u and one at v would make D-u-v
-- rank one. This statement includes signed divisors and double debts.
theorem universal_occupied_remove (nbr : V → List V) (allowed : (V → Int) → Prop)
    (D : V → Int) (u v : V) (huv : u ≠ v)
    (hr : RankTwo nbr allowed D)
    (hu : ∀ f, allowed f → Effective nbr D f → 1 ≤ coeff nbr D f u)
    (hw : ∃ f, allowed f ∧ Effective nbr D f ∧
      2 ≤ coeff nbr D f u ∧ 1 ≤ coeff nbr D f v) :
    RankOne nbr allowed (removeTwo D u v) := by
  intro x
  have choose_rep : ∃ f, allowed f ∧ Effective nbr D f ∧
      1 + (if x = u then 1 else 0) ≤ coeff nbr D f u ∧
      1 + (if x = v then 1 else 0) ≤ coeff nbr D f v ∧
      1 ≤ coeff nbr D f x := by
    by_cases hxu : x = u
    · subst x
      obtain ⟨f, hf, he, hfu, hfv⟩ := hw
      exact ⟨f, hf, he, by simp; omega, by simp [huv]; omega, by omega⟩
    · obtain ⟨f, hf, he, hfv, hfx⟩ := hr v x
      have hfu := hu f hf he
      refine ⟨f, hf, he, by simp [hxu]; omega, ?_, hfx⟩
      by_cases hxv : x = v
      · subst x
        simpa using hfv
      · simp [hxv, Ne.symm hxv] at hfv ⊢
        exact hfv
  obtain ⟨f, hf, he, hfu, hfv, hfx⟩ := choose_rep
  refine ⟨f, hf, ?_, ?_⟩
  · intro w
    rw [coeff_removeTwo]
    by_cases hwu : w = u
    · subst w
      simp [huv]
      split at hfu <;> omega
    · by_cases hwv : w = v
      · subst w
        simp [Ne.symm huv]
        split at hfv <;> omega
      · simpa [hwu, hwv] using he w
  · rw [coeff_removeTwo]
    by_cases hxu : x = u
    · subst x
      simp [huv] at hfu ⊢
      omega
    · by_cases hxv : x = v
      · subst x
        simp [Ne.symm huv] at hfv ⊢
        omega
      · simpa [hxu, hxv] using hfx

#print axioms locked_pair_rank_one
#print axioms universal_occupied_remove

end LockedPair93
