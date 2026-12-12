import Std

def det2 (x y : Fin 4) : Bool := x.val != 0 && y.val != 0 && x != y

def rankTwo3 (x y z : Fin 4) : Bool := det2 x y || det2 x z || det2 y z

def gateTwo (x y z : Fin 4) : Bool :=
  rankTwo3 x y z ^^ det2 x y ^^ det2 x z ^^ det2 y z

def transvection (x z : Fin 4) : Fin 4 :=
  if det2 x z then ⟨(x.val ^^^ z.val)%4, Nat.mod_lt _ (by decide)⟩ else x

theorem gateTwoZero : ∀ x y : Fin 4, gateTwo x y 0 = false := by decide

theorem gateTwoLinear : ∀ x y z : Fin 4,
  z ≠ 0 → gateTwo x y z = det2 (transvection x z) y := by decide

theorem transvectionInvol : ∀ x z : Fin 4,
  transvection (transvection x z) z = x := by decide

theorem gateTwoOrthogonal : ∀ x z : Fin 4,
  (List.finRange 4).foldl (fun n y => n + (if gateTwo x y z then (-1:Int) else 1)) 0 =
  (if x=0 ∨ z=0 then 4 else 0) := by decide

theorem threeAdicRankTwoStart : (4:Nat)^3=1+7*9 ∧ 4%9=4 := by decide

#print axioms gateTwoZero
#print axioms gateTwoLinear
#print axioms transvectionInvol
#print axioms gateTwoOrthogonal
#print axioms threeAdicRankTwoStart
