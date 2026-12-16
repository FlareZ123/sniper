import Std

namespace BT75

/-- The gap and ideal levels at a positive residue in the free depth-two family. -/
def FreeLevels (k y : Nat) : Prop := 1 <= k ∧ k <= 2 ∧ y <= 1

/-- Exact Kunz inequalities for a pair of residue-coordinate arrays. -/
def KunzPair (m : Nat) (k y : Nat → Nat) : Prop :=
  0 < m ∧ k 0 = 0 ∧ y 0 = 0 ∧
  (∀ i, 0 < i → i < m → 1 <= k i ∧ y i <= k i) ∧
  (∀ i j, i < m → j < m →
    k ((i+j)%m) <= k i + k j + (i+j)/m ∧
    y ((i+j)%m) <= y i + k j + (i+j)/m)

/-- A free word of arbitrary length gives genuinely legal Kunz coordinates. -/
theorem freeKunz (m : Nat) (hm : 0 < m) (k y : Nat → Nat)
    (hk0 : k 0 = 0) (hy0 : y 0 = 0)
    (h : ∀ i, 0 < i → i < m → FreeLevels (k i) (y i)) :
    KunzPair m k y := by
  refine ⟨hm, hk0, hy0, ?_, ?_⟩
  · intro i hi him
    have H := h i hi him
    unfold FreeLevels at H
    omega
  · intro i j hi hj
    by_cases h0 : i = 0
    · subst i
      simp [hk0, hy0, Nat.mod_eq_of_lt hj, Nat.div_eq_of_lt hj]
      by_cases hj0 : j = 0
      · simp [hj0, hk0, hy0]
      · have H := h j (Nat.pos_of_ne_zero hj0) hj
        unfold FreeLevels at H
        omega
    by_cases h1 : j = 0
    · subst j
      simp [hk0, Nat.mod_eq_of_lt hi, Nat.div_eq_of_lt hi]
    have I := h i (Nat.pos_of_ne_zero h0) hi
    have J := h j (Nat.pos_of_ne_zero h1) hj
    unfold FreeLevels at I J
    by_cases hr : (i+j)%m = 0
    · simp [hr, hk0, hy0]
    · have R := h ((i+j)%m) (Nat.pos_of_ne_zero hr) (Nat.mod_lt _ hm)
      unfold FreeLevels at R
      constructor
      · exact Nat.le_trans R.2.1 (Nat.le_trans (by omega : 2 <= k i + k j) (Nat.le_add_right _ _))
      · exact Nat.le_trans R.2.2 (Nat.le_trans (by omega : 1 <= y i + k j) (Nat.le_add_right _ _))

/-- An Apéry membership test, not a mere abstract coordinate relation. -/
def Member (m : Nat) (a : Nat → Nat) (n : Nat) : Prop := a (n%m) <= n/m

/-- Recover the exact coordinate at each residue. -/
theorem member_at_level (m : Nat) (hm : 0 < m) (a : Nat → Nat)
    (r q : Nat) (hr : r < m) :
    Member m a (r + m*q) ↔ a r <= q := by
  unfold Member
  rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr,
      Nat.add_mul_div_left _ _ hm, Nat.div_eq_of_lt hr]
  simp

/-- The arithmetic transport from a pair of residues to ordinary addition. -/
theorem sum_coords (m x z : Nat) (hm : 0 < m) :
    (x+z)%m = (x%m+z%m)%m ∧
    (x+z)/m = (x%m+z%m)/m + x/m + z/m := by
  have hx := Nat.mod_add_div x m
  have hz := Nat.mod_add_div z m
  have h : x+z = (x%m+z%m) + m*(x/m+z/m) := by
    rw [Nat.mul_add]
    omega
  constructor
  · exact Nat.add_mod x z m
  · calc
      (x+z)/m = ((x%m+z%m) + m*(x/m+z/m))/m := congrArg (· / m) h
      _ = (x%m+z%m)/m + (x/m+z/m) := Nat.add_mul_div_left _ _ hm
      _ = _ := by omega

/-- Genuine additive closure of the numerical semigroup represented by k. -/
theorem semigroup_closed (m : Nat) (k y : Nat → Nat) (h : KunzPair m k y)
    (x z : Nat) (hx : Member m k x) (hz : Member m k z) : Member m k (x+z) := by
  have H := h.2.2.2.2 (x%m) (z%m) (Nat.mod_lt _ h.1) (Nat.mod_lt _ h.1)
  have R := sum_coords m x z h.1
  unfold Member at *
  rw [R.1, R.2]
  omega

