import Lean
namespace OgleDisk132

-- All declarations below are ordered-field algebra over exact rationals.
-- The same polynomial inequalities hold over the reals.
theorem sq_nonneg (a : Rat) : 0 ≤ a*a := by
  rcases Rat.nonneg_total a with h|h
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ (-a)*(-a) := Rat.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ -a by grind)
    grind

theorem negative_product_bound (v w : Rat) : 4*(-(v*w)) ≤ (v-w)*(v-w) := by
  have h := sq_nonneg (v+w)
  grind

theorem denominator_bound (h x z : Rat) (hh : h ≤ 1) (hx : 0 ≤ x)
    (hout : x*(2-x) ≤ z) : h*h ≤ (h-x)*(h-x)+z := by
  have hp := Rat.mul_nonneg hx (show 0 ≤ 1-h by grind)
  grind

theorem weighted_cauchy3 (w1 w2 w3 h1 h2 h3 : Rat)
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) (hw3 : 0 ≤ w3) :
    (w1*h1+w2*h2+w3*h3)*(w1*h1+w2*h2+w3*h3) ≤
    (w1+w2+w3)*(w1*h1*h1+w2*h2*h2+w3*h3*h3) := by
  have h12 := Rat.mul_nonneg (Rat.mul_nonneg hw1 hw2) (sq_nonneg (h1-h2))
  have h13 := Rat.mul_nonneg (Rat.mul_nonneg hw1 hw3) (sq_nonneg (h1-h3))
  have h23 := Rat.mul_nonneg (Rat.mul_nonneg hw2 hw3) (sq_nonneg (h2-h3))
  have he : (w1+w2+w3)*(w1*h1*h1+w2*h2*h2+w3*h3*h3) -
      (w1*h1+w2*h2+w3*h3)*(w1*h1+w2*h2+w3*h3) =
      w1*w2*((h1-h2)*(h1-h2))+w1*w3*((h1-h3)*(h1-h3))+w2*w3*((h2-h3)*(h2-h3)) := by grind
  grind

-- The nonnegative weights are n_i / |h_i-lambda|^2, where
-- n_i=(-v_i*w_i)_+/h_i; T,S,Q are their zeroth, first, second moments.
theorem weighted_lower (T S Q z : Rat) (hq : 0 ≤ Q)
    (hs : 1 ≤ S) (hc : S*S ≤ T*Q) (hz : 0 ≤ z) (hb : T*z ≤ 1/4) :
    4*z ≤ Q := by
  have hs2 := Rat.mul_le_mul_of_nonneg_right hs (show 0 ≤ S by grind)
  have h1 : 1 ≤ T*Q := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 hz
  have h3 := Rat.mul_le_mul_of_nonneg_left hb hq
  grind

structure Term where
  h : Rat
  pos : Rat
  neg : Rat
  inv : Rat
  hp : 0 < h
  hl : h ≤ 1
  pp : 0 ≤ pos
  pn : 0 ≤ neg
  pi : 0 ≤ inv

def Term.positiveReal (e : Term) : Rat := e.pos*e.h*e.h*e.inv
def Term.negativeWeight (e : Term) : Rat := e.neg*e.inv
def Term.negativeImag (e : Term) : Rat := e.negativeWeight*e.h
def Term.negativeReal (e : Term) : Rat := e.negativeWeight*e.h*e.h

theorem pos_real_bound (e : Term) (hd : e.h*e.h*e.inv ≤ 1) : e.positiveReal ≤ e.pos := by
  have h := Rat.mul_le_mul_of_nonneg_left hd e.pp
  unfold Term.positiveReal
  grind

theorem neg_weight_bound (e : Term) (z : Rat) (hd : z*e.inv ≤ 1) : e.negativeWeight*z ≤ e.neg := by
  have h := Rat.mul_le_mul_of_nonneg_left hd e.pn
  unfold Term.negativeWeight
  grind

theorem neg_weight_nonneg (e : Term) : 0 ≤ e.negativeWeight :=
  Rat.mul_nonneg e.pn e.pi

theorem neg_real_nonneg (e : Term) : 0 ≤ e.negativeReal := by
  unfold Term.negativeReal
  exact Rat.mul_nonneg (Rat.mul_nonneg (neg_weight_nonneg e) (show 0 ≤ e.h by have := e.hp; grind)) (show 0 ≤ e.h by have := e.hp; grind)

-- Exclude a nonreal secular root outside the convergence disk.  pos/neg
-- are the positive/negative coupling magnitudes divided by h_i.  inv is
-- the reciprocal of the positive denominator.  The imaginary secular
-- equation implies negativeImag sum >= 1; the real equation is explicit.
theorem no_nonreal_outside (e1 e2 e3 : Term) (a x z : Rat)
    (hx : 0 < x) (hxmax : x < 3/2) (hz : 0 < z)
    (hout : x*(2-x) ≤ z)
    (hpos : e1.pos+e2.pos+e3.pos < a)
    (hneg : e1.neg+e2.neg+e3.neg ≤ 1/4)
    (hd1 : e1.h*e1.h*e1.inv ≤ 1) (hd2 : e2.h*e2.h*e2.inv ≤ 1) (hd3 : e3.h*e3.h*e3.inv ≤ 1)
    (hz1 : z*e1.inv ≤ 1) (hz2 : z*e2.inv ≤ 1) (hz3 : z*e3.inv ≤ 1)
    (hI : 1 ≤ e1.negativeImag+e2.negativeImag+e3.negativeImag)
    (hR : 2*x = a-(e1.positiveReal+e2.positiveReal+e3.positiveReal)+
      (e1.negativeReal+e2.negativeReal+e3.negativeReal)) : False := by
  have p1 := pos_real_bound e1 hd1
  have p2 := pos_real_bound e2 hd2
  have p3 := pos_real_bound e3 hd3
  have n1 := neg_weight_bound e1 z hz1
  have n2 := neg_weight_bound e2 z hz2
  have n3 := neg_weight_bound e3 z hz3
  have w1 := neg_weight_nonneg e1
  have w2 := neg_weight_nonneg e2
  have w3 := neg_weight_nonneg e3
  have q1 := neg_real_nonneg e1
  have q2 := neg_real_nonneg e2
  have q3 := neg_real_nonneg e3
  let T := e1.negativeWeight+e2.negativeWeight+e3.negativeWeight
  let S := e1.negativeImag+e2.negativeImag+e3.negativeImag
  let Q := e1.negativeReal+e2.negativeReal+e3.negativeReal
  have hQ : 0 ≤ Q := by dsimp [Q]; grind
  have hS : 1 ≤ S := hI
  have hC : S*S ≤ T*Q := by
    dsimp [S,T,Q,Term.negativeImag,Term.negativeReal]
    exact weighted_cauchy3 _ _ _ _ _ _ w1 w2 w3
  have hB : T*z ≤ 1/4 := by dsimp [T]; grind
  have hl := weighted_lower T S Q z hQ hS hC (show 0 ≤ z by grind) hB
  have hs : Q < 2*x := by dsimp [Q]; grind
  have hstrict : 0 < x*(3-2*x) := Rat.mul_pos hx (show 0 < 3-2*x by grind)
  grind

#print axioms negative_product_bound
#print axioms denominator_bound
#print axioms weighted_cauchy3
#print axioms weighted_lower
#print axioms no_nonreal_outside
end OgleDisk132
