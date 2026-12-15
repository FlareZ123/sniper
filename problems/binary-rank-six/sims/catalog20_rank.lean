import Std
namespace CatalogTwenty142

def rows : List Nat := [15968,13428,10054,1639,14456,11082,8542,2667,127,16256,13716,7841,5301,1927,14744,6329,2955,415]
def ci : List Nat := [0,1,2,3,5,7]
def ri : List Nat := [0,1,2,3,4,9]
def coeff : List (List Int) := [[1,0,0,0,0,0,-1,0,-1,-1,-1,-1,-1,-2],[0,1,0,0,-1,0,1,0,1,2,1,1,0,1],[0,0,1,0,1,0,0,0,0,-1,0,-1,0,0],[0,0,0,1,1,0,0,0,0,-1,-1,0,0,0],[0,0,0,0,0,1,1,0,0,1,1,1,1,1],[0,0,0,0,0,0,0,1,1,1,1,1,1,1]]
def inverse : List (List Int) := [[-1,0,-1,1,0,0],[1,-1,1,0,0,0],[-1,1,0,0,0,0],[-1,0,0,0,1,0],[1,0,0,0,0,0],[0,0,0,0,0,1]]
def entry (i j : Nat) : Int := if rows[i]!.testBit j then 1 else 0
def sum6 (f : Nat → Int) : Int := ((List.range 6).map f).sum
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factor : ∀ i : Fin 18, ∀ j : Fin 14,
    entry i j = sum6 (fun k => entry i ci[k]! * coeff[k]![j]!) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem minor_inverse : ∀ i j : Fin 6,
    sum6 (fun k => inverse[i]![k]! * entry ri[k]! ci[j]!) = (if i = j then 1 else 0) := by decide

theorem sum_cap (ws : List Int) (h : ∀ w ∈ ws, w ≤ 4) : ws.sum ≤ 4 * (ws.length : Int) := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hw := h w (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons]
    omega

theorem deficit_identity (ws : List Int) : (ws.map (fun w => 4-w)).sum = 4*(ws.length : Int)-ws.sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    omega

theorem eleven_deficit (ws : List Int) (h : ∀ w ∈ ws, w ≤ 4)
    (s : ws.sum = 42) (l : ws.length ≤ 11) :
    ws.length = 11 ∧ (ws.map (fun w => 4-w)).sum = 2 := by
  have t := sum_cap ws h
  have e : ws.length = 11 := by omega
  constructor
  · exact e
  · rw [deficit_identity, e, s]; decide
#print axioms factor
#print axioms minor_inverse
#print axioms sum_cap
#print axioms deficit_identity
#print axioms eleven_deficit
end CatalogTwenty142
