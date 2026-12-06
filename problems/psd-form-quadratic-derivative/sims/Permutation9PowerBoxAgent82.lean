import Std
namespace A82
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem monAbs (x y t : Int) (i j k : Nat) (hx : x.natAbs ≤ t.natAbs) (hy : y.natAbs ≤ t.natAbs) (hh : i+j+k=6) :
  (x^i*y^j*t^k).natAbs ≤ t.natAbs^6 := by
  simp only [Int.natAbs_mul, Int.natAbs_pow]
  calc
    x.natAbs^i * y.natAbs^j * t.natAbs^k ≤ t.natAbs^i * t.natAbs^j * t.natAbs^k :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.pow_le_pow_left hx _) (Nat.pow_le_pow_left hy _))
    _ = t.natAbs^6 := by rw [← Nat.pow_add, ← Nat.pow_add, hh]

theorem absTerm (c x y t : Int) (i j k : Nat) (ht : 0 ≤ t) (hx : x.natAbs ≤ t.natAbs) (hy : y.natAbs ≤ t.natAbs) (hh : i+j+k=6) :
  -(c.natAbs : Int)*t^6 ≤ c*(x^i*y^j*t^k) := by
  have h := Nat.mul_le_mul_left c.natAbs (monAbs x y t i j k hx hy hh)
  have he : (c*(x^i*y^j*t^k)).natAbs = c.natAbs * (x^i*y^j*t^k).natAbs := Int.natAbs_mul _ _
  rw [← he] at h
  have hc : ((c.natAbs * t.natAbs^6 : Nat) : Int) = (c.natAbs : Int)*t^6 := by
    simp [Int.natAbs_of_nonneg ht]
  have hv : -((c*(x^i*y^j*t^k)).natAbs : Int) ≤ c*(x^i*y^j*t^k) := by
    rcases Int.natAbs_eq (c*(x^i*y^j*t^k)) with h0 | h0 <;> omega
  have h' : ((c*(x^i*y^j*t^k)).natAbs : Int) ≤ (c.natAbs : Int)*t^6 := by
    rw [← hc]; exact Int.ofNat_le.mpr h
  have eq : -(c.natAbs : Int)*t^6 = -((c.natAbs : Int)*t^6) := by grind
  rw [eq]; omega

theorem evenTerm (c x y t : Int) (i j k : Nat) (ht : 0 ≤ t) (hx : x.natAbs ≤ t.natAbs) (hy : y.natAbs ≤ t.natAbs) (hh : 2*i+2*j+k=6) :
  -(max 0 (-c))*t^6 ≤ c*(x^(2*i)*y^(2*j)*t^k) := by
  by_cases hc : 0 ≤ c
  · have hxx : 0 ≤ x^(2*i) := by rw [Nat.mul_comm, Int.pow_mul]; exact Int.sq_nonneg _
    have hyy : 0 ≤ y^(2*j) := by rw [Nat.mul_comm, Int.pow_mul]; exact Int.sq_nonneg _
    have htt : 0 ≤ t^k := Int.pow_nonneg ht
    have hxy : 0 ≤ c*(x^(2*i)*y^(2*j)*t^k) := Int.mul_nonneg hc (Int.mul_nonneg (Int.mul_nonneg hxx hyy) htt)
    have hm : max 0 (-c) = 0 := Int.max_eq_left (by omega)
    simpa [hm] using hxy
  · have hc' : c ≤ 0 := by omega
    have hm : max 0 (-c) = -c := Int.max_eq_right (by omega)
    have ha := Int.ofNat_natAbs_of_nonpos hc'
    have hb := absTerm c x y t (2*i) (2*j) k ht hx hy hh
    simpa [hm,ha] using hb

structure Sextic where
  c006 : Int
  c015 : Int
  c024 : Int
  c033 : Int
  c042 : Int
  c051 : Int
  c060 : Int
  c105 : Int
  c114 : Int
  c123 : Int
  c132 : Int
  c141 : Int
  c150 : Int
  c204 : Int
  c213 : Int
  c222 : Int
  c231 : Int
  c240 : Int
  c303 : Int
  c312 : Int
  c321 : Int
  c330 : Int
  c402 : Int
  c411 : Int
  c420 : Int
  c501 : Int
  c510 : Int
  c600 : Int

