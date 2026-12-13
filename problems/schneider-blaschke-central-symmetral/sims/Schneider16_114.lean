import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schneider16
abbrev V := Rat × Rat × Rat
abbrev Triple := Nat × Nat × Nat

def addV (x y : V) : V := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)
def scale (t : Rat) (x : V) : V := (t*x.1,t*x.2.1,t*x.2.2)
def dot (x y : V) : Rat := x.1*y.1+x.2.1*y.2.1+x.2.2*y.2.2
def cross (x y : V) : V := (x.2.1*y.2.2-x.2.2*y.2.1,x.2.2*y.1-x.1*y.2.2,x.1*y.2.1-x.2.1*y.1)
def N0 : Array V := #[(-4, -4, 4), (-3, 3, -3), (4, -1, 3), (-4, -1, 4), (-3, -3, -3), (-2, 1, 2), (0, 3, -1), (-3, -2, -4)]
def N : Array V := N0 ++ N0.map (scale (-1))
def s0 : Array Rat := #[(3779027590925389/2500000000000000), (378923794510507/400000000000000), (209820357158663/250000000000000), (13406139432669237/10000000000000000), (7568980925276353/10000000000000000), (6582806151982337/10000000000000000), (144531433449033/312500000000000), (10190195235013009/10000000000000000)]
def odd : Array Rat := #[0, 0, -1, 0, 1, (13/16), (3/16), (1/4)]
def r : Rat := 1/10^8
def t : Rat := 1/125
def vertices : Array Triple := #[(0, 3, 4), (0, 3, 9), (0, 4, 14), (0, 9, 14), (1, 5, 6), (1, 5, 10), (1, 6, 8), (1, 7, 10), (1, 7, 11), (1, 8, 11), (2, 9, 13), (2, 9, 15), (2, 11, 12), (2, 11, 13), (2, 12, 15), (3, 4, 10), (3, 5, 10), (3, 5, 15), (3, 9, 15), (4, 7, 10), (4, 7, 13), (4, 13, 14), (5, 6, 12), (5, 12, 15), (6, 8, 12), (7, 11, 13), (8, 11, 12), (9, 13, 14)]
def cycles : Array (List Nat) := #[[2, 3, 1, 0], [6, 9, 8, 7, 5, 4], [13, 12, 14, 11, 10], [0, 1, 18, 17, 16, 15], [15, 19, 20, 21, 2, 0], [4, 5, 16, 17, 23, 22], [22, 24, 6, 4], [7, 8, 25, 20, 19]]
def L : Array (Array Rat) := #[#[(-1289243/1000000), (547093/500000), (1279201/1000000), (-855887/1000000), (269099/250000), (-5967/250000), (659937/1000000), (533043/500000)], #[(615479/1000000), (-900267/1000000), (-31743/100000), (115311/125000), (90541/250000), (895343/500000), (19/160), (330431/1000000)], #[(692901/1000000), (-305673/1000000), (-726147/1000000), (36239/40000), (36917/250000), (393713/250000), (343759/500000), (66909/1000000)], #[(-294211/500000), (225497/200000), (287473/250000), (-1455809/1000000), (49699/50000), (-1137447/1000000), (58807/50000), (859661/1000000)], #[(605473/1000000), (90541/250000), (38337/250000), (813257/1000000), (-283867/500000), (1407183/1000000), (843127/1000000), (-10823/50000)], #[(-179/40000), (119379/200000), (545141/1000000), (-310213/1000000), (469061/1000000), (-129823/100000), (15737/20000), (6557/15625)], #[(137487/1000000), (21991/500000), (26443/100000), (178203/500000), (312269/1000000), (437139/500000), (-115581/200000), (376313/1000000)], #[(322047/500000), (354907/1000000), (74629/1000000), (755459/1000000), (-116247/500000), (1352199/1000000), (272827/250000), (-2562469/1000000)]]

def ev (s : Array Rat) : Array Rat := s ++ s
def od (s : Array Rat) : Array Rat := s ++ s.map (fun x => -x)
def h0 := ev s0

def determinant (T : Triple) : Rat := dot N[T.1]! (cross N[T.2.1]! N[T.2.2]!)
def coeff (T : Triple) : V × V × V :=
  let (i,j,k) := T; let d := determinant T
  (scale (1/d) (cross N[j]! N[k]!),scale (1/d) (cross N[k]! N[i]!),scale (1/d) (cross N[i]! N[j]!))
def point (T : Triple) (h : Array Rat) : V :=
  let (i,j,k) := T; let (a,b,c) := coeff T
  addV (addV (scale h[i]! a) (scale h[j]! b)) (scale h[k]! c)
