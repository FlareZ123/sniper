import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaDegree4Higher105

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

def st : Nat → List Int
  | 0 => [1]
  | 1 => [0,1]
  | 2 => [0,1,1]
  | 3 => [0,1,3,1]
  | _ => [0,1,7,6,1]

def N (x : List Int) (d : Nat) : List Int :=
  ((st d).zipIdx).foldl (fun r (c,j) =>
    padd r (pscale c (pmul (pprod ((List.range j).map (fun i => padd x [- (Int.ofNat i)])))
      (ppow (padd x [- (Int.ofNat j)]) 4)))) []

def difference (d : Nat) : List Int :=
  let x : List Int := [10,1]
  let y : List Int := [9,1]
  let z : List Int := [11,1]
  let L := pprod [ppow x 16,ppow y (9*d),ppow z d]
  let R := pprod [ppow x (8*d),ppow y 4,ppow z 4,N y d,N z d]
  padd L (pscale (-1) R)

def positive (d : Nat) : Bool :=
  let p := difference d
  decide (p.headD 0 > 0) && p.all (fun a => decide (a >= 0))

theorem allHigher : positive 0 = true ∧ positive 1 = true ∧
  positive 2 = true ∧ positive 3 = true ∧ positive 4 = true := by decide

def K44 (q : Nat) : Nat :=
  q*(q-1)^4+7*q*(q-1)*(q-2)^4+6*q*(q-1)*(q-2)*(q-3)^4+
  q*(q-1)*(q-2)*(q-3)*(q-4)^4

theorem completeComponents : K44 7^2 > K44 6*K44 8 ∧
  K44 8^2 > K44 7*K44 9 ∧ K44 9^2 > K44 8*K44 10 := by decide

#print axioms allHigher
#print axioms completeComponents

end SigmaDegree4Higher105
