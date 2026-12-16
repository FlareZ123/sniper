import Std
namespace GoldenFacetSize

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_mono (n : Nat) (f g : Nat → Int)
    (h : ∀ i < n, f i ≤ g i) : sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN]
    omega

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_swap (a b : Nat) (f : Nat → Nat → Int) :
    sumN a (fun i => sumN b (fun j => f i j)) =
      sumN b (fun j => sumN a (fun i => f i j)) := by
  induction a with
  | zero =>
    change 0 = sumN b (fun _ => 0)
    induction b with
    | zero => rfl
    | succ b ih =>
      change 0 = sumN b (fun _ => 0) + 0
      omega
  | succ a ih =>
    simp only [sumN, ih, sumN_add]

theorem sumN_zero (n : Nat) (f : Nat → Int)
    (h : ∀ i < n, f i = 0) : sumN n f = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN, hp, hn]

theorem sumN_nonneg (n : Nat) (f : Nat → Int)
    (h : ∀ i < n, 0 ≤ f i) : 0 ≤ sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN]
    omega

/- A projected proper membership type can contain at most one member
   of a pack whose pairwise closure-joins are the full local label set. -/
theorem one_hit (m : Nat) (p : Nat → Bool) (z : Int) (hz : 0 ≤ z)
    (h : ∀ i < m, ∀ j < m, p i = true → p j = true → i = j) :
    sumN m (fun i => if p i then z else 0) ≤ z := by
  induction m with
  | zero => simpa [sumN] using hz
  | succ m ih =>
    by_cases hm : p m = true
    · have hzero : ∀ i < m, (if p i then z else 0) = 0 := by
        intro i hi
        have hp : p i = false := by
          cases hpi : p i with
          | false => rfl
          | true => have e := h i (by omega) m (by omega) hpi hm; omega
        simp [hp]
      have hs := sumN_zero m (fun i => if p i then z else 0) hzero
      simp [sumN, hs, hm]
    · have hp := ih (fun i hi j hj hi' hj' => h i (by omega) j (by omega) hi' hj')
      simpa [sumN, hm] using hp

/- Type j has nonnegative extra multiplicity e(j) after its compulsory
   vertex has been reserved. A closed intersection C_i has size
   t + base(i) + sum of extra multiplicities of types containing C_i.
   If each proper type contains at most one packed C_i, the total residual
   demand from their lower size bounds is at most the available extras. -/
theorem residual_pack (a b : Nat) (e lb base : Nat → Int) (t : Int)
    (contains : Nat → Nat → Bool)
    (he : ∀ j < b, 0 ≤ e j)
    (hdisjoint : ∀ j < b, ∀ i < a, ∀ k < a,
      contains j i = true → contains j k = true → i = k)
    (hsize : ∀ i < a, lb i ≤ t + base i +
      sumN b (fun j => if contains j i then e j else 0)) :
    sumN a (fun i => max 0 (lb i - t - base i)) ≤ sumN b e := by
  let f := fun i j => if contains j i then e j else 0
  have hrow : ∀ i < a, max 0 (lb i - t - base i) ≤ sumN b (f i) := by
    intro i hi
    have hs := hsize i hi
    have hn : 0 ≤ sumN b (f i) := sumN_nonneg b (f i) (by
      intro j hj
      dsimp [f]
      split <;> simp [he j hj])
    have hs' : lb i ≤ t + base i + sumN b (f i) := hs
    omega
  have hcol : ∀ j < b, sumN a (fun i => f i j) ≤ e j := by
    intro j hj
    exact one_hit a (contains j) (e j) (he j hj) (hdisjoint j hj)
  calc
    sumN a (fun i => max 0 (lb i - t - base i)) ≤ sumN a (fun i => sumN b (f i)) := sumN_mono _ _ _ hrow
    _ = sumN b (fun j => sumN a (fun i => f i j)) := sumN_swap _ _ _
    _ ≤ sumN b e := sumN_mono _ _ _ hcol

#print axioms residual_pack
#print axioms sumN_swap
#print axioms one_hit
end GoldenFacetSize
