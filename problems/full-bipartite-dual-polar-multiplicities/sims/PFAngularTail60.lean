import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PFAngularTail60

def weights : List Rat :=
  [9/20, 13/100] ++ (List.range 8).map (fun j => (1 : Rat) / (4 * (2 : Rat)^j)) ++ [1/512]

def scaled (c : Rat) : List Rat := weights.map (c * ·)

def hVal (c : Rat) : Rat := ((scaled c).map (fun w => 1 / (1-w))).foldl (·*·) 1

def hPhase (c : Rat) : Rat := ((scaled c).map (fun w => w / (1-w))).foldl (·+·) 0

def addWeight (w : Rat) (cs : List Rat) : List Rat :=
  ((cs.foldl (fun acc c => let x := c+w*acc.2; (x::acc.1,x)) (([] : List Rat), (0 : Rat))).1).reverse

def hCoeffs (ws : List Rat) (n : Nat) : List Rat :=
  ws.foldl (fun cs w => addWeight w cs) (1 :: List.replicate n 0)

def edgeTail (n : Nat) (c : Rat) : Rat :=
  hVal c * (hPhase c - (Rat.ofInt (Int.ofNat (n+1)))) +
  (((hCoeffs (scaled c) n).zip (List.range (n+1))).map
    (fun p => p.1 * (Rat.ofInt (Int.ofNat (n+1-p.2))))).foldl (·+·) 0

def schurTail (n : Nat) (c : Rat) : Rat :=
  hVal c * hVal c - (hCoeffs (scaled c ++ scaled c) (n-1)).foldl (·+·) 0

def cosUpper (n : Nat) : Rat :=
  let x : Rat := (157/50) / (Rat.ofInt (Int.ofNat (n+1)))
  1-x*x/2+x^4/24

theorem weight_sum : weights.foldl (·+·) 0 = 27/25 := by decide +kernel

theorem h_bound : hVal 1 < 4 := by decide +kernel

theorem phase_bound : hPhase 1 < 8/5 := by decide +kernel

theorem reciprocal_mass_bound :
  (200/199 : Rat) * 2/(144/5) * (7/3)/(109/80) + 2*(200/199 : Rat)^2/(15^2) < 13/100 := by decide +kernel

theorem large_root_bounds :
  (200/199 : Rat)*(48/109) < 9/20 ∧ (200/199 : Rat)*(27/109) < 1/4 := by decide +kernel

theorem cosine_bounds :
  cosUpper 3 < 71/100 ∧ cosUpper 4 < 81/100 ∧ cosUpper 5 < 87/100 ∧
  cosUpper 6 < 91/100 ∧ cosUpper 7 < 93/100 := by decide +kernel

theorem edge_tail_bounds :
  edgeTail 2 (1/2) < 1/8 ∧ edgeTail 3 (71/100) < 1/8 ∧
  edgeTail 4 (81/100) < 1/8 ∧ edgeTail 5 (87/100) < 1/8 ∧
  edgeTail 6 1 < 1/10 := by decide +kernel

theorem schur_tail_bounds :
  schurTail 6 (91/100) < 1 ∧ schurTail 7 (93/100) < 1 ∧
  schurTail 8 1 < 1 := by decide +kernel

#print axioms weight_sum
#print axioms h_bound
#print axioms phase_bound
#print axioms reciprocal_mass_bound
#print axioms large_root_bounds
#print axioms cosine_bounds
#print axioms edge_tail_bounds
#print axioms schur_tail_bounds

end PFAngularTail60
