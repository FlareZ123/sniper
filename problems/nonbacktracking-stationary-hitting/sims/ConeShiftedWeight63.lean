import Std.Tactic

namespace ConeShiftedWeight63

-- Integer algebra and exact radial arithmetic only. The companion notes
-- prove the real matrix, weighted-cover, asymptotic and graph implications.

theorem shift_degree_identity (f B s0 : Int) :
    s0 + f*((f-1)*B-s0) = (f-1)*(f*B-s0) := by grind

theorem shift_gap_cancellation (f B s0 : Int) :
    (B+((f-1)*B-s0))*((f-1)*B) =
      B*(s0+f*((f-1)*B-s0)) := by grind

def poly : List Nat → Int → Int
  | [], _ => 0
  | c :: cs, x => (c : Int) + x * poly cs x

theorem poly_nonnegative (cs : List Nat) (x : Int) (hx : 0 ≤ x) :
    0 ≤ poly cs x := by
  induction cs with
  | nil => simp [poly]
  | cons c cs ih =>
    have hc : (0 : Int) ≤ (c : Int) := by omega
    have hm := Int.mul_nonneg hx ih
    simp only [poly]
    omega

def bipoly : List (List Nat) → Int → Int → Int
  | [], _, _ => 0
  | row :: rows, u, v => poly row v + u * bipoly rows u v

theorem bipoly_nonnegative (rows : List (List Nat)) (u v : Int)
    (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ bipoly rows u v := by
  induction rows with
  | nil => simp [bipoly]
  | cons row rows ih =>
    have hr := poly_nonnegative row v hv
    have hm := Int.mul_nonneg hu ih
    simp only [bipoly]
    omega

theorem bipoly_constant_lower (c : Nat) (row : List Nat)
    (rows : List (List Nat)) (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    (c : Int) ≤ bipoly ((c :: row) :: rows) u v := by
  have hr := Int.mul_nonneg hv (poly_nonnegative row v hv)
  have hs := Int.mul_nonneg hu (bipoly_nonnegative rows u v hu hv)
  simp only [bipoly, poly]
  omega

def ratioP (u v : Int) : Int := bipoly
  [[36720,155790,145935,15930],
   [337680,1195830,1068975,139140],
   [646800,2179650,1881825,203850],
   [310000,996250,770625]] u v

def ratioNumerator (u v : Int) : Int :=
  let kn := 9+25*u
  let kd := 15*(1+u)
  let bn := 2+3*v
  let bd := 4*(1+v)
  kd*kn*bn*(kd*bd+2*kn*bn)*(bd-bn)

def ratioDenominator (u v : Int) : Int :=
  let kn := 9+25*u
  let kd := 15*(1+u)
  let bn := 2+3*v
  let bd := 4*(1+v)
  bd*(kn+kd)*(kd*bd+kn*bn)*(kd*bd+(kn-kd)*bn)

theorem ratio_cleared_identity (u v : Int) :
    288*ratioNumerator u v - 35*ratioDenominator u v =
      64*ratioP u v := by
  simp only [ratioNumerator, ratioDenominator, ratioP, bipoly, poly]
  grind

theorem ratio_polynomial_positive (u v : Int)
    (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < ratioP u v := by
  have h := bipoly_constant_lower 36720 [155790,145935,15930]
    [[337680,1195830,1068975,139140],
     [646800,2179650,1881825,203850],
     [310000,996250,770625]] u v hu hv
  change 36720 ≤ ratioP u v at h
  omega

theorem ratio_cleared_positive (u v : Int)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    35*ratioDenominator u v < 288*ratioNumerator u v := by
  have h := ratio_polynomial_positive u v hu hv
  have he := ratio_cleared_identity u v
  omega

theorem ratio_rational_margin :
    (35 : Int)*247 > 15*576 ∧
    (15 : Int)*247 > 15*208 ∧
    (348 : Int)*(348 : Int) < 2*247*247 := by decide

theorem balanced_rational_margin :
    (15 : Int)*15 > 224 ∧ (7 : Int)*7 < 2*5*5 := by decide

def halfCoverData : List (Nat × Nat) :=
  [(1,10000),(3,9175),(6,7628),(12,5913),(24,4329),(48,3008),
   (96,1983),(192,1236),(384,720),(768,384),(1536,180),
   (3072,68),(6144,16)]

theorem half_cover_norm_and_mass :
    (halfCoverData.map (fun p => p.1*p.2*p.2)).sum = 3053969239 ∧
    (halfCoverData.map (fun p => p.1*p.2)).sum = 1985281 := by decide

theorem half_cover_adjacency :
    2*((3:Nat)*10000*9175+6*9175*7628+12*7628*5913
      +24*5913*4329+48*4329*3008+96*3008*1983
      +192*1983*1236+384*1236*720+768*720*384
      +1536*384*180+3072*180*68+6144*68*16) = 8447071968 := by decide

theorem half_cover_energy :
    (3:Nat)*3053969239-8447071968=714835749 ∧
    (3053969239:Nat)-4*714835749=194626243 := by decide

theorem half_cover_cutoff_identity :
    (1985281:Nat)*1985281=3941340648961 := by decide

theorem half_cover_cutoff (z : Int) (hz : 5062 ≤ z) :
    3941340648961 < 194626243*(4*z+4) := by omega

theorem half_cover_cross_multiplication (X N S E : Int)
    (h : S*S < X*(N-4*E)) :
    12*E*X < 3*(N*X-S*S) := by grind

#print axioms shift_degree_identity
#print axioms shift_gap_cancellation
#print axioms poly_nonnegative
#print axioms bipoly_nonnegative
#print axioms bipoly_constant_lower
#print axioms ratio_cleared_identity
#print axioms ratio_polynomial_positive
#print axioms ratio_cleared_positive
#print axioms ratio_rational_margin
#print axioms balanced_rational_margin
#print axioms half_cover_norm_and_mass
#print axioms half_cover_adjacency
#print axioms half_cover_energy
#print axioms half_cover_cutoff_identity
#print axioms half_cover_cutoff
#print axioms half_cover_cross_multiplication

end ConeShiftedWeight63
