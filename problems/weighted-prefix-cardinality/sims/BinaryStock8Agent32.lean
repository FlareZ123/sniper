import DepthFiveBaseAgent35
open DepthFiveAgent35
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace BinaryStock8Agent32
-- Reuse A35's generic, unbounded Sardinas-Patterson soundness theorem.
def code : List Word := [[1], [1, 0, 0, 0], [1, 0, 0, 1], [0, 0, 0, 0, 1], [0, 0, 1, 0, 1], [1, 0, 1, 0, 0], [1, 0, 1, 0, 1], [1, 0, 1, 1, 0], [0, 0, 1, 0, 0, 1], [0, 1, 0, 0, 0, 1], [0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0, 1], [0, 1, 0, 1, 0, 0, 1], [0, 0, 1, 0, 1, 0, 0, 1], [0, 1, 0, 0, 0, 1, 0, 1], [1, 0, 1, 0, 0, 0, 0, 1], [1, 0, 1, 0, 1, 0, 0, 0], [1, 0, 1, 1, 0, 0, 0, 0], [1, 1, 0, 0, 0, 0, 0, 1], [1, 1, 0, 0, 1, 0, 0, 0]]
def residuals : List Word := [[0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 1], [0, 0, 0, 1, 0, 1], [0, 0, 1], [0, 0, 1, 0, 0, 0], [0, 1], [0, 1, 0, 0], [0, 1, 0, 0, 0, 0, 1], [0, 1, 0, 0, 1], [0, 1, 0, 1], [0, 1, 0, 1, 0, 0, 0], [0, 1, 1, 0], [0, 1, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 1], [1, 0, 0, 1, 0, 0, 0]]
def choose (n k : Nat) : Nat := if k ≤ n then fact n / (fact k * fact (n-k)) else 0
def zeros (w : Word) : Nat := (w.filter (· == 0)).length
def ones (w : Word) : Nat := (w.filter (· == 1)).length
def contribution (a b : Nat) (w : Word) : Nat :=
  if w.all (· < 2) && zeros w ≤ a && ones w ≤ b then
    choose (a+b-w.length) (a-zeros w) else 0
def demand (a b : Nat) : Nat := (code.map (contribution a b)).sum
def stock (a b : Nat) : Int := (choose (a+b) a : Int) - (demand a b : Int)
def row (n : Nat) : List Int := (List.range (n+1)).map (fun b => stock (n-b) b)
theorem closed : closedCheck code residuals = true := by decide
theorem ud : UD (fun w => w ∈ code) := closed_ud _ _ (closedCheck_sound _ _ closed)
theorem distinct : code.Nodup := by decide
theorem count_words : code.length = 21 := by decide
theorem binary_and_bounded : code.all (fun w => w.length > 0 && w.length ≤ 8 && w.all (· < 2)) = true := by decide
theorem singleton : [1] ∈ code := by decide
theorem capacity : choose 8 5 = 56 := by decide
theorem score57 : demand 5 3 = 57 := by decide
theorem negative : stock 5 3 = -1 := by decide
theorem relative_capacity : choose 8 5 - contribution 5 3 [1] = 35 := by decide
theorem relative_load : demand 5 3 - contribution 5 3 [1] = 36 := by decide
theorem target_occupied : code.any (fun w => zeros w == 5 && ones w == 3) = true := by decide
theorem row8 : row 8 = [1,5,8,-1,6,7,4,1,0] := by decide
theorem earlier_and_nine_nonnegative : ((List.range 8 ++ [9]).all (fun n => (row n).all (fun z => z ≥ 0))) = true := by decide
#print axioms closed
#print axioms ud
#print axioms distinct
#print axioms count_words
#print axioms binary_and_bounded
#print axioms singleton
#print axioms capacity
#print axioms score57
#print axioms negative
#print axioms relative_capacity
#print axioms relative_load
#print axioms target_occupied
#print axioms row8
#print axioms earlier_and_nine_nonnegative
end BinaryStock8Agent32