/-- Genuine closure of the ideal under addition by the semigroup. -/
theorem ideal_closed (m : Nat) (k y : Nat → Nat) (h : KunzPair m k y)
    (x z : Nat) (hx : Member m y x) (hz : Member m k z) : Member m y (x+z) := by
  have H := h.2.2.2.2 (x%m) (z%m) (Nat.mod_lt _ h.1) (Nat.mod_lt _ h.1)
  have R := sum_coords m x z h.1
  unfold Member at *
  rw [R.1, R.2]
  omega

/-- Zero is in each set, and the ideal contains the semigroup. -/
theorem normalized (m : Nat) (k y : Nat → Nat) (h : KunzPair m k y) :
    Member m k 0 ∧ Member m y 0 ∧ (∀ n, Member m k n → Member m y n) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Member, h.2.1]
  · simp [Member, h.2.2.1]
  · intro n hn
    unfold Member at *
    by_cases hz : n%m = 0
    · simp [hz, h.2.2.1]
    · exact Nat.le_trans (h.2.2.2.1 _ (Nat.pos_of_ne_zero hz) (Nat.mod_lt _ h.1)).2 hn

/-- The least positive semigroup element is exactly m. -/
theorem multiplicity (m : Nat) (k y : Nat → Nat) (h : KunzPair m k y) :
    Member m k m ∧ ∀ n, 0 < n → n < m → ¬ Member m k n := by
  constructor
  · simp [Member, h.2.1]
  · intro n hn hnM
    have H := (h.2.2.2.1 n hn hnM).1
    simp [Member, Nat.mod_eq_of_lt hnM, Nat.div_eq_of_lt hnM]
    omega

/-- Cofiniteness of the free family is explicit, rather than assumed. -/
theorem cofinite_free (m : Nat) (hm : 0 < m) (k y : Nat → Nat)
    (hk0 : k 0 = 0) (hy0 : y 0 = 0)
    (h : ∀ i, 0 < i → i < m → FreeLevels (k i) (y i)) :
    (∀ n, 2*m <= n → Member m k n) ∧ (∀ n, m <= n → Member m y n) := by
  have allK : ∀ i, i < m → k i <= 2 := by
    intro i hi
    by_cases h0 : i = 0
    · simp [h0, hk0]
    · exact (h i (Nat.pos_of_ne_zero h0) hi).2.1
  have allY : ∀ i, i < m → y i <= 1 := by
    intro i hi
    by_cases h0 : i = 0
    · simp [h0, hy0]
    · exact (h i (Nat.pos_of_ne_zero h0) hi).2.2
  constructor
  · intro n hn
    unfold Member
    exact Nat.le_trans (allK _ (Nat.mod_lt _ hm)) ((Nat.le_div_iff_mul_le hm).2 hn)
  · intro n hn
    unfold Member
    exact Nat.le_trans (allY _ (Nat.mod_lt _ hm)) ((Nat.le_div_iff_mul_le hm).2 (by simpa using hn))

/-- No distinct residue levels can represent the same set. -/
theorem level_injective (m : Nat) (hm : 0 < m) (a b : Nat → Nat)
    (h : ∀ n, Member m a n ↔ Member m b n) : ∀ r, r < m → a r = b r := by
  intro r hr
  apply Nat.le_antisymm
  · have H := (h (r + m*b r)).2 ((member_at_level m hm b r (b r) hr).2 (Nat.le_refl _))
    exact (member_at_level m hm a r (b r) hr).1 H
  · have H := (h (r + m*a r)).1 ((member_at_level m hm a r (a r) hr).2 (Nat.le_refl _))
    exact (member_at_level m hm b r (a r) hr).1 H

/-- The non-wrap forbidden sum conditions for the bounded pair family. -/
def NoBadSums (m : Nat) (k y : Nat → Nat) : Prop :=
  ∀ i j, 0 < i → 0 < j → i+j < m →
    (k i = 1 → k j = 1 → k (i+j) <= 2) ∧
    (y i = 0 → k j = 1 → y (i+j) <= 1)