def eval (p : Sextic) (x y t : Int) : Int :=
  p.c006*(t^6) +
  p.c015*(y*t^5) +
  p.c024*(y^2*t^4) +
  p.c033*(y^3*t^3) +
  p.c042*(y^4*t^2) +
  p.c051*(y^5*t) +
  p.c060*(y^6) +
  p.c105*(x*t^5) +
  p.c114*(x*y*t^4) +
  p.c123*(x*y^2*t^3) +
  p.c132*(x*y^3*t^2) +
  p.c141*(x*y^4*t) +
  p.c150*(x*y^5) +
  p.c204*(x^2*t^4) +
  p.c213*(x^2*y*t^3) +
  p.c222*(x^2*y^2*t^2) +
  p.c231*(x^2*y^3*t) +
  p.c240*(x^2*y^4) +
  p.c303*(x^3*t^3) +
  p.c312*(x^3*y*t^2) +
  p.c321*(x^3*y^2*t) +
  p.c330*(x^3*y^3) +
  p.c402*(x^4*t^2) +
  p.c411*(x^4*y*t) +
  p.c420*(x^4*y^2) +
  p.c501*(x^5*t) +
  p.c510*(x^5*y) +
  p.c600*(x^6)

def lower (p : Sextic) : Int := p.c006 - ((p.c015.natAbs : Int) + max 0 (-p.c024) + (p.c033.natAbs : Int) + max 0 (-p.c042) + (p.c051.natAbs : Int) + max 0 (-p.c060) + (p.c105.natAbs : Int) + (p.c114.natAbs : Int) + (p.c123.natAbs : Int) + (p.c132.natAbs : Int) + (p.c141.natAbs : Int) + (p.c150.natAbs : Int) + max 0 (-p.c204) + (p.c213.natAbs : Int) + max 0 (-p.c222) + (p.c231.natAbs : Int) + max 0 (-p.c240) + (p.c303.natAbs : Int) + (p.c312.natAbs : Int) + (p.c321.natAbs : Int) + (p.c330.natAbs : Int) + max 0 (-p.c402) + (p.c411.natAbs : Int) + max 0 (-p.c420) + (p.c501.natAbs : Int) + (p.c510.natAbs : Int) + max 0 (-p.c600))

def highCost (p : Sextic) : Int := (p.c033.natAbs : Int) + max 0 (-p.c042) + (p.c051.natAbs : Int) + max 0 (-p.c060) + (p.c123.natAbs : Int) + (p.c132.natAbs : Int) + (p.c141.natAbs : Int) + (p.c150.natAbs : Int) + (p.c213.natAbs : Int) + max 0 (-p.c222) + (p.c231.natAbs : Int) + max 0 (-p.c240) + (p.c303.natAbs : Int) + (p.c312.natAbs : Int) + (p.c321.natAbs : Int) + (p.c330.natAbs : Int) + max 0 (-p.c402) + (p.c411.natAbs : Int) + max 0 (-p.c420) + (p.c501.natAbs : Int) + (p.c510.natAbs : Int) + max 0 (-p.c600)

def highEval (p : Sextic) (x y t : Int) : Int :=
  p.c033*(y^3*t^3) +
  p.c042*(y^4*t^2) +
  p.c051*(y^5*t) +
  p.c060*(y^6) +
  p.c123*(x*y^2*t^3) +
  p.c132*(x*y^3*t^2) +
  p.c141*(x*y^4*t) +
  p.c150*(x*y^5) +
  p.c213*(x^2*y*t^3) +
  p.c222*(x^2*y^2*t^2) +
  p.c231*(x^2*y^3*t) +
  p.c240*(x^2*y^4) +
  p.c303*(x^3*t^3) +
  p.c312*(x^3*y*t^2) +
  p.c321*(x^3*y^2*t) +
  p.c330*(x^3*y^3) +
  p.c402*(x^4*t^2) +
  p.c411*(x^4*y*t) +
  p.c420*(x^4*y^2) +
  p.c501*(x^5*t) +
  p.c510*(x^5*y) +
  p.c600*(x^6)

