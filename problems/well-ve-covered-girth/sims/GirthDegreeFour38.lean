import Std

namespace GirthDegreeFour38
abbrev Edge := Nat × Nat

def adjacent (es : List Edge) (u v : Nat) : Bool :=
  es.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)
def covered (es : List Edge) (s : List Nat) (v : Nat) : Bool :=
  s.any fun u => u == v || adjacent es u v
def coversEdge (es : List Edge) (s : List Nat) (e : Edge) : Bool :=
  covered es s e.1 || covered es s e.2
def isolating (es : List Edge) (s : List Nat) : Bool := es.all (coversEdge es s)
def independent (es : List Edge) (s : List Nat) : Bool :=
  es.all fun e => !(s.contains e.1 && s.contains e.2)
def essential (es : List Edge) (s : List Nat) (v : Nat) : Bool :=
  es.any fun e => coversEdge es [v] e && !(coversEdge es (s.filter (· != v)) e)
def minimal (es : List Edge) (s : List Nat) : Bool :=
  isolating es s && s.eraseDups.length == s.length && s.all (essential es s)

def pairs (n : Nat) : List Edge := (List.range n).flatMap fun i =>
  ((List.range n).filter (i < ·)).map fun j => (i,j)

def petVertices := pairs 5
def disjointPairs (a b : Edge) : Bool :=
  a.1 != b.1 && a.1 != b.2 && a.2 != b.1 && a.2 != b.2
def petEdges : List Edge := (pairs 10).filter fun (i,j) =>
  disjointPairs petVertices[i]! petVertices[j]!
def maskSet (n m : Nat) := (List.range n).filter (fun i => (m / 2^i) % 2 == 1)
-- Precompute the fifteen edge-cover masks, then test only bit operations.
def edgeMasks : List Nat := [969,933,915,874,742,627,860,470,373,700,442,249,543,303,207]
def maskIso (m : Nat) : Bool := edgeMasks.all (fun e => (e &&& m) != 0)
def maskMin (m : Nat) : Bool := maskIso m && (List.range 10).all (fun i =>
  ((m >>> i) &&& 1) == 0 || !maskIso (m - 2^i))
