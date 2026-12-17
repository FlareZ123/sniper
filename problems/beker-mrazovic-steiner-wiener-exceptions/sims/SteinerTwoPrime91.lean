import Lean

/-! Supporting arithmetic for the bounded-gap two-prime obstruction.
The rooted-tree incidence and Lucas/CRT bridges are proved in the manuscript. -/
namespace SteinerTwoPrime91

structure Budget where
  residual : Int
  children : Int

def residualSum (xs : List Budget) : Int := (xs.map Budget.residual).sum
def childSum (xs : List Budget) : Int := (xs.map Budget.children).sum
def chargeSum (r : Int) (xs : List Budget) : Int :=
  (xs.map (fun x => x.residual + (x.children - 1) * r)).sum

theorem charge_telescope (xs : List Budget) (r : Int) :
    chargeSum r xs = residualSum xs + (childSum xs - (xs.length : Int)) * r := by
  induction xs with
  | nil => simp [chargeSum, residualSum, childSum]
  | cons a xs ih =>
    simp only [chargeSum, residualSum, childSum, List.map_cons, List.sum_cons,
      List.length_cons, Int.natCast_succ] at ih ⊢
    rw [ih]
    simp only [Int.sub_mul, Int.add_mul, Int.one_mul]
    omega

theorem local_internal_charge (q r t d z : Int) (hq : 0 < q)
    (hr : 0 ≤ r) (ht : 0 < t) (hd : 1 ≤ d)
    (hz : t + (d - 1) * r = q * z) :
    q ≤ t + (d - 1) * r := by
  have hnon : 0 ≤ (d - 1) * r := Int.mul_nonneg (by omega) hr
  have hpos : 0 < q * z := by omega
  have hzpos : 0 < z := by
    by_cases h : 0 < z
    · exact h
    · have hzle : z ≤ 0 := by omega
      have hn : q * z ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hzle
      omega
  have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega) (show 0 ≤ q by omega)
  simp only [Int.mul_one] at h
  omega

def leafCount : List Budget → Int
  | [] => 0
  | x :: xs => (if x.children = 0 then 1 else 0) + leafCount xs

def innerCount : List Budget → Int
  | [] => 0
  | x :: xs => (if x.children = 0 then 0 else 1) + innerCount xs

theorem count_partition (xs : List Budget) :
    leafCount xs + innerCount xs = (xs.length : Int) := by
  induction xs with
  | nil => simp [leafCount, innerCount]
  | cons x xs ih =>
    by_cases h : x.children = 0 <;>
      simp only [leafCount, innerCount, h, ite_true, ite_false, List.length_cons,
        Int.natCast_succ] <;> omega

theorem leaf_mass (xs : List Budget) (r : Int)
    (H : ∀ x ∈ xs, 0 ≤ x.residual ∧ (x.children = 0 → r ≤ x.residual)) :
    leafCount xs * r ≤ residualSum xs := by
  induction xs with
  | nil => simp [leafCount, residualSum]
  | cons x xs ih =>
    have hx := H x (by simp)
    have hi := ih (fun y hy => H y (by simp [hy]))
    unfold residualSum at hi
    by_cases h : x.children = 0
    · have hxr := hx.2 h
      simp only [leafCount, h, ite_true, Int.add_mul, Int.one_mul, residualSum,
        List.map_cons, List.sum_cons]
      omega
    · simp only [leafCount, h, ite_false, Int.zero_add, residualSum,
        List.map_cons, List.sum_cons]
      omega

theorem internal_mass (xs : List Budget) (r q : Int)
    (H : ∀ x ∈ xs, (x.children = 0 → 0 ≤ x.residual + (x.children - 1) * r) ∧
      (x.children ≠ 0 → q ≤ x.residual + (x.children - 1) * r)) :
    innerCount xs * q ≤ chargeSum r xs := by
  induction xs with
  | nil => simp [innerCount, chargeSum]
  | cons x xs ih =>
    have hx := H x (by simp)
    have hi := ih (fun y hy => H y (by simp [hy]))
    unfold chargeSum at hi
    by_cases h : x.children = 0
    · have hxr := hx.1 h
      simp [h] at hxr
      simp only [innerCount, h, ite_true, Int.zero_add, chargeSum,
        List.map_cons, List.sum_cons]
      omega
    · have hxr := hx.2 h
      simp only [innerCount, h, ite_false, Int.add_mul, Int.one_mul, chargeSum,
        List.map_cons, List.sum_cons]
      omega

