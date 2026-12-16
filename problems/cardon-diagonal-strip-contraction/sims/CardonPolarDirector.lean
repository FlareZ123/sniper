import Std

/- Arithmetic core for the fixed-total-height majorization theorem.
   Heights are integral (rational heights reduce by common scaling).
   This file does not formalize Helton--Vinnikov or matrix majorization. -/
namespace CardonPolarDirector

/-- Sum of a list in the height box is bounded by the size of the box. -/
theorem box_sum (r : Int) (xs : List Int)
    (h : ∀ x ∈ xs, -r ≤ x ∧ x ≤ r) :
    -(Int.ofNat xs.length * r) ≤ xs.sum ∧
      xs.sum ≤ Int.ofNat xs.length * r := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, -r ≤ x ∧ x ≤ r := by
      intro x hx
      exact h x (by simp [hx])
    have hb := ih ht
    simp only [List.length_cons, List.sum_cons]
    have he : Int.ofNat (xs.length + 1) = Int.ofNat xs.length + 1 := Int.natCast_succ xs.length
    rw [he, Int.add_mul, Int.one_mul]
    omega

/-- Every k-prefix of a height vector with prescribed sum lies below
    the two affine box/total bounds, irrespective of ordering. -/
theorem prefix_bound (r : Int) (xs ys : List Int)
    (hx : ∀ x ∈ xs, -r ≤ x ∧ x ≤ r)
    (hy : ∀ y ∈ ys, -r ≤ y ∧ y ≤ r) :
    xs.sum ≤ min (Int.ofNat xs.length * r)
      (xs.sum + ys.sum + Int.ofNat ys.length * r) := by
  have h1 := (box_sum r xs hx).2
  have h2 := (box_sum r ys hy).1
  omega

/-- Nonnegative remainder yields the first affine branch for k ≤ q. -/
theorem polar_first (r k q n rem S : Int)
    (hr : 0 ≤ r) (hkq : k ≤ q) (hrem : 0 ≤ rem)
    (hs : S = (2*q-n)*r + rem) :
    min (k*r) (S+(n-k)*r) = k*r := by
  have hmul := Int.mul_nonneg (show 0 ≤ q-k by omega) hr
  rw [Int.sub_mul] at hmul
  rw [Int.sub_mul, Int.mul_assoc] at hs
  rw [Int.sub_mul]
  omega

/-- Remainder below one 2r step yields the other branch. -/
theorem polar_second (r k q n rem S : Int)
    (hr : 0 ≤ r) (hkq : q+1 ≤ k) (hrem : rem ≤ 2*r)
    (hs : S = (2*q-n)*r + rem) :
    min (k*r) (S+(n-k)*r) = S+(n-k)*r := by
  have hmul := Int.mul_nonneg (show 0 ≤ k-q-1 by omega) hr
  rw [Int.sub_mul, Int.sub_mul, Int.one_mul] at hmul
  rw [Int.sub_mul, Int.mul_assoc] at hs
  rw [Int.sub_mul]
  omega

/-- Closed form of a polar vector's sum. The q positive coordinates,
    one residual and n-q-1 negative coordinates exhaust n coordinates. -/
theorem polar_total (r q n rem S : Int)
    (hs : S = (2*q-n)*r + rem) :
    q*r + (-r+rem) - (n-q-1)*r = S := by
  rw [Int.sub_mul, Int.sub_mul, Int.one_mul]
  rw [Int.sub_mul, Int.mul_assoc] at hs
  omega

/-- The polar prefix after its residual coordinate has sum S+(n-k)r. -/
theorem polar_tail_prefix (r k q n rem S : Int)
    (hs : S = (2*q-n)*r + rem) :
    q*r + (-r+rem) - (k-q-1)*r = S+(n-k)*r := by
  rw [Int.sub_mul, Int.sub_mul, Int.one_mul, Int.sub_mul]
  rw [Int.sub_mul, Int.mul_assoc] at hs
  omega

/-- Residual coordinate is in the box. -/
theorem residual_in_box (r rem : Int) (h : 0 ≤ rem ∧ rem ≤ 2*r) :
    -r ≤ -r+rem ∧ -r+rem ≤ r := by omega

/-- The finite rational-scaled fixed-sum polar extremizer dominates
    every prefix. Assumptions express exact integral box and total.
    Together with polar_total and the two affine branches above this is
    the arithmetic content of the majorization statement. -/
theorem polar_dominates (r : Int) (xs ys : List Int)
    (q n rem S : Int)
    (hr : 0 ≤ r)
    (hx : ∀ x ∈ xs, -r ≤ x ∧ x ≤ r)
    (hy : ∀ y ∈ ys, -r ≤ y ∧ y ≤ r)
    (hn : Int.ofNat xs.length + Int.ofNat ys.length = n)
    (ht : xs.sum + ys.sum = S)
    (hrem : 0 ≤ rem ∧ rem ≤ 2*r)
    (hs : S = (2*q-n)*r + rem) :
    xs.sum ≤ (if Int.ofNat xs.length ≤ q then Int.ofNat xs.length*r
      else q*r+(-r+rem)-(Int.ofNat xs.length-q-1)*r) := by
  have hb := prefix_bound r xs ys hx hy
  have hlen : Int.ofNat ys.length = n-Int.ofNat xs.length := by omega
  rw [ht, hlen] at hb
  split
  next h =>
    rw [polar_first r (Int.ofNat xs.length) q n rem S hr h hrem.1 hs] at hb
    exact hb
  next h =>
    have hq : q+1 ≤ Int.ofNat xs.length := by omega
    rw [polar_second r (Int.ofNat xs.length) q n rem S hr hq hrem.2 hs] at hb
    rw [polar_tail_prefix r (Int.ofNat xs.length) q n rem S hs]
    exact hb

#print axioms box_sum
#print axioms prefix_bound
#print axioms polar_first
#print axioms polar_second
#print axioms polar_total
#print axioms polar_tail_prefix
#print axioms residual_in_box
#print axioms polar_dominates
end CardonPolarDirector
