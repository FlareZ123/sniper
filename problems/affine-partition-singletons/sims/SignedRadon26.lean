import Std

-- Arithmetic-only checks for the signed Radon proof.
example : (List.range 17).all (fun r => if 2 <= r then 15 <= (r-1)*(17-r) else true) = true := by decide
example : (List.range 17).all (fun r => if 3 <= r then 14 <= (r-2)*(17-r) else true) = true := by decide

def cases26 : List (Nat × Nat) := [(12,8),(13,8),(14,8),(14,9),(14,10),(15,9),(15,10),(15,11),(16,11),(16,12),(17,13)]
def bound26 (a d : Nat) : Nat := if a = 1 then [100,28,21,15,10][d]! else [100,21,14,9,4][d]!
example : cases26.all (fun eb => eb.2 < bound26 1 (16-eb.1)) = true := by decide
example : (cases26.filter (fun eb => eb.1 >= 13)).all (fun eb => eb.2 < bound26 2 (16-eb.1)) = true := by decide
example : cases26.all (fun eb => 17 + eb.2 < 33 && 34 + eb.2 < 64) = true := by decide
example : (18:Nat)*13 - 30 = 204 := by decide
example : (18:Nat)*14 - 31 = 221 := by decide
example : (18:Nat)*15 - 49 = 221 := by decide
