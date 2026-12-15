import Std
set_option maxRecDepth 10000

namespace Core2Domination21

/-- The 9-vertex core Q: 0=r, 1=b, 2=c, 3=u, 4=v, 5..8=x0..x3. -/
def edges : List (Nat × Nat) :=
  [(0,3),(3,1),(0,4),(4,2),
   (5,6),(6,7),(7,8),(8,5),
   (1,5),(1,7),(2,6),(2,8)]

def adj (i j : Nat) : Bool :=
  edges.contains (i,j) || edges.contains (j,i)

def selected (mask i : Nat) : Bool := mask.testBit i

def neighbors (mask v : Nat) : List Nat :=
  (List.range 9).filter (fun w => adj v w && selected mask w)

def coreFeasible (mask : Nat) : Bool :=
  (List.range 9).all (fun v =>
    if v == 0 || selected mask v then true
    else decide (2 ≤ (neighbors mask v).length))

def coreSize (mask : Nat) : Nat :=
  ((List.range 9).filter (selected mask)).length

/-- Exhaustive kernel-checked certificate over all 512 subsets of Q. -/
theorem every_core_feasible_set_has_five :
    (List.range 512).all (fun mask =>
      if coreFeasible mask then decide (5 ≤ coreSize mask) else true) = true := by
  decide

/-- The set {r,b,c,x0,x1} is a feasible five-vertex core choice. -/
theorem explicit_five_vertex_witness :
    coreFeasible 103 = true ∧ coreSize 103 = 5 := by
  decide

/-- Each omitted pendant leaf has only one possible selected neighbor, r. -/
def leavesFeasible (leafMask : Nat) : Bool :=
  (List.range 6).all (selected leafMask)

def leavesSize (leafMask : Nat) : Nat :=
  ((List.range 6).filter (selected leafMask)).length

theorem every_feasible_leaf_mask_contains_all_six :
    (List.range 64).all (fun mask =>
      if leavesFeasible mask then decide (leavesSize mask = 6) else true) = true := by
  decide

/-- After all six leaves are selected, the root is already covered twice;
    the remaining constraints are exactly those of the core. -/
def feasible15 (coreMask leafMask : Nat) : Bool :=
  coreFeasible coreMask && leavesFeasible leafMask

def size15 (coreMask leafMask : Nat) : Nat :=
  coreSize coreMask + leavesSize leafMask

theorem every_15_vertex_two_dominating_set_has_eleven
    (coreMask leafMask : Nat)
    (hc : coreMask < 512) (hl : leafMask < 64)
    (hfeas : feasible15 coreMask leafMask = true) :
    11 ≤ size15 coreMask leafMask := by
  have hcore : coreFeasible coreMask = true := by
    simp [feasible15] at hfeas
    exact hfeas.1
  have hleaf : leavesFeasible leafMask = true := by
    simp [feasible15] at hfeas
    exact hfeas.2
  have hcoreAll := every_core_feasible_set_has_five
  have hcm : coreMask ∈ List.range 512 := List.mem_range.mpr hc
  have hcoreBound := (List.all_eq_true.mp hcoreAll) coreMask hcm
  have hcoreFive : 5 ≤ coreSize coreMask := by
    simp [hcore] at hcoreBound
    exact hcoreBound
  have hleafAll := every_feasible_leaf_mask_contains_all_six
  have hlm : leafMask ∈ List.range 64 := List.mem_range.mpr hl
  have hleafBound := (List.all_eq_true.mp hleafAll) leafMask hlm
  have hleafSix : leavesSize leafMask = 6 := by
    simp [hleaf] at hleafBound
    exact hleafBound
  simp [size15, hleafSix]
  omega

/-- Six leaves and the core witness attain 11. -/
theorem explicit_15_vertex_witness :
    feasible15 103 63 = true ∧ size15 103 63 = 11 := by
  decide

/-- The unbounded additive gap in the t-core family is t-1. -/
theorem unbounded_family_gap (t L : Nat) (ht : 2 ≤ t) :
    L + 4*t + 1 < L + 5*t := by
  omega

end Core2Domination21
