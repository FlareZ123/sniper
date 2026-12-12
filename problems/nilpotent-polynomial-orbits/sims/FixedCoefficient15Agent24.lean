import Std
namespace FixedCoefficient15Agent24

theorem cubic_expansion (a k c R : Int) :
    let q := a-1
    let B := 1+a*q*k
    let C := a*k-1
    let D := q*(1+c*a*q)
    let E := 1+q*(c-1)
    k*C*(1+q*(k-1+c*B))-R =
      a*D*k^3+(a*E-D)*k^2-E*k-R := by
  dsimp
  grind

theorem linear_coefficient (a k c R : Int) :
    k*(a*k-1)*(1+(a-1)*(k-1+c*(1+a*(a-1)*k)))-R =
    (k*(a*k-1)*((2-a)+(a-1)*k)-R)+c*(k*(a*k-1)*(a-1)*(1+a*(a-1)*k)) := by
  grind

theorem local_unit_cancellation (a t Q : Int) (n : Nat) (ha : a ≠ 0)
    (h : a^n ∣ (1+a*t)*Q) : a^n ∣ Q := by
  induction n generalizing Q with
  | zero => simp
  | succ n ih =>
    obtain ⟨z,hz⟩ := h
    rw [Int.pow_succ] at hz
    have hQ : a ∣ Q := by
      refine ⟨a^n*z-t*Q,?_⟩
      grind
    obtain ⟨w,hw⟩ := hQ
    have he : a*((1+a*t)*w) = a*(a^n*z) := by grind
    have he' : (1+a*t)*w = a^n*z := by
      have hz0 : a*((1+a*t)*w-a^n*z)=0 := by grind
      rcases Int.mul_eq_zero.mp hz0 with hz0|hz0
      · exact False.elim (ha hz0)
      · omega
    obtain ⟨v,hv⟩ := ih w ⟨z,he'⟩
    refine ⟨v,?_⟩
    rw [Int.pow_succ]
    grind

theorem factor_forces_quadratic (a t Q z : Int) (n : Nat) (ha : a ≠ 0)
    (h : (1+a*t)*Q+a^n*z=0) : a^n ∣ Q := by
  apply local_unit_cancellation a t Q n ha
  exact ⟨-z,by grind⟩

theorem auxiliary_divisibility (a Q H h z : Int) (n : Nat)
    (hd : a^n ∣ Q) (he : H=h*Q+a^n*z) : a^n ∣ H := by
  obtain ⟨v,hv⟩ := hd
  exact ⟨h*v+z,by grind⟩

theorem pseudo_remainder (p3 p2 p1 p0 e f g k : Int) :
    let R1 := p3*(f*f-e*g)-p2*e*f+p1*e*e
    let R0 := p3*f*g-p2*e*g+p0*e*e
    e*e*(p3*k^3+p2*k^2+p1*k+p0) =
      (p3*e*k+p2*e-p3*f)*(e*k^2+f*k+g)+R1*k+R0 := by
  dsimp
  grind

theorem elimination_obstruction (p3 p2 p1 p0 e f g k : Int)
    (hF : p3*k^3+p2*k^2+p1*k+p0=0)
    (hH : e*k^2+f*k+g=0) :
    let R1 := p3*(f*f-e*g)-p2*e*f+p1*e*e
    let R0 := p3*f*g-p2*e*g+p0*e*e
    g*R1*R1-f*R0*R1+e*R0*R0=0 := by
  dsimp
  let r1 := p3*(f*f-e*g)-p2*e*f+p1*e*e
  let r0 := p3*f*g-p2*e*g+p0*e*e
  have hr := pseudo_remainder p3 p2 p1 p0 e f g k
  dsimp at hr
  change e*e*(p3*k^3+p2*k^2+p1*k+p0) =
      (p3*e*k+p2*e-p3*f)*(e*k^2+f*k+g)+r1*k+r0 at hr
  rw [hF,hH] at hr
  simp at hr
  have hz : r0 = -r1*k := by grind
  change g*r1*r1-f*r0*r1+e*r0*r0=0
  rw [hz]
  have he : g*r1*r1-f*(-r1*k)*r1+e*(-r1*k)*(-r1*k)=r1*r1*(e*k^2+f*k+g) := by grind
  rw [he,hH]
  simp

theorem strict_divisor (a H : Int) (n : Nat) (hd : a^n ∣ H)
    (hb : H.natAbs < (a^n).natAbs) : H = 0 := by
  obtain ⟨v,hv⟩ := hd
  by_cases hn : H=0
  · exact hn
  · have hv0 : v ≠ 0 := by intro h; rw [h] at hv; simp at hv; exact hn hv
    have hp : 1 ≤ v.natAbs := by omega
    rw [hv,Int.natAbs_mul] at hb
    have hm := Nat.mul_le_mul_left ((a^n).natAbs) hp
    omega

end FixedCoefficient15Agent24
#print axioms FixedCoefficient15Agent24.cubic_expansion
#print axioms FixedCoefficient15Agent24.linear_coefficient
#print axioms FixedCoefficient15Agent24.local_unit_cancellation
#print axioms FixedCoefficient15Agent24.factor_forces_quadratic
#print axioms FixedCoefficient15Agent24.auxiliary_divisibility
#print axioms FixedCoefficient15Agent24.pseudo_remainder
#print axioms FixedCoefficient15Agent24.elimination_obstruction
#print axioms FixedCoefficient15Agent24.strict_divisor
