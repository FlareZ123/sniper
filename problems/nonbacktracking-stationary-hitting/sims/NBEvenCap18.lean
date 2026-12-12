import Std

/-! Agent 3: rational certificates for the d=18 low-local-degree dual.
    Graph, tree-cut and series-class arguments are analytic. -/
namespace NBEvenCap18

def d : Rat := 18
def ell : Rat := 17/16
def A (k : Rat) : Rat :=
  let a := 19-k
  a*(a-1)/(18*k*19*(1+18*ell)) + a/((a+1)*(1+(k-1)*ell)) +
    k*(k-2)/(18*(a+1)*20*(1+19*ell))
def c : Rat := (2/3-1/18+A 16)/20
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-19*c) ((r:Rat)*(A 2-19*c))
def h (b : Nat) : Rat := 1/18+c-M (9-b/2)
def a0 : Rat := 47/34
def alpha : Rat := 7/16
def sigma : Rat := 536/1377
def gamma : Rat := 13/34
def rootMax : Rat := 36851711037161/32058185939325
def C (b : Nat) : Rat := (a0-3/2)*(b:Rat)/2+3-a0
def s (b : Nat) : Rat := 3*h b-C b
def beta (b : Nat) : Rat := 1/2-2/(b:Rat)
def K0 : Rat := 3-a0-3*rootMax
def K1 : Rat := K0+alpha+sigma
def lam : Rat := (s 4+beta 4-s 16-beta 16)/6
def ds : List Nat := [4,6,8,10,12,14,16]
def dsLow : List Nat := [4,6,8,10,12,14]
def dsMid : List Nat := [6,8,10,12,14]

theorem c_exact : c=4190883139/126462271950 := by decide +kernel
theorem h_two : h 2=2/3 := by decide +kernel
theorem roots : ([1,2,3,4,5,6,7,8] : List Nat).all (fun r => decide (h (2*r)-M r ≤ rootMax)) = true := by decide +kernel
theorem m_one : M 1 ≤ c := by decide +kernel
theorem cycle_margin : -17/75 ≤ M 1 := by decide +kernel
theorem superadditive : ([1,2,3,4,5,6,7,8] : List Nat).all (fun i =>
  ([1,2,3,4,5,6,7,8] : List Nat).all (fun j => decide (i+j≥9 ∨ M i+M j≤M (i+j)))) = true := by decide +kernel

theorem positive_s : 0 < s 16 := by decide +kernel
theorem positive_lambda : 0 < lam ∧ lam ≤ gamma := by decide +kernel
theorem leaf_reserve : ds.all (fun b => decide (s b≥s 16 ∧ s b+beta b≥s 16+3/8)) = true := by decide +kernel
theorem degree_deficit : ds.all (fun b => decide (s b≥s 16+lam*(8-(b:Rat)/2) ∧
  s b+beta b≥s 16+3/8+lam*(8-(b:Rat)/2))) = true := by decide +kernel
theorem small_cost : ds.all (fun b => decide (s b+gamma*(b:Rat)/2 ≥ s 4+2*gamma)) = true := by decide +kernel
theorem low_cost : dsLow.all (fun b => decide (s b≥s 14 ∧ s b≥s 16+6*lam ∧
  s b+beta b≥s 16+3/8+6*lam)) = true := by decide +kernel
theorem mid_cost : dsMid.all (fun b => decide (s b≥s 16+8/25 ∧ s b+beta b≥s 16+3/8+8/25)) = true := by decide +kernel

theorem internal_core : 0 < 2*s 16+sigma-alpha := by decide +kernel
theorem leaf_large : 0 < 5*s 16+3/4-alpha+K1/2 := by decide +kernel
theorem leaf_small : ([2,3,4] : List Nat).all (fun t => decide (0 < (t:Rat)*(s 4+2*gamma)-gamma*(1+(t:Rat)*((t:Rat)-1)/2)-alpha+K1/2)) = true := by decide +kernel
theorem k1_negative : K1 < 0 := by decide +kernel
theorem nonsplit_small : ([2,3,4] : List Nat).all (fun t => decide (0 < (t:Rat)*(s 4+2*gamma)-gamma*(t:Rat)*((t:Rat)-1)/2+K0)) = true := by decide +kernel
theorem nonsplit_endpoints : 0 < 5*s 16+3/4+30*lam+K0 ∧ 0 < 15*s 16+3/4+15*lam+K0 := by decide +kernel
theorem nonsplit_large : 0 < 24*s 16+3/4+K0 := by decide +kernel
theorem nonsplit_nonunit : 0 < 16*s 16+3/4+gamma+K0 := by decide +kernel
theorem nonsplit_simple_16 : 0 < 16*s 14+K0 := by decide +kernel
theorem nonsplit_two_low : 0 < 17*s 16+3/4+12*lam+K0 := by decide +kernel
theorem nonsplit_one_mid : 0 < 17*s 16+3/4+8/25+K0 := by decide +kernel
theorem nonsplit_high_cut : 0 < 17*s 16+15*3/8+K0 := by decide +kernel

