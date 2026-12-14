import Std

namespace FieldLogRank60

-- Integer polynomial identities behind the archimedean/ideal argument.
-- No claim of formalization of algebraic number theory or Matveev's theorem.

theorem centered_norm (p D m P u l c e U V : Int)
  (hm : p*m = D*P) (he : e*(p-1)=c*u*(p-u))
  (hU : U=4*(p*l+u)-m*(p+2*u)) (hV : V=4-m*(p+2))
  (hs : u*(u-1)*(m-1)*(m-2)=(p-1)*l*((p+2*u)*m-4*u-2*p*l)) :
  (p-1)*(c*U^2-c*p^2*m^2-4*e*(m-2)*((p+1)*m-2))=0 := by
  rw [hU]
  calc
    _ = 8*c*p*(u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)) -
      4*(m-2)*((p+1)*m-2)*(e*(p-1)-c*u*(p-u)) := by
        clear hm he hU hV hs
        grind
    _ = 0 := by rw [he,hs]; simp

theorem norm_from_discriminant (p D m P c e U V : Int)
  (hm : p*m=D*P) (hV : V=4-m*(p+2))
  (h : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2)) :
  c*U^2-e*V^2= -D^2*P^2*(e-c) := by grind

theorem leading_cancellation (p c e Q : Int)
  (hQ : Q=c*p^2+4*e*(p+1)) : e*(p+2)^2-Q=p^2*(e-c) := by grind

theorem exact_approximation_nonzero (p D P e c U z t : Int)
  (hp : p ≠ 0) (hD : D ≠ 0) (hP : P ≠ 0) (ht : t ≠ 0)
  (hz : z^2=c*(c*p^2+4*e*(p+1))) (hts : t^2=c*e)
  (h : p^2*(c*U)^2=D^2*P^2*z^2-8*e*c*D*P*p*(p+2)+16*e*c*p^2)
  (heq : p*c*U=D*P*z-4*p*t) : e=c := by
  have hmul : 8*D*P*p*(z*t-e*c*(p+2))=0 := by
    have hh := congrArg (fun x : Int => x^2) heq
    have hpoly : 8*D*P*p*(z*t-e*c*(p+2)) =
        (D^2*P^2*z^2-8*e*c*D*P*p*(p+2)+16*e*c*p^2-p^2*(c*U)^2) +
        ((p*c*U)^2-(D*P*z-4*p*t)^2) + 16*p^2*(t^2-c*e) := by
      clear hp hD hP ht hz hts h heq hh
      grind
    rw [hpoly, hts, hh, ← h]; simp
  have hh : z*t=e*c*(p+2) := by
    have h0 : 8*D*P*p ≠ 0 := Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (by decide) hD) hP) hp
    have := (Int.mul_eq_zero.mp hmul).resolve_left h0
    omega
  have hsq := congrArg (fun x : Int => x^2) hh
  have hh2 : (c*e*c*p^2)*(e-c)=0 := by
    calc
      _ = (e*c*(p+2))^2-z^2*t^2 +
        z^2*(t^2-c*e) + c*e*(z^2-c*(c*p^2+4*e*(p+1))) := by
        clear hp hD hP ht hz hts h heq hmul hh hsq
        grind
      _ = 0 := by rw [hts,hz,←hh]; grind
  have hce : c*e ≠ 0 := by rw [←hts]; exact Int.pow_ne_zero ht
  have hc : c ≠ 0 := by intro h0; apply hce; rw [h0]; simp
  have he : e ≠ 0 := by intro h0; apply hce; rw [h0]; simp
  have hf : c*e*c*p^2 ≠ 0 := Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero hc he) hc) (Int.pow_ne_zero hp)
  have := (Int.mul_eq_zero.mp hh2).resolve_left hf
  omega

theorem p_branch_difference (p u c U V e : Int)
  (hU : p ∣ U-4*u) (hV : p ∣ V-4) (_he : p ∣ e-c*u^2) :
  p ∣ (-c*U+V*c*u) ∧ p ∣ (-c*U-V*c*u)+8*c*u := by
  rcases hU with ⟨x,hx⟩
  rcases hV with ⟨y,hy⟩
  constructor
  · refine ⟨-c*x+c*u*y, ?_⟩; grind
  · refine ⟨-c*x-c*u*y, ?_⟩; grind

theorem small_affine_generator (p b : Int) :
  (p+2*b)^2-4*b*(p+b)=p^2 ∧
  (p+b)^2-b*(2*p+b)=p^2 := by grind

theorem nonsquare_factor (p t u j s x : Int)
  (hs : s=t*u-j*p) (h : (p-1)*s^2=t^2*u*(p-u))
  (hx : x=2*t*u-t-2*j*(p-1)) (hp : p ≠ 0) :
  (x-(t-2*j))*(x+(t-2*j))=4*j*(t-j)*p := by
  have hh : p*((x-(t-2*j))*(x+(t-2*j))-4*j*(t-j)*p)=0 := by grind
  have := (Int.mul_eq_zero.mp hh).resolve_left hp
  omega

#print axioms centered_norm
#print axioms norm_from_discriminant
#print axioms leading_cancellation
#print axioms exact_approximation_nonzero
#print axioms p_branch_difference
#print axioms small_affine_generator
#print axioms nonsquare_factor
end FieldLogRank60
