import Std

namespace InvariantEnvelope51

/-- Total mass on the first `n` coordinates. -/
def total (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total x n + x n

def LEOn (n : Nat) (x y : Nat → Nat) : Prop := ∀ i, i < n → x i ≤ y i
def EQOn (n : Nat) (x y : Nat → Nat) : Prop := ∀ i, i < n → x i = y i

theorem total_mono {n : Nat} {x y : Nat → Nat} (h : LEOn n x y) :
    total x n ≤ total y n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    have hp : LEOn n x y := fun i hi => h i (by omega)
    have hn := h n (by omega)
    simp only [total]
    exact Nat.add_le_add (ih hp) hn

theorem total_eq_pointwise {n : Nat} {x y : Nat → Nat}
    (h : LEOn n x y) (hs : total x n = total y n) : EQOn n x y := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    have hp : LEOn n x y := fun i hi => h i (by omega)
    have hsum := total_mono hp
    have hn := h n (by omega)
    simp only [total] at hs
    have hprev : total x n = total y n := by omega
    have hlast : x n = y n := by omega
    intro i hi
    by_cases h' : i < n
    · exact ih hp hprev i h'
    · have : i = n := by omega
      simpa [this] using hlast

def clamp (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (x : Nat → Nat) (i : Nat) : Nat := min (c i) (P x i)

theorem clamp_le_cap (n : Nat) (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (x : Nat → Nat) : LEOn n (clamp c P x) c := by
  intro i hi; exact Nat.min_le_left _ _

theorem clamp_mono (n : Nat) (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y)) :
    ∀ x y, LEOn n x y → LEOn n (clamp c P x) (clamp c P y) := by
  intro x y h i hi
  have hxy := hP x y h i hi
  unfold clamp
  exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) hxy⟩

/-- A fixed point of the capped mass-preserving push is invariant. -/
theorem clamp_fixed_iff (n : Nat) (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (x : Nat → Nat) (hMass : total (P x) n = total x n) :
    EQOn n (clamp c P x) x ↔ LEOn n x c ∧ EQOn n (P x) x := by
  constructor
  · intro h
    have hc : LEOn n x c := by
      intro i hi
      rw [← h i hi]
      exact Nat.min_le_left _ _
    have hp : LEOn n x (P x) := by
      intro i hi
      rw [← h i hi]
      exact Nat.min_le_right _ _
    have he := total_eq_pointwise hp hMass.symm
    exact ⟨hc, fun i hi => (he i hi).symm⟩
  · rintro ⟨hc, hp⟩ i hi
    simp only [clamp, hp i hi]
    exact Nat.min_eq_right (hc i hi)

def seq (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat) : Nat → Nat → Nat
  | 0 => c
  | k+1 => clamp c P (seq c P k)

theorem seq_descends (n : Nat) (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y)) :
    ∀ k, LEOn n (seq c P (k+1)) (seq c P k) := by
  intro k
  induction k with
  | zero => exact clamp_le_cap n c P c
  | succ k ih => exact clamp_mono n c P hP _ _ ih

theorem seq_dominates (n : Nat) (c : Nat → Nat) (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y))
    (z : Nat → Nat) (hz : LEOn n z c) (hInv : EQOn n (P z) z) :
    ∀ k, LEOn n z (seq c P k) := by
  intro k
  induction k with
  | zero => exact hz
  | succ k ih =>
    intro i hi
    have h1 := hz i hi
    have h2 := hP z (seq c P k) ih i hi
    rw [hInv i hi] at h2
    exact Nat.le_min.mpr ⟨h1, h2⟩

theorem strict_mass_drop {n : Nat} {x y : Nat → Nat}
    (hle : LEOn n y x) (hne : ¬ EQOn n y x) : total y n < total x n := by
  have h := total_mono hle
  by_cases ht : total y n < total x n
  · exact ht
  · have he : total y n = total x n := by omega
    exact False.elim (hne (total_eq_pointwise hle he))

theorem seq_mass_bound_if_no_fixed (n : Nat) (c : Nat → Nat)
    (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y)) :
    ∀ k, (∀ j, j < k → ¬ EQOn n (seq c P (j+1)) (seq c P j)) →
      total (seq c P k) n + k ≤ total c n := by
  intro k
  induction k with
  | zero => simp [seq]
  | succ k ih =>
    intro h
    have hprev := ih (fun j hj => h j (by omega))
    have hdrop := strict_mass_drop (seq_descends n c P hP k) (h k (by omega))
    omega

/-- Integer-scaled finite capacities yield a greatest fixed point within the
    initial total mass; no assumption on matrix denominators is hidden here. -/
theorem exists_fixed_before_mass (n : Nat) (c : Nat → Nat)
    (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y)) :
    ∃ k, k ≤ total c n ∧ EQOn n (seq c P (k+1)) (seq c P k) := by
  classical
  by_cases h : ∃ k, k ≤ total c n ∧ EQOn n (seq c P (k+1)) (seq c P k)
  · exact h
  · have hnone : ∀ j, j < total c n + 1 →
        ¬ EQOn n (seq c P (j+1)) (seq c P j) := by
      intro j hj he
      exact h ⟨j, by omega, he⟩
    have hb := seq_mass_bound_if_no_fixed n c P hP (total c n + 1) hnone
    omega

