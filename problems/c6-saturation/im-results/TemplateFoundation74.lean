import Std

namespace TemplateFoundation74

-- Four-path-length profiles are bitmasks, bit i denoting length i+1.
def compatible (p q : Nat) : Bool :=
  (p.testBit 0 && q.testBit 3) || (p.testBit 1 && q.testBit 2) ||
  (p.testBit 2 && q.testBit 1) || (p.testBit 3 && q.testBit 0)

def profiles : List Nat := (List.range 15).map (fun i => i + 1)

def certificates : List (List Nat) :=
  [[1], [2], [4], [8], [3], [5], [10], [12], [9,6]]

def certCompatible (i j : Nat) : Bool :=
  (certificates[i]?.getD []).all (fun p =>
    (certificates[j]?.getD []).all (fun q => compatible p q))

def certRadiusTwo (i : Nat) : Bool :=
  (certificates[i]?.getD []).all (fun p => p.testBit 0 || p.testBit 1)

def chosen (m : Nat) : List Nat := (List.range 9).filter (fun i => m.testBit i)

def certClique (m : Nat) : Bool :=
  (chosen m).all (fun i => (chosen m).all (fun j => i == j || certCompatible i j))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem self_incompatible_exact :
  profiles.filter (fun p => !(compatible p p)) = [1,2,3,4,5,8,10,12] := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem incompatible_selfcompatible_pair :
  profiles.all (fun p => profiles.all (fun q =>
    !(compatible p p && compatible q q && !(compatible p q)) ||
      (p == 9 && q == 6) || (p == 6 && q == 9))) = true := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem certificate_limit :
  (List.range 512).all (fun m => !certClique m || decide ((chosen m).length <= 5)) = true := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem certificate_radius_two_limit :
  (List.range 512).all (fun m =>
    !(certClique m && (chosen m).all certRadiusTwo) || decide ((chosen m).length <= 4)) = true := by decide

-- Direct component accounting in a self-compatible rooted cyclic piece.
-- q is the rank after contracting the connected B-components.
theorem rooted_capacity_identity (a b k eA eB ell N r q d : Int)
    (hRank : eB = b - N + r)
    (hQuot : q = eA + k - a - N + 1)
    (hDef : d = 3 * (eA + k + eB) - a - 4 * b - ell) :
    d + 1 = q + (2 * k - 2 * N - b + 3 * r) + (2 * eA - ell) := by omega

theorem connector_capacity_nonnegative (b k r : Int)
    (hb : 1 <= b) (hk : b <= k) (hr : 0 <= r)
    (hs : b = 1 -> 2 <= k) : 0 <= 2*k-2-b+3*r := by omega

theorem connector_capacity_at_most_one (b k r : Int)
    (hb : 1 <= b) (hk : b <= k) (hr : 0 <= r)
    (hs : b = 1 -> 2 <= k) (h : 2*k-2-b+3*r <= 1) :
    (b = 1 /\ k = 2 /\ r = 0) \/
    (b = 2 /\ k = 2 /\ r = 0) \/
    (b = 3 /\ k = 3 /\ r = 0) := by omega

theorem marked_cost_at_most_one (a e ell : Int)
    (ha : 2 <= a) (he : a - 1 <= e) (hl : 0 <= ell) (hu : ell <= a)
    (h : 2*e-ell <= 1) :
    (a = 2 /\ e = 1 /\ (ell = 1 \/ ell = 2)) \/
    (a = 3 /\ e = 2 /\ ell = 3) := by omega

-- Ore's path switch has five possible switch positions on a six-vertex
-- Hamilton path. Six marked positions across two sets force overlap.
def maskCount (m : Nat) : Nat := ((List.range 5).filter (fun i => m.testBit i)).length

def overlaps (p q : Nat) : Bool := (List.range 5).any (fun i => p.testBit i && q.testBit i)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem ore_six_switch :
  (List.range 32).all (fun p => (List.range 32).all (fun q =>
    decide (maskCount p + maskCount q < 6) || overlaps p q)) = true := by decide

-- A closed six-vertex noncomplete graph with minimum degree >=2 either
-- has all degrees >=3 (impossible by closure) or a degree-two vertex.
-- Its three nonneighbors then have degree at most three, and the two
-- neighbors degree at most five, so 22 degree incidences cannot occur.
theorem closed_six_degree_two (a b c d e : Int)
    (ha : a <= 3) (hb : b <= 3) (hc : c <= 3) (hd : d <= 5) (he : e <= 5) :
    2+a+b+c+d+e < 22 := by omega

theorem dense_seven_delete (m d : Int) (hm : 14 <= m) (hd : 0 <= d) :
    (d <= 2 -> 12 <= m-d) /\ (d = 3 -> 11 <= m-d) := by omega

theorem dense_seven_missing (m : Int) (h : m <= 7) : 14 <= 21-m := by omega

-- Simultaneous high-incidence and low-branch discharge.
-- B without a high two-chain has at least one direct low A neighbor.
theorem good_B_large_no_high_two (d s : Int) (hd : 4 <= d)
    (_hs : 0 <= s) (hu : s <= d-1) :
    1 <= 6*d-21 /\ s <= 6*d-21 := by omega

theorem good_B_large_high_two (d s : Int) (hd : 4 <= d)
    (_hs : 0 <= s) (hu : s <= d) :
    1 <= 6*d-18 /\ s <= 6*d-18 := by omega

