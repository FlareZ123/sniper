import Std
namespace BasisBlockF5Review15

def allowed (c : Nat) : Bool :=
  let row := (4*c) % 5
  let mixed := (1+2*c) % 5
  (row == 1 || row == 2 || row == 3) &&
  (mixed == 1 || mixed == 2 || mixed == 3)

def existsConstants : Bool :=
  (List.range 5).any (fun a =>
    (List.range 5).any (fun b =>
      (List.range 5).any (fun c =>
        allowed a && allowed b && allowed c && (a+b+c)%5 == 1)))

theorem no_admissible_row_constants : existsConstants = false := by decide

#print axioms no_admissible_row_constants
end BasisBlockF5Review15
