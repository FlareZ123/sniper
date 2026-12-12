import Std

namespace ClusterBound121

/-- A forbidden boundary gap strictly increases the next initial run. -/
theorem endpoint_step (d L l r l' : Nat)
    (hr : l + r ≤ d) (hL : d ≤ L) (hbad : L < r + l') :
    l + (L + 1 - d) ≤ l' := by omega

/-- A sequence of q consecutive forbidden boundaries has q*(L+1-d) ≤ d.
    In particular the forbidden-edge graph is acyclic. -/
theorem chain_bound (d L q : Nat) (l r : Nat → Nat)
    (hL : d ≤ L) (hsize : ∀ i, i ≤ q → l i + r i ≤ d)
    (hbad : ∀ i, i < q → L < r i + l (i+1)) :
    q * (L + 1 - d) ≤ d := by
  have h : ∀ n, n ≤ q → l 0 + n * (L + 1 - d) ≤ l n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have hprev := ih (by omega)
      have hstep := endpoint_step d L (l n) (r n) (l (n+1))
        (hsize n (by omega)) hL (hbad n (by omega))
      rw [Nat.succ_mul]
      omega
  have hq := h q (Nat.le_refl q)
  have hs := hsize q (Nat.le_refl q)
  omega

/-- A product of nonnegative optional counts is at most the product with
    all but one factor replaced by upper bounds. The index-free version
    used here preserves a distinguished first factor. -/
theorem prod_mono_pairs (p : List (Nat × Nat))
    (h : ∀ ab ∈ p, ab.1 ≤ ab.2) :
    (p.map Prod.fst).prod ≤ (p.map Prod.snd).prod := by
  induction p with
  | nil => simp
  | cons ab tail ih =>
    simp only [List.map_cons, List.prod_cons]
    exact Nat.mul_le_mul (h ab (by simp)) (ih (by
      intro b hb
      exact h b (by simp [hb])))

theorem distinguished_product (a : Nat) (p : List (Nat × Nat))
    (h : ∀ ab ∈ p, ab.1 ≤ ab.2) :
    a * (p.map Prod.fst).prod ≤ a * (p.map Prod.snd).prod :=
  Nat.mul_le_mul_left a (prod_mono_pairs p h)

/-- Averaging any family of individual monomial upper bounds is sound:
    no division or rounding assumption is needed in the scaled form. -/
theorem average_upper (z : Nat) (bounds : List Nat)
    (h : ∀ v ∈ bounds, z ≤ v) : bounds.length * z ≤ bounds.sum := by
  induction bounds with
  | nil => simp
  | cons a t ih =>
    simp only [List.length_cons, List.sum_cons, Nat.succ_mul]
    have hz := h a (by simp)
    have ht := ih (by intro b hb; exact h b (by simp [hb]))
    omega

/-- Exact rational rows may be rounded down on the left and up on the
    right: this integer statement is the scaled comparison. -/
theorem floor_ceil_sound (a a' b b' c : Int)
    (hc : 0 ≤ c) (ha : a' ≤ a) (hb : b ≤ b')
    (h : a * c ≤ b) : a' * c ≤ b' :=
  Int.le_trans (Int.mul_le_mul_of_nonneg_right ha hc) (Int.le_trans h hb)

end ClusterBound121
#print axioms ClusterBound121.endpoint_step
#print axioms ClusterBound121.chain_bound
#print axioms ClusterBound121.prod_mono_pairs
#print axioms ClusterBound121.distinguished_product
#print axioms ClusterBound121.average_upper
#print axioms ClusterBound121.floor_ceil_sound
