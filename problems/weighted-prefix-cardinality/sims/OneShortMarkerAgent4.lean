import Std

theorem targetShort (S s j k q : Nat)
    (hk : k ≤ q) (hs : s ≤ k) (hbudget : s+j+k ≤ S) :
    let x := min (S-s) q
    k ≤ x ∧ x ≤ q ∧ x+s ≤ S := by
  omega

theorem soleOverlap (S s x i j k J : Nat)
    (hx : x = S-s) (hs : s ≤ k) (hi : 1 ≤ i)
    (_hactive : x+i+j ≤ S) (_hover : j < s)
    (hnoSlack : i+j ≤ j+1) (hboundary : k ≤ J)
    (hbudget : x+j+J ≤ S) :
    i = 1 ∧ j = 0 ∧ s = k ∧ J = k := by
  omega

theorem exceptionalRowZero (S x k q i j : Nat)
    (hk : 0 < k) (hx : 2*k ≤ x) (hS : S = x+k)
    (hq : x < q) (hi : x-k+1 ≤ i) :
    j+1+min (i-1) (S-q) ≤ i+j-1 := by
  omega

theorem exceptionalCell (S x k q : Nat)
    (hk : 0 < k) (hx : 2*k ≤ x) (hS : S = x+k)
    (hq : x < q) :
    let y := min S q
    k < y ∧ S-y ≤ x-k := by
  omega

#print axioms targetShort
#print axioms soleOverlap
#print axioms exceptionalRowZero
#print axioms exceptionalCell
