import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaOrdinary105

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

def momentDiff (d : Nat) : List Int :=
  padd (ppow [3,1] (4*d+3)) (pscale (-1) (pprod [ppow [4,1] (3*d), N [3,1] d]))

def momentOK (d : Nat) : Bool := (momentDiff d).all (fun a => decide (a >= 0))

theorem moments : momentOK 0 = true ∧ momentOK 1 = true ∧
  momentOK 2 = true ∧ momentOK 3 = true := by decide

def NN (p d : Nat) : Nat :=
  let a := p*(p-1)^3
  let b := p*(p-1)*(p-2)^3
  match d with
  | 0 => p^3
  | 1 => a
  | 2 => a+b
  | _ => a+3*b+p*(p-1)*(p-2)*(p-3)^3

abbrev tCheck (q d t : Nat) : Prop :=
  1000^6*(q-1)^3*NN (q-1) d*q^(3*d) ≤ t^6*q^6*(q-1)^(4*d)

abbrev hCheck (q d h : Nat) : Prop :=
  1000^6*q^12*(q-1)^(7*d)*(q+1)^d ≥ h^6*q^(6*d)*(q-1)^3*(q+1)^3*NN (q-1) d*NN (q+1) d

abbrev hFour (d h : Nat) : Prop :=
  1000^6*16^6*(45*10000)^(3*d)*3^d ≥ h^6*5^6*3^3*(64*10052)^(3*d)*NN 3 d

abbrev cutoff (q t h n : Nat) : Prop :=
  q*t^n < 1000^n ∧ (q+1)*(1000^n-q*t^n)^2*h^n ≥ q*1000^(3*n)

theorem four : tCheck 4 2 718 ∧ tCheck 4 3 718 ∧
  hFour 2 1004 ∧ hFour 3 1004 ∧ cutoff 4 718 1004 11 := by decide

theorem five : tCheck 5 2 765 ∧ tCheck 5 3 765 ∧
  hCheck 5 2 1011 ∧ hCheck 5 3 1011 ∧ cutoff 5 765 1011 14 := by decide

theorem six : tCheck 6 2 807 ∧ tCheck 6 3 807 ∧
  hCheck 6 2 1016 ∧ hCheck 6 3 1016 ∧ cutoff 6 807 1016 17 := by decide

#print axioms moments
#print axioms four
#print axioms five
#print axioms six

end SigmaOrdinary105
