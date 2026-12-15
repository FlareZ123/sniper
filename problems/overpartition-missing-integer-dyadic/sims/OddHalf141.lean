import Std

namespace OddHalf141

theorem diagonal_factor (z : Int) :
    z^4 - 16*(1-z)^2 = (z^2+4*z-4)*(z-2)^2 := by grind

theorem circle_identity (a b d x y : Int) :
    (a*x+b)^2+(a*y)^2-(a*d+b^2) =
      a*(a*(x*x+y*y)+2*b*x-d) := by grind

theorem circle_one (a j k e : Int) :
    2*(j*a-k*e)^2+a*a = 2*k*k ↔
    2*(k*k-(j*a-k*e)^2)=a*a := by
  have h : 2*k*k=2*(k*k) := by grind
  omega

theorem circle_two (a j k e : Int) :
    (2*j*a-2*k*e)^2+a*a = 2*k*k ↔
    2*(k*k-2*(j*a-k*e)^2)=a*a := by
  have h : (2*j*a-2*k*e)^2=4*(j*a-k*e)^2 := by grind
  have h2 : 2*k*k=2*(k*k) := by grind
  omega

theorem character_residue : ∀ c j : Fin 8,
    c.val%2=1 → (c.val*(c.val+1)/2+c.val*j.val)%4=0 →
      ((j.val%4=0 ∨ j.val%4=3) ↔ (c.val=1 ∨ c.val=7)) := by decide

theorem character_residue_two : ∀ c j : Fin 8,
    c.val%2=1 → (c.val*(c.val+1)/2+c.val*j.val)%4=2 →
      ((j.val%4=0 ∨ j.val%4=3) ↔ (c.val=3 ∨ c.val=5)) := by decide

theorem triangular_shift (n : Int) : n*(n+1)-2*n=(-n)*(-n+1) := by grind

theorem triangular_reflect (n : Int) : n*(n+1)=(-n-1)*(-n) := by grind

theorem boundary_bridge (F E nu rQ rA : Int)
    (hQ : rQ=1+2*F) (hA : rA=rQ+2*nu)
    (hnu : nu%2=E%2) (hpar : (F+E)%2=0) : rA%4=1 := by omega

#print axioms diagonal_factor
#print axioms circle_identity
#print axioms circle_one
#print axioms circle_two
#print axioms character_residue
#print axioms character_residue_two
#print axioms triangular_shift
#print axioms triangular_reflect
#print axioms boundary_bridge
end OddHalf141
