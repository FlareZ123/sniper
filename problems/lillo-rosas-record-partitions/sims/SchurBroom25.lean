import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace RecordSchur25

def comps : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (comps n).flatMap fun p =>
      match p with
      | [] => [[1]]
      | a::as => [1::a::as, (a+1)::as]

def decreasing : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::as => a ≥ b && decreasing (b::as)

def parts (n : Nat) : List (List Nat) := (comps n).filter decreasing

def corners : List Nat → List (List Nat)
  | [] => []
  | [a] => [if a == 1 then [] else [a-1]]
  | a::b::as => (if a > b then [(a-1)::b::as] else []) ++ (corners (b::as)).map (a::·)

def hook : List Nat → Int
  | [] => 1
  | _::as => if as.all (· == 1) then (if as.length % 2 == 0 then 1 else -1) else 0

-- B_n = p_1 B_(n-1) + (n-1)(p_(n-1)p_1 + p_n), B_1=0.
def coeff : Nat → List Nat → Int
  | 0, _ => 0
  | n+1, p => ((corners p).map (coeff n)).sum + (Int.ofNat n) * (((corners p).map hook).sum + hook p)

-- Exact finite base certificates; no native_decide or external oracle.
theorem base10 : (parts 10).all (fun p => decide (0 ≤ coeff 10 p)) = true := by decide
theorem base12 : (parts 12).all (fun p => decide (0 ≤ coeff 12 p)) = true := by decide
theorem count10 : (parts 10).length = 42 := by decide
theorem count12 : (parts 12).length = 77 := by decide
theorem obstruction4 : coeff 4 [2,2] = -3 := by decide
theorem obstruction6 : coeff 6 [3,3] = -4 := by decide
theorem obstruction8 : coeff 8 [4,4] = -2 := by decide

#print axioms base10
#print axioms base12
#print axioms count10
#print axioms count12
#print axioms obstruction4
#print axioms obstruction6
#print axioms obstruction8
end RecordSchur25