theorem laminar_budget (xs : List Budget) (r q N roots : Int)
    (hr : 0 ≤ r) (hq : 0 ≤ q) (hroots : 0 ≤ roots)
    (hmass : residualSum xs ≤ N) (hforest : childSum xs = (xs.length : Int) - roots)
    (Hleaf : ∀ x ∈ xs, 0 ≤ x.residual ∧ (x.children = 0 → r ≤ x.residual))
    (Hcharge : ∀ x ∈ xs, (x.children = 0 → 0 ≤ x.residual + (x.children - 1) * r) ∧
      (x.children ≠ 0 → q ≤ x.residual + (x.children - 1) * r)) :
    (xs.length : Int) * r * q ≤ N * (q + r) := by
  have hl := leaf_mass xs r Hleaf
  have hi := internal_mass xs r q Hcharge
  have he := charge_telescope xs r
  rw [hforest] at he
  have hneg : 0 ≤ roots * r := Int.mul_nonneg hroots hr
  have hinner : innerCount xs * q ≤ N := by
    have he' : chargeSum r xs = residualSum xs - roots * r := by
      have heq : (xs.length : Int) - roots - (xs.length : Int) = -roots := by omega
      rw [he, heq, Int.neg_mul]
      omega
    omega
  have hleft := Int.mul_le_mul_of_nonneg_right (show leafCount xs * r ≤ N by omega) hq
  have hright := Int.mul_le_mul_of_nonneg_right hinner hr
  have hc := count_partition xs
  have hs : (xs.length : Int) * r * q = leafCount xs * r * q + innerCount xs * q * r := by
    rw [← hc, Int.add_mul, Int.add_mul]
    rw [Int.mul_right_comm (innerCount xs) r q]
  rw [hs, Int.mul_add]
  omega

theorem lower_modulus_safe (p a b c : Int)
    (_hp : 0 ≤ p) (ha : 10 * a ≤ 7 * p)
    (hbc : 20 * (b + c) ≤ p) : 4 * (a + b + c) ≤ 3 * p := by omega

-- The variable s is D*m; the arithmetic hypotheses follow from D>=2,
-- m>=2(D+2), and the chosen small order ceiling.
theorem secondary_small_residue (p D m h s : Int)
    (hD : 2 ≤ D) (hm : 2 * D + 4 ≤ m) (hh : 0 ≤ h)
    (hsmall : 2 * (h + 1) ≤ 3 * m) (hs : 2 * m ≤ s)
    (hcap : 4 * s ≤ p) :
    h < s ∧ 0 ≤ p + D + h - s ∧
      p + D ≤ 2 * (p + D + h - s) ∧
      p + D + h - s ≤ p - 2 := by omega

theorem secondary_top_residue (p D m s : Int)
    (hD : 2 ≤ D) (hm : 2 * D + 4 ≤ m)
    (hs : 2 * m ≤ s) (hcap : 4 * s ≤ p)
    (hp : 4 * (D + 1) ≤ p) :
    0 ≤ p - 1 - s ∧ p + D ≤ 2 * (p - 1 - s) ∧
      p - 1 - s ≤ p - 2 := by omega

theorem secondary_complement_safe (p D h j : Int)
    (_hD : 0 ≤ D) (hh : p + D ≤ 2 * h) (hhi : h ≤ p - 2)
    (hj : 0 ≤ j) (hj' : j ≤ D) :
    p + D ≤ 2 * (h + 1 + j) ∧ h + 1 + j < p + D := by omega

theorem negative_count_avoids_low (p c t : Int)
    (_hp : 0 < p) (_hc : 0 ≤ c) (hc' : 4 * c ≤ 3 * p)
    (ht : 1 ≤ t) (ht' : 8 * t ≤ p) :
    t ≠ 0 ∧ t ≠ p - c := by omega

theorem signed_count_avoids_middle (q s t : Int)
    (hq : 0 < q) (hslo : -q ≤ 16 * s) (hshi : 16 * s ≤ q)
    (htlo : q ≤ 4 * t) (hthi : 4 * t ≤ 3 * q) :
    t ≠ s ∧ t ≠ q + s := by omega

#print axioms charge_telescope
#print axioms local_internal_charge
#print axioms count_partition
#print axioms leaf_mass
#print axioms internal_mass
#print axioms laminar_budget
#print axioms lower_modulus_safe
#print axioms secondary_small_residue
#print axioms secondary_top_residue
#print axioms secondary_complement_safe
#print axioms negative_count_avoids_low
#print axioms signed_count_avoids_middle
end SteinerTwoPrime91