theorem toAbs (x t : Int) (ht : 0 ≤ t) (h1 : -t ≤ x) (h2 : x ≤ t) : x.natAbs ≤ t.natAbs := by
  have h := Int.natAbs_of_nonneg ht
  rcases Int.natAbs_eq x with h0 | h0 <;> omega

def BoxPositive (p : Sextic) : Prop := ∀ x y t : Int, 0 < t → -t ≤ x → x ≤ t → -t ≤ y → y ≤ t → 0 < eval p x y t

theorem lowBound (p : Sextic) (x y t : Int) (ht : 0 ≤ t) (hx : x.natAbs ≤ t.natAbs) (hy : y.natAbs ≤ t.natAbs) : lower p * t^6 ≤ eval p x y t := by
  have hc015 := absTerm p.c015 x y t 0 1 5 ht hx hy (by decide)
  have hc024 := evenTerm p.c024 x y t 0 1 4 ht hx hy (by decide)
  have hc033 := absTerm p.c033 x y t 0 3 3 ht hx hy (by decide)
  have hc042 := evenTerm p.c042 x y t 0 2 2 ht hx hy (by decide)
  have hc051 := absTerm p.c051 x y t 0 5 1 ht hx hy (by decide)
  have hc060 := evenTerm p.c060 x y t 0 3 0 ht hx hy (by decide)
  have hc105 := absTerm p.c105 x y t 1 0 5 ht hx hy (by decide)
  have hc114 := absTerm p.c114 x y t 1 1 4 ht hx hy (by decide)
  have hc123 := absTerm p.c123 x y t 1 2 3 ht hx hy (by decide)
  have hc132 := absTerm p.c132 x y t 1 3 2 ht hx hy (by decide)
  have hc141 := absTerm p.c141 x y t 1 4 1 ht hx hy (by decide)
  have hc150 := absTerm p.c150 x y t 1 5 0 ht hx hy (by decide)
  have hc204 := evenTerm p.c204 x y t 1 0 4 ht hx hy (by decide)
  have hc213 := absTerm p.c213 x y t 2 1 3 ht hx hy (by decide)
  have hc222 := evenTerm p.c222 x y t 1 1 2 ht hx hy (by decide)
  have hc231 := absTerm p.c231 x y t 2 3 1 ht hx hy (by decide)
  have hc240 := evenTerm p.c240 x y t 1 2 0 ht hx hy (by decide)
  have hc303 := absTerm p.c303 x y t 3 0 3 ht hx hy (by decide)
  have hc312 := absTerm p.c312 x y t 3 1 2 ht hx hy (by decide)
  have hc321 := absTerm p.c321 x y t 3 2 1 ht hx hy (by decide)
  have hc330 := absTerm p.c330 x y t 3 3 0 ht hx hy (by decide)
  have hc402 := evenTerm p.c402 x y t 2 0 2 ht hx hy (by decide)
  have hc411 := absTerm p.c411 x y t 4 1 1 ht hx hy (by decide)
  have hc420 := evenTerm p.c420 x y t 2 1 0 ht hx hy (by decide)
  have hc501 := absTerm p.c501 x y t 5 0 1 ht hx hy (by decide)
  have hc510 := absTerm p.c510 x y t 5 1 0 ht hx hy (by decide)
  have hc600 := evenTerm p.c600 x y t 3 0 0 ht hx hy (by decide)
  simp only [Int.pow_zero, Int.pow_one, Int.one_mul, Int.mul_one, Nat.reduceMul] at hc015 hc024 hc033 hc042 hc051 hc060 hc105 hc114 hc123 hc132 hc141 hc150 hc204 hc213 hc222 hc231 hc240 hc303 hc312 hc321 hc330 hc402 hc411 hc420 hc501 hc510 hc600
  unfold lower eval
  simp only [Int.sub_mul, Int.add_mul, Int.neg_mul] at *
  omega

