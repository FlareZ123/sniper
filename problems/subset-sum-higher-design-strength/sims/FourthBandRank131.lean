import Std

namespace FourthBandRank131

theorem generic_slopes (p k : Int) (hp : 5<=p) (hk : 4*p<k) : 20<k := by omega

theorem small_D_witness (p e D k : Int) (hp : 7<=p) (he : e<=p-2) (hD : D<=19)
    (hk : 4*p<k) : e+D-1<=k := by omega

theorem row_count_seven (p e k M : Int) (hp : 7<=p) (he : 7<=e)
    (hM : 0<=M) (hk : k<=5*p) (h : e*(M-1)<k) : M<p := by
  by_cases hh : M<p
  · exact hh
  · exfalso
    have h1 : 7*(M-1)<=e*(M-1) := Int.mul_le_mul_of_nonneg_right he (by omega)
    omega

theorem mass_gap (p : Int) (hp : 7<=p) : 5*p*(p+1)<6*(p*p) := by
  have h : 7*p<=p*p := Int.mul_le_mul_of_nonneg_right hp (by omega)
  have he : 5*p*(p+1)=5*(p*p)+5*p := by simp only [Int.mul_add,Int.mul_assoc,Int.mul_one]
  omega

theorem endpoint_rearrange (p r T n D a b e0 e1 S : Int)
    (h0 : D*a*p=n*(4*p+r)-n*T-n*(n-1)*p+e0-D*S)
    (h1 : D*b*p=n*T+n*(n-1)*p+e1-D*S) :
    n*r=(D*(a+b)-4*n)*p-e0-e1+2*D*S := by
  simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.sub_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm,Int.one_mul,Int.mul_one] at h0 h1 ⊢
  have h2 : D*(S*2)=2*(D*S) := by ac_rfl
  omega

-- Exact multiplicities at the complete slope l=2, by a tiny finite calculation.
def liftMultiplicity (D t : Nat) : Nat :=
  ((List.range 5).flatMap (fun a => (List.range (5-a)).map (fun b => (2*a+b)%D))).count t

theorem multiplicities :
    (List.range 3).all (fun t => liftMultiplicity 3 t == 5) = true ∧
    ([5,7,9,11,13,15,17,19] : List Nat).all
      (fun D => (List.range D).all (fun t => liftMultiplicity D t <= 3)) = true := by decide

#print axioms generic_slopes
#print axioms small_D_witness
#print axioms row_count_seven
#print axioms mass_gap
#print axioms endpoint_rearrange
#print axioms multiplicities
end FourthBandRank131
