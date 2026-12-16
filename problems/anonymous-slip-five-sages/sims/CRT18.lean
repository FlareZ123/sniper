import Std
namespace SagesCRT18
-- Counts of five slips are exactly recovered from residues modulo 2 and 3.
theorem countCRT (a b : Nat) (ha : a ≤ 5) (hb : b ≤ 5)
    (h2 : a % 2 = b % 2) (h3 : a % 3 = b % 3) : a = b := by omega

theorem histogramCRT (a b c x y z : Nat)
    (h : a+b+c=5) (h' : x+y+z=5)
    (h2a : a%2=x%2) (h2b : b%2=y%2)
    (h3a : a%3=x%3) (h3b : b%3=y%3) : a=x ∧ b=y ∧ c=z := by
  have p := countCRT a x (by omega) (by omega) h2a h3a
  have q := countCRT b y (by omega) (by omega) h2b h3b
  exact ⟨p,q,by omega⟩

-- Affine propagation is sound because a linear equality can be added to
-- any other equality, and multiplying by a field scalar preserves it.
theorem modLinearCombine (a b c d k m : Int) (hm : 0 < m)
    (h1 : a % m = b % m) (h2 : c % m = d % m) :
    (a+k*c)%m=(b+k*d)%m := by
  rw [Int.add_emod, Int.add_emod b, Int.mul_emod, Int.mul_emod k d, h1, h2]

#print axioms countCRT
#print axioms histogramCRT
#print axioms modLinearCombine
end SagesCRT18