theorem highBound (p : Sextic) (x y t : Int) (ht : 0 ≤ t) (hx : x.natAbs ≤ t.natAbs) (hy : y.natAbs ≤ t.natAbs) : -(highCost p)*t^6 ≤ highEval p x y t := by
  have hc033 := absTerm p.c033 x y t 0 3 3 ht hx hy (by decide)
  have hc042 := evenTerm p.c042 x y t 0 2 2 ht hx hy (by decide)
  have hc051 := absTerm p.c051 x y t 0 5 1 ht hx hy (by decide)
  have hc060 := evenTerm p.c060 x y t 0 3 0 ht hx hy (by decide)
  have hc123 := absTerm p.c123 x y t 1 2 3 ht hx hy (by decide)
  have hc132 := absTerm p.c132 x y t 1 3 2 ht hx hy (by decide)
  have hc141 := absTerm p.c141 x y t 1 4 1 ht hx hy (by decide)
  have hc150 := absTerm p.c150 x y t 1 5 0 ht hx hy (by decide)
  have hc213 := absTerm p.c213 x y t 2 1 3 ht hx hy (by decide)
  have hc222 := evenTerm p.c222 x y t 1 1 2 ht hx hy (by decide)
  have hc231 := absTerm p.c231 x y t 2 3 1 ht hx hy (by decide)
  have hc240 := evenTerm p.c240 x y t 1 2 0 ht hx hy (by decide)
  have hc303 := absTerm p.c303 x y t 3 0 3 ht hx hy (by decide)
  have hc312 := absTerm p.c312 x y t 3 1 2 ht hx hy (by decide)
  have hc321 := absTerm p.c321 x y t 3 2 1 ht hx hy (by decide)
  have hc330 := absTerm p.c330 x y t 3 3 0 ht hx hy (by decide)
  have hc402 := evenTerm p.c402 x y t 2 0 2 ht hx hy (by decide)
  have hc411 := absTerm p.c411 x y t 4 1 1 ht hx hy (by decide)
  have hc420 := evenTerm p.c420 x y t 2 1 0 ht hx hy (by decide)
  have hc501 := absTerm p.c501 x y t 5 0 1 ht hx hy (by decide)
  have hc510 := absTerm p.c510 x y t 5 1 0 ht hx hy (by decide)
  have hc600 := evenTerm p.c600 x y t 3 0 0 ht hx hy (by decide)
  simp only [Int.pow_zero, Int.pow_one, Int.one_mul, Int.mul_one, Nat.reduceMul] at hc033 hc042 hc051 hc060 hc123 hc132 hc141 hc150 hc213 hc222 hc231 hc240 hc303 hc312 hc321 hc330 hc402 hc411 hc420 hc501 hc510 hc600
  unfold highCost highEval
  simp only [Int.sub_mul, Int.add_mul, Int.neg_mul] at *
  omega

theorem lowSound (p : Sextic) (h : 0 < lower p) : BoxPositive p := by
  intro x y t ht hx1 hx2 hy1 hy2
  have H := lowBound p x y t (Int.le_of_lt ht) (toAbs x t (Int.le_of_lt ht) hx1 hx2) (toAbs y t (Int.le_of_lt ht) hy1 hy2)
  exact Int.lt_of_lt_of_le (Int.mul_pos h (Int.pow_pos ht)) H

def det (p : Sextic) : Int := 4*p.c204*p.c024 - p.c114^2
def num (p : Sextic) : Int := p.c024*p.c105^2 - p.c114*p.c105*p.c015 + p.c204*p.c015^2

theorem quadIdentity (a b d u v c x y t : Int) :
  4*a*(4*a*b-d^2)*(a*x^2+d*x*y+b*y^2+u*x*t+v*y*t+c*t^2) =
  (4*a*b-d^2)*(2*a*x+d*y+u*t)^2 +
  ((4*a*b-d^2)*y+(2*a*v-d*u)*t)^2 +
  4*a*((4*a*b-d^2)*c-(b*u^2-d*u*v+a*v^2))*t^2 := by grind