def incident (T : Triple) (l : Nat) : Bool := l == T.1 || l == T.2.1 || l == T.2.2

def slack (T : Triple) (l : Nat) : Rat × Rat :=
  let (a,b,c) := coeff T; let n := N[l]!
  let z := dot n (point T h0)-h0[l]!
  let e := r*(1+(dot n a).abs+(dot n b).abs+(dot n c).abs) +
    t*(dot n (point T (od odd))-(od odd)[l]!).abs
  (z-e,z+e)
def triplesAt (i : Nat) : List Triple :=
  (List.range 16).flatMap fun j =>
    if i < j then (List.range 16).filterMap (fun k => if j < k then some (i,j,k) else none) else []

def checkTriple (T : Triple) : Bool :=
  if determinant T == 0 then !vertices.contains T else
  let rest := (List.range 16).filter (!incident T ·)
  if vertices.contains T then rest.all (fun l => decide ((slack T l).2 < 0))
  else rest.any (fun l => decide (0 < (slack T l).1))
def fanCheck (i : Nat) : Bool := (triplesAt i).all checkTriple

def area (i : Nat) (h : Array Rat) : Rat :=
  let cy := cycles[i]!
  let edges := cy.zip (cy.drop 1 ++ cy.take 1)
  ((edges.map fun (j,k) => dot N[i]! (cross (point vertices[j]! h) (point vertices[k]! h))).foldl (· + ·) 0)/2

def basis (j : Nat) : Array Rat := (List.range 8 |>.map (fun k => if j == k then 1 else 0)).toArray
def plus (x y : Array Rat) : Array Rat := (List.range 8 |>.map (fun j => x[j]!+y[j]!)).toArray
def entry (i j k : Nat) (phi : Array Rat → Array Rat) : Rat :=
  if j == k then area i (phi (basis j)) else
    (area i (phi (plus (basis j) (basis k)))-area i (phi (basis j))-area i (phi (basis k)))/2

def matrix (i : Nat) : Array (Array Rat) :=
  (List.range 8 |>.map (fun j => (List.range 8 |>.map (fun k => entry i j k ev)).toArray)).toArray

def Qe : Array (Array (Array Rat)) := #[#[#[(125/192), (-19/48), 0, (-2/3), (-3/8), 0, (1/8), 0], #[(-19/48), (-1/12), 0, (1/3), 0, 0, (1/2), 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[(-2/3), (1/3), 0, (2/3), (1/3), 0, 0, 0], #[(-3/8), 0, 0, (1/3), (1/18), 0, (1/3), 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[(1/8), (1/2), 0, 0, (1/3), 0, -1, 0], #[0, 0, 0, 0, 0, 0, 0, 0]], #[#[(-57/256), (-3/64), 0, (3/16), 0, 0, (9/32), 0], #[(-3/64), (-134/495), (105/176), (-7/60), 0, (-6/11), (9/88), (-91/240)], #[0, (105/176), (-189/176), 0, 0, (9/22), 0, (9/16)], #[(3/16), (-7/60), 0, (-1/5), 0, 0, 0, (1/10)], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, (-6/11), (9/22), 0, 0, 0, (9/22), 0], #[(9/32), (9/88), 0, 0, 0, (9/22), (-27/44), 0], #[0, (-91/240), (9/16), (1/10), 0, 0, 0, (-19/80)]], #[#[0, 0, 0, 0, 0, 0, 0, 0], #[0, (455/792), (-91/88), 0, 0, (13/33), 0, (13/24)], #[0, (-91/88), (110227/68376), (-26/259), (-143/666), (-26/77), 0, (-13/24)], #[0, 0, (-26/259), (-221/1554), (13/111), (13/42), 0, 0], #[0, 0, (-143/666), (13/111), (-1183/1998), 0, 0, (13/18)], #[0, (13/33), (-26/77), (13/42), 0, (-247/462), 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, (13/24), (-13/24), 0, (13/18), 0, 0, (-13/24)]], #[#[(-11/24), (11/48), 0, (11/24), (11/48), 0, 0, 0], #[(11/48), (-77/540), 0, (-11/45), 0, 0, 0, (11/90)], #[0, 0, (-33/259), (-187/1036), (11/74), (11/28), 0, 0], #[(11/24), (-11/45), (-187/1036), (-5973/10360), (-55/222), (55/168), 0, (-11/60)], #[(11/48), 0, (11/74), (-55/222), (-77/444), 0, 0, 0], #[0, 0, (11/28), (55/168), 0, (-143/168), 0, (11/28)], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, (11/90), 0, (-11/60), 0, (11/28), 0, (-11/105)]], #[#[(-27/128), 0, 0, (3/16), (1/32), 0, (3/16), 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, (-33/148), (9/74), (-91/148), 0, 0, (3/4)], #[(3/16), 0, (9/74), (-15/74), (-21/148), 0, 0, 0], #[(1/32), 0, (-91/148), (-21/148), (-1109/1480), (-7/10), (-1/20), (5/4)], #[0, 0, 0, 0, (-7/10), (-3/35), (3/10), (9/14)], #[(3/16), 0, 0, 0, (-1/20), (3/10), (-3/10), 0], #[0, 0, (3/4), 0, (5/4), (9/14), 0, (-51/28)]], #[#[0, 0, 0, 0, 0, 0, 0, 0], #[0, (-2/11), (3/22), 0, 0, 0, (3/22), 0], #[0, (3/22), (-9/77), (3/28), 0, (-57/308), 0, 0], #[0, 0, (3/28), (5/56), 0, (-13/56), 0, (3/28)], #[0, 0, 0, 0, (-7/30), (-1/35), (1/10), (3/14)], #[0, 0, (-57/308), (-13/56), (-1/35), (11621/21560), (-3/55), (-33/196)], #[0, (3/22), 0, 0, (1/10), (-3/55), (-12/55), 0], #[0, 0, 0, (3/28), (3/14), (-33/196), 0, (-9/49)]], #[#[(5/192), (5/48), 0, 0, (5/72), 0, (-5/24), 0], #[(5/48), (5/132), 0, 0, 0, (5/33), (-5/22), 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0], #[(5/72), 0, 0, 0, (-1/54), (1/9), (-1/9), 0], #[0, (5/33), 0, 0, (1/9), (-2/33), (-8/33), 0], #[(-5/24), (-5/22), 0, 0, (-1/9), (-8/33), (23/33), 0], #[0, 0, 0, 0, 0, 0, 0, 0]], #[#[0, 0, 0, 0, 0, 0, 0, 0], #[0, (-2639/6480), (29/48), (29/270), 0, 0, 0, (-551/2160)], #[0, (29/48), (-29/48), 0, (29/36), 0, 0, (-29/48)], #[0, (29/270), 0, (-29/180), 0, (29/84), 0, (-29/315)], #[0, 0, (29/36), 0, (145/108), (29/42), 0, (-493/252)], #[0, 0, 0, (29/84), (29/42), (-319/588), 0, (-29/49)], #[0, 0, 0, 0, 0, 0, 0, 0], #[0, (-551/2160), (-29/48), (-29/315), (-493/252), (-29/49), 0, (88189/35280)]]]

