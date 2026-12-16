import Std

-- Scalar certificate for the escape-of-exponents contradiction.
-- The analytic proof gives |b| <= B + sqrt(C d), d < m_H(b),
-- and multiplicities m_H(b)/b^2 -> 0. No square-root library needed.
-- For b > 2 B, the bound (b-B)^2 <= C d implies b^2 < 4 C d.
theorem exponent_escape (b B C d : Rat)
    (hB : 0 <= B) (hbig : 2 * B < b)
    (hs : (b - B) * (b - B) <= C * d) :
    b * b < 4 * C * d := by
  have hpos : 0 < b - 2*B := by grind
  have hpos2 : 0 < 3*b - 2*B := by grind
  have hm : 0 < (b - 2*B)*(3*b - 2*B) := by exact Rat.mul_pos hpos hpos2
  grind

#check Rat.mul_pos
#print axioms exponent_escape

-- If d is smaller than the symbol multiplicity m and m is small
-- compared with b^2, the exponent cannot escape.
theorem bounded_exponent (b B C d m : Rat)
    (hB : 0 <= B) (hC : 0 < C) (hbig : 2*B < b)
    (hs : (b-B)*(b-B) <= C*d) (hd : d < m)
    (hm : 4*C*m <= b*b) : False := by
  have h := exponent_escape b B C d hB hbig hs
  have h1 : 0 < (4*C)*(m-d) := by
    apply Rat.mul_pos <;> grind
  grind

-- At a point iY above the root strip |Im r| <= A, the negative
-- imaginary part of each log-derivative summand controls its
-- reciprocal-square mass. Here w is the inverse squared distance.
theorem strip_mass_term (Y A v w : Rat)
    (hv : v <= A) (hw : 0 <= w) :
    (Y-A)*w <= (Y-v)*w := by
  have h : 0 <= (A-v)*w := Rat.mul_nonneg (by grind) hw
  grind

-- Transfer the strip-mass inequality to any finite sum of paired values.
theorem strip_mass_sum (Y A : Rat) (l : List (Rat × Rat))
    (h : ∀ q ∈ l, q.1 <= A ∧ 0 <= q.2) :
    (Y-A)*(l.map Prod.snd).sum <=
      (l.map (fun q => (Y-q.1)*q.2)).sum := by
  induction l with
  | nil => simp
  | cons q qs ih =>
    have hq := h q (by simp)
    have hs := strip_mass_term Y A q.1 q.2 hq.1 hq.2
    have ht := ih (fun q' hq' => h q' (by simp [hq']))
    simp only [List.map_cons, List.sum_cons]
    grind

-- The strict width margin is uniform for all positive dilations in [a,b].
theorem uniform_width (m a mu e : Rat) (hm : 0 < m)
    (ha : 0 < a) (hmu : a <= mu) (he : 3*e*e < a*a*m) :
    3*e*e < mu*mu*m := by
  have h1 : 0 <= (mu-a)*(mu+a) := by
    apply Rat.mul_nonneg <;> grind
  have h2 : 0 <= ((mu-a)*(mu+a))*m := Rat.mul_nonneg h1 (by grind)
  grind

#print axioms bounded_exponent
#print axioms strip_mass_term
#print axioms strip_mass_sum
#print axioms uniform_width
