import Std
namespace NormalElementary729_10

def forms (r : Nat) : List (Nat × Nat) :=
  match r with
  | 1 => [(0,1)]
  | 2 => [(0,1),(1,2)]
  | 3 => [(1,4)]
  | 4 => [(1,10),(2,8)]
  | 5 => [(2,40)]
  | 6 => [(2,280),(3,80)]
  | _ => []

def constrained (r : Nat) : Nat := [1,3,9,27,81,729,6561][r]!
def ordinary (r : Nat) : Nat := [1,3,9,81,243,2187][r]!

def highBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range m).flatMap (fun i => (forms (i+1)).map (fun p => p.2 * f (m-(i+1)+p.1)))).foldl max 0

theorem constrained_table : (List.range 7).map (highBound constrained) = [0,1,6,18,72,360,2520] := by decide

theorem ordinary_table : (List.range 6).map (highBound ordinary) = [0,1,6,18,162,648] := by decide

theorem constrained_induction : ∀ m : Fin 7, highBound constrained m.val ≤ constrained m.val := by decide

theorem ordinary_induction : ∀ m : Fin 6, highBound ordinary m.val ≤ ordinary m.val := by decide

theorem bound_high_constrained : highBound constrained 6 < 3^8 := by decide

theorem bound_ordinary : ordinary 5 < 3^9 := by decide

-- Gaussian coefficients over F_3 via the Pascal recurrence.
def gaussian : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, h+1 => gaussian n h + 3^(h+1) * gaussian n (h+1)

def alternatingGaussian (k : Nat) : Int :=
  ((List.range (k+1)).map (fun h => (-1 : Int)^h * (gaussian k h : Int) * 3^(h*(h-1)/2))).sum

theorem gaussian_cancel : ∀ k : Fin 7, 0 < k.val → alternatingGaussian k.val = 0 := by decide

theorem gaussian_zero : alternatingGaussian 0 = 1 := by decide

theorem polar_counts :
  (3^2-1)/2 = (4:Nat) ∧
  (3^4-1)/2 = (40:Nat) ∧
  (16*2)/4 = (8:Nat) ∧
  (10*1)/1 = (10:Nat) ∧
  (40*4)/4 = (40:Nat) ∧
  (130*8)/13 = (80:Nat) ∧
  (112*10)/4 = (280:Nat) := by decide

#print axioms constrained_table
#print axioms ordinary_table
#print axioms constrained_induction
#print axioms ordinary_induction
#print axioms bound_high_constrained
#print axioms bound_ordinary
#print axioms gaussian_cancel
#print axioms gaussian_zero
#print axioms polar_counts
end NormalElementary729_10
