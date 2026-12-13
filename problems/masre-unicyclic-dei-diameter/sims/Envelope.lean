import Std

namespace UnicyclicDEI

def cycDist (g i j : Nat) : Nat :=
  let d := max i j - min i j
  min d (g - d)

theorem even_antipode (q k : Nat) (hk : k < 2*q) :
    cycDist (2*q) 0 k + cycDist (2*q) q k = q := by
  simp only [cycDist]
  omega

theorem odd_antipodes (q k : Nat) (hk : k < 2*q+1) :
    cycDist (2*q+1) 0 k + min (cycDist (2*q+1) q k)
      (cycDist (2*q+1) (q+1) k) = q := by
  simp only [cycDist]
  omega

theorem odd_antipodes_signed (q k : Nat) (hk : k < 2*q+1) :
    (cycDist (2*q+1) 0 k : Int) = (q : Int) -
      min (cycDist (2*q+1) q k : Int) (cycDist (2*q+1) (q+1) k : Int) := by
  have h := odd_antipodes q k hk
  omega

theorem outside_max_two (q x y : Int) :
    q - min x y = max (q-x) (q-y) := by omega

theorem envelope_lipschitz (u v : Int) (h1 : u >= v-1) (h2 : v >= u-1) :
    u-v <= 1 ∧ v-u <= 1 := by omega

#print axioms even_antipode
#print axioms odd_antipodes
#print axioms odd_antipodes_signed
#print axioms outside_max_two
#print axioms envelope_lipschitz
end UnicyclicDEI
