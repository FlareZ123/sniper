import Std

namespace ForestTripleOverlay22

-- A coarse positive block of mass 363, with a single outward zero
-- maximum leaf and one connector edge, has a counted fine tail.
theorem coarseMaxExtraCut : (363 + 121 : Nat) % 242 = 0 := by decide

theorem oneMaxCapacity (d : Nat) (hd : d ≤ 40) : 3*d < 121+d := by omega

theorem zeroComponentCount (z leaves : Nat) (hz : z = 3 ∨ z = 5)
    (h : z ≤ leaves + 1) (hl : leaves ≤ 3) : z = 3 := by omega

theorem twoIncludedImpossible (z : Nat) (hz : z = 3 ∨ z = 5)
    (h : z ≤ 1 + 1) : False := by omega

theorem threeRegionParity (a b c k l m : Nat)
    (h₁ : (a+k)%2=0) (h₂ : (b+l)%2=0)
    (he : a+b+c=2) (hm : k+l+m=2) : (c+m)%2=0 := by omega

theorem pendantOverlapMass (d p q common : Nat) (hd : 0 < d)
    (hp : p=d) (hq : q=d) (h : p+q-common=3*d) : False := by omega

theorem compressionDelta (d c j : Int) : (c-j)-(d-1)*j = c-d*j := by rw [Int.sub_mul]; simp; omega
theorem compressionOrder (c₁ c₂ j₁ j₂ : Int)
    (h : j₂-j₁ < c₂-c₁) : c₁-j₁ < c₂-j₂ := by omega

end ForestTripleOverlay22
