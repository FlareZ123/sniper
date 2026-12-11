import Std

set_option maxHeartbeats 0
namespace FullFactor7

def conic (a b c d e g x y : Int) := a*x*x+b*x*y+c*y*y+d*x+e*y+g

theorem square_completion (a b c d e g x y : Int) :
  (2*a*x+b*y+d)^2 - (b*b-4*a*c)*y*y - (2*b*d-4*a*e)*y - (d*d-4*a*g)
    = 4*a*conic a b c d e g x y := by
  unfold conic
  grind

theorem norm_completion (a b c d e g x y : Int)
  (hf : conic a b c d e g x y = 0) :
  (2*(b*b-4*a*c)*y+(2*b*d-4*a*e))^2 -
    4*(b*b-4*a*c)*(2*a*x+b*y+d)^2 =
  (2*b*d-4*a*e)^2-4*(b*b-4*a*c)*(d*d-4*a*g) := by
  have h := square_completion a b c d e g x y
  rw [hf] at h
  have h' := congrArg (fun z : Int => z * (4*(b*b-4*a*c))) h
  grind

theorem norm_map_injective (a b c d e x y x' y' : Int)
  (ha : a ≠ 0) (hD : b*b-4*a*c ≠ 0)
  (hX : 2*a*x+b*y+d=2*a*x'+b*y'+d)
  (hY : 2*(b*b-4*a*c)*y+(2*b*d-4*a*e)=
        2*(b*b-4*a*c)*y'+(2*b*d-4*a*e)) : x=x' ∧ y=y' := by
  have hy : (b*b-4*a*c)*(y-y') = 0 := by
    have heq : 2*((b*b-4*a*c)*(y-y')) = 0 := by grind
    omega
  have he : y=y' := by
    rcases Int.mul_eq_zero.mp hy with h | h
    · exact False.elim (hD h)
    · omega
  have hx : a*(x-x') = 0 := by
    rw [he] at hX
    have heq : 2*(a*(x-x')) = 0 := by grind
    omega
  rcases Int.mul_eq_zero.mp hx with h | h
  · exact False.elim (ha h)
  · exact ⟨by omega,he⟩

#print axioms square_completion
#print axioms norm_completion
#print axioms norm_map_injective
end FullFactor7
