import Lean

-- The coefficient comparison underlying the adjacent-rank inclusion ratio.
theorem turan_expansion (a b c e x : Int) :
    (a+x*b)^2 - (c+x*a)*(b+x*e) =
      (a^2-c*b)+x*(a*b-c*e)+x^2*(b^2-a*e) := by
  grind

-- The exact identity behind the Catalan overlap kernel.
theorem tie_identity (w p u v : Rat) (hw : p * (1+w) = w)
    (ht : u = w*(1-v)) : u = p*(1+u-v) := by
  grind

#print axioms turan_expansion
#print axioms tie_identity