theorem nonleaf_A_large (d s : Int) (hd : 3 <= d) (hs : 1 <= s)
    (h : 5 <= d \/ 2 <= s) : s <= 2*d+4*s-12 := by omega

theorem leafed_A_large (d s : Int) (hd : 3 <= d) (hs : 1 <= s)
    (h : 5 <= d \/ 2 <= s) : s <= 4*d+14*s-30 := by omega

theorem leafed_A_small_with_low_A (d : Int) (hd : 3 <= d) :
    1 <= 9*(d+1)-30-5*(d-2) := by omega

theorem clean_far_charge (d r s : Int) (_hd : 3 <= d) (hr : 0 <= r)
    (hs : 0 <= s) (hu : r+s <= d)
    (h : 5 <= d \/ (d = 4 /\ 1 <= r) \/ (d = 3 /\ r = 3)) :
    1 <= 6*d-24+3*r /\ s <= 6*d-24+3*r := by omega

-- Each ordinary bad donor uses exactly one high incidence. Six bad
-- donors plus the single neutral Y (three incidences) lose at most nine.
theorem incidence_aggregate (D J f h k high L bad Y : Int)
    (hD : D <= J) (hh : 37*h <= high) (hb : bad <= 6) (hy : Y <= 1)
    (hcharge : 6*D >= 6-6*f-30*h-30*k+high-2*L-bad-3*Y) :
    7*h <= 6*(J-1+f+5*k)+2*L+9 := by omega

theorem branch_aggregate (D J f h k b bad Y : Int)
    (hD : D <= J) (hb : bad <= 6) (hy : Y <= 1)
    (hcharge : 6*D >= 6-6*f-30*h-30*k+b-h-k-bad-Y) :
    b <= 31*h+31*k+6*f+6*J+1 := by omega

theorem order_aggregate (D J b m n E : Int)
    (hD : D <= J) (hdef : 3+m-E-4*b <= D) (hn : n <= b+2*m+E) :
    n <= 9*b+2*J+3*E-6 := by omega

-- Global block-tree count: <=22 nonpositive cyclic pieces; <=2 unpaired
-- core bridges; <=1 separately attached leaf. Every paired bridge has
-- a universal-root child paying at least 5, so the pair costs >=4.
theorem aggregate_piece_count (K p q g b l : Int)
    (_hp : 0 <= p) (hq : 0 <= q) (hg : 0 <= g) (hb : 0 <= b) (hl : 0 <= l)
    (hqmax : q <= 22) (hbmax : b <= 2) (hlmax : l <= 1)
    (hbudget : p+3*g-2*q-b-l <= K+1) :
    p+q+g+b <= K+72 := by omega

theorem single_piece_defect_bound (K D q b l : Int)
    (hq : q <= 22) (hb : b <= 2) (hl : l <= 1)
    (hbudget : D-2*q-b-l <= K+1) : D <= K+48 := by omega

theorem noncentral_nonpositive_limit (a b : Nat)
    (h : (a <= 20 /\ b = 0) \/ (a <= 1 /\ b <= 20) \/ (a <= 5 /\ b <= 16)) :
    a+b <= 21 := by omega

-- Exact arithmetic; the proof uses the conservative 71 four-pair bound,
-- not any of the later ten-pair, minimum-rank, or finite-census results.
def F : Nat := 4 + 2*36^4 + 36^3
def M : Nat := 1 + 3*36^2
def L (t : Nat) : Nat := 73+t
def X (t : Nat) : Nat := 75+t
def exceptions (t : Nat) : Nat := 2*F+2*L t+5*M
def highBound (J t : Nat) : Nat := (6*(J-1+F+5*exceptions t)+2*L t+9)/7
def branchBound (J t : Nat) : Nat := 31*highBound J t+31*exceptions t+6*F+6*J+1
def markedBound (J t : Nat) : Nat := max F (9*branchBound J t+2*J+3*X t-6)
def globalBound (K : Nat) : Nat := 2+(K+72)*(markedBound (K+48) (K+71)-1)

theorem constants : F = 3405892 /\ M = 3889 /\ exceptions 75 = 6831525 /\
    highBound 52 75 = 32197387 /\ branchBound 52 75 = 1230331937 /\
    markedBound 52 75 = 11072987981 /\ globalBound 4 = 841547086482 := by decide

#print axioms self_incompatible_exact
#print axioms incompatible_selfcompatible_pair
#print axioms certificate_limit
#print axioms certificate_radius_two_limit
#print axioms rooted_capacity_identity
#print axioms connector_capacity_nonnegative
#print axioms connector_capacity_at_most_one
#print axioms marked_cost_at_most_one
#print axioms ore_six_switch
#print axioms closed_six_degree_two
#print axioms dense_seven_delete
#print axioms dense_seven_missing
#print axioms good_B_large_no_high_two
#print axioms good_B_large_high_two
#print axioms nonleaf_A_large
#print axioms leafed_A_large
#print axioms leafed_A_small_with_low_A
#print axioms clean_far_charge
#print axioms incidence_aggregate
#print axioms branch_aggregate
#print axioms order_aggregate
#print axioms aggregate_piece_count
#print axioms single_piece_defect_bound
#print axioms noncentral_nonpositive_limit
#print axioms constants

end TemplateFoundation74
