import Std

namespace DavenportProfileLPAgent4

def hit (w g : Nat) : Bool :=
  ((List.range 4).filter (fun i => Nat.testBit w i && Nat.testBit g i)).length % 2 == 1

def types : List Nat := List.range 12 |>.map (fun j => j + 4)
def hitCount (w : Nat) : Nat := (types.filter (hit w)).length
def commonHitCount (w : Nat) (common : List Nat) : Nat := (common.filter (hit w)).length

def forbidden (w : Nat) (common : List Nat) (singleton five : Nat) : Bool :=
  (common.any (hit w)) || (hit w singleton && hit w five)

structure Primal where
  shape : List Nat
  common : List Nat
  singleton : Nat
  five : Nat
  d2 : List Nat
  deriving DecidableEq, Repr

def d2At (p : Primal) (g : Nat) : Nat :=
  if p.common.contains g then 0 else p.d2.getD (g - 4) 0

def primalGap2 (p : Primal) (w : Nat) : Int :=
  (2 * hitCount w + 4 * commonHitCount w p.common : Nat) -
    2 * (types.filter (hit w)).foldl (fun acc g => acc + d2At p g) 0

def primalValid (p : Primal) : Bool :=
  p.shape.length == 4 && p.common.length == 2 &&
  p.common.all (fun g => p.shape.contains g) &&
  p.shape.contains p.singleton && p.shape.contains p.five &&
  p.singleton != p.five && !(p.common.contains p.singleton) &&
  !(p.common.contains p.five) && p.d2.length == 12 &&
  p.d2.foldl (· + ·) 0 == 10 &&
  (List.range 16).all (fun w =>
    decide (0 ≤ primalGap2 p w) &&
      (if forbidden w p.common p.singleton p.five then decide (4 ≤ primalGap2 p w) else true))

def fractional : List Primal := [
  ⟨[4,5,8,12], [5,8], 4, 12, [0,0,1,1,0,0,1,1,1,3,1,1]⟩,
  ⟨[4,5,8,12], [5,8], 12, 4, [0,0,1,1,0,0,1,1,1,3,1,1]⟩,
  ⟨[4,5,8,12], [5,12], 4, 8, [0,0,1,1,1,3,1,1,0,0,1,1]⟩,
  ⟨[4,5,8,12], [5,12], 8, 4, [0,0,1,1,1,3,1,1,0,0,1,1]⟩
]

structure Dual where
  shape : List Nat
  common : List Nat
  singleton : Nat
  five : Nat
  ws : List Nat
  lam : Nat
  deriving DecidableEq, Repr

def dualReduced (d : Dual) (g : Nat) : Bool :=
  (d.ws.filter (fun w => hit w g)).length >= 2

def dualEpsilonCoefficient (d : Dual) : Nat :=
  d.lam * (d.ws.filter (fun w => forbidden w d.common d.singleton d.five)).length

def dualRhsTwice (d : Dual) : Nat :=
  d.ws.foldl (fun acc w => acc + hitCount w + 2 * commonHitCount w d.common) 0

def dualValid (d : Dual) : Bool :=
  d.shape.length == 4 && d.common.length == 2 && d.ws.length == 3 &&
  d.lam > 0 && d.common.all (fun g => d.shape.contains g) &&
  d.shape.contains d.singleton && d.shape.contains d.five &&
  d.singleton != d.five && !(d.common.contains d.singleton) &&
  !(d.common.contains d.five) &&
  (types.filter (fun g => !(d.common.contains g))).all (dualReduced d) &&
  dualEpsilonCoefficient d >= 2 && dualRhsTwice d == 20

def duals : List Dual := [
  ⟨[4,5,6,8],[4,5],6,8,[2,8,10],2⟩,
  ⟨[4,5,6,8],[4,5],8,6,[2,8,10],2⟩,
  ⟨[4,5,6,8],[4,6],5,8,[1,8,9],2⟩,
  ⟨[4,5,6,8],[4,6],8,5,[1,8,9],2⟩,
  ⟨[4,5,6,8],[5,6],4,8,[7,8,15],2⟩,
  ⟨[4,5,6,8],[5,6],8,4,[7,8,15],2⟩,
  ⟨[4,5,8,10],[4,5],8,10,[2,8,10],2⟩,
  ⟨[4,5,8,10],[4,5],10,8,[2,8,10],2⟩,
  ⟨[4,5,8,10],[8,10],4,5,[1,4,5],2⟩,
  ⟨[4,5,8,10],[8,10],5,4,[1,4,5],2⟩,
  ⟨[4,5,8,12],[4,5],8,12,[2,8,10],1⟩,
  ⟨[4,5,8,12],[4,5],12,8,[2,8,10],1⟩,
  ⟨[4,5,8,14],[4,5],8,14,[2,8,10],2⟩,
  ⟨[4,5,8,14],[4,5],14,8,[2,8,10],2⟩
]

structure UpperDual where
  shape : List Nat
  common : List Nat
  singleton : Nat
  five : Nat
  ws : List Nat
  deriving DecidableEq, Repr

