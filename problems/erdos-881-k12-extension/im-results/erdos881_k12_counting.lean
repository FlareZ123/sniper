import Lean

/-!
# Order-12 extension: finite counting sublemmas

This file formalizes two pieces of the proposed order-12 adaptation of the
Guillabert--Camelo residue-trap construction. It does not formalize the
asymptotic-basis construction itself.
-/

/-- Sum a function over the initial segment [0,n). -/
def sumRange (f : Nat → Nat) (n : Nat) : Nat := ((List.range n).map f).sum

/-- If every entry on [0,n) is positive, its sum is at least n. -/
theorem sumRange_ge (f : Nat → Nat) : ∀ n, (∀ i, i < n → 1 ≤ f i) → n ≤ sumRange f n := by
  intro n
  induction n with
  | zero =>
      intro h
      simp [sumRange]
  | succ n ih =>
      intro h
      have htail : n ≤ sumRange f n := ih (fun i hi => h i (by omega))
      have hlast : 1 ≤ f n := h n (by omega)
      change n + 1 ≤ ((List.range (n + 1)).map f).sum
      rw [List.range_succ, List.map_append, List.sum_append]
      change n + 1 ≤ ((List.range n).map f).sum + f n
      change n ≤ ((List.range n).map f).sum at htail
      omega

/--
If two words each have at most five occurrences in total, their signed
multiplicity difference cannot be a nonzero constant on a group of more than
five labels. Consequently some label other than the distinguished last one
has a different signed difference.

