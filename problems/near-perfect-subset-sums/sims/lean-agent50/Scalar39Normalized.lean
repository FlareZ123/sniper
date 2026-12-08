import Scalar39Reject3
import Scalar39CompleteBool

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem valid_members (start : Nat) (xs : List Nat) (hv:ValidFrom start xs) : ∀ x∈xs,x<11 := by
  induction xs generalizing start with
  | nil => simp
  | cons x xs ih =>
    intro t ht
    rcases List.mem_cons.mp ht with rfl|ht
    · exact hv.2.1
    · exact ih x hv.2.2 t ht

/-- Complete scalar-profile result conditional only on the already-derived
    normalized low-moment vector and the actual uniform indexed sums. No
    assumption about the high-digit affine equations or packed arithmetic. -/
theorem normalizedProfileBalanced (i : Nat) (hi:i<14641) (hcanon:canon (decode i)=true)
    (hsize:(low (decode i)).sum≤78) (hres:(low (decode i)).sum%11=1)
    (xs : List Nat) (hlen:xs.length=(78-(low (decode i)).sum)/11) (hv:ValidFrom 0 xs)
    (hU:∀ y<11,countAt (labels (build (low (decode i)) xs)) 39 y=target) :
    build (low (decode i)) xs=balanced := by
  have hv' : ∀ x∈xs,x<11 := valid_members 0 xs hv
  have hL : (low (decode i)).length=11 := by simp [low]
  have hb : xs.length≤11 := by omega
  have hc := profile_congruences (low (decode i)) xs hL hb hv' hU
  obtain ⟨need,hneed,hs⟩ := need_of_congruences (lowRows (low (decode i))) xs.length xs hv' hc
  rw [hlen] at hneed hs
  rcases finiteFrontier fullCheck i hi hcanon hsize hres need hneed xs hlen hv hs with h|h
  · exact h
  · rw [h] at hU
    exact False.elim (exceptionalNotUniform hU)

#print axioms normalizedProfileBalanced
end Scalar39Agent50