def upperValid (d : UpperDual) : Bool :=
  d.shape.length == 4 && d.common.length == 2 && d.ws.length == 4 &&
  d.common.all (fun g => d.shape.contains g) &&
  d.shape.contains d.singleton && d.shape.contains d.five &&
  d.singleton != d.five && !(d.common.contains d.singleton) &&
  !(d.common.contains d.five) && d.ws.all (fun w => forbidden w d.common d.singleton d.five) &&
  (types.filter (fun g => !(d.common.contains g))).all
    (fun g => (d.ws.filter (fun w => hit w g)).length >= 2) &&
  d.ws.foldl (fun acc w => acc + hitCount w + 2 * commonHitCount w d.common) 0 == 28

def upperDuals : List UpperDual := [
  ⟨[4,5,8,12],[5,8],4,12,[1,3,5,7]⟩,
  ⟨[4,5,8,12],[5,8],12,4,[1,3,5,7]⟩,
  ⟨[4,5,8,12],[5,12],4,8,[1,3,13,15]⟩,
  ⟨[4,5,8,12],[5,12],8,4,[1,3,13,15]⟩
]

theorem four_fractional_optimality_duals_checked : upperDuals.all upperValid = true := by decide
theorem four_fractional_optimality_duals_count : upperDuals.length = 4 := by decide

structure AffineCombo where
  shape : List Nat
  common : List Nat
  singleton : Nat
  five : Nat
  d2 : List Nat
  terms : List (List Nat × Int)
  deriving DecidableEq, Repr

def profileGap (common P : List Nat) (w : Nat) : Int :=
  types.foldl (fun acc g =>
    if hit w g then
      acc + 1 - 2 * (if common.contains g then (-1 : Int) else if P.contains g then 1 else 0)
    else acc) 0

def affineMarginal (a : AffineCombo) (g : Nat) : Int :=
  (a.terms.filter (fun t => t.1.contains g)).foldl (fun acc t => acc + t.2) 0

def affineZeroCoefficient (a : AffineCombo) (w : Nat) : Int :=
  (a.terms.filter (fun t => profileGap a.common t.1 w == 0)).foldl (fun acc t => acc + t.2) 0

def affineGapSum (a : AffineCombo) (w : Nat) : Int :=
  a.terms.foldl (fun acc t => acc + t.2 * profileGap a.common t.1 w) 0

def fractionalGap2 (a : AffineCombo) (w : Nat) : Int :=
  (2 * hitCount w + 4 * commonHitCount w a.common : Nat) -
    2 * (types.filter (hit w)).foldl (fun acc g => acc + a.d2.getD (g - 4) 0) 0

def affineValid (a : AffineCombo) : Bool :=
  a.shape.length == 4 && a.common.length == 2 && a.terms.length > 0 &&
  a.common.all (fun g => a.shape.contains g) &&
  a.shape.contains a.singleton && a.shape.contains a.five && a.singleton != a.five &&
  !(a.common.contains a.singleton) && !(a.common.contains a.five) &&
  a.d2.length == 12 && a.d2.foldl (· + ·) 0 == 10 &&
  a.terms.all (fun t => t.1.length == 5 && !(t.1.any (a.common.contains))) &&
  a.terms.foldl (fun acc t => acc + t.2) 0 == 2 &&
  (types.filter (fun g => !(a.common.contains g))).all
    (fun g => affineMarginal a g == Int.ofNat (a.d2.getD (g - 4) 0)) &&
  (List.range 16).all (fun w =>
    affineGapSum a w == fractionalGap2 a w &&
      (if forbidden w a.common a.singleton a.five then affineZeroCoefficient a w == 0 else true))

def affineCombos : List AffineCombo := [
  ⟨[4,5,8,12],[5,8],4,12,[0,0,1,1,0,0,1,1,1,3,1,1],[
    ([4,6,7,12,15],1),([4,6,7,14,15],-2),([4,6,10,11,14],-1),
    ([4,6,11,14,15],2),([6,7,11,12,14],1),([7,12,13,14,15],1),
    ([9,10,11,12,13],3),([9,10,11,12,15],-2),([9,10,12,13,15],2),
    ([9,10,12,14,15],-1),([9,11,12,13,14],-2),([10,11,12,13,15],-3),
    ([10,11,12,14,15],1),([10,11,13,14,15],2)]⟩,
  ⟨[4,5,8,12],[5,12],4,8,[0,0,1,1,1,3,1,1,0,0,1,1],[
    ([4,6,7,8,11],-1),([4,6,7,9,10],2),([4,6,7,9,11],-1),
    ([4,6,8,9,11],1),([4,7,8,9,11],1),([4,7,9,10,11],-2),
    ([4,8,9,10,11],-2),([4,9,10,11,13],2),([7,8,9,10,11],2),
    ([8,9,10,11,13],-2),([8,9,10,11,15],1),([8,9,10,13,14],1),
    ([8,9,10,14,15],-1),([8,9,11,14,15],1),([9,10,11,14,15],1),
    ([9,10,13,14,15],-1)]⟩
]

theorem two_affine_incidence_cancellations_checked : affineCombos.all affineValid = true := by decide
theorem two_affine_incidence_cancellations_count : affineCombos.length = 2 := by decide

theorem four_fractional_profiles_checked : fractional.all primalValid = true := by decide
theorem fourteen_dual_obstructions_checked : duals.all dualValid = true := by decide
theorem four_fractional_profiles_count : fractional.length = 4 := by decide
theorem fourteen_dual_obstructions_count : duals.length = 14 := by decide

end DavenportProfileLPAgent4
