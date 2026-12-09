import Std

/-! Scalar arithmetic for unique-involution singleton designs with a direct
order-p summand. The character and binomial arguments are analytic. -/
namespace HeightSingleton18
set_option maxHeartbeats 0

def cp (p r : Int) : Int := r*(p-r)
def ze (p M d R X c : Int) : Int :=
  (p-1)*(M*(2*M-1)*R^2+M*(d-2*X)*R+X^2-M*d*X)
    -(M-1)*(2*M-1)*c

theorem top_correction (p b r z : Int) (hb : 2*b=r-1+z*p) :
  (p+1)*cp p r - cp (p^2) (r+p*b) = p^2*(z*r+b^2-p*b) := by
  simp [cp]; grind

theorem square_residue (p b r z : Int) (hb : 2*b=r-1+z*p) :
  (p-1)*(r+p*b)^2-cp p r = p^2*(2*b*r+(p-1)*b^2-z*r) := by
  simp [cp]; grind

theorem second_z_difference (p M R X C : Int) :
  ze p M (p^2) R X C - ((p-1)*X^2-C) =
  (2*M^2-3*M)*((p-1)*R^2-C) - (p-1)*M*(X-R)*(p^2+2*R) := by
  simp [ze]; grind

theorem second_z_cube_mod (p L b r c z : Int) (hb : 2*b=r-1+z*p) :
  p^3 ∣ ze p (p*L) (p^2) (r+p*b) (r+p*b+p^2*c) (cp p r)
    - ((p-1)*(r+p*b+p^2*c)^2-cp p r) := by
  rw [second_z_difference, square_residue p b r z hb]
  refine ⟨(2*p*L-3)*L*(2*b*r+(p-1)*b^2-z*r)
    -(p-1)*L*c*(p^2+2*(r+p*b)), ?_⟩
  grind

theorem first_z_cube_mod (p L a r : Int) :
  p^3 ∣ ze p (p^2*L) p r (p*a+r) (cp p r)
    - ((p-1)*(p*a+r)^2-cp p r) := by
  simp [ze,cp]
  refine ⟨L*(2*L*p^2*r^2-2*L*p^2*r-a*p^2-2*a*p*r+a*p+2*a*r-3*r^2+3*r), ?_⟩
  grind

theorem cube_cancel (p x : Int) (hp : p ≠ 0) (h : p^3 ∣ p^2*x) : p ∣ x := by
  obtain ⟨q,hq⟩ := h
  have he : p^2*(x-p*q)=0 := by grind
  have hp2 : p^2 ≠ 0 := Int.pow_ne_zero hp
  have hx : x-p*q=0 := (Int.mul_eq_zero.mp he).resolve_left hp2
  exact ⟨q, by omega⟩

theorem squared_digit (p b r z : Int) (hb : 2*b=r-1+z*p) :
    4*b^2-(r-1)^2=p*(z*(2*(r-1)+z*p)) := by
  have hh := congrArg (fun x : Int => x^2) hb
  grind

