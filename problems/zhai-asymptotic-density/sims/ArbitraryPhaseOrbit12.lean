import Lean

namespace ArbitraryPhaseOrbit12

/-- The sole exceptional inverse split has cap loss e. If the upper
    fractional endpoint exceeds h by nu, e <= (1-nu^2)/4. -/
theorem capLoss (p z : Rat) (hp : 0 <= p) (hp1 : p <= 1)
    (hz : 0 <= z) (hz1 : z <= 1) :
    let nu := max 0 (z-p)
    let e := min (p*z) ((1-p)*(1-z))
    4*e <= 1-nu^2 := by
  dsimp
  by_cases hzp : z <= p
  · have hm : max (0 : Rat) (z-p) = 0 := by grind
    rw [hm]
    by_cases hsum : p+z <= 1
    · have he : min (p*z) ((1-p)*(1-z)) = p*z := by grind
      rw [he]
      have hsq := Rat.mul_nonneg (a := 1-p-z) (b := 1+p+z) (by grind) (by grind)
      have hdiff := Rat.mul_nonneg (a := p-z) (b := p-z) (by grind) (by grind)
      grind
    · have he : min (p*z) ((1-p)*(1-z)) = (1-p)*(1-z) := by grind
      rw [he]
      have hsq := Rat.mul_nonneg (a := p+z-1) (b := 3-p-z) (by grind) (by grind)
      have hdiff := Rat.mul_nonneg (a := p-z) (b := p-z) (by grind) (by grind)
      grind
  · have hm : max (0 : Rat) (z-p) = z-p := by grind
    rw [hm]
    by_cases hsum : p+z <= 1
    · have he : min (p*z) ((1-p)*(1-z)) = p*z := by grind
      rw [he]
      have hsq := Rat.mul_nonneg (a := 1-p-z) (b := 1+p+z) (by grind) (by grind)
      grind
    · have he : min (p*z) ((1-p)*(1-z)) = (1-p)*(1-z) := by grind
      rw [he]
      have hsq := Rat.mul_nonneg (a := p+z-1) (b := 3-p-z) (by grind) (by grind)
      grind

/-- Nonpositive X is sufficient for the basic dual bound. -/
theorem nonpositiveX (q m h nu X : Rat)
    (hq : 2 <= q) (hm : 0 <= m) (hmq : m <= q+1)
    (hh : 0 <= h) (hv : 0 <= nu) (hv1 : nu <= 1) (hx : X <= 0) :
    h*X+(3/8)*(1-nu^2)*q*m < q^2-1 := by
  have hn := Rat.mul_nonneg hv hv
  have hn1 := Rat.mul_nonneg (a := 1-nu) (b := 1+nu) (by grind) (by grind)
  have hqm := Rat.mul_nonneg (a := q) (b := m) (by grind) hm
  have hx0 := Rat.mul_nonneg (a := h) (b := -X) hh (by grind)
  have hb := Rat.mul_le_mul_of_nonneg_left (show 1-nu^2 <= 1 by grind) hqm
  have hq1 := Rat.mul_le_mul_of_nonneg_left hmq (show 0 <= q by grind)
  have hs := Rat.mul_nonneg (a := q-2) (b := 5*q+7) (by grind) (by grind)
  grind

/-- Small h: the fractional-cap loss and the adverse cubic coefficient
    cannot both be large. -/
