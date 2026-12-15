import Std

namespace VectorDerivedCubeAudit19

abbrev A := Fin 3 × Fin 3

def n (v : A) : A := (v.2, 0)
def g (v : A) : A := (v.1 + v.2, v.2)
def g2 (v : A) : A := g (g v)
def correction (v : A) : A := (v.1 - (g2 v).1, v.2 - (g2 v).2)

theorem transvection_correction (v : A) : correction v = n v := by
  rcases v with ⟨a, b⟩
  fin_cases a <;> fin_cases b <;> decide

theorem nonfixed_bracket_value_has_nonzero_correction :
    correction (0, 1) = (1, 0) := by decide

theorem fixed_bracket_value_has_zero_correction :
    correction (1, 0) = (0, 0) := by decide

#print axioms transvection_correction
#print axioms nonfixed_bracket_value_has_nonzero_correction
#print axioms fixed_bracket_value_has_zero_correction

end VectorDerivedCubeAudit19
