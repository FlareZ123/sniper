import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def convCount (a b : List Nat) (n : Nat) : Nat :=
  (a.flatMap (fun x => b.map (fun y => x+y))).count n

abbrev inverseCheck (a b : List Nat) (n : Nat) : Prop :=
  convCount a b n % 2 = if n=0 then 1 else 0

theorem ap_five_prefix : ∀ n : Fin 7,
    inverseCheck [0,1,5,6] [0,1,2,3,4] n.val := by decide

theorem one_hole_right_prefix : ∀ n : Fin 5,
    inverseCheck [0,1,4] [0,1,2,3,5] n.val := by decide

theorem one_hole_left_prefix : ∀ n : Fin 6,
    inverseCheck [0,2,3,5] [0,2,3,4,5] n.val := by decide

def sumset (a b : List Nat) : List Nat :=
  (a.flatMap (fun x => b.map (fun y => x+y))).eraseDups

theorem one_hole_left_sumset : (sumset [0,2,3,5] [0,2,3,4,5]).length = 10 := by decide

-- After multiplying the dyadic carry inequality by four, all
-- coefficients below the first two positions are bounded by 1/4.
theorem four_carry_mass (mass c0 c1 : Nat) (hc0 : c0 ≤ 5) (hc1 : c1 ≤ 5)
    (h : 32 ≤ mass+3*c0+c1) : 12 ≤ mass := by omega

theorem target_carry_mass (mass c0 : Nat) (hc0 : c0 ≤ 5)
    (h : 12 ≤ mass+c0) : 7 ≤ mass := by omega

theorem top_carry_mass (mass c0 c1 : Nat) (hc0 : c0 ≤ 1) (hc1 : c1 ≤ 5)
    (h : 16 ≤ mass+3*c0+c1) : 8 ≤ mass := by omega

theorem second_reflected_mass (mass c0 : Nat) (hc0 : c0 ≤ 2)
    (h : 8 ≤ mass+c0) : 6 ≤ mass := by omega

theorem third_reflected_mass (mass c0 : Nat) (hc0 : c0 ≤ 3)
    (h : 8 ≤ mass+c0) : 5 ≤ mass := by omega

theorem visible_mass (mass carry : Nat) (hc : 2 ≤ carry)
    (h : 2*carry ≤ mass) : 4 ≤ mass := by omega

theorem outer_arm_budget (L w h : Nat) (hw : 4 ≤ w) (hh : 5 ≤ h)
    (hm : 4*(w-4)+8+6+5+7+12*h+1 ≤ 5*L) : 18 ≤ L := by omega

theorem equality_lane (L w h : Nat) (hw : 4 ≤ w) (hh : 5 ≤ h)
    (hL : L ≤ 18) (hm : 4*(w-4)+8+6+5+7+12*h+1 ≤ 5*L) :
    L = 18 ∧ w = 4 ∧ h = 5 := by omega

#print axioms ap_five_prefix
#print axioms one_hole_right_prefix
#print axioms one_hole_left_prefix
#print axioms one_hole_left_sumset
#print axioms four_carry_mass
#print axioms target_carry_mass
#print axioms top_carry_mass
#print axioms second_reflected_mass
#print axioms third_reflected_mass
#print axioms visible_mass
#print axioms outer_arm_budget
#print axioms equality_lane

def scaledPairs (a : List (Nat × Nat)) (x y : Nat) : List Nat :=
  (a.map (fun p => p.1*x+p.2*y)).eraseDups

def lowPairs : List (Nat × Nat) :=
  [(0,0),(1,0),(1,1),(2,0),(2,1),(2,2),(3,0),(3,1),(3,2),(3,3),(4,1),(4,2)]

def middlePairs : List (Nat × Nat) :=
  [(0,0),(1,0),(1,1),(2,0),(2,1),(2,2),(3,0),(3,1),(3,2),(4,1),(4,2),(5,1)]

theorem low_pair_counts : (scaledPairs lowPairs 3 1).length = 12 ∧
    (scaledPairs lowPairs 2 1).length = 10 ∧
    (scaledPairs lowPairs 3 2).length = 12 := by decide

theorem middle_pair_count : (scaledPairs middlePairs 2 3).length = 12 := by decide

theorem equality_gap_prefix : ∀ n : Fin 6,
    inverseCheck [0,1,2,5] [0,1,3,4,5] n.val := by decide

theorem equal_first_two_prefix : ∀ n : Fin 6,
    inverseCheck [0,1,4,5] [0,1,2,3,6] n.val := by decide

theorem excluded_gap_sumsets : (sumset [0,1,2,5] [0,1,3,4,5]).length = 11 ∧
    (sumset [0,1,4,5] [0,1,2,3,6]).length = 11 := by decide

def residues (q : Nat) (e : List Nat) (v : List Nat) : List Nat :=
  e.filter (fun r => v.all (fun a => e.contains ((r+a)%q)))

def popular (q : Nat) (e v : List Nat) : List Nat :=
  let r := residues q e v
  e.filter (fun j => (r.filter (fun a => v.any (fun b => (a+b)%q == j))).length ≥ 4)

theorem first_pattern_moduli : ∀ n : Fin 7,
    (popular (10+n.val) (List.range' 1 9) [0,1,4,5,6]).length < 5 := by decide

theorem second_pattern_moduli : ∀ n : Fin 6,
    (popular (11+n.val) (List.range' 2 9) [0,2,3,5,6]).length < 5 := by decide

theorem stronger_outer_budget (L w h : Nat) (hw : 4 ≤ w) (hh : 5 ≤ h)
    (hcase : w = 4 → 6 ≤ h)
    (hm : 4*(w-4)+8+6+5+7+12*h+1 ≤ 5*L) : 19 ≤ L := by omega

#print axioms low_pair_counts
#print axioms middle_pair_count
#print axioms equality_gap_prefix
#print axioms equal_first_two_prefix
#print axioms excluded_gap_sumsets
#print axioms first_pattern_moduli
#print axioms second_pattern_moduli
#print axioms stronger_outer_budget