/-- For levels k<=3 and y<=2 these two forbidden sums are exactly sufficient. -/
theorem boundedKunz_iff (m : Nat) (k y : Nat → Nat) (hm : 0 < m)
    (hk0 : k 0 = 0) (hy0 : y 0 = 0)
    (bounds : ∀ i, 0 < i → i < m → 1 <= k i ∧ k i <= 3 ∧ y i <= 2 ∧ y i <= k i) :
    KunzPair m k y ↔ NoBadSums m k y := by
  constructor
  · intro H i j hi hj hij
    have B := H.2.2.2.2 i j (by omega) (by omega)
    rw [Nat.mod_eq_of_lt hij, Nat.div_eq_of_lt hij] at B
    constructor <;> intros <;> omega
  · intro H
    refine ⟨hm, hk0, hy0, ?_, ?_⟩
    · intro i hi him
      exact ⟨(bounds i hi him).1, (bounds i hi him).2.2.2⟩
    · intro i j hi hj
      by_cases hi0 : i = 0
      · subst i
        simp [hk0, hy0, Nat.mod_eq_of_lt hj, Nat.div_eq_of_lt hj]
        by_cases hj0 : j = 0
        · simp [hj0, hk0, hy0]
        · exact (bounds j (Nat.pos_of_ne_zero hj0) hj).2.2.2
      by_cases hj0 : j = 0
      · subst j
        simp [hk0, Nat.mod_eq_of_lt hi, Nat.div_eq_of_lt hi]
      have I := bounds i (Nat.pos_of_ne_zero hi0) hi
      have J := bounds j (Nat.pos_of_ne_zero hj0) hj
      by_cases hr0 : (i+j)%m = 0
      · simp [hr0, hk0, hy0]
      have R := bounds ((i+j)%m) (Nat.pos_of_ne_zero hr0) (Nat.mod_lt _ hm)
      by_cases wrap : i+j < m
      · have N := H i j (Nat.pos_of_ne_zero hi0) (Nat.pos_of_ne_zero hj0) wrap
        rw [Nat.mod_eq_of_lt wrap, Nat.div_eq_of_lt wrap] at *
        constructor
        · by_cases C : k i = 1 ∧ k j = 1
          · have B := N.1 C.1 C.2
            omega
          · omega
        · by_cases C : y i = 0 ∧ k j = 1
          · have B := N.2 C.1 C.2
            omega
          · omega
      · have carry : 1 <= (i+j)/m := (Nat.le_div_iff_mul_le hm).2 (by simp; omega)
        constructor
        · have Q : 3 <= k i + k j + (i+j)/m := by omega
          exact Nat.le_trans R.2.1 Q
        · have Q : 2 <= y i + k j + (i+j)/m := by omega
          exact Nat.le_trans R.2.2.1 Q

/-- A direct exponential lower estimate: h_n >= (8/3)^n/2. -/
def hCount : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => 2*hCount (n+1) + 2*hCount n

theorem growth_pair (n : Nat) :
    8^n <= 2*3^n*hCount n ∧ 8^(n+1) <= 2*3^(n+1)*hCount (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have h : 8^(n+2) <= 6*(2*3^(n+1)*hCount (n+1)) + 18*(2*3^n*hCount n) := by
      rw [show 8^(n+2) = 64*8^n by rw [Nat.pow_succ, Nat.pow_succ]; omega]
      have h8 : 8^(n+1) = 8*8^n := by rw [Nat.pow_succ]; omega
      rw [h8] at ih
      omega
    calc
      8^(n+1+1) <= 6*(2*3^(n+1)*hCount (n+1)) + 18*(2*3^n*hCount n) := h
      _ = 2*3^(n+1+1)*hCount (n+1+1) := by
        rw [show 3^(n+1+1) = 9*3^n by rw [Nat.pow_succ, Nat.pow_succ]; omega]
        rw [show 3^(n+1) = 3*3^n by rw [Nat.pow_succ]; omega]
        rw [hCount, Nat.mul_add]
        calc
          _ = (6*2*3)*(3^n*hCount (n+1)) + (18*2)*(3^n*hCount n) := by ac_rfl
          _ = (2*9*2)*(3^n*hCount (n+1)) + (2*9*2)*(3^n*hCount n) := by rfl
          _ = _ := by ac_rfl

theorem growth (n : Nat) : 8^n <= 2*3^n*hCount n := (growth_pair n).1

#print axioms freeKunz
#print axioms member_at_level
#print axioms sum_coords
#print axioms semigroup_closed
#print axioms ideal_closed
#print axioms normalized
#print axioms multiplicity
#print axioms cofinite_free
#print axioms level_injective
#print axioms boundedKunz_iff
#print axioms growth
end BT75
