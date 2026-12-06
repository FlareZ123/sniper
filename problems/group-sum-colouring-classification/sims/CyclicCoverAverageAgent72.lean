import Lean

/- Arithmetic/finite product core of the cyclic-cover averaging manuscript.
The graph cycle-space dimension, orbit count and connectivity theorem are proved
in prose, not formalized here. -/

theorem projectionRankFull (u a c : Int) (_hu : 0 <= u)
    (ha : a <= u) (hc : 1 <= c) : a + 1 - c = u ↔ a = u ∧ c = 1 := by
  omega

theorem positivePowDvd (p n : Nat) (hn : 0 < n) : p ∣ p^n := by
  cases n with
  | zero => omega
  | succ k =>
    exact ⟨p^k, by rw [Nat.pow_succ, Nat.mul_comm]⟩

theorem countModP (p d r : Nat) (_hp : 1 < p) (hd : 0 < d)
    (hr : r <= d) : (p : Int) ∣ (p^d : Int) - (p^(d-r) : Int) -
      (if r = d then -1 else 0) := by
  have h1 : (p : Int) ∣ (p^d : Int) := by
    exact_mod_cast positivePowDvd p d hd
  by_cases h : r = d
  · subst r
    simp
    simpa using h1
  · have h2 : (p : Int) ∣ (p^(d-r) : Int) := by
      exact_mod_cast positivePowDvd p (d-r) (by omega)
    simp [h]
    simpa using (Int.dvd_sub h1 h2)

-- Sum over all subsets of the cycle indices, each retained cycle contributing
-- its length minus one, each deleted cycle contributing one.
def productI : List Int → Int
  | [] => 1
  | x :: xs => x * productI xs

def cycleTerms : List Int → List Int
  | [] => [1]
  | l :: ls => (cycleTerms ls).map (fun t => (l-1)*t) ++ cycleTerms ls

def sumI : List Int → Int
  | [] => 0
  | x :: xs => x + sumI xs

theorem sumIAppend (xs ys : List Int) : sumI (xs ++ ys) = sumI xs + sumI ys := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih => simp [sumI, ih, Int.add_assoc]

theorem sumIScale (a : Int) (xs : List Int) :
    sumI (xs.map (fun x => a*x)) = a * sumI xs := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih => simp [sumI, ih, Int.mul_add]

theorem markedCycleProduct (ls : List Int) : sumI (cycleTerms ls) = productI ls := by
  induction ls with
  | nil => simp [cycleTerms, sumI, productI]
  | cons l ls ih =>
    simp only [cycleTerms, sumIAppend, sumIScale, productI, ih]
    rw [Int.sub_mul, Int.one_mul]
    omega

theorem liftedCutAttachment (s t d inside : Int)
    (ht : t <= s-1) (hd : s <= d) (hi : inside <= t-1) : 2 <= d-inside := by
  omega

theorem roundedOverheadCyclic (R b x y q : Int) (hR : 0 < R) (hq : 0 < q)
    (hx : R*(x-1) < b) (hx' : b <= R*x)
    (hy : R*(y-1) < q*b) (hy' : q*b <= R*y) :
    0 <= q*x-y ∧ q*x-y < q := by
  have h1 := Int.mul_le_mul_of_nonneg_left hx' (show 0 <= q by omega)
  have h2 := Int.mul_lt_mul_of_pos_left hx hq
  rw [← Int.mul_assoc, Int.mul_comm q R, Int.mul_assoc] at h1 h2
  rw [Int.mul_sub] at h2 hy
  simp only [Int.mul_sub, Int.mul_one] at h2 hy
  constructor
  · apply Classical.byContradiction
    intro h
    have hl : q*x <= y-1 := by omega
    have hl' := Int.mul_le_mul_of_nonneg_left hl (show 0 <= R by omega)
    simp only [Int.mul_sub] at hl'
    omega
  · apply Classical.byContradiction
    intro h
    have hl : y <= q*x-q := by omega
    have hl' := Int.mul_le_mul_of_nonneg_left hl (show 0 <= R by omega)
    simp only [Int.mul_sub] at hl'
    omega

theorem exactRoundingIffDiv (q x y : Int) (hq : 0 < q)
    (hlo : 0 <= q*x-y) (hhi : q*x-y < q) : q*x = y ↔ q ∣ y := by
  constructor
  · intro h
    exact ⟨x, h.symm⟩
  · rintro ⟨a, ha⟩
    rw [ha] at hlo hhi ⊢
    have hp : q*(x-a) = q*x-q*a := by rw [Int.mul_sub]
    rw [← hp] at hlo hhi
    have hxa : x-a=0 := by
      apply Classical.byContradiction
      intro h
      by_cases hpos : 1 <= x-a
      · have hm := Int.mul_le_mul_of_nonneg_left hpos (show 0<=q by omega)
        simp at hm
        omega
      · have hneg : x-a <= -1 := by omega
        have hm := Int.mul_le_mul_of_nonneg_left hneg (show 0<=q by omega)
        simp at hm
        omega
    have : x=a := by omega
    rw [this]

#print axioms projectionRankFull
#print axioms positivePowDvd
#print axioms countModP
#print axioms markedCycleProduct
#print axioms liftedCutAttachment
#print axioms roundedOverheadCyclic
#print axioms exactRoundingIffDiv
