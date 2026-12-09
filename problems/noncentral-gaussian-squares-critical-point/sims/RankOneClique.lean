import Lean

/-! Algebraic certificate for the all-degree rank-one-clique critical bound.
The real-variable multilinear reduction is in the accompanying manuscript.
The endpoint identity and nonnegativity are formalized over rational numbers.
-/

theorem endpoint_certificate (m l a b : Rat) (hm : 1 <= m) (hl : 1 <= l)
    (ha : 0 <= a) (hb : 0 <= b) :
    m*(m-1)*a*a + l*(l-1)*b*b - 2*(m-1)*(l-1)*a*b >= 0 := by
  have h1 : 0 <= (m-1)*a*a := Rat.mul_nonneg (Rat.mul_nonneg ((Rat.le_iff_sub_nonneg 1 m).mp hm) ha) ha
  have h2 : 0 <= (l-1)*b*b := Rat.mul_nonneg (Rat.mul_nonneg ((Rat.le_iff_sub_nonneg 1 l).mp hl) hb) hb
  let z := (m-1)*a-(l-1)*b
  have h3 : 0 <= z*z := by
    rcases Rat.nonneg_total z with hz | hz
    · exact Rat.mul_nonneg hz hz
    · have h := Rat.mul_nonneg hz hz
      simpa only [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] using h
  have h4 : 0 <= z*z + (m-1)*a*a + (l-1)*b*b := Rat.add_nonneg (Rat.add_nonneg h3 h1) h2
  dsimp [z] at h4
  have he : m*(m-1)*a*a + l*(l-1)*b*b - 2*(m-1)*(l-1)*a*b = ((m-1)*a-(l-1)*b)*((m-1)*a-(l-1)*b) + (m-1)*a*a + (l-1)*b*b := by grind
  rwa [he]

#print axioms endpoint_certificate
