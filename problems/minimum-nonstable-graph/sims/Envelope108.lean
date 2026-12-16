import Std
set_option warningAsError true
namespace SparseEnvelope108

def sum (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => sum n f + f n

-- A verified affine lower/upper support is sufficient; convexity need not
-- be trusted once each integer support point has been checked.
theorem affine_upper (n : Nat) (f h : Nat → Int) (d a b : Int)
    (H : ∀ i, i < n → d*f i ≤ a+b*h i) :
    d*sum n f ≤ a*(n:Int)+b*sum n h := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    have hp := ih (fun i hi => H i (by omega))
    have hq := H n (by omega)
    simp only [sum, Int.natCast_succ, Int.mul_add, Int.mul_one]
    omega

theorem affine_lower (n : Nat) (f h : Nat → Int) (d a b : Int)
    (H : ∀ i, i < n → a+b*h i ≤ d*f i) :
    a*(n:Int)+b*sum n h ≤ d*sum n f := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    have hp := ih (fun i hi => H i (by omega))
    have hq := H n (by omega)
    simp only [sum, Int.natCast_succ, Int.mul_add, Int.mul_one]
    omega

-- Nonnegative slope: upper aggregate h bound.
theorem positive_envelope (n : Nat) (f h : Nat → Int) (d a b R S : Int)
    (hd : 0 < d) (hb : 0 ≤ b)
    (H : ∀ i, i < n → d*f i ≤ a+b*h i)
    (hS : sum n h ≤ S) (hR : sum n h ≤ R*(n:Int)) :
    sum n f ≤ (a*(n:Int)+b*min S (R*(n:Int)))/d := by
  have hAff := affine_upper n f h d a b H
  have ht : sum n h ≤ min S (R*(n:Int)) := by omega
  have hm := Int.mul_le_mul_of_nonneg_left ht hb
  apply (Int.le_ediv_iff_mul_le hd).2
  rw [Int.mul_comm]
  omega

-- Nonpositive slope: lower aggregate h bound.
theorem negative_envelope (n : Nat) (f h : Nat → Int) (d a b R D : Int)
    (hd : 0 < d) (hb : b ≤ 0)
    (H : ∀ i, i < n → d*f i ≤ a+b*h i)
    (hD : R*(n:Int)-D ≤ sum n h) (h0 : 0 ≤ sum n h) :
    sum n f ≤ (a*(n:Int)+b*max 0 (R*(n:Int)-D))/d := by
  have hAff := affine_upper n f h d a b H
  have ht : max 0 (R*(n:Int)-D) ≤ sum n h := by omega
  have hm := Int.mul_le_mul_of_nonpos_left hb ht
  apply (Int.le_ediv_iff_mul_le hd).2
  rw [Int.mul_comm]
  omega

-- Signed slope lower support for the mixed-binomial estimate. For f(z) =
-- binom(R-z,k-j), b=f(q+1)-f(q)<=0 and a=f(q)-b*q.
theorem balanced_lower (n : Nat) (f h : Nat → Int) (a b D : Int)
    (hb : b ≤ 0) (H : ∀ i, i < n → a+b*h i ≤ f i)
    (hD : sum n h ≤ D) : a*(n:Int)+b*D ≤ sum n f := by
  have h := affine_lower n f h 1 a b (by simpa using H)
  have hm := Int.mul_le_mul_of_nonpos_left hb hD
  simp at h
  omega

-- Maximizing a linear expression on an integer interval requires only
-- endpoints. Apply separately on each side of the clipped-envelope kink.
theorem linear_endpoints (a b l u x : Int) (hl : l ≤ x) (hu : x ≤ u) :
    a*x+b ≤ max (a*l+b) (a*u+b) := by
  by_cases ha : 0 ≤ a
  · have h := Int.mul_le_mul_of_nonneg_left hu ha
    omega
  · have h := Int.mul_le_mul_of_nonpos_left (show a ≤ 0 by omega) hl
    omega

#print axioms affine_upper
#print axioms affine_lower
#print axioms positive_envelope
#print axioms negative_envelope
#print axioms balanced_lower
#print axioms linear_endpoints
end SparseEnvelope108
