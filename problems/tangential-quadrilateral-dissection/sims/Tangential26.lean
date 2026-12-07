import Std
namespace Tangential26
theorem pitotCutNec (a b c d x y ell : Int)
    (h1 : x + y = ell + d)
    (h2 : (a - x) + (c - y) = ell + b) :
    2 * ell = a + c - b - d := by omega
theorem pitotCutSuff (a b c d x y ell : Int)
    (h1 : x + y = ell + d)
    (h2 : 2 * ell = a + c - b - d) :
    (a - x) + (c - y) = ell + b := by omega
theorem residualImbalance (a b c d x y ell : Int)
    (h : x + y = d + ell) :
    b + ell - (c - y) - (a - x) = 2 * ell - (a + c - b - d) := by omega
theorem halfSumBounds (b l s delta : Int)
    (h : 2 * delta = b + l - s)
    (hs : s < b + l) (hb : b < l + s) (hl : l < b + s) :
    0 < delta ∧ delta < b ∧ delta < l := by omega
theorem intervalInterior (a c d delta : Int)
    (ha : 0 < a) (hc : 0 < c) (hs : 0 < d + delta)
    (ht : d + delta < a + c) :
    max 0 (d + delta - c) < min a (d + delta) := by omega
theorem pairSavings (m p q : Nat) (h : 2 * (p + q) ≤ m) :
    3 * (m - 2 * (p + q)) + 3 * p + 5 * q = 3 * m - 3 * p - q := by omega
theorem matchingThird (m a b c : Nat) (hm : 1 ≤ m)
    (h : a + b + c = m - 1) :
    (m + 1) / 3 ≤ max a (max b c) := by omega
theorem convexBound (m : Nat) :
    3 * (m / 2) + 3 * (m % 2) = 3 * ((m + 1) / 2) := by omega
#print axioms pitotCutNec
#print axioms pitotCutSuff
#print axioms residualImbalance
#print axioms halfSumBounds
#print axioms intervalInterior
#print axioms pairSavings
#print axioms matchingThird
#print axioms convexBound
end Tangential26
