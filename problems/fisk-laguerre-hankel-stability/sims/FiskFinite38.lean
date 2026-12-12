import Lean

/-! Independent exact arithmetic for the order-three Laguerre boundary theorem.
    No analytic or complex-number assertion is formalized in this file. -/
namespace FiskBoundary38
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- All polynomial coefficients are in ascending order. The recurrence for
-- r_k follows from the factorial/binomial ratio; the division is exact by that identity.
def rCoeffs (n : Nat) : List Int :=
  let c := (List.range (n+3)).foldl (fun a i => if i=0 then a else a*i) 1 / 2
  let (_,r) := (List.range n).foldl (fun (c,r) k =>
    let den := (k+1)*(k+3)
    let num := c*(n-k)
    let c' := num / den
    (c', Int.ofNat c' :: r)) (c,[Int.ofNat c])
  r.reverse

def coef (p : List Int) (i : Nat) : Int := p[i]?.getD 0

def add : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def mul : List Int → List Int → List Int
  | [], _ => []
  | a::p, q => add (q.map (a*·)) (if p.isEmpty then [] else 0::mul p q)

def diff (p : List Int) : List Int := (p.drop 1).zipIdx |>.map (fun (x,i) => (Int.ofNat (i+1))*x)
def scale (p : List Int) (a : Int) : List Int := p.map (a*·)
def sh (p : List Int) (n : Nat) : List Int := List.replicate n 0 ++ p

def everyOther : Bool → List Int → List Int
  | s, a::_::p => (if s then a else -a)::everyOther (!s) p
  | s, [a] => [if s then a else -a]
  | _, [] => []

def sqMod (r : List Int) : List Int :=
  everyOther true (mul r (r.zipIdx.map fun (c,i) => if i%2=0 then c else -c))

def numerator (p : List Int) : List Int :=
  let p1 := diff p
  let p2 := diff p1
  let p3 := diff p2
  let pSq := mul p p
  let p1Sq := mul p1 p1
  let v0 := mul pSq p1
  let v1 := sh (scale (add (mul pSq p2) (scale (mul p p1Sq) (-1))) 5) 1
  let v2 := sh (add (add (scale (mul pSq p3) 2) (scale (mul (mul p p1) p2) (-6))) (scale (mul p1Sq p1) 4)) 2
  add (add v0 v1) v2

-- Evaluates b^d P(a/b) without rational normalization.
def homogeneousEval (p : List Int) (a b : Int) : Int :=
  ((p.reverse).foldl (fun (v,pow) c => (a*v+pow*c,b*pow)) ((0:Int),(1:Int))).1

def finiteOK (n : Nat) : Bool :=
  let r := rCoeffs n
  let p := sqMod r
  let d := numerator p
  r.length == n+1 && coef r n == 1 && p.length == n+1 && p.all (fun c => c > 0) &&
    coef d 0 > 0 && (d.drop 1).all (fun c => c <= 0) &&
    homogeneousEval d 36 (Int.ofNat (n*(n+3))) < 0

theorem finite_1 : finiteOK 1 = true := by decide +kernel
theorem finite_2 : finiteOK 2 = true := by decide +kernel
theorem finite_3 : finiteOK 3 = true := by decide +kernel
theorem finite_4 : finiteOK 4 = true := by decide +kernel
theorem finite_5 : finiteOK 5 = true := by decide +kernel
theorem finite_6 : finiteOK 6 = true := by decide +kernel
theorem finite_7 : finiteOK 7 = true := by decide +kernel
theorem finite_8 : finiteOK 8 = true := by decide +kernel
theorem finite_9 : finiteOK 9 = true := by decide +kernel
theorem finite_10 : finiteOK 10 = true := by decide +kernel
theorem finite_11 : finiteOK 11 = true := by decide +kernel
theorem finite_12 : finiteOK 12 = true := by decide +kernel
theorem finite_13 : finiteOK 13 = true := by decide +kernel
theorem finite_14 : finiteOK 14 = true := by decide +kernel
theorem finite_15 : finiteOK 15 = true := by decide +kernel
theorem finite_16 : finiteOK 16 = true := by decide +kernel
theorem finite_17 : finiteOK 17 = true := by decide +kernel
theorem finite_18 : finiteOK 18 = true := by decide +kernel
theorem finite_19 : finiteOK 19 = true := by decide +kernel
theorem finite_20 : finiteOK 20 = true := by decide +kernel
theorem finite_21 : finiteOK 21 = true := by decide +kernel
theorem finite_22 : finiteOK 22 = true := by decide +kernel
theorem finite_23 : finiteOK 23 = true := by decide +kernel
theorem finite_24 : finiteOK 24 = true := by decide +kernel
theorem finite_25 : finiteOK 25 = true := by decide +kernel
theorem finite_26 : finiteOK 26 = true := by decide +kernel
theorem finite_27 : finiteOK 27 = true := by decide +kernel
theorem finite_28 : finiteOK 28 = true := by decide +kernel
theorem finite_29 : finiteOK 29 = true := by decide +kernel
theorem finite_30 : finiteOK 30 = true := by decide +kernel
theorem finite_31 : finiteOK 31 = true := by decide +kernel
theorem finite_32 : finiteOK 32 = true := by decide +kernel
theorem finite_33 : finiteOK 33 = true := by decide +kernel
theorem finite_34 : finiteOK 34 = true := by decide +kernel
theorem finite_35 : finiteOK 35 = true := by decide +kernel
theorem finite_36 : finiteOK 36 = true := by decide +kernel
theorem finite_37 : finiteOK 37 = true := by decide +kernel
theorem finite_38 : finiteOK 38 = true := by decide +kernel
theorem finite_39 : finiteOK 39 = true := by decide +kernel
theorem finite_40 : finiteOK 40 = true := by decide +kernel
theorem finite_41 : finiteOK 41 = true := by decide +kernel
theorem finite_42 : finiteOK 42 = true := by decide +kernel
theorem finite_43 : finiteOK 43 = true := by decide +kernel
theorem finite_44 : finiteOK 44 = true := by decide +kernel
theorem finite_45 : finiteOK 45 = true := by decide +kernel
theorem finite_46 : finiteOK 46 = true := by decide +kernel
theorem finite_47 : finiteOK 47 = true := by decide +kernel
theorem finite_48 : finiteOK 48 = true := by decide +kernel
theorem finite_49 : finiteOK 49 = true := by decide +kernel
#print axioms finite_1
#print axioms finite_2
#print axioms finite_3
#print axioms finite_4
#print axioms finite_5
#print axioms finite_6
#print axioms finite_7
#print axioms finite_8
#print axioms finite_9
#print axioms finite_10
#print axioms finite_11
#print axioms finite_12
#print axioms finite_13
#print axioms finite_14
#print axioms finite_15
#print axioms finite_16
#print axioms finite_17
#print axioms finite_18
#print axioms finite_19
#print axioms finite_20
#print axioms finite_21
#print axioms finite_22
#print axioms finite_23
#print axioms finite_24
#print axioms finite_25
#print axioms finite_26
#print axioms finite_27
#print axioms finite_28
#print axioms finite_29
#print axioms finite_30
#print axioms finite_31
#print axioms finite_32
#print axioms finite_33
#print axioms finite_34
#print axioms finite_35
#print axioms finite_36
#print axioms finite_37
#print axioms finite_38
#print axioms finite_39
#print axioms finite_40
#print axioms finite_41
#print axioms finite_42
#print axioms finite_43
#print axioms finite_44
#print axioms finite_45
#print axioms finite_46
#print axioms finite_47
#print axioms finite_48
#print axioms finite_49
end FiskBoundary38