theorem modified_two_layer (p L b r c z : Int)
    (hp : 3 ≤ p) (hr : 2 ≤ r ∧ r ≤ p-2)
    (hz : z=0 ∨ z=1) (hb : 2*b=r-1+z*p)
    (primeCancel : ∀ x y : Int, p ∣ x*y → p ∣ x ∨ p ∣ y)
    (h1 : ze p (p^2*L) p r (r+p*b+p^2*c) (cp p r)=0)
    (h2 : ze p (p*L) (p^2) (r+p*b) (r+p*b+p^2*c) (cp p r)
      +(p*L-1)*(2*p*L-1)*((p+1)*cp p r-cp (p^2) (r+p*b))=0) : False := by
  let X := r+p*b+p^2*c
  let C := (p+1)*cp p r-cp (p^2) (r+p*b)
  let Z := ze p (p*L) (p^2) (r+p*b) X (cp p r)
  have he : p*(b+p*c)+r=X := by dsimp [X]; grind
  have h01 := first_z_cube_mod p L (b+p*c) r
  rw [he,h1] at h01
  have h0 : p^3 ∣ (p-1)*X^2-cp p r := by
    exact Int.dvd_neg.mp (by simpa using h01)
  have h02 := second_z_cube_mod p L b r c z hb
  have hZ : p^3 ∣ Z := by
    have H := Int.dvd_add h02 h0
    change p^3 ∣ Z-((p-1)*X^2-cp p r)+((p-1)*X^2-cp p r) at H
    have eq : Z-((p-1)*X^2-cp p r)+((p-1)*X^2-cp p r)=Z := by omega
    rwa [eq] at H
  have hC : C=p^2*(z*r+b^2-p*b) := top_correction p b r z hb
  have hprod : p^3 ∣ (p*L-1)*(2*p*L-1)*C := by
    have hZ' : Z+(p*L-1)*(2*p*L-1)*C=0 := h2
    have eq : (p*L-1)*(2*p*L-1)*C = -Z := by omega
    rw [eq]; exact Int.dvd_neg.mpr hZ
  rw [hC] at hprod
  have H := cube_cancel p ((p*L-1)*(2*p*L-1)*(z*r+b^2-p*b)) (by omega)
    (by have eq : p^2*((p*L-1)*(2*p*L-1)*(z*r+b^2-p*b)) =
           (p*L-1)*(2*p*L-1)*(p^2*(z*r+b^2-p*b)) := by grind
        rwa [eq])
  obtain ⟨q,hq⟩ := H
  have hpD : p ∣ z*r+b^2 := by
    refine ⟨q-(2*p*L^2-3*L)*(z*r+b^2-p*b)+b, ?_⟩
    clear primeCancel; grind
  have hp4 : p ∣ 4*(z*r+b^2) := Int.dvd_mul_of_dvd_right hpD
  have hsq : (r-1+2*z)^2 = (r-1)^2+4*z*r := by
    rcases hz with h|h <;> subst z <;> grind
  have hdiff : p ∣ 4*(z*r+b^2)-(r-1+2*z)^2 := by
    rw [hsq]
    refine ⟨z*(2*(r-1)+z*p), ?_⟩
    have eq : 4*(z*r+b^2)-((r-1)^2+4*z*r)=4*b^2-(r-1)^2 := by grind
    rw [eq]; exact squared_digit p b r z hb
  have hh := Int.dvd_sub hp4 hdiff
  have eq : 4*(z*r+b^2)-(4*(z*r+b^2)-(r-1+2*z)^2)=(r-1+2*z)^2 := by omega
  rw [eq] at hh
  have hh' : p ∣ (r-1+2*z)*(r-1+2*z) := by simpa [Int.pow_succ] using hh
  have hl : 0 < r-1+2*z := by omega
  have hu : r-1+2*z < p := by omega
  rcases primeCancel _ _ hh' with h|h
  all_goals
    have hle := Int.le_of_dvd hl h
    omega

theorem quadratic_expansion (p a r M : Int) :
  (M-1)*((2*M-1)*r*(r-1)-2*a*(p-1)*r)-(p-1)*p*a*(M-a) =
    2*r*(r-1)*M^2+(-3*r*(r-1)-2*a*(p-1)*r-p*(p-1)*a)*M
      +r*(r-1)+2*a*(p-1)*r+p*(p-1)*a^2 := by grind

theorem thresholds :
    (17:Nat)^10 > 32*9^9 ∧ 17^21 > 16^17 ∧
    247959266474052 > 32*13^4*51^2 ∧
    247959266474052 > 16*13^7*51^2 ∧
    247959266474052 > 8*211^3*51^2 ∧ 211^5 > 8*10^10 := by decide

#print axioms top_correction
#print axioms square_residue
#print axioms second_z_difference
#print axioms second_z_cube_mod
#print axioms first_z_cube_mod
#print axioms cube_cancel
#print axioms squared_digit
#print axioms modified_two_layer
#print axioms quadratic_expansion
#print axioms thresholds
end HeightSingleton18
