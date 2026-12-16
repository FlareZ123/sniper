import Std

namespace LineGraphMultigraph4

/-- A cubic star parallel bundle cannot give a two-neighbor defect:
    its two-endpoint essential cut would have size <=3, and an
    edgeless complement would leave at most five total edges. -/
theorem cubic_parallel_escape (m d n boundary : Nat)
    (hm : 2≤m) (ha : m≤3) (hd : d≤2)
    (hcut : boundary = 3-m+d)
    (essential : 4≤boundary ∨ n=m+boundary) (hn : 8≤n) : False := by omega

/-- Two singleton cubic bridge sides would leave only five edges. -/
theorem bridge_singletons (n : Nat) (h : n=2+2+1) (hn : 8≤n) : False := by omega

/-- Switching a bridge across a cubic terminal: a second singleton
    cubic side would give just seven edges in the entire graph. -/
theorem bridge_switch_small (n : Nat) (h : n=2+1+2+2) (hn : 8≤n) : False := by omega

/-- A cut cannot contain both incidences at a degree-two center: moving
    its isolated cut-side vertex removes both crossing edges. -/
theorem degree_two_pair_good (b before after : Nat)
    (hb : b=2) (hbefore : before≤4) (h : after+b=before) (hafter : 4≤after) : False := by omega

/-- Overlap corners in a bridgeless multigraph. If both edges of I
    went to A, the A-boundary would be exhausted and I∪A disconnected.
    Connectedness gives positive boundary of I∪A, and similarly I∪B. -/
theorem overlap_parallel_corner (ia ib ao bo : Nat)
    (hi : ia+ib=2) (ha : ia+ao=2) (hb : ib+bo=2)
    (hc1 : 0<ib+ao) (hc2 : 0<ia+bo) : ia=1 ∧ ib=1 := by omega

/-- In a high-center comparison there is a spare incidence even when
    both old cubic vertices use parallel bundles at the center. -/
theorem spare_terminal_count (ma mb d : Nat)
    (ha : ma≤2) (hb : 1≤mb ∧ mb≤2) (hd : 4≤d)
    (hpa : 2≤ma → ma+3≤d) (hpb : 2≤mb → mb+3≤d) :
    ma+mb<d ∧ (mb=1 → ma+mb+2≤d) := by omega

/-- Each of two outside line-graph components would need four distinct
    centers; all six center incidences belong to at most one component. -/
theorem one_outside_component (u v total : Nat) (hu : 4≤u) (hv : 4≤v)
    (h : u+v≤total) (ht : total=6) : False := by omega

/-- Incompatible centers share a singleton outside neighbor. The
    contracted graph's four-connectivity bounds their class size. -/
theorem incompatible_class_bound (c k : Nat) (hc : 4≤c) (hk : k≤c)
    (h : 4≤1+(c-k)) : k≤c-3 := by omega

/-- A mixed incompatible pair always has a spare attached center on
    either side of size at most three. -/
theorem mixed_spare (p q k : Nat) (hq : q≤3) (h : k≤p+q-3)
    (ht : 3≤p+q) : k<p+1 := by omega

open Lean.Grind

/-- Quotient relations realizing the missing pair monomials. They hold
    in every characteristic, with no division by 2. -/
theorem mixed_pair_relation {R : Type} [CommRing R] (i j c : R) :
    (i-c)*j + c*j = i*j := by grind

theorem missing_opposite_relation {R : Type} [CommRing R] (z w a : R) :
    (z-w)*a + w*a = z*a := by grind

theorem missing_pair_relation {R : Type} [CommRing R] (z w a b : R) :
    (z-a)*(w-b) + z*b + a*w - a*b = z*w := by grind

/-! Exact 42-by-42 unit-pivot minors of all four exceptional expansions.
    Base edge indices 0..8 are line vertices; each matching pair is
    encoded as 9*i+j. Repeated base edges are actual distinct edges. -/
def columns : List Nat := [15, 23, 39, 71, 135, 27, 43, 75, 139, 51, 83, 147, 99, 163, 29, 45, 77, 141, 53, 85, 149, 101, 165, 57, 89, 153, 105, 169, 30, 46, 78, 142, 54, 86, 150, 102, 166, 58, 90, 154, 106, 170]

def prismLeafBase : List (Nat × Nat) := [(0, 2), (0, 3), (0, 4), (0, 5), (1, 2), (1, 3), (1, 4), (1, 5), (0, 6)]

