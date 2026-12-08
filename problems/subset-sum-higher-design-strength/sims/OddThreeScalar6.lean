import Std
/-! Exact scalar remainder for the order-three two-deletion pair obstruction.
No enumeration of abelian group types or subset incidences.
The analytic character/moment and coefficient bounds are proved in the manuscript. -/
namespace OddThreeScalar6

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1

def prev (n t : Nat) : Nat := if t=0 then 0 else choose n (t-1)

-- Max of repeated-root and distinct-root bounds for the coefficient
-- of (1+z^e)^(M-2 or M-1)/((1+z)(1+w*z)).
def coeffBound (e M : Nat) (d : Int) (singleton : Bool) : Nat :=
  if d < 0 then 0 else
    let j := d.toNat
    if M == 3 && !singleton then j+1 else
      let t := j/e
      let u := j%e
      let b := M-(if singleton then 3 else 4)
      let repeated := ((Int.ofNat ((u+1)*choose b t)) -
                     Int.ofNat ((e-1-u)*prev b t)).natAbs
      let distinct := min (u+1) (e-1-u) * choose (b+1) t
      max repeated distinct

-- Each entry (h,b) bounds the number for EACH sign h*chi=+/-eta.
-- Height selection removes all other h>1 with e=3h and 3 | n/e.
def supportBounds (N : Nat) : List (Nat × Nat) :=
  match N with
  | 9 => []
  | 15 => [(5,4)]
  | 21 => [(7,6)]
  | 27 => [(3,9)]
  | 33 => [(11,10)]
  | 39 => [(13,12)]
  | 45 => [(5,4)]
  | 51 => [(17,16)]
  | 57 => [(19,18)]
  | 63 => [(7,6)]
  | 69 => [(23,22)]
  | 75 => [(5,24),(25,24)]
  | _ => []

def etaError (N k : Nat) (singleton : Bool) : Nat :=
  (supportBounds N).foldl (fun z hb =>
    let h := hb.1
    let b := hb.2
    let m := N/h
    let c := if singleton then 1 else 2
    z + b*(coeffBound (3*h) m ((Int.ofNat k) - Int.ofNat (c*h)) singleton +
           coeffBound (3*h) m ((Int.ofNat k) - Int.ofNat (2*c*h)) singleton)) 0

def deltaError (N k : Nat) : Nat :=
  (List.range (N+1)).foldl (fun mx e =>
    if e >= 9 && N%e == 0 && e%3 == 0 then
      max mx ((List.range (min k (e-1))).foldl (fun s j =>
        let i := j+1
        if Nat.gcd i e == 1 then
          s+coeffBound e (3*N/e) ((Int.ofNat k)-Int.ofNat i) true
        else s) 0)
    else mx) 0

-- Square of lower bound in Type A, exact squared magnitude in Type B,
-- and exact magnitude in Type C. Signed previous binomials use zero
-- at negative indices (including k=3,4,5).
def leading (N k : Nat) : Int × Int × Nat :=
  let l := k/3
  let r := k%3
  let B : Int := Int.ofNat (choose (N-4) (l-1))
  let C : Int := if l < 2 then 0 else Int.ofNat (choose (N-4) (l-2))
  let E : Int := Int.ofNat (choose (N-4) l)
  let A : Int := Int.ofNat (choose (N-3) (l-1))
  let D : Int := Int.ofNat (choose (N-3) l)
  let a2 := if r == 2 then A*A+D*D-A*D else A*A
  let (b,c) := if r == 0 then (3*C,C-2*B)
                else if r == 1 then (B-2*C,3*B) else (C-2*B,E-2*B)
  (a2,b*b+c*c-b*c,(b+c).natAbs)

def singletonLow (N k : Nat) : Nat :=
  let j := (k-1)/3
  let r := (k-1)%3
  let D : Int := Int.ofNat (choose (N-3) j)
  let C : Int := Int.ofNat (prev (N-3) j)
  (if r == 0 then D-5*C else if r == 1 then -3*D+3*C else 5*D-C).natAbs

def good (N k : Nat) : Bool :=
  let (a2,b2,c) := leading N k
  let h := etaError N k false
  let H : Int := Int.ofNat (h*h)
  decide (a2 > H ∧ b2 > H ∧
      (c > h ∨ singletonLow N k > etaError N k true + 2*deltaError N k))

def allGood (N : Nat) : Bool :=
  (List.range ((3*N-3)/2-2)).all (fun j => good N (j+3))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem finite9 : allGood 9 = true := by decide
theorem finite15 : allGood 15 = true := by decide
theorem finite21 : allGood 21 = true := by decide
theorem finite27 : allGood 27 = true := by decide
theorem finite33 : allGood 33 = true := by decide
theorem finite39 : allGood 39 = true := by decide
theorem finite45 : allGood 45 = true := by decide
theorem finite51 : allGood 51 = true := by decide
theorem finite57 : allGood 57 = true := by decide
theorem finite63 : allGood 63 = true := by decide
theorem finite69 : allGood 69 = true := by decide
theorem finite75 : allGood 75 = true := by decide

-- Complex-valued applications of these identities use ordinary field algebra.
theorem offDiagonalImpliesDiagonal (u v w h : Rat)
  (a : u+v+h=0) (b : u+w+h=0) (c : v+w+h=0) :
  u+u+h=0 := by grind

#print axioms finite9
#print axioms finite15
#print axioms finite21
#print axioms finite27
#print axioms finite33
#print axioms finite39
#print axioms finite45
#print axioms finite51
#print axioms finite57
#print axioms finite63
#print axioms finite69
#print axioms finite75
#print axioms offDiagonalImpliesDiagonal
end OddThreeScalar6
