import Std
namespace Bajnok13Agent11
def A : List Nat := [0, 1, 2, 4, 5, 7]
def sums : List Nat := A.flatMap fun a => A.flatMap fun b => A.filterMap fun c =>
  if a < b && b < c then some ((a + b + c) % 11) else none
def spectrum : List Nat := (List.range 11).filter fun s => sums.contains s
def ap (a d : Nat) : List Nat := (List.range 6).map fun i => (a + i*d) % 11
theorem exact_spectrum : spectrum = [0,1,2,3,5,6,7,8,9,10] := by decide
theorem exact_cardinality : spectrum.length = 10 := by decide
theorem hypothesis : 3 * (A.length - 3) + 1 < 11 := by decide
theorem all_nonzero_shifts : (List.range 10).map (fun i => (A.filter fun x => A.contains ((x+i+1)%11)).length) = [3,3,3,3,3,3,3,3,3,3] := by decide
theorem not_any_ap : ∀ a d : Fin 11, ((List.range 11).any fun x => (A.contains x) != ((ap a.val d.val).contains x)) = true := by decide
#print axioms exact_spectrum
#print axioms exact_cardinality
#print axioms hypothesis
#print axioms all_nonzero_shifts
#print axioms not_any_ap
end Bajnok13Agent11
