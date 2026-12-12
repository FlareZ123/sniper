import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaHigh105

abbrev expCheck (a b num den : Nat) : Prop :=
  a < b ∧ den * (2*b*b-a*a) < num * 2*b*(b-a)

theorem exp01 : expCheck 318376968169825097 16052649984000000000
  10201 10000 := by decide

theorem exp11 : expCheck 514432886285071742676494239109
  100877736960000000000000000000000 10052 10000 := by decide

theorem cycleCharge : 28*10052^2 > 27*10201^2 := by decide

abbrev degreeCheck (d a b : Nat) : Prop :=
  b*16^6*(45*10000)^(3*d) > a*5^6*3^3*(64*10052)^(3*d)

theorem qFour : degreeCheck 0 27 1 ∧ degreeCheck 1 8 1 ∧
  degreeCheck 2 10 3 ∧ degreeCheck 3 14 9 := by decide

-- Ascending integer coefficient lists; trailing zeros are harmless.
def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (a : Int) (p : List Int) : List Int := p.map (a*·)

def pmul : List Int → List Int → List Int
  | [], _ => []
  | a::p, q => padd (pscale a q) (0::pmul p q)

def ppow (p : List Int) : Nat → List Int
  | 0 => [1]
  | n+1 => pmul p (ppow p n)

def pprod (ps : List (List Int)) : List Int := ps.foldl pmul [1]

def N (x : List Int) (d : Nat) : List Int :=
  let y := padd x [-1]
  let z := padd x [-2]
  let w := padd x [-3]
  let a := pmul x (ppow y 3)
  let b := pprod [x,y,ppow z 3]
  match d with
  | 0 => ppow x 3
  | 1 => a
  | 2 => padd a b
  | _ => padd (padd a (pscale 3 b)) (pprod [x,y,z,ppow w 3])

def difference (d : Nat) : List Int :=
  let x : List Int := [5,1]
  let y : List Int := [4,1]
  let z : List Int := [6,1]
  let L := pprod [ppow x 12,ppow y (7*d),ppow z d]
  let R := pprod [ppow x (6*d),ppow y 3,ppow z 3,N y d,N z d]
  padd L (pscale (-1) R)

def positive (d : Nat) : Bool :=
  let p := difference d
  decide (p.headD 0 > 0) && p.all (fun a => decide (a >= 0))

theorem allHigher : positive 0 = true ∧ positive 1 = true ∧
  positive 2 = true ∧ positive 3 = true := by decide

#print axioms exp01
#print axioms exp11
#print axioms cycleCharge
#print axioms qFour
#print axioms allHigher

end SigmaHigh105