def petMinimal := (List.range 1024).filter maskMin
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem edge_mask_check : edgeMasks = petEdges.map (fun e =>
  ((List.range 10).filter (fun i => coversEdge petEdges [i] e)).foldl (fun m i => m+2^i) 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem petersen_count : petMinimal.length = 60 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem petersen_all_size_three : petMinimal.all (fun m => (maskSet 10 m).length == 3) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem petersen_ind_count : (petMinimal.filter (fun m => independent petEdges (maskSet 10 m))).length = 30 := by decide

def common (es : List Edge) (n i j : Nat) : Nat :=
  ((List.range n).filter (fun k => adjacent es i k && adjacent es j k)).length

theorem petersen_girth_degree :
  ((List.range 10).all (fun i => ((List.range 10).filter (adjacent petEdges i)).length == 3)) = true ∧
  ((pairs 10).all (fun (i,j) => common petEdges 10 i j <= 1 && (!adjacent petEdges i j || common petEdges 10 i j == 0))) = true ∧
  ([(0,7),(7,3),(3,4),(4,9),(9,0)] : List Edge).all (fun (i,j) => adjacent petEdges i j) = true := by decide

-- A horizontal C8 with blocks i mod 4, third vertices 8+i and
-- star centers 12+i. The third-leaf edges are the two opposite pairs.
def star4 : List Edge := (List.range 4).flatMap fun i => [(12+i,i),(12+i,i+4),(12+i,i+8)]
def fourCore : List Edge := star4 ++ (List.range 8).map (fun i => (i,(i+1)%8)) ++ [(8,10),(9,11)]
def horizontalTriples : List (List Nat) := (List.range 8).map fun i => [i,(i+2)%8,(i+5)%8]
def fourSelectors : List (List Nat) := horizontalTriples.flatMap fun s =>
  [8,10].flatMap fun a => [9,11].map fun b => s ++ [a,b]

theorem all_four_selectors : fourSelectors.length = 32 ∧
  fourSelectors.all (fun s => s.length == 5 && minimal fourCore s && independent fourCore s) = true := by decide

def threeCore : List Edge := [(9,0),(9,3),(9,6),(10,1),(10,4),(10,7),(11,2),(11,5),(11,8),
  (0,1),(1,2),(3,4),(4,5),(6,8)]
def threeSelectors : List (List Nat) := [[0,5,7,6],[0,5,7,8],[3,2,7,6],[3,2,7,8]]
theorem all_three_selectors : threeSelectors.all (fun s => s.length == 4 && minimal threeCore s && independent threeCore s) = true := by decide

-- Every possible cubic blocker of the four-block patch has at most one
-- contact from each block. Relabel the three ports in order of first appearance;
-- only the six choices for the duplicate pair remain with four contacts. If opposite third leaves contact the same port, they
-- form a forbidden triangle, so the following superset suffices.
abbrev Contact := Nat × Nat

def options (i : Nat) : List (List Nat) := [[],[i],[i+4],[i+8]]
def portLabels (n : Nat) : List (List Nat) :=
  if n == 3 then [[0,1,2]] else if n == 4 then
    [[0,0,1,2],[0,1,0,2],[0,1,2,0],[0,1,1,2],[0,1,2,1],[0,1,2,2]] else []
def casesFor (vs : List Nat) : List (List Contact) := (portLabels vs.length).map (List.zip vs)
def patternsFor (a : List Nat) : List (List Contact) :=
  (options 1).flatMap fun b => (options 2).flatMap fun c =>
  (options 3).flatMap fun d => casesFor (a++b++c++d)
def patterns : List (List Contact) := (options 0).flatMap patternsFor
def legal (cs : List Contact) : Bool :=
  (List.range 3).all (fun p => cs.any (fun c => c.2 == p)) &&
  !(cs.any (fun c => c.1 == 8 && cs.any (fun d => d.1 == 10 && c.2 == d.2))) &&
  !(cs.any (fun c => c.1 == 9 && cs.any (fun d => d.1 == 11 && c.2 == d.2)))
def serves (cs : List Contact) (s : List Nat) : Bool :=
  (List.range 3).all (fun p => cs.any (fun c => c.2 == p && s.contains c.1))
def serviceCount (cs : List Contact) := (fourSelectors.filter (serves cs)).length
def horizontalCount (cs : List Contact) := (cs.filter (fun c => c.1 < 8)).length
def good (cs : List Contact) : Bool := !legal cs || serviceCount cs <= 3 * horizontalCount cs
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem cubic_blocker_cap : (options 0).all (fun a => (patternsFor a).all good) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem blocker_pattern_count : ((options 0).map (fun a => ((patternsFor a).filter legal).length)).sum = 576 := by decide

theorem literal_blocker_cap (cs : List Contact) (hc : cs ∈ patterns) (hl : legal cs = true) :
    serviceCount cs <= 3 * horizontalCount cs := by
  obtain ⟨a, ha, hc⟩ := List.mem_flatMap.mp hc
  have h := List.all_eq_true.mp cubic_blocker_cap a ha
  have h' := List.all_eq_true.mp h cs hc
  simpa [good, hl] using h'

-- Local degree and incidence inequalities used in the analytic proof.
theorem near_regular_mult (r R k : Nat) (hr : 4 <= r) (hR : R <= 2*r-3)
    (hrk : r <= k) (hkR : k <= R) : 2 <= k-r+2 ∧
    (k-r+2)+(R-k) <= r-1 := by omega

theorem three_port_ineq (p q r : Nat) (hp : 2 <= p ∧ p <= 3)
    (hq : 2 <= q ∧ q <= 3) (hr : 2 <= r ∧ r <= 3) :
    p*q*r <= p*q+p*r+q*r ∧ (p*q*r = p*q+p*r+q*r → p=3 ∧ q=3 ∧ r=3) := by
  have hp' : p=2 ∨ p=3 := by omega
  have hq' : q=2 ∨ q=3 := by omega
  have hr' : r=2 ∨ r=3 := by omega
  rcases hp' with rfl | rfl <;> rcases hq' with rfl | rfl <;> rcases hr' with rfl | rfl <;> decide

theorem triple_parallel_count (contacts services : Nat)
    (hc : contacts <= 16) (hs : 3*services <= 2*contacts) : services < 28 := by omega

theorem four_cycle_budget (H services : Nat) (hh : H <= 8) (hs : services <= 3*H) : services < 32 := by omega

#print axioms edge_mask_check
#print axioms petersen_count
#print axioms petersen_all_size_three
#print axioms petersen_ind_count
#print axioms petersen_girth_degree
#print axioms all_four_selectors
#print axioms all_three_selectors
#print axioms cubic_blocker_cap
#print axioms blocker_pattern_count
#print axioms literal_blocker_cap
#print axioms near_regular_mult
#print axioms three_port_ineq
#print axioms triple_parallel_count
#print axioms four_cycle_budget
end GirthDegreeFour38
