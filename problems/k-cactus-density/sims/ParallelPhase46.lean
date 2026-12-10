import Std

/-! Finite signed-edge algebra and literal small signature checks.
The global analytic rigidity and forest-count interpretation are external. -/
namespace ParallelPhase46

-- At an ordinary anchor, a center with p negative incidences (one
-- positive feature) and t selected leaf endpoints contributes this gain
-- in the second-order coefficient relative to fully detached features.
def centerGain (p t : Int) : Int :=
  2*p-t-(if p=2 then (if t=0 then 2 else 1) else 0)

theorem center_gain_positive (p t : Int) (hp : 1 ≤ p ∧ p ≤ 2)
    (ht : 0 ≤ t ∧ t ≤ p) : 1 ≤ centerGain p t := by
  simp [centerGain]
  split <;> omega

theorem center_gain_zero (t : Int) (ht : 0 ≤ t ∧ t ≤ 0) :
    centerGain 0 t=0 := by simp [centerGain]; omega

-- The coefficient of Q_2 for a detached signed matching, at a two-negative
-- cross-pair anchor.  Singles plus all disjoint signed pairs.
theorem matching_second_coeff (C : Int) :
    2*(2*(C-2)) + (-2*C+2)*(-2*C+2) - (4*C+2)
      = 2*(2*C*C-4*C-3) := by grind

-- Ordinary residual vertices of bounded signed maximum S have d<=S-1.
-- Sum the actual pair-stub contributions, not a bound assumed as premise.
theorem ordinary_overlap_bound (ds : List Int) (S : Int)
    (hd : ∀ d ∈ ds, 0 ≤ d ∧ d ≤ S-1) :
    (ds.map (fun d => d*(d-1))).sum ≤ (S-2)*ds.sum := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hp := hd d (by simp)
    have ht : ∀ x ∈ ds, 0 ≤ x ∧ x ≤ S-1 := by
      intro x hx
      exact hd x (by simp [hx])
    have h1 := Int.mul_le_mul_of_nonneg_right (show d-1 ≤ S-2 by omega) hp.1
    have h2 := ih ht
    simp only [List.map_cons, List.sum_cons]
    grind

-- At signed degree two, all other positive vertices are missing neighbors.
-- An ordinary such vertex has at most two neighbors; total positive
-- degree at most six. A special one without any other degree-two
-- positives has at most three neighbors; total positive degree at most five.
theorem ordinary_two_obstruction (C P : Int) (hC : 4 ≤ C)
    (hP : 2*C ≤ P) (hbound : P ≤ 2+2*2) : False := by omega

theorem special_two_obstruction (C P : Int) (hC : 3 ≤ C)
    (hP : 2*C ≤ P) (hbound : P ≤ 2+3) : False := by omega

theorem ordinary_positive_count (C p z : Int) (hC : 2 ≤ C)
    (hp : p ≤ 1) (hz : 2*C ≤ p+z) : 3 ≤ z := by omega

abbrev Edge := Nat × Nat

def hit (e : Edge) (v : Nat) : Bool := e.1==v || e.2==v

def vertices (es : List Edge) : List Nat :=
  (es.flatMap fun e => [e.1,e.2]).eraseDups

def degree (es : List Edge) (v : Nat) : Nat :=
  (es.filter fun e => hit e v).length

def joinComp (cs : List (List Nat)) (e : Edge) : List (List Nat) :=
  let meet := fun c : List Nat => c.contains e.1 || c.contains e.2
  let merged := ([e.1,e.2] ++ (cs.filter meet).flatten).eraseDups
  merged :: cs.filter (fun c => !meet c)

def comps (es : List Edge) : List (List Nat) := es.foldl joinComp []

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => binom n k + binom n (k+1)

def sign (j : Nat) : Int := if j%2=0 then 1 else -1

def subsets : List Edge → List (List Edge)
  | [] => [[]]
  | e::es => let ss := subsets es; ss ++ ss.map (e::·)

-- Coordinates 0..12 multiply Q_k=1+B_(M-k), 13 is a constant.
def forcedCoeff (e : Edge) (S : List Edge) (k : Nat) : Int :=
  if S.isEmpty then (if k=0 then 1 else if k=13 then -1 else 0) else
  let es := e::S
  let deg := degree es
  if (vertices es).any (fun v => deg v>2) then 0 else
  let cs := comps es
  if cs.any (fun c => c.all (fun v => deg v==2)) then
    (if cs.length=1 && k==13 then 1 else 0)
  else
    let j := S.length
    let a := cs.length-1
    if j≤k && k≤j+a then (2^a : Int)*sign (k-j)*(binom a (k-j) : Int) else 0

def coeff (e : Edge) (F : List Edge) (pos : Option Edge) (k : Nat) : Int :=
  let base := ((subsets F).map fun S =>
    sign S.length * (forcedCoeff e S k +
      match pos with
      | none => 0
      | some p => if p==e then 0 else forcedCoeff e (p::S) k)).sum
  base + (if pos==some e && k==13 then 1 else 0)

def sig (e : Edge) (F : List Edge) (pos : Option Edge) : List Int :=
  (List.range 14).map (coeff e F pos)

def tri : List Edge := [(0,1),(0,2),(1,2)]
def wedge : List Edge := [(0,1),(0,2)]
def match4 : List Edge := [(0,1),(2,3),(4,5),(6,7)]

-- Actual labelled forced-forest calculations for the maximizing anchors.
theorem detached_triangle_signature :
    sig (0,5) tri (some (3,4)) = [1,-2,-6,16,-8,0,0,0,0,0,0,0,0,-1] := by decide

theorem detached_match4_signature :
    sig (0,2) match4 (some (8,9)) = [1,-4,3,18,-62,96,-84,40,-8,0,0,0,0,-1] := by decide

theorem base_triangle_signature :
    sig (0,3) tri none = [1,-4,4,0,0,0,0,0,0,0,0,0,0,-1] := by decide

theorem base_wedge_anchor_signature :
    sig (1,2) wedge none = [1,-2,0,0,0,0,0,0,0,0,0,0,0,0] := by decide

theorem triangle_special_signature :
    sig (1,4) tri (some (0,3)) = [1,-2,-3,5,0,0,0,0,0,0,0,0,0,-1] := by decide

#print axioms center_gain_positive
#print axioms center_gain_zero
#print axioms matching_second_coeff
#print axioms ordinary_overlap_bound
#print axioms ordinary_two_obstruction
#print axioms special_two_obstruction
#print axioms ordinary_positive_count
#print axioms detached_triangle_signature
#print axioms detached_match4_signature
#print axioms base_triangle_signature
#print axioms base_wedge_anchor_signature
#print axioms triangle_special_signature
end ParallelPhase46
