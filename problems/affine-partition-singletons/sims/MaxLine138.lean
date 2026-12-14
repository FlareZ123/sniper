import Std

/-! Numerical parts of the maximal-line theorem. Geometry, polynomial
interpolation and the exact row catalog are in the manuscript and C++ replay. -/

theorem unit_slice_split (a b c : Nat) (hn : a+b ≤ 11) (hb : b ≤ 2)
    (hcost : 8*a+36*b = 136+17*c) : a=8 ∧ b=2 ∧ c=0 := by
  have hc : c=0 := by omega
  subst c
  have cases : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases cases with h|h|h <;> subst b <;> omega

theorem light_count (l : Nat) (hl : l ≤ 5) : 5 ≤ 15-2*l := by omega

theorem extra_uniform_root_bound (l t u j : Nat)
    (hl : l ≤ 5) (ht : t+l=15) (hu : u+2*l=15) (hj : l ≤ j) (hj' : j<t) :
    t-1-j < u := by omega

theorem interp_square_bound (t a : Nat) (ht : t ≤ 15) (ha : a+9=t) :
    2*a+2<t := by omega

theorem interp_induction_bound (a k h : Nat) (ha : a≤6)
    (hk : 2≤k) (hk' : k≤6) (hh : k*h≤a) : h+k+1<9 := by
  have cases : k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 := by omega
  rcases cases with h1|h1|h1|h1|h1 <;> subst k <;> omega

theorem interp_denominator_const (a h : Nat) (ha : a≤6) (hh : 7*h≤a) : h=0 := by omega

theorem interp_numerator_linear (a g : Nat) (ha : a≤6) (hg : 7*g≤a+7) : g≤1 := by omega

theorem heavy_origin_weight (c n : Nat) (hc : c≤2) (hm : c+8*n=34) : c=2 ∧ n=4 := by omega

theorem heavy_ray_weight (n : Nat) (hc : 2+8*n≤15) : n≤1 := by omega

theorem ray_congruence (a n : Nat) (ha : a≤2) (hn : n≤15)
    (hm : (a+8*n)%17=0) : n=2*a := by omega

theorem common_ray_impossible (l a n : Nat) (hl : l≤5) (ha : a≤2)
    (hn : n≤15) (hactive : 15-2*l≤n) (hm : (a+8*n)%17=0) : False := by
  have h := ray_congruence a n ha hn hm
  omega

-- Normalized size-seven intersection check. The analytic projective
-- transitivity argument in the manuscript transports this to every mask.
def dirs : List (Nat × Nat) := (List.range 17).map (fun i => (1,i)) ++ [(0,1)]
def det (v w : Nat × Nat) : Nat := (v.1*w.2+17*17-v.2*w.1)%17
def pow8 (a : Nat) : Nat := a^8%17
def uMask (v w : Nat × Nat) (sign : Nat) : Nat :=
  ((List.range 18).filter (fun k =>
    let x := dirs[k]!
    (sign*pow8 (det x v)*pow8 (det x w))%17 == 16)).foldl (fun s i => s+2^i) 0
def masks : List Nat := (List.range 18).flatMap (fun i =>
  ((List.range 18).filter (fun j => i<j)).flatMap (fun j =>
    [uMask dirs[i]! dirs[j]! 1,uMask dirs[i]! dirs[j]! 16]))
def sevenMasks : List Nat := masks.flatMap (fun m =>
  ((List.range 18).filter (fun i => (m / 2^i)%2 == 1)).map (fun i => m-2^i))
def interSize (m n : Nat) : Nat :=
  ((List.range 18).filter (fun i => (m / 2^i)%2 == 1 && (n / 2^i)%2 == 1)).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mask_census : masks.length=306 ∧ sevenMasks.length=2448 ∧
    (masks.filter (fun m => 7 ≤ interSize masks[0]! m)).length=1 := by decide

#print axioms unit_slice_split
#print axioms light_count
#print axioms extra_uniform_root_bound
#print axioms interp_square_bound
#print axioms interp_induction_bound
#print axioms interp_denominator_const
#print axioms interp_numerator_linear
#print axioms heavy_origin_weight
#print axioms heavy_ray_weight
#print axioms ray_congruence
#print axioms common_ray_impossible
#print axioms mask_census
