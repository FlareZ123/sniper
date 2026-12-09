import Std
namespace MiddleCyclicTwo22

theorem periodic_target (d t A : Nat) (hd:d%4=0) (ht:1<=t) (ht':t<d)
    (hto:t%2=1) (hA:A=(d-t-1)/2) (hcomp:2*A=d/2) : t=d/2-1 := by omega

theorem half_shift (d u t : Int) (hd:d%2=0) (hu:u%2=1) (ht:t%2=1) :
  (t+(u+d))/2=(t+u)/2+d/2 := by omega

theorem top_sign_two_lower (A : Nat) (h:0<A) : 4*A < 2*A+5*A := by omega
theorem top_sign_one_lower (A : Nat) (h:0<A) : 2*A < 4*A := by omega

theorem involution_complement (a x : Nat) (hx:x=0 ∨ x=a) :
  2*x%(2*a)=0 := by
  rcases hx with rfl | rfl
  · simp
  · simp

theorem deep_threshold (h r : Nat) : h-1>=r → r+1<=h ∨ r=0 := by omega

#print axioms periodic_target
#print axioms half_shift
#print axioms top_sign_two_lower
#print axioms top_sign_one_lower
#print axioms involution_complement
#print axioms deep_threshold
end MiddleCyclicTwo22
