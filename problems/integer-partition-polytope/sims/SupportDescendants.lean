import Std

namespace SupportDescendants

-- The exact mixed-radix prefix consists of m copies of 1 and
-- one copy of each W m 0, ..., W m (k-1).
def W (m k : Nat) : Nat := (m + 1) * 2^k

def BoundedSum (m : Nat) : Nat → Nat → Prop
  | 0, t => t ≤ m
  | k+1, t => BoundedSum m k t ∨ ∃ u, BoundedSum m k u ∧ t = W m k + u

def Part (m k t : Nat) : Prop := t = 1 ∨ ∃ j, j < k ∧ t = W m j

theorem weight_zero (m : Nat) : W m 0 = m + 1 := by simp [W]

theorem weight_step (m k : Nat) : W m (k+1) = 2 * W m k := by
  simp [W, Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]

theorem weight_pos (m k : Nat) : 0 < W m k := by
  unfold W
  exact Nat.mul_pos (by omega) (Nat.pow_pos (by decide))

theorem weight_mono (m i j : Nat) (h : i ≤ j) : W m i ≤ W m j := by
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · subst i; exact Nat.le_refl _
    · have h' : i ≤ j := by omega
      have hh := ih h'
      rw [weight_step]
      omega

theorem weight_base_le (m k : Nat) : m+1 ≤ W m k := by
  simpa [weight_zero] using weight_mono m 0 k (Nat.zero_le k)

-- All numbers from 0 to the total of this prefix, W m k - 1,
-- and no others, occur as bounded submultiset sums.
theorem boundedSum_iff (m k t : Nat) : BoundedSum m k t ↔ t < W m k := by
  induction k generalizing t with
  | zero => simp [BoundedSum, weight_zero]; omega
  | succ k ih =>
    simp only [BoundedSum, weight_step]
    constructor
    · rintro (h | ⟨u, h, rfl⟩)
      · have := (ih t).mp h; omega
      · have := (ih u).mp h; omega
    · intro h
      by_cases ht : t < W m k
      · exact Or.inl ((ih t).mpr ht)
      · right
        refine ⟨t - W m k, (ih _).mpr ?_, ?_⟩ <;> omega

-- At an earlier exact weight, every proper split component
-- belongs to the available prefix's interval of submultiset sums.
theorem exact_split_represented (m k t : Nat) (h : t < W m k) :
    BoundedSum m k t := (boundedSum_iff m k t).mpr h

-- Certificate alternatives for an inverse distinct-size split of the
-- perturbed largest part W m (k+1) + r. The last prefix weight is W m k.
-- Alternatives 1/4: an absent part has a bounded-sum representation.
-- Alternative 2: one extra 1 collides with the first singleton.
-- Alternative 3: a duplicated earlier singleton collides with its successor.
theorem top_split_certificate (m k r u v : Nat)
    (_hm : 0 < m) (hr : r < W m k) (hu : 0 < u) (huv : u < v)
    (hs : u + v = W m (k+1) + r) :
    (¬ Part m (k+1) u ∧ BoundedSum m (k+1) u) ∨
    (u = 1 ∧ W m 0 = m+1) ∨
    (∃ j, j < k ∧ u = W m j ∧ W m (j+1) = 2*u) ∨
    (¬ Part m (k+1) v ∧ BoundedSum m (k+1) v) := by
  have hw := weight_step m k
  have huBound : u < W m (k+1) := by omega
  by_cases hp : Part m (k+1) u
  · rcases hp with he | ⟨j, hj, he⟩
    · exact Or.inr (Or.inl ⟨he, weight_zero m⟩)
    · by_cases hjk : j < k
      · exact Or.inr (Or.inr (Or.inl ⟨j, hjk, he, by rw [he, weight_step]⟩))
      · have hje : j = k := by omega
        subst j
        have hv : v < W m (k+1) := by omega
        have hvBig : W m k < v := by omega
        have hvAbsent : ¬ Part m (k+1) v := by
          intro h
          rcases h with h | ⟨i, hi, h⟩
          · have := weight_pos m k; omega
          · have hle := weight_mono m i k (by omega)
            omega
        exact Or.inr (Or.inr (Or.inr ⟨hvAbsent, (boundedSum_iff _ _ _).mpr hv⟩))
  · exact Or.inl ⟨hp, (boundedSum_iff _ _ _).mpr huBound⟩