theorem greatest_invariant (n : Nat) (c : Nat → Nat)
    (P : (Nat → Nat) → Nat → Nat)
    (hP : ∀ x y, LEOn n x y → LEOn n (P x) (P y))
    (hMass : ∀ x, total (P x) n = total x n) :
    ∃ x, LEOn n x c ∧ EQOn n (P x) x ∧
      (∀ z, LEOn n z c → EQOn n (P z) z → LEOn n z x) := by
  obtain ⟨k, _, hk⟩ := exists_fixed_before_mass n c P hP
  have hfix : EQOn n (clamp c P (seq c P k)) (seq c P k) := hk
  obtain ⟨hc, hi⟩ := (clamp_fixed_iff n c P _ (hMass _)).mp hfix
  exact ⟨seq c P k, hc, hi, fun z hz hinv => seq_dominates n c P hP z hz hinv k⟩

/-- Finite Abel summation, written with nonnegative integer weights. -/
def weighted (w x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => weighted w x n + w n * x n

theorem weighted_split {n : Nat} {w x : Nat → Nat} {a : Nat}
    (h : ∀ i, i < n → a ≤ w i) :
    weighted w x n = weighted (fun i => w i - a) x n + a * total x n := by
  induction n with
  | zero => simp [weighted, total]
  | succ n ih =>
    have hp : ∀ i, i < n → a ≤ w i := fun i hi => h i (by omega)
    have hn := h n (by omega)
    have hw : w n = (w n - a) + a := (Nat.sub_add_cancel hn).symm
    have hmul : w n * x n = (w n - a) * x n + a * x n := by
      calc
        w n * x n = ((w n - a) + a) * x n := congrArg (fun z => z * x n) hw
        _ = _ := Nat.add_mul _ _ _
    simp only [weighted, total, ih hp, hmul, Nat.mul_add]
    omega

/-- Larger cumulative masses give larger weighted mass for decreasing weights. -/
theorem weighted_prefix_dominates {n : Nat} {x y w : Nat → Nat}
    (hPrefix : ∀ k, k ≤ n → total x k ≤ total y k)
    (hW : ∀ i j, i ≤ j → j < n → w j ≤ w i) :
    weighted w x n ≤ weighted w y n := by
  induction n generalizing w with
  | zero => simp [weighted]
  | succ n ih =>
    have hp : ∀ k, k ≤ n → total x k ≤ total y k := fun k hk => hPrefix k (by omega)
    have hw : ∀ i, i < n → w n ≤ w i := fun i hi => hW i n (by omega) (by omega)
    have hm : ∀ i j, i ≤ j → j < n → w j - w n ≤ w i - w n := by
      intro i j hij hj
      have hh := hW i j hij (by omega)
      omega
    have h1 := ih hp (w := fun i => w i - w n) hm
    have h2 := Nat.mul_le_mul_left (w n) (hPrefix (n+1) (by omega))
    simp only [weighted, weighted_split (x := x) hw, weighted_split (x := y) hw]
    simp only [total] at h2
    rw [Nat.mul_add, Nat.mul_add] at h2
    omega

/-- Each marked edge imposes a unit debt on the next vertex's slack. -/
theorem prefix_debt (a s : Nat → Nat)
    (h : ∀ i, 1 + a (i+1) ≤ s i + a i) :
    ∀ m, m + a m ≤ a 0 + total s m := by
  intro m
  induction m with
  | zero => simp [total]
  | succ m ih =>
    have hs := h m
    simp only [total]
    omega

def tail (L : Nat) (i : Nat) : Nat := if i < L then 0 else 1

theorem total_tail (L : Nat) : ∀ n, total (tail L) n = n - L := by
  intro n
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total, ih, tail]
    split <;> omega

/-- A bounded height-L potential cannot move the mandatory slack earlier
    than the greedy tail when the orbit weights decrease. -/
theorem depth_lower_bound (L n : Nat) (a s w : Nat → Nat)
    (h0 : a 0 ≤ L) (h : ∀ i, 1 + a (i+1) ≤ s i + a i)
    (hw : ∀ i j, i ≤ j → j < n → w j ≤ w i) :
    weighted w (tail L) n ≤ weighted w s n := by
  apply weighted_prefix_dominates (w := w) (n := n) _ hw
  intro k hk
  rw [total_tail]
  have hd := prefix_debt a s h k
  omega

#print axioms total_mono
#print axioms total_eq_pointwise
#print axioms clamp_fixed_iff
#print axioms seq_descends
#print axioms seq_dominates
#print axioms strict_mass_drop
#print axioms seq_mass_bound_if_no_fixed
#print axioms exists_fixed_before_mass
#print axioms greatest_invariant
#print axioms weighted_split
#print axioms weighted_prefix_dominates
#print axioms prefix_debt
#print axioms total_tail
#print axioms depth_lower_bound

end InvariantEnvelope51
