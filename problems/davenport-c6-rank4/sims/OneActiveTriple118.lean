import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

private def dot (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2
private def interior (e : List Nat) : List Nat :=
  (List.range 16).filter (fun g => g >= 4 && !(e.contains g))
private def gap (e q : List Nat) (w : Nat) : Int :=
  Int.ofNat (((interior e).filter (fun g => dot w g == 1)).length) -
  2*Int.ofNat ((q.filter (fun g => dot w g == 1)).length)
private def restrictMask (e : List Nat) (w : Nat) : Nat :=
  ((e.zipIdx).map (fun (g,i) => dot w g * 2^i)).sum
private def cert (e q : List Nat) (activeBit : Nat) : Bool :=
  q.length == 2 &&
  (List.range 16).all (fun w =>
    decide (gap e q w >= 0) &&
    (if gap e q w == 0 then !(Nat.testBit (restrictMask e w) activeBit) else true) &&
    (if gap e q w == 1 then restrictMask e w != 2^activeBit else true))

theorem badCrossOneActive : cert [4,8,13] [5,6] 0 = true := by decide
theorem twoPlusOneActiveDoubleRow : cert [4,5,8] [6,7] 0 = true := by decide
theorem twoPlusOneActiveSingleRow : cert [4,5,8] [6,14] 2 = true := by decide
theorem sameRowOneActive : cert [4,5,6] [8,12] 0 = true := by decide

private def minThree (e q : List Nat) : Bool :=
  q.length == 3 && (List.range 16).all (fun w => decide (gap e q w >= 0))
theorem threeExtraProfiles :
  [([4,8,13],[5,6,7]),([4,5,8],[6,7,14]),([4,5,6],[7,8,15]),([4,8,12],[5,6,7])].all
    (fun (e,q) => minThree e q) = true := by decide

private def compressionCert (types : List Nat) (selected : List Nat) : Bool :=
  (List.range 16).all (fun w =>
    5 <= ((types.zipIdx).filter (fun (g,i) =>
      (selected.contains i) != (dot w g == 1))).length)
theorem smallTypesSameRowBlock :
  compressionCert ([6,7,9,10,11,12,13,14,15] ++ [0,8,13]) [0,1,3,6,9] = true := by decide
theorem largeSharesRowBlock :
  compressionCert ([6,7,9,10,11,12,13,14,15] ++ [0,5,13]) [2,3,4,6,9] = true := by decide
theorem largeSharesRowBlockHighSameRow :
  compressionCert ([6,7,9,10,11,12,13,14,15] ++ [0,5,1]) [1,2,3,7,9] = true := by decide

private def mixed (i x y : Int) : Int :=
  let a := -2*(x+y)
  let b := a*(x+y)
  let c := a*(x^2+x*y+y^2)
  let k := -(a^2+3*b)
  let u := a-3*(i*x+(3-i)*y)
  let v := b-3*(i*x^2+(3-i)*y^2)
  let w := c-3*(i*x^3+(3-i)*y^3)
  let z := if i == 1 then x*y^2 else x^2*y
  3*k*(u^2+v)+u^4+12*u^2*v+9*v^2+18*u*w+1296*a*z

theorem fourthLayerMixedOne (x y : Int) :
  mixed 1 x y = -8*(x-2*y)*(x+y)*(2*x-y)*(5*x-y) := by unfold mixed; simp; grind
theorem fourthLayerMixedTwo (x y : Int) :
  mixed 2 x y = 8*(x-5*y)*(x-2*y)*(x+y)*(2*x-y) := by unfold mixed; simp; grind

#print axioms largeSharesRowBlockHighSameRow
#print axioms fourthLayerMixedOne
#print axioms fourthLayerMixedTwo
#print axioms badCrossOneActive
#print axioms twoPlusOneActiveDoubleRow
#print axioms twoPlusOneActiveSingleRow
#print axioms sameRowOneActive
#print axioms threeExtraProfiles
#print axioms smallTypesSameRowBlock
#print axioms largeSharesRowBlock
