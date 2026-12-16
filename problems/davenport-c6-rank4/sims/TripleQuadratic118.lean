import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

private def dot (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2
private def gap (e q : List Nat) (w : Nat) : Int :=
  Int.ofNat (((List.range 12).map (·+4)).filter (fun g => !(e.contains g) && dot w g == 1)).length -
  2*Int.ofNat ((q.filter (fun g => dot w g == 1)).length)
private def mask (e : List Nat) (w : Nat) : Nat :=
  ((e.zipIdx).map (fun (g,i) => dot w g * 2^i)).sum
private def zeros (e q : List Nat) := (List.range 16).filter (fun w => gap e q w == 0)
private def ones (e q : List Nat) := ((List.range 16).filter (fun w => gap e q w == 1)).map (mask e)
private def minProf (e q : List Nat) := (List.range 16).all (fun w => decide (gap e q w >= 0))

theorem badCrossQuadraticProfile :
  minProf [4,8,13] [5,6] = true ∧ zeros [4,8,13] [5,6] = [0] ∧
  ones [4,8,13] [5,6] = [4,2,7] := by decide

theorem twoPlusOneQuadraticProfiles :
  minProf [4,5,8] [6,7] = true ∧ zeros [4,5,8] [6,7] = [0] ∧
  ones [4,5,8] [6,7] = [4,7] ∧
  minProf [4,8,5] [6,7] = true ∧ zeros [4,8,5] [6,7] = [0] ∧
  ones [4,8,5] [6,7] = [2,7] ∧
  minProf [8,4,5] [6,7] = true ∧ zeros [8,4,5] [6,7] = [0] ∧
  ones [8,4,5] [6,7] = [1,7] := by decide

private def supports : List (List Nat) := [[0,4,2,7],[0,4,7],[0,2,7],[0,1,7]]
-- Restrict to third parity zero: some singleton Fourier mode is absent.
theorem twoActiveMissingMode : supports.all (fun s =>
  let t := s.map (fun x => x % 4)
  !(t.contains 1 && t.contains 2)) = true := by decide

-- Adding the correction mode of one suitable small fiber preserves a missing mode.
theorem twoPlusOneCorrectedSlope :
  [(4,1),(2,2),(1,1)].all (fun (o,i) =>
    let t := [0,o%4,3,i]
    !(t.contains 1 && t.contains 2)) = true := by decide

private def chi (m e : Nat) : Int :=
  if ((List.range 3).filter (fun i => m.testBit i && e.testBit i)).length % 2 == 0 then 1 else -1

theorem equalRatioOutsideSmall1 : [0,1,7].all (fun m => chi m 0 == chi m 6) = true := by decide
theorem equalRatioOutsideSmall2 : [0,2,7].all (fun m => chi m 0 == chi m 5) = true := by decide
theorem equalRatioOutsideLarge1 : [0,4,7,1].all (fun m =>
  chi m 0 + chi m 4 == chi m 2 + chi m 6) = true := by decide
theorem equalRatioOutsideLarge2 : [0,4,7,2].all (fun m =>
  chi m 0 + chi m 4 == chi m 1 + chi m 5) = true := by decide

private def f (a b c x : Int) := a*x*x+b*x+c

theorem secondDifference (a b c x : Int) :
  f a b c (x+4)-2*f a b c (x+2)+f a b c x = 8*a := by unfold f; grind

theorem slopeCorrection (a b c x : Int) :
  f a b c (x+2)-f a b c x = 2*(b+a*(2*x+2)) := by unfold f; grind

private def q (a b c d e f x y : Int) := a*x*x+b*x*y+c*y*y+d*x+e*y+f

theorem gridMixedDifference (a b c d e f x y : Int) :
  q a b c d e f (x+2) (y+2)-q a b c d e f (x+2) y-
  q a b c d e f x (y+2)+q a b c d e f x y = 4*b := by unfold q; grind

theorem splitSlope (a b c d e f x v : Int) :
  q a b c d e f (x+2) v-q a b c d e f x v = 2*(a*(2*x+2)+b*v+d) := by unfold q; grind

#print axioms badCrossQuadraticProfile
#print axioms twoPlusOneQuadraticProfiles
#print axioms twoActiveMissingMode
#print axioms twoPlusOneCorrectedSlope
#print axioms equalRatioOutsideSmall1
#print axioms equalRatioOutsideSmall2
#print axioms equalRatioOutsideLarge1
#print axioms equalRatioOutsideLarge2
#print axioms secondDifference
#print axioms slopeCorrection
#print axioms gridMixedDifference
#print axioms splitSlope
