import Std

namespace Offset40

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, rows => match rows with
    | [] => 0
    | row :: rest => (List.range (n+1)).foldl (fun acc j =>
        acc + (if j % 2 = 0 then 1 else -1) * row[j]! *
          det n (rest.map (fun r => r.eraseIdx j))) 0

def M : List (List Int) :=
  [[14,7,7,7,12], [7,14,2,7,12], [7,2,14,2,12],
   [7,7,2,9,7], [12,12,12,7,19]]

def leading (n : Nat) : Int := det n ((M.take n).map (fun r => r.take n))

theorem exact_minors : (List.range 5).map (fun j => leading (j+1)) = [14,147,1512,6405,4407] := by decide

theorem all_positive : ∀ j : Fin 5, 0 < leading (j.val+1) := by decide

theorem rational_comparison : (12 : Int) * 2 < 5 * 5 := by decide

#print axioms exact_minors
#print axioms all_positive
#print axioms rational_comparison
end Offset40
