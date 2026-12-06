import Std

/-! Finite incidence and intersection identities for octahedral subdivision of
polyhedral relation blocks. The geometric and homotopy arguments are analytic. -/
namespace PolyDegree8
abbrev Face := List Nat

def octa : List Face := [[0,2,4],[0,2,5],[0,3,4],[0,3,5],
  [1,2,4],[1,2,5],[1,3,4],[1,3,5]]
def quads (i : Nat) : List Face :=
  if i == 0 then [[0,2,3,4],[0,2,3,5],[1,2,4,5],[1,3,4,5]]
  else if i == 1 then [[0,1,2,4],[0,1,2,5],[0,3,4,5],[1,3,4,5]]
  else [[0,1,2,4],[0,1,3,4],[0,2,3,5],[1,2,3,5]]

def extra (i j : Nat) : Face :=
  if i == 0 && j == 1 then [1,3,4,5]
  else if i == 0 && j == 2 then [0,2,3,5]
  else [0,1,2,4]

def subset (a b : Face) : Bool := a.all b.contains

def inComplex (f : Face) (facets : List Face) : Bool := facets.any (subset f)

def subs : List Face := (List.range 64).map (fun n => (List.range 6).filter (fun i => (n / 2^i) % 2 == 1))
def contain (i : Nat) : Bool := subs.all (fun f => !inComplex f octa || inComplex f (quads i))

def inter (i j : Nat) : Bool := subs.all (fun f =>
  (inComplex f (quads i) && inComplex f (quads j)) ==
    inComplex f (extra i j :: octa))

def triple : Bool := subs.all (fun f =>
  (inComplex f (quads 0) && inComplex f (quads 1) && inComplex f (quads 2)) == inComplex f octa)

def disks (i j : Nat) : Bool :=
  let ts := octa.filter (fun f => subset f (extra i j))
  ts.length == 2 && (ts[0]!.filter ts[1]!.contains).length == 2 &&
  subs.all (fun f => (inComplex f octa && subset f (extra i j)) == inComplex f ts)

def incidence (F : List Face) (v : Nat) : Nat := (F.filter (fun f => f.contains v)).length

theorem octa_contained : [0,1,2].all contain = true := by decide

theorem pair_intersections : inter 0 1 && inter 0 2 && inter 1 2 = true := by decide

theorem triple_intersection : triple = true := by decide

theorem disk_attachments : disks 0 1 && disks 0 2 && disks 1 2 = true := by decide

theorem exact_loads : (List.range 6).all (fun v =>
  incidence (quads 0) v + incidence (quads 1) v + incidence (quads 2) v == 8) = true := by decide

def ternary : List Face := [
 [0,1,2,3,8,9,10,11], [8,9,10,11,16,17,18,19], [16,17,18,19,24,25,26,27],
 [4,5,6,7,12,13,14,15], [12,13,14,15,20,21,22,23], [20,21,22,23,28,29,30,31],
 [0,1,4,5,8,9,12,13], [8,9,12,13,16,17,20,21], [16,17,20,21,24,25,28,29],
 [2,3,6,7,10,11,14,15], [10,11,14,15,18,19,22,23], [18,19,22,23,26,27,30,31],
 [0,2,4,6,8,10,12,14], [8,10,12,14,16,18,20,22], [16,18,20,22,24,26,28,30],
 [1,3,5,7,9,11,13,15], [9,11,13,15,17,19,21,23], [17,19,21,23,25,27,29,31],
 [1,2,3,4,5,6], [25,26,27,28,29,30,31],
 [0,1,2,32,33,34], [0,1,4,32,33,35], [0,2,4,32,34,35], [1,2,4,33,34,35],
 [3,5,6,36,37,38], [3,5,7,36,37,39], [3,6,7,36,38,39], [5,6,7,37,38,39],
 [24,25,26,40,41,42], [24,25,28,40,41,43], [24,26,28,40,42,43], [25,26,28,41,42,43]]

def binary : List Face := [[0,1,2,4,5,6],[0,1,3,4,5,7],[0,2,3,4,6,7],[1,2,3,5,6,7]]

theorem core_counts : ternary.length = 32 ∧ (ternary.map List.length).sum = 229 ∧
  ternary.all (fun c => c.length <= 8) = true := by decide

theorem core_degrees : (List.range 32).all (fun v => incidence ternary v <= 7) = true ∧
  ((List.range 12).map (fun i => i+32)).all (fun v => incidence ternary v == 3) = true := by decide

theorem binary_counts : binary.length = 4 ∧ (binary.map List.length).sum = 24 ∧
  (List.range 8).all (fun v => incidence binary v == 3) = true := by decide

theorem counts (k b t : Nat) (h : t+1=k+b) :
  4*(3*k+2*b+1)+2*t+32*(k+b) = 46*k+42*b+2 ∧
  32*(k+b)+4*(2*k+b)+1 = 40*k+36*b+1 ∧
  229*(k+b)+24*(2*k+b)+4+12*t+8 = 289*k+265*b := by omega

theorem graph_bounds (k b K v e : Nat) (hk : k <= K+1) (hb : 2*b <= k)
    (hv : v = 86*k+78*b+3) (he : e+8 = 289*k+265*b) :
    v <= 125*(K+1)+3 ∧ e+8 <= 422*(K+1) := by omega

#print axioms octa_contained
#print axioms pair_intersections
#print axioms triple_intersection
#print axioms disk_attachments
#print axioms exact_loads
#print axioms core_counts
#print axioms core_degrees
#print axioms binary_counts
#print axioms counts
#print axioms graph_bounds
end PolyDegree8