def prismLeafRows : List (List Nat) := [
  [4, 14, 24, 34], [3, 14, 24, 43], [3, 17, 24, 41], [3, 14, 26, 42], [4, 14, 24, 35], [2, 14, 34, 42],
  [2, 17, 34, 41], [2, 14, 35, 43], [4, 14, 26, 34], [2, 12, 42, 52], [2, 12, 41, 61], [2, 14, 35, 42],
  [3, 14, 26, 43], [4, 11, 35, 51], [1, 24, 35, 43], [1, 26, 34, 51], [1, 26, 34, 41], [4, 17, 24, 34],
  [1, 26, 42, 52], [1, 26, 41, 61], [1, 24, 35, 52], [3, 17, 24, 43], [4, 11, 35, 52], [2, 17, 34, 42],
  [2, 17, 41, 61], [2, 17, 42, 52], [4, 12, 26, 52], [1, 24, 34, 41], [8, 14, 24, 34], [4, 17, 24, 52],
  [4, 14, 26, 61], [8, 14, 24, 43], [3, 17, 42, 52], [3, 17, 41, 61], [8, 14, 34, 42], [4, 12, 24, 52],
  [4, 14, 21, 61], [1, 21, 43, 51], [1, 35, 42, 52], [8, 24, 34, 41], [4, 17, 34, 51], [4, 11, 34, 51]]

def doubleLeafOuterBase : List (Nat × Nat) := [(0, 2), (0, 2), (1, 2), (1, 2), (0, 3), (1, 3), (0, 4), (1, 4), (0, 5)]

def doubleLeafOuterRows : List (List Nat) := [
  [4, 15, 23, 34], [3, 15, 23, 44], [3, 15, 25, 41], [3, 13, 23, 61], [3, 13, 23, 62], [2, 15, 32, 44],
  [2, 15, 34, 41], [2, 13, 32, 61], [2, 13, 32, 62], [2, 12, 42, 52], [2, 12, 41, 61], [2, 12, 41, 62],
  [2, 12, 44, 52], [2, 12, 44, 61], [1, 25, 32, 42], [6, 11, 34, 41], [1, 25, 32, 44], [4, 11, 32, 61],
  [1, 23, 34, 44], [1, 25, 41, 62], [1, 23, 44, 61], [1, 23, 34, 62], [3, 11, 41, 61], [2, 15, 34, 44],
  [2, 17, 32, 61], [2, 17, 34, 41], [2, 13, 34, 62], [2, 17, 41, 61], [6, 17, 23, 34], [6, 17, 25, 41],
  [4, 17, 23, 34], [4, 17, 23, 61], [3, 15, 25, 44], [3, 17, 23, 61], [3, 17, 25, 41], [3, 13, 25, 62],
  [3, 17, 41, 61], [6, 11, 34, 44], [3, 11, 41, 62], [3, 11, 44, 61], [4, 11, 32, 62], [8, 11, 41, 61]]

def doubleLeafCenterBase : List (Nat × Nat) := [(0, 2), (0, 2), (1, 2), (1, 2), (0, 3), (1, 3), (0, 4), (1, 4), (2, 5)]

def doubleLeafCenterRows : List (List Nat) := [
  [4, 15, 23, 34], [3, 15, 25, 41], [3, 13, 26, 52], [3, 13, 23, 61], [4, 15, 23, 35], [2, 15, 34, 41],
  [2, 13, 35, 52], [2, 13, 32, 61], [4, 15, 26, 32], [2, 12, 42, 52], [2, 12, 41, 61], [2, 15, 35, 41],
  [2, 13, 35, 61], [2, 17, 32, 42], [1, 26, 34, 41], [1, 25, 35, 42], [1, 26, 32, 61], [4, 17, 23, 34],
  [1, 25, 32, 42], [1, 26, 41, 61], [1, 25, 35, 41], [3, 17, 23, 61], [1, 26, 34, 42], [2, 15, 35, 52],
  [2, 17, 32, 61], [1, 26, 42, 52], [2, 17, 34, 41], [2, 17, 41, 61], [6, 17, 23, 34], [4, 15, 25, 35],
  [4, 17, 23, 61], [8, 13, 23, 34], [3, 15, 26, 52], [3, 17, 25, 41], [3, 15, 26, 41], [3, 13, 26, 61],
  [4, 15, 21, 52], [1, 21, 42, 52], [3, 11, 41, 61], [6, 11, 34, 41], [4, 11, 32, 61], [6, 17, 25, 41]]

