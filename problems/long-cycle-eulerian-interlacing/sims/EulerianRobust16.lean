import Std

/-! Agent16: exact scalar margins of the doubled-weight Eulerian perturbation
    theorem, plus a literal small-permutation descent/cycle enumeration.
    No analytic series theorem or full original conjecture is asserted here. -/
namespace EulerianRobust16

def tailCost (r : Rat) : Rat := 2 * (r / (1-r)^2 + 2*r/(1-r))

theorem central_margin : (2 : Rat) * ((10/7)*(4/3)*(2/25)+1/1000) < 4/5 := by decide +kernel

theorem endpoint_two : (2 : Rat) - 4*(5/8)^2 = 7/16 ∧
    (2 : Rat) + 4*(5/8)^2 = 57/16 := by
  constructor <;> decide +kernel

theorem derivative_margins : (1 : Rat) - 4*(5/8)^3 = 3/128 ∧
    (1 : Rat) - 2*(5/12)^2 = 47/72 ∧ (1 : Rat) + 2*(5/12)^2 = 97/72 ∧
    (1 : Rat) - 2*(5/16)^2 = 103/128 ∧ (1 : Rat) + 2*(5/16)^2 = 153/128 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

theorem derivative_ratios : (3 : Rat)/2*(5/8) < 1 ∧
    (2 : Rat)*(5/12) < 1 ∧ (2 : Rat)*(5/16) < 1 := by decide +kernel

theorem tail_fifty : tailCost (1/50) = (296 : Rat)/2401 := by decide +kernel

theorem small_mode_margin : (3 : Rat)/128 - (57/16)*(2/10000+tailCost (1/10000)) > 0 := by decide +kernel

theorem mode_three_margin : (3 : Rat)/128 - (57/16)*(2/1000+tailCost (1/2500)) > 0 := by decide +kernel

theorem mode_four_margin : (47 : Rat)/72 - (97/72)*(2/50) - (57/16)*tailCost (1/50) > 0 := by decide +kernel

theorem large_mode_margin : (103 : Rat)/128 - (153/128)*(2/7) - (57/16)*tailCost (1/50) > 0 := by decide +kernel

theorem elementary_exp_lower : (27 : Rat)/10 < 1+1+1/2+1/6+1/24+1/120 ∧
    ((27 : Rat)/10)^4 > 50 ∧ ((27 : Rat)/10)^2 > 7 ∧
    ((27 : Rat)/10)^7 > 1000 ∧ ((27 : Rat)/10)^8 > 2500 ∧
    ((27 : Rat)/10)^14 > 10000 := by decide +kernel

theorem small_mode_exponents : (128 : Rat)/(2*2^2) >= 14 ∧
    (128 : Rat)/3^2 >= 14 ∧ (128 : Rat)/(2*3^2) >= 7 ∧ (128 : Rat)/4^2 >= 8 ∧
    (128 : Rat)/(2*4^2) >= 4 := by decide +kernel

-- Enumerate one-line permutations by insertion of the greatest label.
def insertAll (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertAll x ys).map (fun zs => y :: zs)

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap (insertAll n)

def iter (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j+1 => p.getD (iter p i j) p.length

-- A permutation has no cycle shorter than k iff no point returns in 1..k-1.
def longCycles (p : List Nat) (k : Nat) : Bool :=
  (List.range p.length).all (fun i =>
    (List.range (k-1)).all (fun j => iter p i (j+1) != i))

def descents (p : List Nat) : Nat :=
  (List.zipWith (fun a b => decide (a > b)) p p.tail).countP id

def literalRow (n k : Nat) : List Nat :=
  let good := (perms n).filter (fun p => longCycles p k)
  (List.range n).map (fun d => good.countP (fun p => descents p == d))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem literal_small : literalRow 3 3 = [0,2,0] ∧
    ((List.range 2).map (fun j => literalRow 4 (j+3))) = [[0,3,3,0],[0,3,3,0]] ∧
    ((List.range 3).map (fun j => literalRow 5 (j+3))) =
      [[0,6,12,6,0],[0,6,12,6,0],[0,6,12,6,0]] := by decide +kernel

#print axioms central_margin
#print axioms endpoint_two
#print axioms derivative_margins
#print axioms derivative_ratios
#print axioms tail_fifty
#print axioms small_mode_margin
#print axioms mode_three_margin
#print axioms mode_four_margin
#print axioms large_mode_margin
#print axioms elementary_exp_lower
#print axioms small_mode_exponents
#print axioms literal_small
end EulerianRobust16
