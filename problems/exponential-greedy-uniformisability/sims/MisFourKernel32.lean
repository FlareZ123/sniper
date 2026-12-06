import Std
namespace MisFourKernel32
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def sepMasks : List (Nat) := [4369, 1285, 85, 8738, 1542, 102, 10280, 6168, 120, 10880, 6528, 1920]
def forbiddenMasks : List (Nat) := [52, 8212, 4132, 772, 8452, 4612, 12292, 1072, 2320, 8464, 3088, 9232, 2592, 4640, 3104, 5152, 832, 2368, 8512, 2624, 4672, 3136, 13376]
def exceptionalMasks : List (Nat) := [428, 434, 492, 498, 668, 689, 732, 753, 794, 809, 816, 817, 818, 819, 824, 825, 826, 944, 945, 946, 952, 1452, 1512, 1516, 1692, 1752, 1756, 1818, 1833, 2198, 2213, 2262, 2277, 2318, 2339, 2340, 2341, 2342, 2343, 2348, 2349, 2350, 2468, 2469, 2470, 2476, 2573, 2579, 2580, 2581, 2582, 2583, 2588, 2589, 2590, 2708, 2709, 2710, 2716, 3342, 3597, 4530, 4578, 4594, 4890, 5658, 5914, 6294, 6342, 6358, 6414, 6435, 6675, 7182, 7438, 8881, 8913, 8945, 9001, 9513, 10025, 10405, 10437, 10469, 10531, 10765, 10771, 11277, 11789, 12579, 12819, 14627, 14867]

def valid (m : Nat) : Bool :=
  sepMasks.all (fun s => (m &&& s) != 0) && forbiddenMasks.all (fun s => (m &&& s) != s)

def enoughMarkers (m : Nat) : Bool :=
  let a := (m &&& 1) != 0
  let b := (m &&& 2) != 0
  let c := (m &&& 8) != 0
  let d := (m &&& 128) != 0
  (a && b && c) || (a && b && d) || (a && c && d) || (b && c && d)

def exceptional (m : Nat) : Bool := exceptionalMasks.any (· == m)

-- Reconstruct the literal constants from the underlying membership definition.
def pats : List Nat := (List.range 14).map (·+1)
def labels : List Nat := List.range 4
def bit (p : Nat) : Nat := 1 <<< (p-1)
def family (ps : List Nat) : Nat := ps.foldl (fun m p => m ||| bit p) 0

def computedSep : List Nat := labels.flatMap fun i => labels.filterMap fun j =>
  if i == j then none else some (family (pats.filter fun p => p.testBit i && !p.testBit j))

def badTriples : List (List Nat) := pats.flatMap fun a => pats.flatMap fun b => pats.filterMap fun c =>
  if a < b && b < c && (a &&& b) != 0 && (b &&& c) != 0 && (a &&& c) != 0 && (a &&& b &&& c) == 0 then some [a,b,c] else none

def computedForbidden : List Nat := (badTriples ++ [[7,11,13,14]]).map family

def permutations : List (List Nat) := labels.flatMap fun a => labels.flatMap fun b => labels.flatMap fun c => labels.filterMap fun d =>
  if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none

def permPattern (sigma : List Nat) (p : Nat) : Nat :=
  (labels.filter (p.testBit ·)).foldl (fun m i => m ||| (1 <<< sigma[i]!)) 0

def reps : List (List Nat) := [[3,4,6,8,9],[3,4,6,7,8,9],[5,6,9,10],[1,5,6,9,10],[1,2,5,6,9,10],[1,4,5,6,9,10],[4,6,7,8,9,11],[3,4,6,7,8,9,11]]
def computedExceptional : List Nat := reps.flatMap fun r => permutations.map fun sigma => family (r.map (permPattern sigma))

theorem separation_constants : computedSep = sepMasks := by decide
theorem forbidden_constants : computedForbidden = forbiddenMasks := by decide
theorem orbit_constants : exceptionalMasks.all computedExceptional.contains = true ∧ computedExceptional.all exceptionalMasks.contains = true := by decide

def check (m : Nat) : Bool := enoughMarkers m || !valid m || exceptional m

theorem exhaustive : (List.range 64).all (fun k => ((List.range 256).map (· + 256*k)).all check) = true := by decide

theorem cover (m : Nat) (hm : m < 16384) (hv : valid m = true) (hp : enoughMarkers m = false) : exceptional m = true := by
  have hk : m / 256 < 64 := by omega
  have hr : m % 256 < 256 := Nat.mod_lt _ (by decide)
  have hb := List.all_eq_true.mp exhaustive (m/256) (List.mem_range.mpr hk)
  have he : m % 256 + 256*(m/256) = m := Nat.mod_add_div m 256
  have hm' : m ∈ (List.range 256).map (· + 256*(m/256)) := by
    apply List.mem_map.mpr
    exact ⟨m%256, List.mem_range.mpr hr, he⟩
  have h := List.all_eq_true.mp hb m hm'
  simpa [check, hv, hp] using h

-- Exact first-choice recursion on the disjoint-membership graph. The target
-- label describes a maximal independent set, so success means every chosen
-- vertex belongs to that label (maximality makes containment equality).
def mass : Nat → List (Nat × Nat) → Nat → Rat
  | 0, vs, _ => if vs.isEmpty then 1 else 0
  | fuel+1, vs, label =>
    if vs.isEmpty then 1 else
      let total : Nat := vs.foldl (fun s v => s+v.2) 0
      vs.foldl (fun s v =>
        if v.1.testBit label then
          s + (v.2 : Rat)/(total : Rat) * mass fuel (vs.filter fun w => w.1 != v.1 && (w.1 &&& v.1) != 0) label
        else s) 0

def uniformWitness (ps rates : List Nat) : Bool :=
  (ps.length == rates.length) && rates.all (· > 0) &&
  labels.all (fun l => mass ps.length (ps.zip rates) l == (1:Rat)/4)

theorem witness1 : uniformWitness [3,4,6,8,9] [6,4,5,4,5] = true := by decide +kernel
theorem witness2 : uniformWitness [3,4,6,7,8,9] [132,88,77,1340,544,63] = true := by decide +kernel
theorem witnessMatching : uniformWitness [5,6,9,10] [1,1,1,1] = true := by decide +kernel
theorem witness6 : uniformWitness [1,4,5,6,9,10] [4,4,4,9,9,10] = true := by decide +kernel
theorem witness7 : uniformWitness [4,6,7,8,9,11] [2,1,4,2,1,4] = true := by decide +kernel
theorem witness8 : uniformWitness [3,4,6,7,8,9,11] [2,6,10,7,6,10,7] = true := by decide +kernel

#print axioms separation_constants
#print axioms forbidden_constants
#print axioms orbit_constants
#print axioms exhaustive
#print axioms cover
#print axioms witness1
#print axioms witness2
#print axioms witnessMatching
#print axioms witness6
#print axioms witness7
#print axioms witness8
end MisFourKernel32