theorem smallCap (q m t h nu X : Rat)
    (hq : 3 <= q) (hm : 0 <= m) (hmq : m <= q)
    (ht : 0 <= t) (hh : 0 <= h) (hv : 0 <= nu) (hv1 : nu <= 1)
    (hx : X <= t*(q-2*t)) (hsmall : h <= 3*(1+nu)) :
    h*X+(3/8)*(1-nu^2)*q*m < q^2-1 := by
  have hs : 0 <= (q-4*t)^2 := by
    by_cases ht4 : 4*t <= q
    · have hp := Rat.mul_nonneg (a := q-4*t) (b := q-4*t) (by grind) (by grind)
      grind
    · have hp := Rat.mul_nonneg (a := 4*t-q) (b := 4*t-q) (by grind) (by grind)
      grind
  have hX : X <= q^2/8 := by grind
  have hq2 := Rat.mul_nonneg (a := q) (b := q) (by grind) (by grind)
  have hq2' : 0 <= q^2/8 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hX hh
  have h2 := Rat.mul_le_mul_of_nonneg_left hsmall hq2'
  have hnu := Rat.mul_nonneg (a := 1-nu) (b := 1+nu) (by grind) (by grind)
  have hnu1 : 0 <= 1-nu^2 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left hmq (show 0 <= q by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_left (show q*m <= q^2 by grind) hnu1
  have hsnu : 0 <= (nu-1/2)^2 := by
    by_cases h : 1/2 <= nu
    · have hp := Rat.mul_nonneg (a := nu-1/2) (b := nu-1/2) (by grind) (by grind)
      grind
    · have hp := Rat.mul_nonneg (a := 1/2-nu) (b := 1/2-nu) (by grind) (by grind)
      grind
  have h5 := Rat.mul_le_mul_of_nonneg_left (show 3*(2+nu-nu^2)/8 <= 27/32 by grind) (show 0 <= q^2 by grind)
  have h6 := Rat.mul_nonneg (a := q-3) (b := q+3) (by grind) (by grind)
  grind

/-- Complementary case to the improved Farey bound. The polynomial
    difference is bounded below by (1-nu)*(2*m^2-27*m)/8+35+3*h. -/
theorem complementaryCap (m t h nu : Rat)
    (hm : 0 <= m) (ht : 1 <= t) (hh : 0 <= h)
    (hv : 0 <= nu) (hv1 : nu <= 1) (hpos : 0 <= m-t-6)
    (hsmall : h*t <= nu*m+6-t) :
    h*(t*(m-t-6)-3)+(3/8)*(1-nu^2)*(m+t)*m < (m+t)^2-1 := by
  have hcap := Rat.mul_le_mul_of_nonneg_left hsmall hpos
  have hnm := Rat.mul_nonneg (a := nu) (b := 1-nu) hv (by grind)
  have hnm2 := Rat.mul_nonneg (a := nu) (b := nu) hv hv
  have hB := Rat.mul_nonneg (a := t-1) (b := 21/8+nu+3*nu^2/8) (by grind) (by grind)
  have hBl : t*(3+nu-3*(1-nu^2)/8)+6*nu-6 >= -27*(1-nu)/8 := by grind
  have hBm := Rat.mul_le_mul_of_nonneg_left hBl hm
  have hA := Rat.mul_nonneg (a := 1-nu) (b := 3-3*nu) (by grind) (by grind)
  have hAl : (1-nu)*(5-3*nu)/8 >= (1-nu)/4 := by grind
  have hm2 := Rat.mul_nonneg hm hm
  have hAm := Rat.mul_le_mul_of_nonneg_left hAl (show 0 <= m^2 by grind)
  have hs : 0 <= (m-27/4)^2 := by
    by_cases h : 27/4 <= m
    · have hp := Rat.mul_nonneg (a := m-27/4) (b := m-27/4) (by grind) (by grind)
      grind
    · have hp := Rat.mul_nonneg (a := 27/4-m) (b := 27/4-m) (by grind) (by grind)
      grind
  have hlow : -(729/8) <= 2*m^2-27*m := by grind
  have hL := Rat.mul_le_mul_of_nonneg_left hlow (show 0 <= 1-nu by grind)
  have hU := Rat.mul_le_mul_of_nonneg_left (show 1-nu <= 1 by grind) (show 0 <= (729/8 : Rat) by grind)
  grind

/-- Improved envelope slope is smaller than R_q, clearing denominators. -/
theorem refinedSlope (q m h L nu : Rat)
    (hq : 2 <= q) (hm : 2 <= m) (hmq : m <= q)
    (hh : 0 < h) (hv : 0 <= nu) (hbig : 3*(1+nu) <= h)
    (hL : L <= h+1+nu) :
    3*L*(m-1)*q^2 < h*m*(4*q^2-1) := by
  have h3 : 3*L <= 4*h := by grind
  have hm1 := Rat.mul_nonneg (a := m-1) (b := q^2) (by grind) (by
    have hp := Rat.mul_nonneg (a := q) (b := q) (by grind) (by grind)
    grind)
  have hmult := Rat.mul_le_mul_of_nonneg_left h3 hm1
  have hq4 := Rat.mul_nonneg (a := q) (b := 4*q-1) (by grind) (by grind)
  have hgap : 0 < 4*q^2-m := by
    have hp := Rat.mul_pos (a := q) (b := 4*q-1) (by grind) (by grind)
    grind
  have hp := Rat.mul_pos hh hgap
  grind

/-- Refined base margin at D=1+h, clearing denominators m*q. -/
theorem refinedBase (m t h nu eps : Rat)
    (hm : 2 <= m) (ht : 1 <= t) (hh : 0 <= h)
    (hv : 0 <= nu) (hv1 : nu <= 1) (heps : eps <= 1+nu)
    (hbig : nu*m+6-t <= h*t) :
    m*((m+t)^2-1)*(1+h) > (m+t)*h*(m^2-4)+(m+t)*eps*(m^2+3*m-4) := by
  let q := m+t
  have hq : 0 < q := by dsimp [q]; grind
  have hM : 0 <= m^2+3*m-4 := by
    have hp := Rat.mul_nonneg (a := m-1) (b := m+4) (by grind) (by grind)
    grind
  have hqm := Rat.mul_nonneg (a := q) (b := m^2+3*m-4) (by grind) hM
  have hE := Rat.mul_le_mul_of_nonneg_left heps hqm
  have hA : 0 <= h*t+t-nu*m-3*(1+nu) := by grind
  have hmq := Rat.mul_nonneg (a := m) (b := q) (by grind) (by grind)
  have hP := Rat.mul_nonneg hmq hA
  have hB : 0 < 4*q-m := by dsimp [q]; grind
  have hB2 := Rat.mul_pos hB (show 0 < h+1 by grind)
  have hC := Rat.mul_nonneg (a := 4*q) (b := nu) (by grind) hv
  change m*(q^2-1)*(1+h) > q*h*(m^2-4)+q*eps*(m^2+3*m-4)
  have hid : m*(q^2-1)*(1+h)-q*h*(m^2-4)-q*(1+nu)*(m^2+3*m-4) =
      m*q*(h*t+t-nu*m-3*(1+nu))+(4*q-m)*(h+1)+4*q*nu := by
    dsimp [q]
    grind
  grind

/-- Exact cap mixture Jensen loss and the dual endpoint relation. -/
theorem exceptionalIdentity (p z t : Rat) :
    let W := t+p*z
    let L := t+max (p+z) 1
    L-W = 1-min (p*z) ((1-p)*(1-z)) := by
  dsimp
  by_cases h : p+z <= 1
  · have hM : max (p+z) 1 = 1 := by grind
    have hm : min (p*z) ((1-p)*(1-z)) = p*z := by grind
    rw [hM,hm]; grind
  · have hM : max (p+z) 1 = p+z := by grind
    have hm : min (p*z) ((1-p)*(1-z)) = (1-p)*(1-z) := by grind
    rw [hM,hm]; grind

/-- High cap m=q, q>=3: exact cleared-denominator margin. -/
theorem highCapAlignedFactor (q h : Rat) :
    (4*q^2-1)*(q+h)-6*q*(q+(q-1)*h)-2*q*(q^2-1) =
      (q-h)*(2*q^2-6*q+1) := by
  grind

#print axioms capLoss
#print axioms nonpositiveX
#print axioms smallCap
#print axioms complementaryCap
#print axioms refinedSlope
#print axioms refinedBase
#print axioms exceptionalIdentity
#print axioms highCapAlignedFactor

end ArbitraryPhaseOrbit12
