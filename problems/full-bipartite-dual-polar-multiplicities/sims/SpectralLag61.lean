import Std
namespace SpectralLag61

/- Scalar part of the all-rank spectral lag classification. The manuscript
   proves the generating-function reduction and supplies exact expanded-
   polynomial certificates for the finite parameter boxes. -/

theorem cutoffOrder (Q a1 s : Rat) (hQ : 0 < Q) (hQ2 : Q ≤ 1/2)
    (h1 : a1*(1+Q)=Q) (hs : (Q-s)*(10+21*Q)=10*Q^3) :
    Q^2 < a1 ∧ a1 < s ∧ s < Q := by
  have hq1 := Rat.mul_pos hQ (by grind : 0 < 1+Q)
  have hqp := Rat.mul_pos hQ hQ
  have hqc := Rat.mul_pos hqp hQ
  have hq4 := Rat.mul_nonneg (by grind : 0 ≤ Q^2) (by grind : 0 ≤ Q^2)
  have hqhalf := Rat.mul_le_mul_of_nonneg_right hQ2 (by grind : 0 ≤ Q^2)
  have hqp2 := Rat.mul_le_mul_of_nonneg_right hQ2 (by grind : 0 ≤ Q)
  have hq10 := Rat.mul_pos (by grind : (0:Rat)<10) hQ
  have hpos : 0 < 10+21*Q := by grind
  have hprod := Rat.mul_le_mul_of_nonneg_right hQ2 (by grind : 0 ≤ Q)
  have ha1 : 0 < a1 := by
    apply Classical.byContradiction; intro h
    have hn := Rat.mul_le_mul_of_nonneg_right (by grind : a1 ≤ 0) (by grind : 0 ≤ 1+Q)
    grind
  constructor
  · apply Classical.byContradiction; intro hh
    have hh' : a1 ≤ Q^2 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hh' (by grind : 0 ≤ 1+Q)
    have hb := Rat.mul_le_mul_of_nonneg_right (by grind : Q+Q^2 ≤ 3/4) (by grind : 0 ≤ Q)
    grind
  constructor
  · apply Classical.byContradiction; intro hh
    have hh' : s ≤ a1 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hh' (by grind : 0 ≤ 10+21*Q)
    have hh1 := Rat.mul_nonneg (by grind : 0 ≤ Q^2) (by grind : 0 ≤ 1-Q)
    have hh2 := Rat.mul_nonneg (by grind : 0 ≤ Q) (by grind : 0 ≤ 11-10*Q)
    have hp := Rat.mul_pos (by grind : 0 < Q^2) (by grind : 0 < 10+11*Q-10*Q^2)
    have hmul := Rat.mul_le_mul_of_nonneg_right hm (by grind : 0 ≤ 1+Q)
    have he := congrArg (fun z : Rat => z*(1+Q)) hs
    have he2 := congrArg (fun z : Rat => z*(10+21*Q)) h1
    grind
  · apply Classical.byContradiction; intro hh
    have hn := Rat.mul_le_mul_of_nonneg_right (by grind : Q-s ≤ 0) (by grind : 0 ≤ 10+21*Q)
    grind

theorem weightBound (a X w : Rat) (ha : 0 ≤ a) (ha2 : a ≤ 1/2)
    (hX : 0 ≤ X) (hX8 : X ≤ 1/8) (hw : w*(1+a*X)=1-X) : 14/17 ≤ w ∧ w ≤ 1 := by
  have hax := Rat.mul_le_mul_of_nonneg_right ha2 hX
  have hax0 := Rat.mul_nonneg ha hX
  have hpos : 0 < 1+a*X := by grind
  constructor
  · apply Classical.byContradiction; intro hh
    have hm := Rat.mul_lt_mul_of_pos_right (by grind : w < 14/17) hpos
    grind
  · apply Classical.byContradiction; intro hh
    have hm := Rat.mul_lt_mul_of_pos_right (by grind : 1 < w) hpos
    grind

theorem noncentralBudget (p r w v : Rat) (hp : 0 < p) (hr : 0 ≤ r)
    (hrp : r ≤ (2/3)*p) (hr6 : r ≤ 1/6) (hw : 14/17 ≤ w)
    (hw1 : w ≤ 1) (hv : 0 ≤ v) (hvw : v ≤ w) :
    r < w*p ∧ 0 < 1-r*w ∧ r < (w-r*v)*p := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hw (by grind : 0 ≤ p)
  have h2 := Rat.mul_le_mul_of_nonneg_left hw1 hr
  have h3 := Rat.mul_le_mul_of_nonneg_left hvw hr
  have h4 := Rat.mul_le_mul_of_nonneg_right hr6 (by grind : 0 ≤ w)
  have h5 := Rat.mul_le_mul_of_nonneg_left hw (by grind : (0:Rat) ≤ 5/6)
  have h6 := Rat.mul_le_mul_of_nonneg_right (by grind : 35/51 ≤ w-r*v) (by grind : 0 ≤ p)
  grind

