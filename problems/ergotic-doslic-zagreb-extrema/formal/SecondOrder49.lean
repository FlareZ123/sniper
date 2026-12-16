import Std
namespace SecondOrder49

-- The literal a=1 cross-edge correction after low-attachment penalty.
def phi1 (h l : Rat) : Rat :=
  if h+l <= 1/3 then h-(h+l)*(h+l)
  else h+(l-h)*(h+l)-(2/3)*l

theorem one_power_envelope (h l : Rat) (hh : 0<=h) (hl : 0<=l)
    (hl' : l<=2/3) : phi1 h l <= h*(1-h) := by
  unfold phi1
  split
  · have hsq : 0 <= l*(2*h+l) := Rat.mul_nonneg hl (by grind)
    grind
  · have hsq : 0 <= l*(2/3-l) := Rat.mul_nonneg hl (by grind)
    grind

theorem square_nonneg (z : Rat) : 0 <= z*z := by
  by_cases hz : 0 <= z
  · exact Rat.mul_nonneg hz hz
  · have hn : 0 <= -z := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem middle_bound (h : Rat) (_h0 : 0<=h) (h1 : h<=1/3) :
    h*(1-h)<=2/9 := by
  have hh : 0 <= (1/3-h)*(2/3-h) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem end_pair_bound (h t : Rat) (_h0 : 0<=h) (_t0 : 0<=t)
    (hs : h+t<=1/3) : h*(1-h)+t*(1-t)<=5/18 := by
  have hh : 0 <= (h-t)*(h-t) := square_nonneg _
  have hs' : 0 <= (1/3-(h+t))*(5/3-(h+t)) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem four_slot_bound (h0 h1 h2 h3 l0 l1 l2 l3 : Rat)
    (hh0 : 0<=h0) (hh1 : 0<=h1) (hh2 : 0<=h2) (hh3 : 0<=h3)
    (hm1 : h1<=1/3) (hm2 : h2<=1/3) (he : h0+h3<=1/3)
    (hl0 : 0<=l0) (hl1 : 0<=l1) (hl2 : 0<=l2) (hl3 : 0<=l3)
    (hl0' : l0<=2/3) (hl1' : l1<=2/3) (hl2' : l2<=2/3) (hl3' : l3<=2/3) :
    phi1 h0 l0 + phi1 h1 l1 + phi1 h2 l2 + phi1 h3 l3 <= 13/18 := by
  have e0 := one_power_envelope h0 l0 hh0 hl0 hl0'
  have e1 := one_power_envelope h1 l1 hh1 hl1 hl1'
  have e2 := one_power_envelope h2 l2 hh2 hl2 hl2'
  have e3 := one_power_envelope h3 l3 hh3 hl3 hl3'
  have b1 := middle_bound h1 hh1 hm1
  have b2 := middle_bound h2 hh2 hm2
  have be := end_pair_bound h0 h3 hh0 hh3 he
  grind

theorem four_slot_attainment :
    phi1 (1/6) 0 + phi1 (1/3) 0 + phi1 (1/3) 0 + phi1 (1/6) 0 = 13/18 := by grind [phi1]

theorem leading_cubic_identity (x : Rat) :
    4/27-x*(1-x)*(1-x)=(x-1/3)*(x-1/3)*(4/3-x) := by grind

theorem leading_cubic_bound (x : Rat) (hx : x<=1) : x*(1-x)*(1-x)<=4/27 := by
  have h := Rat.mul_nonneg (square_nonneg (x-1/3)) (show 0<=4/3-x by grind)
  have he := leading_cubic_identity x
  grind

theorem coefficient_one : (2*(1/3)*(2/3) : Rat)+13/18=7/6 := by grind

-- Algebra for a=2; no nonexistent rational root is assumed. The analytic
-- root relation and the real optimization are established in the manuscript.
def gain2 (x h : Rat) : Rat :=
  let y := 1-x
  (y-h)*(y+h)*(y+h)+h*h*h-3*x*x*y

theorem gain2_factor (x h : Rat) :
    gain2 x h - gain2 x x = (1-x)*(x-h)*(h-(1-2*x)) := by
  unfold gain2
  grind

theorem discriminant2_identity (x : Rat) :
    2*(1+2*x)*x*(1-5*x/2)-(1-x)*(1-2*x)*(1-2*x) =
      (59*x-23)/8-(3*x/2+15/8)*(4*x*x+x-1) := by grind

theorem quadratic_upper (A B C u : Rat) (hA : 0<A) (hD : B*B+4*A*C<=0) :
    -A*u*u+B*u+C<=0 := by
  have hs := square_nonneg (2*A*u-B)
  have he : 4*A*(-A*u*u+B*u+C) = (B*B+4*A*C)-(2*A*u-B)*(2*A*u-B) := by grind
  have hp : 4*A*(-A*u*u+B*u+C)<=0 := by grind
  by_cases hn : -A*u*u+B*u+C <= 0
  · exact hn
  · have hpos : 0 < -A*u*u+B*u+C := by grind
    have hm := Rat.mul_pos (show 0<4*A by grind) hpos
    grind

-- Two exact, unbounded combinatorial lower-construction formulas for a=1.
-- The graph interpretation (four geodesic slots or two-tail missing edge)
-- is proved separately in prose; these are their exact polynomial scores.
def twoTail (r k : Nat) : Nat := k*(r+3-k)*(r+2-k)+2*(r+1)
def splitTriple (r k s : Nat) : Nat :=
  k*(r-k)*(r+2-k)+s*(r-s)+(k-s)*(r-(k-s))+
  2*k*(r-k)+2*(k+1)

theorem counterexample_r60 : splitTriple 60 21 10 = 36300 ∧
    (List.range 32).all (fun k => twoTail 60 k <= 36284) = true ∧ twoTail 60 21=36284 := by decide

#print axioms one_power_envelope
#print axioms middle_bound
#print axioms end_pair_bound
#print axioms four_slot_bound
#print axioms four_slot_attainment
#print axioms leading_cubic_identity
#print axioms leading_cubic_bound
#print axioms coefficient_one
#print axioms gain2_factor
#print axioms discriminant2_identity
#print axioms quadratic_upper
#print axioms counterexample_r60
end SecondOrder49