def Jentry (i j : Nat) : Rat := 2*((List.range 8).map (fun k => Qe[i]![j]![k]!*s0[k]!)).sum
def F0 (i : Nat) : Rat := area i (ev s0)+area i (od odd)

def eta (i : Nat) : Rat := (((List.range 8).map (fun j => L[i]![j]! * F0 j)).sum).abs
def defect (i j : Nat) : Rat := (if i == j then 1 else 0)-((List.range 8).map (fun k => L[i]![k]! * Jentry k j)).sum

def curvatureBound (i : Nat) : Rat :=
  ((List.range 8).map (fun j => ((List.range 8).map (fun k => (((List.range 8).map (fun l => L[i]![l]! * Qe[l]![j]![k]!)).sum).abs)).sum)).sum

def rowGuard (i : Nat) : Prop := eta i < 1/10^10 ∧ ((List.range 8).map (fun j => (defect i j).abs)).sum < 1/100

def rowCurvature (i : Nat) : Prop := curvatureBound i < 50

theorem support_box : ((List.range 8).all (fun i => decide (r+t*odd[i]!.abs < s0[i]!))) = true ∧ 0 < t := by decide +kernel

theorem contraction_scalar : (1/10^10 : Rat)+(1/100)*r+50*r*r < r ∧ (1/100 : Rat)+2*50*r < 1 := by decide +kernel

-- The real mixed-volume identity: v = 3c-2 for v=V(K)/V(D), c=brightness ratio.
-- Here V is the unnormalized symmetric mixed-volume scalar V(K,K,-K).
theorem mixed_volume_bridge (V0 V1 D c : Rat) (hD : 4*D=V0+3*V1) (hc : 2*c*D=V0+V1) : V0=(3*c-2)*D := by grind