theorem quadPos (a b d u v c x y t : Int) (ha : 0 < a) (hd : 0 < 4*a*b-d^2)
  (hc : b*u^2-d*u*v+a*v^2 < (4*a*b-d^2)*c) (ht : 0 < t) :
  0 < a*x^2+d*x*y+b*y^2+u*x*t+v*y*t+c*t^2 := by
  have h4a : 0 < 4*a := Int.mul_pos (by decide) ha
  have h1 := Int.mul_nonneg (Int.le_of_lt hd) (Int.sq_nonneg (2*a*x+d*y+u*t))
  have h2 := Int.sq_nonneg ((4*a*b-d^2)*y+(2*a*v-d*u)*t)
  have h3 := Int.mul_pos (Int.mul_pos h4a (Int.sub_pos.mpr hc)) ((show 0 < t^2 from Int.pow_pos ht))
  have h4 := quadIdentity a b d u v c x y t
  have h5 : 0 < 4*a*(4*a*b-d^2)*(a*x^2+d*x*y+b*y^2+u*x*t+v*y*t+c*t^2) := by omega
  exact Int.pos_of_mul_pos_right h5 (by have := Int.mul_pos h4a hd; omega)

theorem quadSound (p : Sextic) (ha : 0 < p.c204) (hd : 0 < det p) (hc : num p < det p * (p.c006-highCost p)) : BoxPositive p := by
  intro x y t ht hx1 hx2 hy1 hy2
  have H := highBound p x y t (Int.le_of_lt ht) (toAbs x t (Int.le_of_lt ht) hx1 hx2) (toAbs y t (Int.le_of_lt ht) hy1 hy2)
  have Q := quadPos p.c204 p.c024 p.c114 p.c105 p.c015 (p.c006-highCost p) x y t ha hd hc ht
  have W := Int.mul_pos Q ((show 0 < t^4 from Int.pow_pos ht))
  have ID : eval p x y t = (p.c204*x^2+p.c114*x*y+p.c024*y^2+p.c105*x*t+p.c015*y*t+(p.c006-highCost p)*t^2)*t^4 + highCost p*t^6 + highEval p x y t := by grind [eval, highEval]
  rw [ID]
  rw [Int.neg_mul] at H
  omega

def good (p : Sextic) : Bool := decide (0 < lower p ∨ (0 < p.c204 ∧ 0 < det p ∧ num p < det p*(p.c006-highCost p)))
theorem goodSound (p : Sextic) (h : good p = true) : BoxPositive p := by
  have h' := of_decide_eq_true h
  rcases h' with h0 | ⟨ha,hd,hc⟩
  · exact lowSound p h0
  · exact quadSound p ha hd hc

def split0M (p : Sextic) : Sextic := ⟨
  (64)*p.c006 + (-32)*p.c105 + (16)*p.c204 + (-8)*p.c303 + (4)*p.c402 + (-2)*p.c501 + (1)*p.c600,
  (64)*p.c015 + (-32)*p.c114 + (16)*p.c213 + (-8)*p.c312 + (4)*p.c411 + (-2)*p.c510,
  (64)*p.c024 + (-32)*p.c123 + (16)*p.c222 + (-8)*p.c321 + (4)*p.c420,
  (64)*p.c033 + (-32)*p.c132 + (16)*p.c231 + (-8)*p.c330,
  (64)*p.c042 + (-32)*p.c141 + (16)*p.c240,
  (64)*p.c051 + (-32)*p.c150,
  (64)*p.c060,
  (32)*p.c105 + (-32)*p.c204 + (24)*p.c303 + (-16)*p.c402 + (10)*p.c501 + (-6)*p.c600,
  (32)*p.c114 + (-32)*p.c213 + (24)*p.c312 + (-16)*p.c411 + (10)*p.c510,
  (32)*p.c123 + (-32)*p.c222 + (24)*p.c321 + (-16)*p.c420,
  (32)*p.c132 + (-32)*p.c231 + (24)*p.c330,
  (32)*p.c141 + (-32)*p.c240,
  (32)*p.c150,
  (16)*p.c204 + (-24)*p.c303 + (24)*p.c402 + (-20)*p.c501 + (15)*p.c600,
  (16)*p.c213 + (-24)*p.c312 + (24)*p.c411 + (-20)*p.c510,
  (16)*p.c222 + (-24)*p.c321 + (24)*p.c420,
  (16)*p.c231 + (-24)*p.c330,
  (16)*p.c240,
  (8)*p.c303 + (-16)*p.c402 + (20)*p.c501 + (-20)*p.c600,
  (8)*p.c312 + (-16)*p.c411 + (20)*p.c510,
  (8)*p.c321 + (-16)*p.c420,
  (8)*p.c330,
  (4)*p.c402 + (-10)*p.c501 + (15)*p.c600,
  (4)*p.c411 + (-10)*p.c510,
  (4)*p.c420,
  (2)*p.c501 + (-6)*p.c600,
  (2)*p.c510,
  (1)*p.c600⟩

