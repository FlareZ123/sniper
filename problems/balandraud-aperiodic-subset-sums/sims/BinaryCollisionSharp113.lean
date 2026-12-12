import Std

namespace BinaryCollisionSharp113

-- N is support size, Z is projected residual support, u=m-2*d_j.
-- All hypotheses are integer multiples of the corresponding bounds.
theorem origin_credit_two (m M Z N u : Int)
    (hm : m*m+7 ≤ 4*M) (hz : m*m+u*u+4 ≤ 8*Z)
    (hc : M+2*Z ≤ 2*N) (hb : 4*N < m*m+2*m+5) :
    u*u < 4*m := by omega

theorem origin_credit_four (m M Z N u : Int)
    (hm : m*m+7 ≤ 4*M) (hz : m*m+u*u ≤ 16*Z)
    (hc : 3*M+4*Z ≤ 4*N) (hb : 4*N < m*m+2*m+5) :
    u*u < 8*m := by omega

theorem overlap_large_all (m u : Int) (hm : 64 ≤ m) (_hu : 0 ≤ u)
    (hs : u*u < 8*m) : 2*u < m := by
  by_cases h : 2*u < m
  · exact h
  · have e : (2*u-m)*(2*u+m) = 4*(u*u)-m*m := by grind
    have h1 := Int.mul_nonneg (by omega : 0 ≤ 2*u-m) (by omega : 0 ≤ 2*u+m)
    have h2 := Int.mul_nonneg (by omega : 0 ≤ m-32) (by omega : 0 ≤ m)
    have e2 : (m-32)*m = m*m-32*m := by grind
    omega

def deficit (h m d : Int) := 4*h+(m-d)*(m-d)+2*h*(m-d)-m*m-2*m-4

def sqRoot (n : Nat) : Nat := (List.range 33).foldl (fun a j => if j*j ≤ n then j else a) 0

def rows (h : Nat) : Bool :=
  let r := sqRoot (4*h-5)
  let rootOk := r*r ≤ 4*h-5 && 4*h-5 < (r+1)*(r+1)
  -- rank-two pair extraction; h=8 requires new order-four occupancy cap 2.
  let a := if h==8 then 2 else min (h-4) (r-1)
  let d := a+4
  let fourOk := if h≥8 && h<256 && h%4==0 then rootOk && d<64 && d<h-1 && 0<deficit (Int.ofNat h) 64 (Int.ofNat d) else true
  -- A rank-two K plus a quotient involution difference: order-eight lift,
  -- and all nonzero terms of the initial order-eight subgroup are forbidden.
  let a2 := if h==8 then 0 else r-1
  let d2 := a2+6
  let eightOk := if h≥8 && h<256 && h%8==0 then rootOk && d2<64 && d2<h-1 && 0<deficit (Int.ofNat h) 64 (Int.ofNat d2) else true
  fourOk && eightOk

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_rows : ∀ h : Fin 256, rows h.val = true := by decide

-- General tail rational corner, specialized to d/h<=3/16, d/m<=5/6.
-- Independent direct factorization to avoid importing the preceding file.
theorem six_cost_tail (h m d : Int) (hh : 256 ≤ h) (hm : 0 ≤ m)
    (_hd : 0 ≤ d) (hD : 16*d ≤ 3*h) (hE : 6*d ≤ 5*m) :
    0 < deficit h m d := by
  have e : 96*deficit h m d =
      6*((3*h-16*d)*(2*m-d))+h*(29*(5*m-6*d))+
      m*(11*h-192)+96*(4*h-4) := by unfold deficit; grind
  have h1 := Int.mul_nonneg (by omega : 0 ≤ (6 : Int)) (Int.mul_nonneg (by omega : 0 ≤ 3*h-16*d) (by omega : 0 ≤ 2*m-d))
  have h2 := Int.mul_nonneg (by omega : 0 ≤ h) (Int.mul_nonneg (by omega : 0 ≤ (29 : Int)) (by omega : 0 ≤ 5*m-6*d))
  have h3 := Int.mul_nonneg hm (by omega : 0 ≤ 11*h-192)
  have h4 : 0 < 96*(4*h-4) := by omega
  omega

-- The total number of unmatched vertices across all nonzero directions
-- inside a binary subgroup of order k is n*(k-n) per n-occupied coset.
theorem incomplete_bin (k n : Nat) (hn : n<k) : n ≤ n*(k-n) := by
  have e : 1 ≤ k-n := by omega
  simpa using Nat.mul_le_mul_left n e

#print axioms origin_credit_two
#print axioms origin_credit_four
#print axioms overlap_large_all
#print axioms all_rows
#print axioms six_cost_tail
#print axioms incomplete_bin
end BinaryCollisionSharp113
