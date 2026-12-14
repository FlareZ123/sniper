import Lean
set_option maxHeartbeats 1500000

-- The contact partner graph has a fixed forbidden K_(s,s).
-- Set mu=1/s <= 1/100 and theta=mu/1000; keep A64 eta fixed.
theorem retuned_contact_exponents (mu theta : Rat)
    (hm : 0 < mu) (hmu : mu <= 1/100) (ht : theta=mu/1000) :
  let e : Rat := 27/11
  let h : Rat := 3/11+theta
  let r : Rat := 5/11+theta
  let t : Rat := 2/11+theta/2
  let a : Rat := 1-3*h
  let l := (2-mu)*a
  0 < theta /\ theta <= 1/1000 /\
  1/6 <= a /\
  2*a-1/200 < l /\ a+1/200 < l /\
  (3+5*h+(6/13)*r+(12/13)*l)/2 <= e-theta/4 /\
  (3+5*h+(2/3)*(r+l))/2 <= e-theta/4 /\
  (3+5*h+r)/2 <= e-theta/4 /\
  6-(39/5)*r <= e-theta/4 /\
  5/2+(t-h)/2 = e-theta/4 := by
  have hpos : 0 < theta := by grind
  have hs : theta <= 1/1000 := by grind
  have ha : 1/6 <= (1-3*(3/11+theta) : Rat) := by grind
  
  have hmul := Rat.mul_le_mul_of_nonneg_right ha (Rat.le_of_lt hm)
  have hau : (1-3*(3/11+theta) : Rat) <= 1/5 := by grind
  have hmul2 := Rat.mul_le_mul_of_nonneg_right hau (Rat.le_of_lt hm)
  grind

-- Bounds for the noncontact terms that do not share the partner count.
-- These cover the A64 rich-circle, opposite-ray, and linear contributions,
-- and the A116 global source-sphere mass deletions.
theorem retuned_old_terms (theta : Rat) (_ht : 0 <= theta) (hs : theta<=1/1000) :
  let e : Rat := 27/11
  let h : Rat := 3/11+theta
  let r : Rat := 5/11+theta
  let lam : Rat := 1/200
  let b : Rat := 6/11+6*theta
  1+5*h < e-theta/4 /\
  3*lam+12/11+(1-h)*(9/11)+6*h*(5/11) < e-theta/4 /\
  3*lam+4/3+(1-h)*(2/3)+2*h < e-theta/4 /\
  3*lam+2 < e-theta/4 /\
  3*lam+1+5*h < e-theta/4 /\
  (1+5*h+2+r)/2 < e-theta/4 /\
  (1+5*h+15/7+b/4+r/2)/2 < e-theta/4 /\
  4281/1760 < e-theta/4 /\
  3377/1400 < e-theta/4 := by grind

#print axioms retuned_contact_exponents
#print axioms retuned_old_terms
