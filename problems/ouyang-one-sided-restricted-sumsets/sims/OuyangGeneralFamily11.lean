import Std
namespace OuyangGeneralFamily11

theorem split (d : Int) (hd : 2 ≤ d) :
  let r := (3*d-1)/4
  let s := d-r
  let a := min s r
  let ap := min s (r+1-a)
  let c := r+1-a-ap
  1 ≤ r ∧ 1 ≤ s ∧ 1 ≤ a ∧ a ≤ s ∧ 1 ≤ ap ∧ ap ≤ s ∧ 0 ≤ c ∧ c ≤ s := by
  dsimp
  omega

theorem improvedLoss (d : Int) (hd : d=3 ∨ 5 ≤ d) :
    2*d+(3*d-1)/4 > (5*d)/2 := by omega

theorem outsideCoset (d h s aw : Int) (hd : 4 ≤ d) (hh : 3*d-4 ≤ h)
    (hs : s ≤ d-1) (ha : h-s ≤ aw) (hu : aw ≤ d) : False := by omega

theorem twoCosets (d h s m : Int) (hd : 3 ≤ d) (hh : 4*d-4 ≤ h)
    (hs : s ≤ d-1) (hm : 2*h-s+d ≤ m) (hu : m ≤ h+2*d) : False := by omega

theorem threeCosets (d h s j m : Int) (hd : 3 ≤ d) (hh : 4*d-4 ≤ h)
    (hs : s ≤ d-1) (hj : 3 ≤ j) (hm : (j-1)*h-s-d ≤ m)
    (hu : m ≤ d*j) : False := by
  have h1 : 0 ≤ (j-3)*(h-d) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.sub_mul, Int.mul_sub] at h1
  rw [Int.sub_mul] at hm
  rw [Int.mul_comm j d] at h1
  omega

#print axioms split
#print axioms improvedLoss
#print axioms outsideCoset
#print axioms twoCosets
#print axioms threeCosets
end OuyangGeneralFamily11
