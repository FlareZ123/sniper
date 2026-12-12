import Std

namespace JacobiOverlap118

theorem one_shift_coefficient (j k : Rat) (h : j + 1 ≠ 0) :
    (j+k+1)/(j+1) = 1+k/(j+1) := by
  have hi := Rat.mul_inv_cancel (j+1) h
  rw [Rat.div_def, Rat.div_def k]
  grind

theorem rank_one_product (f fp g gp v : Rat) :
    f*(g+v*gp) - (f-fp)*(v*gp) = f*g+fp*v*gp := by grind

theorem derivative_identity (z f fp fpp : Rat) (h : z*fpp+fp=f) :
    2*fp+z*fpp=f+fp := by grind

theorem residue_identity (z f fp : Rat) (h : f+z*fp=0) :
    z*(f+fp)=(z-1)*f := by grind

theorem positive_weight (z : Rat) (hz : z < 0) :
    0 < 1-z := by grind

theorem weight_rewrite (z mu : Rat)
    (hm : z*mu = -1) : (1-z)*mu = 1+mu := by grind

theorem damping_numerator (t a b : Rat) :
    (1+t*a)*(1+t*b) - (t*a)*(t*b) = 1+t*(a+b) := by grind

theorem damping_positive (t a b : Rat) (ht : 0<=t) (ha : 0<=a) (hb : 0<=b) :
    0 < 1+t*(a+b) := by
  have hab : 0<=a+b := by grind
  have h := Rat.mul_nonneg ht hab
  grind

theorem even_profile_contradiction (p : Rat -> Rat) (m : Nat) (hm : 0<m)
    (c : Rat) (hc : 0<c)
    (h : forall x : Rat, p (x*x) = c*(1+x)^(2*m)) : False := by
  have h1 := h 1
  have h2 := h (-1)
  have hn : 2*m ≠ 0 := by omega
  have hpow : 0 < (2:Rat)^(2*m) := Rat.pow_pos (by grind)
  have he : (0:Rat)^(2*m) = 0 := by
    obtain ⟨k,hk⟩ : ∃ k : Nat, 2*m=k+1 := ⟨2*m-1, by omega⟩
    rw [hk, Rat.pow_succ, Rat.mul_zero]
  rw [show (1:Rat)*1=1 by grind, show (1:Rat)+1=2 by grind] at h1
  rw [show (-1:Rat)*(-1)=1 by grind, show (1:Rat)+(-1)=0 by grind, he, Rat.mul_zero] at h2
  have hpos := Rat.mul_pos hc hpow
  grind

#print axioms one_shift_coefficient
#print axioms rank_one_product
#print axioms derivative_identity
#print axioms residue_identity
#print axioms positive_weight
#print axioms weight_rewrite
#print axioms damping_numerator
#print axioms damping_positive
#print axioms even_profile_contradiction

end JacobiOverlap118
