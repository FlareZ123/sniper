import Lean

/-! Supporting arithmetic and the exact literal collision. The unbounded
core-saturation and extension-injection arguments are in the manuscript. -/
namespace AxisCorePropagation115

def a : Bool := false
def b : Bool := true

theorem symmetricAnchorCollision (s t : Nat) :
    ([b] ++ List.replicate s a ++ [b]) ++
        (List.replicate t a ++ [b] ++ List.replicate s a) ++ [b] =
      [b] ++ (List.replicate s a ++ [b] ++ List.replicate t a) ++
        ([b] ++ List.replicate s a ++ [b]) := by
  simp only [List.append_assoc]

theorem edgeAnchorFirstPostDefect (h u0 u1 next f : Int)
    (inj : 2*u0 + u1 <= next)
    (id : f = next - 2*h - 2*u0 - u1) : -2*h <= f := by
  omega

theorem scalarMassFamilyImpossible (h f : Int) (hh : h = 4)
    (hf : f = -12) (necessary : -2*h <= f) : False := by
  omega

theorem familyStocks (e : Int) :
    e + 1 - 1 - (e - 4) = 4 ∧
    e + 2 - 1 - (e + 13) = -12 := by
  omega

#print axioms symmetricAnchorCollision
#print axioms edgeAnchorFirstPostDefect
#print axioms scalarMassFamilyImpossible
#print axioms familyStocks
end AxisCorePropagation115
