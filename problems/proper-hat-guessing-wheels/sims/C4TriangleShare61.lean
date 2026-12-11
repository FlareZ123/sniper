import Std
namespace C4TriangleShare61

def edgePresent (mask : Nat) (i : Nat) : Bool := mask.testBit i

def residual (mask b a g0 g1 g2 : Nat) : Nat :=
  if a == b then 0 else
  (if edgePresent mask 0 && a != 0 && a != 1 && a != g0 && a != g1 then 1 else 0) +
  (if edgePresent mask 1 && a != 0 && a != 2 && a != g0 && a != g2 then 2 else 0) +
  (if edgePresent mask 2 && a != 1 && a != 2 && a != g1 && a != g2 then 4 else 0)

-- Minimum vertex-cover size of a subgraph of K3.
def tau (mask : Nat) : Nat := if mask == 0 then 0 else if mask == 7 then 2 else 1

def cost (mask b g0 g1 g2 : Nat) : Nat :=
  (List.range 9).foldl (fun s a => s + tau (residual mask b a g0 g1 g2)) 0

def pathCenter (mask g0 g1 g2 : Nat) : Bool :=
  if mask == 3 then g1 == 2 && g2 == 1 && 3 < g0
  else if mask == 5 then g0 == 2 && g2 == 0 && 3 < g1
  else if mask == 6 then g0 == 1 && g1 == 0 && 3 < g2
  else false

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem path_bound : ∀ (g0 g1 g2 : Fin 9),
    let c := cost 3 3 g0.val g1.val g2.val
    4 ≤ c ∧ (c = 4 → pathCenter 3 g0.val g1.val g2.val = true) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triangle_bound : ∀ (g0 g1 g2 : Fin 9),
    10 ≤ cost 7 3 g0.val g1.val g2.val := by decide

-- Global arithmetic of the exact slot count and final pigeonhole.
theorem tight_slots (outsideMixed outsideMono oneInside : Nat)
    (H₁ : outsideMixed + outsideMono = 30) (H₂ : oneInside = 36)
    (H₃ : 8 * outsideMixed + 10 * outsideMono + 4 * oneInside ≤ 384) :
    outsideMono = 0 := by omega

theorem impossible_columns (a b c : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (h : a+b+c ≤ 5) : False := by omega

#print axioms path_bound
#print axioms triangle_bound
#print axioms tight_slots
#print axioms impossible_columns
end C4TriangleShare61