theorem split0MEval (p : Sextic) (x y t : Int) : eval (split0M p) x y t = eval p (x-t) (2*y) (2*t) := by
  grind [split0M,eval]

def split0P (p : Sextic) : Sextic := ⟨
  (64)*p.c006 + (32)*p.c105 + (16)*p.c204 + (8)*p.c303 + (4)*p.c402 + (2)*p.c501 + (1)*p.c600,
  (64)*p.c015 + (32)*p.c114 + (16)*p.c213 + (8)*p.c312 + (4)*p.c411 + (2)*p.c510,
  (64)*p.c024 + (32)*p.c123 + (16)*p.c222 + (8)*p.c321 + (4)*p.c420,
  (64)*p.c033 + (32)*p.c132 + (16)*p.c231 + (8)*p.c330,
  (64)*p.c042 + (32)*p.c141 + (16)*p.c240,
  (64)*p.c051 + (32)*p.c150,
  (64)*p.c060,
  (32)*p.c105 + (32)*p.c204 + (24)*p.c303 + (16)*p.c402 + (10)*p.c501 + (6)*p.c600,
  (32)*p.c114 + (32)*p.c213 + (24)*p.c312 + (16)*p.c411 + (10)*p.c510,
  (32)*p.c123 + (32)*p.c222 + (24)*p.c321 + (16)*p.c420,
  (32)*p.c132 + (32)*p.c231 + (24)*p.c330,
  (32)*p.c141 + (32)*p.c240,
  (32)*p.c150,
  (16)*p.c204 + (24)*p.c303 + (24)*p.c402 + (20)*p.c501 + (15)*p.c600,
  (16)*p.c213 + (24)*p.c312 + (24)*p.c411 + (20)*p.c510,
  (16)*p.c222 + (24)*p.c321 + (24)*p.c420,
  (16)*p.c231 + (24)*p.c330,
  (16)*p.c240,
  (8)*p.c303 + (16)*p.c402 + (20)*p.c501 + (20)*p.c600,
  (8)*p.c312 + (16)*p.c411 + (20)*p.c510,
  (8)*p.c321 + (16)*p.c420,
  (8)*p.c330,
  (4)*p.c402 + (10)*p.c501 + (15)*p.c600,
  (4)*p.c411 + (10)*p.c510,
  (4)*p.c420,
  (2)*p.c501 + (6)*p.c600,
  (2)*p.c510,
  (1)*p.c600⟩

theorem split0PEval (p : Sextic) (x y t : Int) : eval (split0P p) x y t = eval p (x+t) (2*y) (2*t) := by
  grind [split0P,eval]