def doubleSubdivideBase : List (Nat × Nat) := [(0, 2), (1, 2), (1, 2), (0, 3), (1, 3), (0, 4), (1, 4), (0, 5), (5, 2)]

def doubleSubdivideRows : List (List Nat) := [
  [5, 13, 24, 34], [5, 15, 26, 31], [3, 13, 24, 52], [3, 13, 26, 51], [3, 13, 24, 71], [2, 17, 32, 42],
  [2, 13, 34, 51], [2, 15, 31, 52], [2, 13, 32, 71], [2, 17, 31, 51], [2, 17, 34, 42], [2, 15, 31, 71],
  [3, 13, 26, 52], [2, 13, 51, 71], [1, 26, 32, 42], [1, 26, 31, 51], [1, 26, 31, 52], [1, 24, 32, 71],
  [1, 26, 42, 52], [1, 26, 34, 51], [3, 11, 42, 71], [3, 17, 22, 52], [3, 11, 51, 71], [2, 17, 34, 51],
  [5, 13, 26, 34], [2, 32, 42, 71], [1, 24, 31, 52], [2, 31, 51, 71], [5, 15, 26, 34], [7, 13, 26, 51],
  [7, 15, 26, 31], [5, 13, 24, 71], [3, 15, 26, 52], [7, 17, 31, 51], [5, 15, 31, 71], [8, 13, 24, 34],
  [3, 22, 51, 71], [3, 17, 22, 51], [3, 17, 24, 52], [1, 24, 31, 71], [2, 17, 31, 52], [5, 11, 31, 71]]

def adjacent (E : List (Nat×Nat)) (i j : Nat) : Bool :=
  let a := E[i]!
  let b := E[j]!
  i != j && (a.1==b.1 || a.1==b.2 || a.2==b.1 || a.2==b.2)

def validRow (E : List (Nat×Nat)) (r : List Nat) : Bool :=
  r.length==4 && r.all (fun e => e/9<9 && e%9<9 && adjacent E (e/9) (e%9)) &&
  (List.range 9).all (fun i => (r.filter (fun e => e/9==i || e%9==i)).length≤1)

def coeff (r : List Nat) (m : Nat) : Int :=
  (r.map (fun e => (if m.testBit (e/9) then (1:Int) else 0) -
                   (if m.testBit (e%9) then 1 else 0))).foldl (·*·) 1

def minor (rows : List (List Nat)) : List (List Int) := rows.map (fun r => columns.map (coeff r))

def unitElim : Nat → List (List Int) → Bool
  | 0, m => m.isEmpty
  | n+1, [] => false
  | n+1, r::rs =>
    match r with
    | [] => false
    | a::r' => (a==1 || a== -1) &&
      unitElim n (rs.map (fun s => List.zipWith (fun x y => x - (s.headD 0)*a*y) s.tail r'))

def validMinor (E : List (Nat×Nat)) (rows : List (List Nat)) : Bool :=
  E.length==9 && E.all (fun e=>e.1 != e.2) && rows.length==42 && rows.all (validRow E) &&
  unitElim 42 (minor rows)

theorem columns_valid : columns.length=42 ∧ columns.Nodup ∧
    columns.all (fun m => m<512 && ((List.range 9).filter (fun i=>m.testBit i)).length==4)=true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem prism_leaf_minor : validMinor prismLeafBase prismLeafRows = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem double_leaf_outer_minor : validMinor doubleLeafOuterBase doubleLeafOuterRows = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem double_leaf_center_minor : validMinor doubleLeafCenterBase doubleLeafCenterRows = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem double_subdivide_minor : validMinor doubleSubdivideBase doubleSubdivideRows = true := by decide

#print axioms cubic_parallel_escape
#print axioms bridge_singletons
#print axioms bridge_switch_small
#print axioms degree_two_pair_good
#print axioms overlap_parallel_corner
#print axioms spare_terminal_count
#print axioms one_outside_component
#print axioms incompatible_class_bound
#print axioms mixed_spare
#print axioms mixed_pair_relation
#print axioms missing_opposite_relation
#print axioms missing_pair_relation
#print axioms columns_valid
#print axioms prism_leaf_minor
#print axioms double_leaf_outer_minor
#print axioms double_leaf_center_minor
#print axioms double_subdivide_minor
end LineGraphMultigraph4