theorem twoStepPositive (p r w d0 d1 d2 : Rat)
    (hp : 0 < p) (hr : 0 ≤ r) (hw : 0 ≤ w)
    (hd0 : 0 ≤ d0) (hd1 : 0 ≤ d1) (hd2 : p*d0 ≤ d2)
    (hpos : 0 < d0+d1) (hB : r < w*p) (hB' : 0 < 1-r*w) :
    r*(d0+w*d1) < d1+w*d2 := by
  have hm := Rat.mul_le_mul_of_nonneg_left hd2 hw
  by_cases hh : 0 < d0
  · have hh1 := Rat.mul_lt_mul_of_pos_right hB hh
    have hh2 := Rat.mul_nonneg (by grind : 0 ≤ 1-r*w) hd1
    grind
  · have hh1 := Rat.mul_lt_mul_of_pos_right hB' (by grind : 0 < d1)
    have he : d0 = 0 := by grind
    subst d0
    grind

theorem threeStepPositive (p r w v d0 d1 d2 d3 : Rat)
    (hp : 0 < p) (hr : 0 ≤ r) (hv : 0 ≤ v)
    (hd0 : 0 ≤ d0) (hd1 : 0 ≤ d1) (hd2 : p*d0 ≤ d2)
    (hd3 : p*d1 ≤ d3) (hpos : 0 < d0+d1)
    (hB : r < (w-r*v)*p) (hB' : 0 < 1-r*w) :
    r*(d0+w*d1+v*d2) < d1+w*d2+v*d3 := by
  have hpos' : 0 < w-r*v := by
    apply Classical.byContradiction; intro hn
    have hneg := Rat.mul_le_mul_of_nonneg_right (by grind : w-r*v ≤ 0) (by grind : 0 ≤ p)
    grind
  have hm := Rat.mul_le_mul_of_nonneg_left hd2 (by grind : 0 ≤ w-r*v)
  have hm' := Rat.mul_le_mul_of_nonneg_left hd3 hv
  have hh0 := Rat.mul_nonneg hv (by grind : 0 ≤ p)
  by_cases hh : 0 < d0
  · have hh1 := Rat.mul_lt_mul_of_pos_right hB hh
    have hh2 := Rat.mul_nonneg (by grind : 0 ≤ 1-r*w) hd1
    have hh3 := Rat.mul_nonneg hh0 hd1
    grind
  · have hh1 := Rat.mul_lt_mul_of_pos_right hB' (by grind : 0 < d1)
    have hh2 := Rat.mul_nonneg hh0 hd1
    have he : d0 = 0 := by grind
    subst d0
    grind

theorem parityBudget (Q a p b : Rat) (hQ : 0 < Q) (hQ2 : Q ≤ 1/2)
    (ha : 0 < a) (haQ : a < Q) (hp : p=a*Q) (hb : b*(1-Q)=p) :
    b < Q ∧ b*Q ≤ p := by
  have h1 := Rat.mul_lt_mul_of_pos_right haQ hQ
  have h2 := Rat.mul_le_mul_of_nonneg_right (by grind : Q ≤ 1-Q) (by grind : 0 ≤ Q)
  have h3 := Rat.mul_pos ha hQ
  have h4 : 0 < b := by
    apply Classical.byContradiction; intro hn
    have hm := Rat.mul_le_mul_of_nonneg_right (by grind : b ≤ 0) (by grind : 0 ≤ 1-Q)
    grind
  constructor
  · apply Classical.byContradiction; intro hn
    have hm := Rat.mul_le_mul_of_nonneg_right (by grind : Q ≤ b) (by grind : 0 ≤ 1-Q)
    grind
  · have hm := Rat.mul_le_mul_of_nonneg_left (by grind : Q ≤ 1-Q) (by grind : 0 ≤ b)
    grind

/-- Once the two- and three-rank inequalities hold on a tail, every
    longer lag holds there. This is a true unbounded induction. -/
theorem lagInduction (f : Nat → Rat) (n0 : Nat)
    (h2 : ∀ n ≥ n0, f n < f (n+2)) (h3 : ∀ n ≥ n0, f n < f (n+3)) :
    ∀ m ≥ 2, ∀ n ≥ n0, f n < f (n+m) := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro hm n hn
    by_cases h : m=2
    · subst m; exact h2 n hn
    by_cases h' : m=3
    · subst m; exact h3 n hn
    have hlt : m-2 < m := by omega
    have hge : 2 ≤ m-2 := by omega
    have hh := ih (m-2) hlt hge (n+2) (by omega)
    have hsum : n+2+(m-2)=n+m := by omega
    rw [hsum] at hh
    have hh2 := h2 n hn
    grind

#print axioms cutoffOrder
#print axioms weightBound
#print axioms noncentralBudget
#print axioms twoStepPositive
#print axioms threeStepPositive
#print axioms parityBudget
#print axioms lagInduction
end SpectralLag61