theorem bound_bridge (v c : Rat) (h : v=3*c-2) (hv : (2/5:Rat) ≤ v) : (4/5:Rat) ≤ c := by grind
theorem matrix0 : (matrix 0 == Qe[0]!) = true := by decide +kernel
theorem matrix1 : (matrix 1 == Qe[1]!) = true := by decide +kernel
theorem matrix2 : (matrix 2 == Qe[2]!) = true := by decide +kernel
theorem matrix3 : (matrix 3 == Qe[3]!) = true := by decide +kernel
theorem matrix4 : (matrix 4 == Qe[4]!) = true := by decide +kernel
theorem matrix5 : (matrix 5 == Qe[5]!) = true := by decide +kernel
theorem matrix6 : (matrix 6 == Qe[6]!) = true := by decide +kernel
theorem matrix7 : (matrix 7 == Qe[7]!) = true := by decide +kernel
theorem fan0 : fanCheck 0 = true := by decide +kernel
theorem fan1 : fanCheck 1 = true := by decide +kernel
theorem fan2 : fanCheck 2 = true := by decide +kernel
theorem fan3 : fanCheck 3 = true := by decide +kernel
theorem fan4 : fanCheck 4 = true := by decide +kernel
theorem fan5 : fanCheck 5 = true := by decide +kernel
theorem fan6 : fanCheck 6 = true := by decide +kernel
theorem fan7 : fanCheck 7 = true := by decide +kernel
theorem fan8 : fanCheck 8 = true := by decide +kernel
theorem fan9 : fanCheck 9 = true := by decide +kernel
theorem fan10 : fanCheck 10 = true := by decide +kernel
theorem fan11 : fanCheck 11 = true := by decide +kernel
theorem fan12 : fanCheck 12 = true := by decide +kernel
theorem fan13 : fanCheck 13 = true := by decide +kernel
theorem row0 : rowGuard 0 := by unfold rowGuard; decide +kernel
theorem row1 : rowGuard 1 := by unfold rowGuard; decide +kernel
theorem row2 : rowGuard 2 := by unfold rowGuard; decide +kernel
theorem row3 : rowGuard 3 := by unfold rowGuard; decide +kernel
theorem row4 : rowGuard 4 := by unfold rowGuard; decide +kernel
theorem row5 : rowGuard 5 := by unfold rowGuard; decide +kernel
theorem row6 : rowGuard 6 := by unfold rowGuard; decide +kernel
theorem row7 : rowGuard 7 := by unfold rowGuard; decide +kernel
theorem curve0 : rowCurvature 0 := by unfold rowCurvature; decide +kernel
theorem curve1 : rowCurvature 1 := by unfold rowCurvature; decide +kernel
theorem curve2 : rowCurvature 2 := by unfold rowCurvature; decide +kernel
theorem curve3 : rowCurvature 3 := by unfold rowCurvature; decide +kernel
theorem curve4 : rowCurvature 4 := by unfold rowCurvature; decide +kernel
theorem curve5 : rowCurvature 5 := by unfold rowCurvature; decide +kernel
theorem curve6 : rowCurvature 6 := by unfold rowCurvature; decide +kernel
theorem curve7 : rowCurvature 7 := by unfold rowCurvature; decide +kernel
def edgeAdjacent (a b : Triple) : Bool :=
  (([a.1,a.2.1,a.2.2].filter (incident b)).length == 2)
def cycleCheck (i : Nat) : Bool :=
  let cy := cycles[i]!
  let required := (List.range vertices.size).filter (fun j => incident vertices[j]! i)
  cy.length >= 3 && cy.eraseDups.length == cy.length && cy.length == required.length &&
  cy.all (fun j => required.contains j) &&
  (cy.zip (cy.drop 1 ++ cy.take 1)).all (fun (j,k) => edgeAdjacent vertices[j]! vertices[k]!)
theorem cycle_guards : ((List.range 8).all cycleCheck) = true ∧ vertices.toList.eraseDups.length = 28 ∧ vertices.size = 28 := by decide +kernel

theorem areas_sign : ((List.range 8).all fun i => decide (0 < area i (ev s0) ∧ area i (od odd) < 0)) = true := by decide +kernel
#print axioms support_box
#print axioms contraction_scalar
#print axioms mixed_volume_bridge
#print axioms bound_bridge
#print axioms matrix0
#print axioms matrix1
#print axioms matrix2
#print axioms matrix3
#print axioms matrix4
#print axioms matrix5
#print axioms matrix6
#print axioms matrix7
#print axioms fan0
#print axioms fan1
#print axioms fan2
#print axioms fan3
#print axioms fan4
#print axioms fan5
#print axioms fan6
#print axioms fan7
#print axioms fan8
#print axioms fan9
#print axioms fan10
#print axioms fan11
#print axioms fan12
#print axioms fan13
#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
#print axioms row7
#print axioms curve0
#print axioms curve1
#print axioms curve2
#print axioms curve3
#print axioms curve4
#print axioms curve5
#print axioms curve6
#print axioms curve7
#print axioms cycle_guards
#print axioms areas_sign
end Schneider16
