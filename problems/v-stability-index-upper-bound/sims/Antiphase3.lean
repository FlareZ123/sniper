import Std

namespace Antiphase3

def privateCap (eta t : Int) : Int := max 0 ((t+1-eta)/2)

theorem phase_shift (g a p : Int) :
    2*(g-p)*(g-a)-2*p*a = (2*g)*((g-a)-p) := by
  simp only [Int.sub_mul, Int.mul_sub]
  rw [show 2*p*g = 2*g*p by rw [Int.mul_assoc, Int.mul_comm p g, ←Int.mul_assoc]]
  omega

theorem shift_short (g p e z : Int) (hp : g <= 2*p) :
    2*(g-p)+e+z <= 2*p+e+z := by omega

theorem count_gap (g p q ep zp : Int) (he : 0<=ep) (he' : ep<=1)
    (hz : 0<=zp) (hz' : zp<=1) (h : 2*g < 2*(p+q)+ep+zp) :
    g <= p+q ∧ (p+q=g -> 1<=ep+zp) := by omega

theorem positive_transfer_drop (u v D diff : Int) (hu : 0<=u) (hv : u<v)
    (hD : 1<=D) (hdiff : -1<=diff) : 0 < diff*u+D*v := by
  have hv0 : 0<=v := by omega
  have h1 := Int.mul_nonneg (show 0<=diff+1 by omega) hu
  have h2 := Int.mul_nonneg (show 0<=D-1 by omega) hv0
  rw [Int.add_mul, Int.one_mul] at h1
  rw [Int.sub_mul, Int.one_mul] at h2
  omega

theorem private_even_gap (q t : Int) (hq : 1<=q) (ht : 0<=t) (ht' : t<2*q) :
    privateCap 1 (2*q)=q ∧ privateCap 1 t<=q-1 := by
  unfold privateCap
  omega

theorem private_odd_gap (q t : Int) (hq : 1<=q) (ht : 0<=t) (ht' : t<2*q+1) :
    privateCap 2 (2*q+1)=q ∧ privateCap 2 t<=q-1 := by
  unfold privateCap
  omega

theorem private_threshold (eta t : Int) (heta : eta=1 ∨ eta=2) (ht : 0<=t) :
    max 0 ((t+2-eta)/2 - if (t-eta)%2=0 then 1 else 0) = privateCap eta t := by
  unfold privateCap
  rcases heta with h|h <;> subst eta <;> split <;> omega

theorem exposed_left (u v T t S : Int) (hv : 0<v) (hT : t<T)
    (ht : 0<=t) (h1 : (T-t)*v < u) (h2 : (S-1)*u < t*v) : S<=t := by
  have hh := Int.mul_nonneg (show 0<=T-t-1 by omega) (show 0<=v by omega)
  rw [Int.sub_mul, Int.sub_mul, Int.one_mul] at hh
  have huv : v<u := by
    rw [Int.sub_mul] at h1
    omega
  by_cases h : S<=t
  · exact h
  · exfalso
    have hA := Int.mul_nonneg (show 0<=S-1-t by omega) (show 0<=u by omega)
    rw [Int.sub_mul] at hA
    have hB := Int.mul_nonneg ht (show 0<=u-v by omega)
    rw [Int.mul_sub] at hB
    omega

theorem impossible_chain (T t S s : Int) (a : t<T) (b : S<=t) (c : s<S) (d : T<=s) : False := by omega

end Antiphase3

#print axioms Antiphase3.phase_shift
#print axioms Antiphase3.shift_short
#print axioms Antiphase3.count_gap
#print axioms Antiphase3.positive_transfer_drop
#print axioms Antiphase3.private_even_gap
#print axioms Antiphase3.private_odd_gap
#print axioms Antiphase3.private_threshold
#print axioms Antiphase3.exposed_left
#print axioms Antiphase3.impossible_chain
