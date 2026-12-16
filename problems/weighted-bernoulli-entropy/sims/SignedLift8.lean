import Std

namespace SignedLift8

theorem offset_decode (b k l x y : Int) (hb : 0 < b)
    (hlo : -b < x - y) (hhi : x - y < b)
    (he : b*k+x = b*l+y) : k=l ∧ x=y := by
  have hd : b * (k-l) = y-x := by
    rw [Int.mul_sub]
    omega
  have hk : k=l := by
    by_cases h : k < l
    · exfalso
      have hn : k ≠ l := by omega
      clear hn
      have h1 : k-l ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hb)
      rw [hd, Int.mul_neg, Int.mul_one] at hm
      omega
    · by_cases hh : k=l
      · exact hh
      · exfalso
        have h1 : 1 ≤ k-l := by omega
        have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hb)
        rw [hd, Int.mul_one] at hm
        omega
  subst l
  exact ⟨rfl, by omega⟩

def encode (b : Int) : List Int → Int
  | [] => 0
  | x::xs => x+b*encode b xs

theorem digits_decode (b w : Int) (xs ys : List Int) (hb : 2*w < b) (hw : 0 ≤ w)
    (hl : xs.length = ys.length)
    (hx : ∀ x ∈ xs, -w ≤ x ∧ x ≤ w)
    (hy : ∀ y ∈ ys, -w ≤ y ∧ y ≤ w)
    (he : encode b xs = encode b ys) : xs=ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at hl
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hxb := hx x (by simp)
      have hyb := hy y (by simp)
      simp only [encode] at he
      have hxy := offset_decode b (encode b xs) (encode b ys) x y
        (by omega) (by omega) (by omega) (by omega)
      have htail : xs = ys := ih ys (by simpa using hl)
        (fun z hz => hx z (List.mem_cons_of_mem x hz))
        (fun z hz => hy z (List.mem_cons_of_mem y hz)) hxy.1
      rw [hxy.2, htail]

-- A common positive shift preserves positivity of all encoded labels.
theorem positive_shift (c s a : Int) (_hc : 0 < c) (h : -c < s*a) : 0 < c+s*a := by omega

-- Algebra of the conditional-entropy correction: bounded overhead cannot erase
-- a larger Jensen defect. Integers model scaled certified rational bounds here.
theorem jensen_gap (a b c u v w d M t D : Int)
    (ht0 : 0 ≤ t) (ht1 : t ≤ D) (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : w ≤ M)
    (h : t*a+(D-t)*b-c ≥ d) :
    t*(a+u)+(D-t)*(b+v)-(c+w) ≥ d-M := by
  have htu := Int.mul_nonneg ht0 hu
  have ht1v := Int.mul_nonneg (show 0 ≤ D-t by omega) hv
  rw [Int.mul_add, Int.mul_add]
  omega

#print axioms offset_decode
#print axioms digits_decode
#print axioms positive_shift
#print axioms jensen_gap
end SignedLift8