def split1M (p : Sextic) : Sextic := ⟨
  (64)*p.c006 + (-32)*p.c015 + (16)*p.c024 + (-8)*p.c033 + (4)*p.c042 + (-2)*p.c051 + (1)*p.c060,
  (32)*p.c015 + (-32)*p.c024 + (24)*p.c033 + (-16)*p.c042 + (10)*p.c051 + (-6)*p.c060,
  (16)*p.c024 + (-24)*p.c033 + (24)*p.c042 + (-20)*p.c051 + (15)*p.c060,
  (8)*p.c033 + (-16)*p.c042 + (20)*p.c051 + (-20)*p.c060,
  (4)*p.c042 + (-10)*p.c051 + (15)*p.c060,
  (2)*p.c051 + (-6)*p.c060,
  (1)*p.c060,
  (64)*p.c105 + (-32)*p.c114 + (16)*p.c123 + (-8)*p.c132 + (4)*p.c141 + (-2)*p.c150,
  (32)*p.c114 + (-32)*p.c123 + (24)*p.c132 + (-16)*p.c141 + (10)*p.c150,
  (16)*p.c123 + (-24)*p.c132 + (24)*p.c141 + (-20)*p.c150,
  (8)*p.c132 + (-16)*p.c141 + (20)*p.c150,
  (4)*p.c141 + (-10)*p.c150,
  (2)*p.c150,
  (64)*p.c204 + (-32)*p.c213 + (16)*p.c222 + (-8)*p.c231 + (4)*p.c240,
  (32)*p.c213 + (-32)*p.c222 + (24)*p.c231 + (-16)*p.c240,
  (16)*p.c222 + (-24)*p.c231 + (24)*p.c240,
  (8)*p.c231 + (-16)*p.c240,
  (4)*p.c240,
  (64)*p.c303 + (-32)*p.c312 + (16)*p.c321 + (-8)*p.c330,
  (32)*p.c312 + (-32)*p.c321 + (24)*p.c330,
  (16)*p.c321 + (-24)*p.c330,
  (8)*p.c330,
  (64)*p.c402 + (-32)*p.c411 + (16)*p.c420,
  (32)*p.c411 + (-32)*p.c420,
  (16)*p.c420,
  (64)*p.c501 + (-32)*p.c510,
  (32)*p.c510,
  (64)*p.c600⟩

theorem split1MEval (p : Sextic) (x y t : Int) : eval (split1M p) x y t = eval p (2*x) (y-t) (2*t) := by
  grind [split1M,eval]

def split1P (p : Sextic) : Sextic := ⟨
  (64)*p.c006 + (32)*p.c015 + (16)*p.c024 + (8)*p.c033 + (4)*p.c042 + (2)*p.c051 + (1)*p.c060,
  (32)*p.c015 + (32)*p.c024 + (24)*p.c033 + (16)*p.c042 + (10)*p.c051 + (6)*p.c060,
  (16)*p.c024 + (24)*p.c033 + (24)*p.c042 + (20)*p.c051 + (15)*p.c060,
  (8)*p.c033 + (16)*p.c042 + (20)*p.c051 + (20)*p.c060,
  (4)*p.c042 + (10)*p.c051 + (15)*p.c060,
  (2)*p.c051 + (6)*p.c060,
  (1)*p.c060,
  (64)*p.c105 + (32)*p.c114 + (16)*p.c123 + (8)*p.c132 + (4)*p.c141 + (2)*p.c150,
  (32)*p.c114 + (32)*p.c123 + (24)*p.c132 + (16)*p.c141 + (10)*p.c150,
  (16)*p.c123 + (24)*p.c132 + (24)*p.c141 + (20)*p.c150,
  (8)*p.c132 + (16)*p.c141 + (20)*p.c150,
  (4)*p.c141 + (10)*p.c150,
  (2)*p.c150,
  (64)*p.c204 + (32)*p.c213 + (16)*p.c222 + (8)*p.c231 + (4)*p.c240,
  (32)*p.c213 + (32)*p.c222 + (24)*p.c231 + (16)*p.c240,
  (16)*p.c222 + (24)*p.c231 + (24)*p.c240,
  (8)*p.c231 + (16)*p.c240,
  (4)*p.c240,
  (64)*p.c303 + (32)*p.c312 + (16)*p.c321 + (8)*p.c330,
  (32)*p.c312 + (32)*p.c321 + (24)*p.c330,
  (16)*p.c321 + (24)*p.c330,
  (8)*p.c330,
  (64)*p.c402 + (32)*p.c411 + (16)*p.c420,
  (32)*p.c411 + (32)*p.c420,
  (16)*p.c420,
  (64)*p.c501 + (32)*p.c510,
  (32)*p.c510,
  (64)*p.c600⟩

