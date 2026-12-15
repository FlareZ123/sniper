import Std

namespace SmithCRT135

-- The cyclic interval difference recurrence forces a constant in every
-- characteristic. This statement needs only equality, not division by p.
theorem adjacent_of_two_periods {A : Type} (R : Int → A) (m : Int)
    (hp : ∀ j, R (j + (2*m+1)) = R j)
    (hm : ∀ j, R (j + m) = R j) (j : Int) : R (j+1) = R j := by
  calc
    R (j+1) = R ((j+1)+m) := (hm _).symm
    _ = R (((j+1)+m)+m) := (hm _).symm
    _ = R (j+(2*m+1)) := by congr 1 <;> omega
    _ = R j := hp _

-- If d gives the prescribed m-step differences of a p-periodic lift,
-- the adjacent step is uniquely prescribed, without any field division.
theorem adjacent_lift_difference (R d : Int → Int) (m j : Int)
    (hp : ∀ i, R (i+(2*m+1)) = R i)
    (hd : ∀ i, R (i+m) - R i = d i) :
    R (j+1)-R j = -d (j+1)-d (j+1+m) := by
  have h1 := hd (j+1)
  have h2 := hd (j+1+m)
  have h3 : R (j+1+m+m) = R j := by
    rw [show j+1+m+m=j+(2*m+1) by omega, hp]
  omega

-- Exact scalar congruence identity used to split off the constant
-- coordinate from the arbitrary cyclic-tournament integral quotient.
theorem scalar_identity (p q m S b : Int) :
    p*(S-q*b)+q*(p*b-m*S)=(p-q*m)*S := by
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
  have h : p*(q*b)=q*(p*b) := by ac_rfl
  rw [h]
  omega

-- An integral version of the row correction: given ap=q+tc,
-- the corrected last row is a multiple of c, since p is a unit mod c.
-- The Bezout witness up+vc=1 is supplied by the elementary coprimality proof.
theorem corrected_divisible (p q c w z s a t u v : Int)
    (h : p*w+q*z=c*s) (ha : a*p=q+t*c) (hu : u*p+v*c=1) :
    c ∣ w+a*z := by
  have hp : p*(w+a*z)=c*(s+t*z) := by
    calc
      p*(w+a*z)=p*w+(a*p)*z := by
        rw [Int.mul_add]
        congr 1
        ac_rfl
      _=p*w+(q+t*c)*z := by rw [ha]
      _=c*s+(t*c)*z := by
        rw [Int.add_mul, ← Int.add_assoc, h]
      _=c*(s+t*z) := by
        simp [Int.mul_add, Int.mul_assoc, Int.mul_comm t c]
  refine ⟨u*(s+t*z)+v*(w+a*z), ?_⟩
  calc
    w+a*z=1*(w+a*z) := by simp
    _=(u*p+v*c)*(w+a*z) := by rw [hu]
    _=u*(p*(w+a*z))+v*(c*(w+a*z)) := by simp [Int.add_mul, Int.mul_assoc]
    _=u*(c*(s+t*z))+v*(c*(w+a*z)) := by rw [hp]
    _=c*(u*(s+t*z)+v*(w+a*z)) := by
      rw [← Int.mul_assoc u c, Int.mul_comm u c, Int.mul_assoc c u,
        ← Int.mul_assoc v c, Int.mul_comm v c, Int.mul_assoc c v, ← Int.mul_add]

-- At the consecutive q=p+1 parameters the nonunit Smith factor is
-- |1-2m^2|. The sign is immaterial for the cokernel.
theorem consecutive_scalar (m : Int) :
    (2*m+1)-(2*m+2)*m = 1-2*m*m := by
  simp [Int.add_mul, Int.mul_assoc, Int.mul_comm 2 m]
  omega

#print axioms adjacent_of_two_periods
#print axioms adjacent_lift_difference
#print axioms scalar_identity
#print axioms corrected_divisible
#print axioms consecutive_scalar
end SmithCRT135