theorem unit_chord (x : Rat) (hx : 0 ≤ x) (hmax : x ≤ 15/17) :
  x^2-(1-x)/2 ≤ a0*x-1/2 := by
  have hn := Rat.mul_nonneg hx (show 0 ≤ 15/17-x by grind)
  unfold a0
  grind

theorem nonunit_chord_aux (l x z : Rat) (hl : 2 ≤ l) (hx : 0 ≤ x) (hmax : x ≤ 1) (hz : z*l=x*x) : z-l*(1-x)/2 ≤ 3*x/2-1 := by
  have hp : 0 < l := by grind
  have h1 := Rat.mul_nonneg hx (show 0 ≤ 1-x by grind)
  have h2 := Rat.mul_nonneg hx (show 0 ≤ l-2 by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ l-2 by grind) (show 0 ≤ 1-x by grind)
  have h4 : l*z ≤ l*(x/2) := by grind
  have h5 := Rat.le_of_mul_le_mul_left h4 hp
  grind

theorem nonunit_chord (x f : Rat) (_hx : 0 ≤ x) (hmax : x ≤ 1) (hf : f ≤ 3*x/2-1) : gamma ≤ a0*x-1/2-f := by
  unfold gamma a0
  grind

-- A concave interpolation: h(t) = (t-5)(15-t) times a positive constant
-- is the exact excess over the chord for the 5..15 size range.
theorem middle_chord (t : Rat) (ht : 5 ≤ t) (ht' : t ≤ 15) :
    t*s 16+3/4+lam*t*(17-t)/2+K0 ≥
      (15-t)/10*(5*s 16+3/4+30*lam+K0)+(t-5)/10*(15*s 16+3/4+15*lam+K0) := by
  have lp : 0 ≤ lam := by have p := positive_lambda; grind
  have hp := Rat.mul_nonneg (show 0 ≤ t-5 by grind) (show 0 ≤ 15-t by grind)
  have hq := Rat.mul_nonneg lp hp
  grind

-- Upper-bound a convex quadratic by its endpoint values.
theorem convex_quadratic (B L u z k : Rat) (hL : 0 ≤ L) (hu0 : 0 ≤ u) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (h0 : 0 ≤ k) (h1 : B*u+L*u^2 ≤ k) : B*(z*u)+L*(z*u)^2 ≤ k := by
  have hzz := Rat.mul_nonneg hz (show 0 ≤ 1-z by grind)
  have hu := Rat.mul_nonneg (Rat.mul_nonneg hu0 hu0) hzz
  have hl := Rat.mul_nonneg hL hu
  have hk := Rat.mul_nonneg (show 0 ≤ 1-z by grind) h0
  have hz' := Rat.mul_nonneg hz (show 0 ≤ k-(B*u+L*u^2) by grind)
  grind

-- Monotonicity comparison for L/(L+ra)^2, clearing denominators.
theorem class_length (L r : Rat) (hr : 0 ≤ r) (hL : r ≤ L) :
    0 ≤ (L+r/8)^2-L*r*(9/8)^2 := by
  have hh := Rat.mul_nonneg (show 0 ≤ L-r by grind) (show 0 ≤ L-r/64 by grind)
  grind

theorem class_sigma (r z : Rat) (hr : 2 ≤ r) (hz : r*z=64/81) :
  alpha*r-a0/(9/8)+z+1/144 ≤ alpha*(r-1)-sigma := by
  have hp : 0 < r := by grind
  have hq : r*z ≤ r*(32/81) := by grind
  have hq' := Rat.le_of_mul_le_mul_left hq hp
  unfold alpha a0 sigma
  grind

theorem class_infty (r L : Rat) (hr : 2 ≤ r) (hL : r ≤ L) :
  r/2-L/2-(r-1)/8 ≤ alpha*(r-1)-sigma := by unfold alpha sigma; grind

#print axioms c_exact
#print axioms h_two
#print axioms roots
#print axioms m_one
#print axioms cycle_margin
#print axioms superadditive
#print axioms positive_s
#print axioms positive_lambda
#print axioms leaf_reserve
#print axioms degree_deficit
#print axioms small_cost
#print axioms low_cost
#print axioms mid_cost
#print axioms internal_core
#print axioms leaf_large
#print axioms leaf_small
#print axioms k1_negative
#print axioms nonsplit_small
#print axioms nonsplit_endpoints
#print axioms nonsplit_large
#print axioms nonsplit_nonunit
#print axioms nonsplit_simple_16
#print axioms nonsplit_two_low
#print axioms nonsplit_one_mid
#print axioms nonsplit_high_cut
#print axioms unit_chord
#print axioms nonunit_chord_aux
#print axioms nonunit_chord
#print axioms middle_chord
#print axioms convex_quadratic
#print axioms class_length
#print axioms class_sigma
#print axioms class_infty
end NBEvenCap18