This strengthens the coarse 14 > 10 count used in the published
order-17 planting lemma: one side of a nonzero constant difference alone
would have to contain every label in the group, but each word has only five
slots. It applies to a group of nine labels, as needed for order 12.
-/
theorem group_diff_nonconstant_last
    {g : Nat} (hg : 5 < g) (c c' : Nat → Nat)
    (hc : sumRange c g ≤ 5) (hc' : sumRange c' g ≤ 5)
    (hne : ∃ i, i < g ∧ c i ≠ c' i) :
    ∃ j, j < g - 1 ∧
      ((c j : Int) - (c' j : Int)) ≠ ((c (g - 1) : Int) - (c' (g - 1) : Int)) := by
  apply Classical.byContradiction
  intro h
  have hconst : ∀ j, j < g →
      ((c j : Int) - (c' j : Int)) = ((c (g - 1) : Int) - (c' (g - 1) : Int)) := by
    intro j hj
    by_cases heq : j = g - 1
    · simp [heq]
    · have hjlt : j < g - 1 := by omega
      apply Classical.byContradiction
      intro hne'
      exact h ⟨j, hjlt, hne'⟩
  obtain ⟨i, hi, hdiff⟩ := hne
  let e : Int := (c (g - 1) : Int) - (c' (g - 1) : Int)
  have he : e ≠ 0 := by
    intro hz
    have hh := hconst i hi
    change (c i : Int) - c' i = (c (g - 1) : Int) - c' (g - 1) at hh
    have heq : c i = c' i := by omega
    exact hdiff heq
  by_cases hpos : 0 < e
  · have hposAll : ∀ j, j < g → 1 ≤ c j := by
      intro j hj
      have hh := hconst j hj
      change (c j : Int) - c' j = (c (g - 1) : Int) - c' (g - 1) at hh
      omega
    have hs := sumRange_ge c g hposAll
    omega
  · have hneg : e < 0 := by omega
    have hposAll : ∀ j, j < g → 1 ≤ c' j := by
      intro j hj
      have hh := hconst j hj
      change (c j : Int) - c' j = (c (g - 1) : Int) - c' (g - 1) at hh
      omega
    have hs := sumRange_ge c' g hposAll
    omega

/-- The same nonconstant-difference conclusion, uniformly for any family of groups. -/
theorem grouped_diff_nonconstant_last
    {G : Type} {g : Nat} (hg : 5 < g) (c c' : G → Nat → Nat)
    (hc : ∀ γ, sumRange (c γ) g ≤ 5)
    (hc' : ∀ γ, sumRange (c' γ) g ≤ 5)
    (hne : ∃ γ j, j < g ∧ c γ j ≠ c' γ j) :
    ∃ γ j, j < g - 1 ∧
      ((c γ j : Int) - (c' γ j : Int)) ≠
        ((c γ (g - 1) : Int) - (c' γ (g - 1) : Int)) := by
  obtain ⟨γ, j, hj, hneγ⟩ := hne
  obtain ⟨j', hj', hdiff⟩ := group_diff_nonconstant_last hg (c γ) (c' γ)
    (hc γ) (hc' γ) ⟨j, hj, hneγ⟩
  exact ⟨γ, j', hj', hdiff⟩

/--
In the order-12 planting step, a constant multiplicity s on a group of nine
labels uses exactly 9*s planted slots. Since at least two of the thirteen
target summands are old, at most eleven slots are planted. If any planted
slot occurs, there is exactly one such group, with multiplicity one, leaving
four old/unplanted slots for the R4 obstruction.
-/
theorem k12_p3_arithmetic (old x planted groups : Nat)
    (htotal : old + x + planted = 13) (hold : 2 ≤ old)
    (hpositive : 0 < planted) (hgroups : planted = 9 * groups) :
    groups = 1 ∧ planted = 9 ∧ old + x = 4 := by
  omega

/--
A concrete integer exponent certificate for the order-12 finite-counting
bounds. Here w=11, beta=16, theta=17, gamma=172.
-/

/-- The eight free values in (13L/2, 7L] have doubled sum in (104L,112L]. -/
theorem k12_free_sum_bounds (L z0 z1 z2 z3 z4 z5 z6 z7 : Nat)
    (h0 : 13 * L < 2 * z0) (h1 : 13 * L < 2 * z1)
    (h2 : 13 * L < 2 * z2) (h3 : 13 * L < 2 * z3)
    (h4 : 13 * L < 2 * z4) (h5 : 13 * L < 2 * z5)
    (h6 : 13 * L < 2 * z6) (h7 : 13 * L < 2 * z7)
    (u0 : 2 * z0 <= 14 * L) (u1 : 2 * z1 <= 14 * L)
    (u2 : 2 * z2 <= 14 * L) (u3 : 2 * z3 <= 14 * L)
    (u4 : 2 * z4 <= 14 * L) (u5 : 2 * z5 <= 14 * L)
    (u6 : 2 * z6 <= 14 * L) (u7 : 2 * z7 <= 14 * L) :
    104 * L < 2 * (z0 + z1 + z2 + z3 + z4 + z5 + z6 + z7) ∧
    2 * (z0 + z1 + z2 + z3 + z4 + z5 + z6 + z7) <= 112 * L := by
  omega

/-- For even L, the integer interval (13L/2,7L] has exactly L/2 elements. -/
theorem k12_J_unfiltered_size (L : Nat) (heven : L % 2 = 0) :
    7 * L - (13 * L / 2) = L / 2 := by
  omega

/--
The dependent ninth label remains in the admissible interval. The eight free
labels have doubled sum in (104L,112L], and 127L <= 2*kappa <= 129L.
-/
theorem k12_plant_last_label_bounds (L kappa freeSum last : Nat)
    (hL : 0 < L)
    (hklo : 127 * L <= 2 * kappa)
    (hkhi : 2 * kappa <= 129 * L)
    (hslo : 104 * L < 2 * freeSum)
    (hshi : 2 * freeSum <= 112 * L)
    (hdef : last + freeSum = kappa) :
    4 * L < last ∧ last <= 13 * L := by
  omega

def k12Beta : Nat := 16
def k12Theta : Nat := 17
def k12Gamma : Nat := 172
def k12W : Nat := 11

theorem k12_exponent_certificate :
    k12Theta ≥ k12Beta + 1 ∧
    k12Gamma ≥ 10 * k12Theta + 1 ∧
    k12Beta * k12W ≥ k12Gamma + 2 ∧
    k12Gamma ≥ k12Beta * (k12W - 1) + 2 ∧
    2 * k12Gamma ≥ k12Beta * (2 * k12W - 1) + 2 ∧
    k12Gamma ≥ 10 * k12Beta + 1 := by
  unfold k12Theta k12Beta k12Gamma k12W
  omega


/-- Scaled form of r*(2/Q' + 4/L) <= 1/32 under the P1 thresholds. -/
theorem k12_p1_scaled_budget (r Q L : Nat)
    (hq : 128 * r <= Q) (hL : 256 * r <= L) :
    64 * r * L + 128 * r * Q <= Q * L := by
  have h1 := Nat.mul_le_mul_right L hq
  have h2 := Nat.mul_le_mul_right Q hL
  omega