-- Identical-copy splitting uses an absent part (the forward merge
-- exhausts that type). Any size u with at least two copies fits below
-- the perturbed top weight's exact unperturbed value.
theorem identical_top_split (m k r u c : Nat)
    (hr : r < W m k) (hc : 2 ≤ c) (hs : c*u = W m (k+1) + r) :
    BoundedSum m (k+1) u := by
  have h := Nat.mul_le_mul_right u hc
  have hw := weight_step m k
  exact (boundedSum_iff _ _ _).mpr (by omega)

-- A one-copy-at-a-time merge conserves total weight.
theorem star_merge_weight (a t remaining : Nat) (h : 0 < remaining) :
    a+t+remaining = (a+t+1)+(remaining-1) := by omega

-- Distinct singleton types never coalesce while absorbing any of the m ones.
theorem separated_offsets (m i j x y : Nat)
    (hij : i < j) (hx : x ≤ m) : W m i + x < W m j + y := by
  have hgap := weight_mono m (i+1) j (by omega)
  have hs := weight_step m i
  have hb := weight_base_le m i
  omega

-- Same fixed weights, different choices of absorbed ones, give different
-- sorted lists: componentwise equality forces the offsets to agree.
theorem offset_injective {k : Nat} (w a b : Fin k → Nat)
    (h : ∀ i, w i + a i = w i + b i) : a = b := by
  funext i
  have hi := h i
  omega

-- Choose k=floor(log2(n+1)/2) in the analytic proof: m+1 >= 2^k
-- and r < 2^k. For k>=2, the permitted remainder is less than the
-- last exact prefix weight, so top_split_certificate applies.
theorem remainder_fits (m k r : Nat)
    (hm : 2^(k+1) ≤ m+1) (hr : r < 2^(k+1)) : r < W m k := by
  have := weight_base_le m k
  omega

-- Concentration of the multiplicity budget: replacing x,y >= 2 by
-- 2, xy/2 only increases the product of factors x+c,y+c for c>=0.
-- The cleared identity holds without divisibility assumptions.
theorem concentration_identity (a b c : Nat) :
    (2+c)*((2+a)*(2+b)+2*c) =
      2*((2+a)+c)*((2+b)+c)+a*b*c := by
  grind

theorem concentrate_factor (x y c : Nat) (hx : 2 ≤ x) (hy : 2 ≤ y) :
    2*(x+c)*(y+c) ≤ (2+c)*(x*y+2*c) := by
  have h := concentration_identity (x-2) (y-2) c
  have heX : 2+(x-2) = x := by omega
  have heY : 2+(y-2) = y := by omega
  rw [heX, heY] at h
  omega

-- The denominator of the ratio of successive ordered-column bounds
-- is D(D+1); an exponentially large concentrated multiplicity makes
-- the sequence nondecreasing throughout D<=d.
theorem ratio_factor (M d D : Nat) (hD : D ≤ d) (hM : d*(d+1) ≤ M) :
    D*(D+1) ≤ M+D := by
  have h1 := Nat.mul_le_mul_right (D+1) hD
  have h2 := Nat.mul_le_mul_left d (show D+1 ≤ d+1 by omega)
  exact Nat.le_trans (Nat.le_trans h1 h2) (by omega)

#print axioms concentration_identity
#print axioms concentrate_factor
#print axioms ratio_factor
#print axioms weight_step
#print axioms boundedSum_iff
#print axioms top_split_certificate
#print axioms identical_top_split
#print axioms star_merge_weight
#print axioms separated_offsets
#print axioms offset_injective
#print axioms remainder_fits

end SupportDescendants
