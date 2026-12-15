import Lean

/- Independent strict Lean checks of the algebraic core of the defect-two norm map.
   These lemmas do not formalize the analytic Pell spacing or dyadic box count. -/

theorem ratio_xy (a e p q A B : Int)
    (hp : p * A = a ^ 2)
    (hq : q * B = (a + e) ^ 2) :
    p * (B - A) - (p - q) * A = e * (2 * a + e) + (p - q) * (B - A) /\
    (p * (B - A)) * ((p - q) * A) = ((p - q) * (B - A)) * a ^ 2 := by
  constructor <;> grind

theorem norm_discriminant (a e N x y : Int)
    (h1 : x - y = e * (2 * a + e) + N)
    (h2 : x * y = N * a ^ 2) :
    (x + y) ^ 2 = (e ^ 2 + N) * ((2 * a + e) ^ 2 + N) := by
  grind

theorem norm_reconstruction (e N x y z t : Int)
    (h1 : x - y = e * t + N)
    (h2 : x + y = z) :
    2 * x = z + e * t + N /\ 2 * y = z - e * t - N := by
  constructor <;> omega

theorem squarefree_norm_substitution (e N k S w t : Int)
    (h1 : e ^ 2 + N = k ^ 2 * S)
    (h2 : t ^ 2 - S * w ^ 2 = -N) :
    t ^ 2 - e ^ 2 = S * (w ^ 2 - k ^ 2) := by
  grind

theorem dyadic_box_product (K F W : Int) :
    (K * F) ^ 2 * (F * W ^ 2) * (K * W) = (K * F * W) ^ 3 := by
  grind

#print axioms ratio_xy
#print axioms norm_discriminant
#print axioms norm_reconstruction
#print axioms squarefree_norm_substitution
#print axioms dyadic_box_product
