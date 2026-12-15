import NearResonanceReduction17
set_option maxHeartbeats 1500000
namespace Near17

theorem quotient_residue (q r D e F : Int)
    (h : (2*D*q+e)*F=(2*q-r)*(4*q-r)*(e+2*q))
    (hunit : ∃ a b : Int, a*e+b*q=1) : q ∣ F-r*r := by
  obtain ⟨a,b,hab⟩ := hunit
  have hdiv : q ∣ e*(F-r*r) := by
    refine ⟨(8*q-6*r)*e+2*(2*q-r)*(4*q-r)-2*D*F,?_⟩
    grind
  exact cancel_dvd q e (F-r*r) a b hab hdiv

theorem quotient_reconstruct (q r D e n : Int) (hq : q≠0)
    (h : (2*D*q+e)*(r*r+n*q)=(2*q-r)*(4*q-r)*(e+2*q)) :
    2*D*(r*r+n*q)=(8*q-6*r-n)*e+2*(2*q-r)*(4*q-r) := by
  have hz : q*(2*D*(r*r+n*q)-((8*q-6*r-n)*e+2*(2*q-r)*(4*q-r)))=0 := by grind
  have hh := (Int.mul_eq_zero.mp hz).resolve_left hq
  omega

theorem quotient_factor (q r D e n : Int)
    (h : 2*D*(r*r+n*q)=(8*q-6*r-n)*e+2*(2*q-r)*(4*q-r))
    (hcong : q ∣ e*e-D*D*r*r) :
    q ∣ ((4*r+n)*e-2*r*r)*((8*r+n)*e-2*r*r) := by
  obtain ⟨z,hz⟩ := hcong
  let L := 8*e+16*q-12*r
  let F := r*r+n*q
  have h1 : (6*r+n)*e-2*r*r=q*L-2*D*F := by dsimp [L,F]; grind
  refine ⟨q*L*L-4*D*F*L+4*D*D*n*(2*r*r+n*q)-4*r*r*z,?_⟩
  calc
    _ = ((6*r+n)*e-2*r*r)*((6*r+n)*e-2*r*r)-4*r*r*e*e := by grind
    _ = (q*L-2*D*F)*(q*L-2*D*F)-4*r*r*e*e := by rw [h1]
    _ = q*(q*L*L-4*D*F*L+4*D*D*n*(2*r*r+n*q)-4*r*r*z) := by dsimp [F]; grind

theorem quotient_ratio (d F U t c e q : Int) (hd : d≠0)
    (h1 : d*F=U*(e+2*q)) (h2 : t*e*d=c*U) : t*e*(e+2*q)=c*F := by
  have hz : d*(t*e*(e+2*q)-c*F)=0 := by
    calc
      _ = (t*e*d)*(e+2*q)-c*(d*F) := by grind
      _ = 0 := by rw [h1,h2]; grind
  have hh := (Int.mul_eq_zero.mp hz).resolve_left hd
  omega

#print axioms quotient_residue
#print axioms quotient_reconstruct
#print axioms quotient_factor
#print axioms quotient_ratio
end Near17
