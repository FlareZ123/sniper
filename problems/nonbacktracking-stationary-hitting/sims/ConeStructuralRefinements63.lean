import Std.Tactic

namespace ConeStructuralRefinements63

-- Integer polynomial and finite-cover arithmetic only. The manuscripts
-- supply the graph, Schur, private-neighbor, and valuation implications.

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

def privateP0 (u v : Int) : Int := bipoly
  [[24,29,25,9,1], [49,59,33,5], [26,31,9], [7,7], [2]] u v

def privateP1 (u v : Int) : Int := bipoly
  [[36,70,56,18,2], [66,118,66,10], [38,62,18], [14,14], [4]] u v

def privateP2 (u v : Int) : Int := bipoly
  [[8,36,30,9,1], [12,56,33,5], [10,31,9], [7,7], [2]] u v

def privateQ (x F B : Int) : Int :=
  x*x*B*(B*B*(B+F)-8*F*F)
    + 2*x*(4*F*F-2*B*B+7*F*B) + 2*F-B*(B+F)

theorem private_shift_identity (t u v : Int) :
    privateQ (1+t) (1+u) (2+u+v) =
      privateP0 u v + t*privateP1 u v + t*t*privateP2 u v := by
  simp only [privateQ, privateP0, privateP1, privateP2, bipoly, poly]
  grind

theorem private_shift_positive (t u v : Int)
    (ht : 0 ≤ t) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 < privateQ (1+t) (1+u) (2+u+v) := by
  have h0 : 24 ≤ privateP0 u v :=
    bipoly_constant_lower 24 [29,25,9,1]
      [[49,59,33,5], [26,31,9], [7,7], [2]] u v hu hv
  have h1 : 0 ≤ privateP1 u v :=
    bipoly_nonnegative _ u v hu hv
  have h2 : 0 ≤ privateP2 u v :=
    bipoly_nonnegative _ u v hu hv
  have htp := Int.mul_nonneg ht h1
  have htt := Int.mul_nonneg ht ht
  have httq := Int.mul_nonneg htt h2
  rw [private_shift_identity]
  omega

theorem private_cleared_identity (x F B : Int) :
    (x*B)*((x*B)*(x*B)-1)*(x*B+x*F)
      + 2*x*(-4*(x*F)*(x*F)*(x*B)+4*(x*F)*(x*F)
        -2*(x*B)*(x*B)+7*(x*F)*(x*B)+x*F)
      = x*x*privateQ x F B := by
  simp only [privateQ]
  grind

theorem positive_divisor_bound (j c : Int)
    (hj : 0 < j) (hc : 0 < c) (hd : j ∣ c) : j ≤ c := by
  rcases hd with ⟨k, hk⟩
  have hkn : 1 ≤ k := by
    by_cases hn : 1 ≤ k
    · exact hn
    · have hneg : 0 ≤ -k := by omega
      have hm := Int.mul_nonneg (show 0 ≤ j by omega) hneg
      grind
  have hm := Int.mul_nonneg (show 0 ≤ j by omega)
    (show 0 ≤ k-1 by omega)
  grind

theorem private_ray_contradiction (A B h n cap : Int)
    (hA : 0 < A) (hB : 0 < B) (hn : h ≤ n)
    (hgap : cap < A*B*h-A-B)
    (hc : 0 < cap) (hj : 0 < A*B*n-A-B)
    (hd : (A*B*n-A-B) ∣ cap) : False := by
  have hab := Int.mul_nonneg (show 0 ≤ A by omega) (show 0 ≤ B by omega)
  have hm := Int.mul_nonneg hab (show 0 ≤ n-h by omega)
  have hb := positive_divisor_bound (A*B*n-A-B) cap hj hc hd
  grind

def coverData : List (Nat × Nat) :=
  [(1,1000),(3,906),(6,731),(12,541),(24,371),(48,236),
   (96,137),(192,71),(384,31),(768,10),(1536,1)]

theorem cover_norm_and_mass :
    (coverData.map (fun p => p.1*p.2*p.2)).sum = 19374694 ∧
    (coverData.map (fun p => p.1*p.2)).sum = 82732 := by decide

theorem cover_adjacency :
    2*((3:Nat)*1000*906+6*906*731+12*731*541+24*541*371
      +48*371*236+96*236*137+192*137*71+384*71*31
      +768*31*10+1536*10*1) = 53054400 := by decide

theorem cover_energy : (3:Nat)*19374694-53054400=5069682 := by decide

theorem cover_cutoff_identity :
    (81:Nat)*82732*82732*2774801 =
      10266875736*(81*19374694-280*5069682) := by decide

theorem cover_cutoff (z : Int) (hz : 74 ≤ z) :
    10266875736 < 2774801*(50*z+4) := by omega

theorem inherited_prefix (z : Int) (hz : z ≤ 73) :
    42*z+3 ≤ 3069 := by omega

theorem exceptional_profile_missed (z : Int) : 50*z+4 ≠ 248 := by omega

theorem effective_cover_cross_multiplication (X N S E : Int)
    (h : 81*S*S < X*(81*N-280*E)) :
    280*E*X < 81*(N*X-S*S) := by grind

def unitDenominator (b ell : Int) : Int :=
  2*b*(b+1)*ell*ell-(5*b+3)*ell+2

theorem unit_ray_three_identity (t : Int) :
    unitDenominator 3 (t+2)-16*(t+3) =
      bipoly [[14,62,24]] 0 t := by
  simp only [unitDenominator, bipoly, poly]
  grind

theorem unit_ray_three_positive (t : Int) (ht : 0 ≤ t) :
    16*(t+3) < unitDenominator 3 (t+2) := by
  have h := bipoly_constant_lower 14 [62,24] [] 0 t (by omega) ht
  have he := unit_ray_three_identity t
  omega

theorem unit_ray_large_identity (t v : Int) :
    unitDenominator (v+4) (t+2)-32*(t+3) =
      bipoly [[20,62,8], [105,67,8], [40,18,2]] t v := by
  simp only [unitDenominator, bipoly, poly]
  grind

theorem unit_ray_large_positive (t v : Int) (ht : 0 ≤ t) (hv : 0 ≤ v) :
    32*(t+3) < unitDenominator (v+4) (t+2) := by
  have h := bipoly_constant_lower 20 [62,8] [[105,67,8],[40,18,2]] t v ht hv
  have he := unit_ray_large_identity t v
  omega

#print axioms poly_nonnegative
#print axioms bipoly_nonnegative
#print axioms bipoly_constant_lower
#print axioms private_shift_identity
#print axioms private_shift_positive
#print axioms private_cleared_identity
#print axioms positive_divisor_bound
#print axioms private_ray_contradiction
#print axioms cover_norm_and_mass
#print axioms cover_adjacency
#print axioms cover_energy
#print axioms cover_cutoff_identity
#print axioms cover_cutoff
#print axioms inherited_prefix
#print axioms exceptional_profile_missed
#print axioms effective_cover_cross_multiplication
#print axioms unit_ray_three_identity
#print axioms unit_ray_three_positive
#print axioms unit_ray_large_identity
#print axioms unit_ray_large_positive

end ConeStructuralRefinements63
