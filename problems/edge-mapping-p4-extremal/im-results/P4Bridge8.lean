import P4Shapes8
import P4Orbit8
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace P4Bridge8
open P4Shapes8

def pairMask (n : Nat) (es : List (Nat × Nat)) : Nat := (es.map (fun (a,b) => 2^edgeIndex n a b)).sum
def bip (n : Nat) : List (Nat × Nat) := (List.range 3).flatMap (fun a => (List.range' 3 (n-3)).map (fun b => (a,b)))
def wedge : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,3),(2,3),(4,5),(4,6),(5,6)]
def wedgeRep : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,6),(2,6),(3,4),(3,5),(4,5)]
def ext (es : List (Nat × Nat)) (S : List Nat) : Nat := pairMask 8 (es ++ S.map (fun a => (a,7)))
def extBip (k : Nat) : Nat := ext (bip 7) (List.range k ++ List.range' 3 (3-k))
def extWedge (i : Nat) : Nat := ext wedge (#[[1,2,3],[1,2,4],[0,1,2],[0,1,4]][i]!)
def extensionCodes : List Nat := (List.range 4).map extBip ++ (List.range 4).map extWedge

theorem incidence_correct : ∀ v : Fin 7, P4Orbit8.incidence[v.val]! =
  ((P4Orbit8.pairs7.zipIdx).filter (fun x => x.1.1 == v.val || x.1.2 == v.val)).map Prod.snd := by decide

theorem named_hosts : pairMask 7 (bip 7) = 32700 ∧ pairMask 7 wedgeRep = 377983 ∧ pairMask 8 (bip 8) = 262012 := by decide

theorem extension_exact : extensionCodes = [86110012,19001212,2228092,262012,48378303,63058367,46281215,62927359] := by decide

theorem rep_allowed (h : Nat) (hr : h ∈ P4Orbit8.reps) (f : E → E) (hf : Avoids 7 h f) : h = 32700 ∨ h = 377983 := by
  have hc : P4Orbit8.reps.all (fun r => r == 32700 || r == 377983 || rejected7.contains r) = true := by decide
  have hp := List.all_eq_true.mp hc h hr
  simp only [Bool.or_eq_true, beq_iff_eq, List.contains_iff_mem] at hp
  rcases hp with hh | hr
  · exact hh
  · exact False.elim (rejected7_no h hr f hf)

theorem extension_allowed (h : Nat) (hr : h ∈ extensionCodes) (f : E → E) (hf : Avoids 8 h f) : h = 262012 := by
  have hc : extensionCodes.all (fun r => r == 262012 || rejected8.contains r) = true := by decide
  have hp := List.all_eq_true.mp hc h hr
  simp only [Bool.or_eq_true, beq_iff_eq, List.contains_iff_mem] at hp
  exact hp.resolve_right (fun hr => rejected8_no h hr f hf)

#print axioms incidence_correct
#print axioms named_hosts
#print axioms extension_exact
#print axioms rep_allowed
#print axioms extension_allowed
end P4Bridge8