theorem split1PEval (p : Sextic) (x y t : Int) : eval (split1P p) x y t = eval p (2*x) (y+t) (2*t) := by
  grind [split1P,eval]

theorem evalScale (p : Sextic) (x y t : Int) : eval p (2*x) (2*y) (2*t) = 64*eval p x y t := by grind [eval]

theorem split0Sound (p : Sextic) (hm : BoxPositive (split0M p)) (hp : BoxPositive (split0P p)) : BoxPositive p := by
  intro x y t ht hx1 hx2 hy1 hy2
  by_cases h : x ≤ 0
  · have H := hm (2*x+t) y t ht (by omega) (by omega) hy1 hy2
    rw [split0MEval, show 2*x+t-t=2*x by omega, evalScale] at H
    omega
  · have H := hp (2*x-t) y t ht (by omega) (by omega) hy1 hy2
    rw [split0PEval, show 2*x-t+t=2*x by omega, evalScale] at H
    omega

theorem split1Sound (p : Sextic) (hm : BoxPositive (split1M p)) (hp : BoxPositive (split1P p)) : BoxPositive p := by
  intro x y t ht hx1 hx2 hy1 hy2
  by_cases h : y ≤ 0
  · have H := hm x (2*y+t) t ht hx1 hx2 (by omega) (by omega)
    rw [split1MEval, show 2*y+t-t=2*y by omega, evalScale] at H
    omega
  · have H := hp x (2*y-t) t ht hx1 hx2 (by omega) (by omega)
    rw [split1PEval, show 2*y-t+t=2*y by omega, evalScale] at H
    omega

def score0 (p : Sextic) : Nat := 1*p.c105.natAbs + 1*p.c114.natAbs + 1*p.c123.natAbs + 1*p.c132.natAbs + 1*p.c141.natAbs + 1*p.c150.natAbs + 2*p.c204.natAbs + 2*p.c213.natAbs + 2*p.c222.natAbs + 2*p.c231.natAbs + 2*p.c240.natAbs + 3*p.c303.natAbs + 3*p.c312.natAbs + 3*p.c321.natAbs + 3*p.c330.natAbs + 4*p.c402.natAbs + 4*p.c411.natAbs + 4*p.c420.natAbs + 5*p.c501.natAbs + 5*p.c510.natAbs + 6*p.c600.natAbs
def score1 (p : Sextic) : Nat := 1*p.c015.natAbs + 2*p.c024.natAbs + 3*p.c033.natAbs + 4*p.c042.natAbs + 5*p.c051.natAbs + 6*p.c060.natAbs + 1*p.c114.natAbs + 2*p.c123.natAbs + 3*p.c132.natAbs + 4*p.c141.natAbs + 5*p.c150.natAbs + 1*p.c213.natAbs + 2*p.c222.natAbs + 3*p.c231.natAbs + 4*p.c240.natAbs + 1*p.c312.natAbs + 2*p.c321.natAbs + 3*p.c330.natAbs + 1*p.c411.natAbs + 2*p.c420.natAbs + 1*p.c510.natAbs
def choose (p : Sextic) : Bool := decide (score1 p > score0 p)
def check : Nat → Sextic → Bool
  | 0, p => good p
  | n+1, p => if good p then true else if choose p then check n (split1M p) && check n (split1P p) else check n (split0M p) && check n (split0P p)

theorem checkSound (n : Nat) (p : Sextic) (h : check n p = true) : BoxPositive p := by
  induction n generalizing p with
  | zero => exact goodSound p h
  | succ n ih =>
    by_cases g : good p = true
    · exact goodSound p g
    · by_cases s : choose p = true
      · have hh : check n (split1M p) = true ∧ check n (split1P p) = true := by simpa [check,g,s,Bool.and_eq_true] using h
        exact split1Sound p (ih _ hh.1) (ih _ hh.2)
      · have hh : check n (split0M p) = true ∧ check n (split0P p) = true := by simpa [check,g,s,Bool.and_eq_true] using h
        exact split0Sound p (ih _ hh.1) (ih _ hh.2)


#print axioms checkSound
end A82
