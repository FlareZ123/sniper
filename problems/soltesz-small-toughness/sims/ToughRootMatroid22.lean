import Std

namespace ToughRootMatroid22

-- Scalar parts of the rank and co-two calculations.

theorem rank_formula (b w s k M n c d : Int)
    (hb : b=w+s) (hn : n=(k+1)*b+M) (hc : c=k*s+d) :
    n-s-c=(k+1)*w+M-d := by
  subst b
  simp [Int.mul_add, Int.add_mul] at hn ⊢
  omega

theorem rank_with_roots (r w k M d q : Int)
    (hr : r=(k+1)*w+M-d) (hq : d<=q) :
    (k+1)*w+M<=r+q := by omega

theorem pair_upper (k d lu lv mu p au av : Int)
    (hu : au=k+1-lu) (hv : av=k+1-lv)
    (hp : 1<=p) (hm : 0<=mu) (h : 2*k+p-d<=lu+lv-mu) :
    au+av<=d+1 := by omega

theorem pair_equality (k d lu lv mu p au av : Int)
    (hu : au=k+1-lu) (hv : av=k+1-lv)
    (hp : 1<=p) (hm : 0<=mu) (h : 2*k+p-d<=lu+lv-mu)
    (he : au+av=d+1) : p=1 ∧ mu=0 ∧ lu+lv=2*k+1-d := by omega

theorem clique_deficit (p d a : Int)
    (hp : 3<=p) (hd : 1<=d) (ha : 2*a=d+1)
    (h : p*a<=p+d-1) : d=1 := by
  have hpa : 2*(p*a)=p*(d+1) := by rw [← Int.mul_assoc, Int.mul_comm 2 p, Int.mul_assoc, ha]
  by_cases hn : d = 1
  · exact hn
  · have hpos : 0<(p-2)*(d-1) := Int.mul_pos (by omega) (by omega)
    simp [Int.sub_mul, Int.mul_sub] at hpos
    simp [Int.mul_add] at hpa
    omega

theorem star_deficit (t d A a : Int)
    (ht : 2<=t) (ha : 1<=a) (hs : A+a=d+1)
    (h : A+t*a<=t+d) : a=1 := by
  by_cases hn : a = 1
  · exact hn
  · have hpos : 0<(t-1)*(a-1) := Int.mul_pos (by omega) (by omega)
    simp [Int.sub_mul, Int.mul_sub] at hpos
    omega

theorem full_star_impossible (k t a : Int)
    (hk : 2<=k) (ht : 2<=t) (ha : 1<=a)
    (h : t*(k-1+a)<=2*a) : False := by
  have hp : 0<(t-2)*a+t*(k-1) := by
    have h1 : 0< t*(k-1) := Int.mul_pos (by omega) (by omega)
    have h2 : 0<=(t-2)*a := Int.mul_nonneg (by omega) (by omega)
    omega
  simp [Int.sub_mul, Int.mul_sub, Int.mul_add] at hp h
  omega

theorem entry_surplus (k s e r c : Int) (hc : c=k*s+e) (hr : c-r<=k*s) :
    0<=r-e ∧ k*s-(c-r)=r-e := by omega

#print axioms rank_formula
#print axioms rank_with_roots
#print axioms pair_upper
#print axioms pair_equality
#print axioms clique_deficit
#print axioms star_deficit
#print axioms full_star_impossible
#print axioms entry_surplus
end ToughRootMatroid22
