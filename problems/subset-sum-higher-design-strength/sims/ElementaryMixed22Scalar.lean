import Std
namespace ElementaryMixed22

theorem endpoint_center (K T B : Int) (hB:B=K-T) (h:B-T+1=0) : 2*T=K+1 := by omega
theorem wrap_nonzero (R : Nat) : 0<R+1 := by omega

theorem strict_vandermonde_margin (M U V B : Nat)
    (hU:M-1<=U) (hB:B<=U) (hV:U*U<V) : (M-1)*B<V := by
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul hU hB) hV

theorem reduced_h_bound (p M h w : Nat) (hp:0<p) (hM:0<M)
    (hred:2*(p*h+w)<=p*M-1) : 2*h<M := by
  by_cases hh : 2*h<M
  · exact hh
  · have hm : p*M <= p*(2*h) := Nat.mul_le_mul_left p (by omega)
    have he : p*(2*h) = 2*(p*h) := by ac_rfl
    have hpM : 0 < p*M := Nat.mul_pos hp hM
    omega

theorem midpoint_positive (L w C : Nat) (hw:w<L) (hC:0<C) : 0<(L-w)*C :=
  Nat.mul_pos (by omega) hC

theorem rank_one_mass (p w : Nat) (hw:0<w) (h:(p-1)*w=2*w*w) : p-1=2*w := by
  have h' : (p-1)*w=(2*w)*w := h
  exact Nat.eq_of_mul_eq_mul_right hw h'

theorem rank_one_odd_mass (p w : Nat) (hw:1<w) (h:(p-1)*(w-1)=2*w*(w-1)) : p-1=2*w := by
  exact Nat.eq_of_mul_eq_mul_right (by omega) h

#print axioms endpoint_center
#print axioms wrap_nonzero
#print axioms strict_vandermonde_margin
#print axioms reduced_h_bound
#print axioms midpoint_positive
#print axioms rank_one_mass
#print axioms rank_one_odd_mass
end ElementaryMixed22
