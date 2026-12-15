import Std
namespace ChuQuadraticUpper68

theorem endpointSumSetsDisjoint (N n s t : Nat) (hN : 2*n <= N)
    (hs : s < n) (ht : t < n) : s < 2*N-t := by omega
theorem offsetEdge (N s x : Nat) (hs : s < N) (hx : x <= s) :
    x < x+(N-s) ∧ x+(N-s) <= N := by omega
theorem distinctOffsetLengths (N s t : Nat) (hs : s < N) (ht : t < N) (hne : s ≠ t) :
    N-s ≠ N-t := by omega
theorem offsetRecovered (N s x y : Nat) (hs : s < N) (h : y = x+(N-s)) :
    N-(y-x) = s := by omega
theorem twoMonotoneTypesSuffice (d l r b : Nat)
    (hd : 4*d <= 5*b) (hl : 2*l >= 3*b) (hr : 2*r >= 3*b) :
    2*d <= l+r := by omega
theorem halfMatching (e : Nat) : e <= 2*((e+1)/2) := by omega
theorem geometricRatio : 50*5*10 <= 49*6*9 := by decide
theorem momentMargin : 125-1 > 120 := by decide

#print axioms endpointSumSetsDisjoint
#print axioms offsetEdge
#print axioms distinctOffsetLengths
#print axioms offsetRecovered
#print axioms twoMonotoneTypesSuffice
#print axioms halfMatching
#print axioms geometricRatio
#print axioms momentMargin
end ChuQuadraticUpper68
