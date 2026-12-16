import Std
namespace DomeBT71

/-- Pure quaternion matrix square, for the explicit split basis. -/
theorem matrix_norm (a b x y z : Rat) :
    (a*x-b*z)*(a*x-b*z)+(b*x-y+a*z)*(b*x+y+a*z) =
      (a*a+b*b)*(x*x+z*z)-y*y := by grind

/-- The diagonal congruence behind the two-endpoint inversion rule. -/
theorem edge_congruence (d : Int) : (1+2*d)*(1+2*d)+1 =
    2*(1+2*(d+d*d)) := by grind

/-- The field F4 = F2[t]/(t^2+t+1), in binary encoding. -/
abbrev F4 := Fin 4

def add4 (a b : F4) : F4 := ⟨Nat.xor a.val b.val % 4, Nat.mod_lt _ (by decide)⟩

def mul4 (a b : F4) : F4 :=
  if a.val=0 then 0 else if a.val=1 then b else
  if a.val=2 then (#[0,2,3,1] : Array (Fin 4))[b.val]! else
  (#[0,3,1,2] : Array (Fin 4))[b.val]!

def sq4 (a : F4) : F4 := mul4 a a

/-- In F4 inversion on nonzero elements extends to the additive Frobenius. -/
theorem inv_add (a b : Fin 4) : sq4 (add4 a b) = add4 (sq4 a) (sq4 b) := by decide +revert

theorem inv_mul (a : Fin 4) (ha : a.val ≠ 0) : (mul4 a (sq4 a)).val=1 := by decide +revert

/-- A trace-zero matrix square has scalar diagonal and zero off-diagonal. -/
theorem tracezero_square (a b c : Rat) :
    a*a+b*c=(-a)*(-a)+c*b /\ a*b+b*(-a)=0 /\ c*a+(-a)*c=0 := by
  constructor
  · grind
  constructor <;> grind

#print axioms matrix_norm
#print axioms edge_congruence
#print axioms inv_add
#print axioms inv_mul
#print axioms tracezero_square
end DomeBT71
