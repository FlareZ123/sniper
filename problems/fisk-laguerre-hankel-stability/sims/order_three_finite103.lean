import Std
namespace Fisk103
set_option maxHeartbeats 0
set_option maxRecDepth 200000
abbrev Poly := List Int

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (c : Int) (p : Poly) : Poly := p.map (fun x => c*x)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)

def deriv (p : Poly) : Poly :=
  (p.drop 1).zipIdx 1 |>.map (fun (x,k) => (Int.ofNat k)*x)

def lag (n : Nat) : Poly :=
  (List.range (n+1)).map (fun k =>
    Int.ofNat (fact n * fact (n+2) / (fact k * fact (n-k) * fact (k+2))))

def signed (p : Poly) : Poly :=
  p.zipIdx |>.map (fun (x,i) => if i%2 == 0 then x else -x)

def pMod (n : Nat) : Poly :=
  let v := mul (lag n) (signed (lag n))
  (List.range (n+1)).map (fun k =>
    let x := v[2*k]?.getD 0
    if k%2 == 0 then x else -x)

-- The exact positive coefficient recurrence derived independently
-- from the second-order ODE for r(it) and r(-it).
def modulusRec (n : Nat) : Poly :=
  ((List.range n).foldl (fun (acc : List Nat) k =>
    let x := acc.head!
    (x*(n-k)*(n+k+3)/(2*(k+1)*(k+2)*(k+3)*(2*k+3)))::acc)
    [(fact (n+2)/2)^2]).reverse.map Int.ofNat

-- Expanded, direct formula for P^3 (mu' + 2s mu'').
def density (p : Poly) : Poly :=
  let p1 := deriv p
  let p2 := deriv p1
  let p3 := deriv p2
  let pSq := mul p p
  let p1Sq := mul p1 p1
  add (mul pSq p1)
    (0 :: add (scale 5 (mul pSq p2))
      (add (scale (-5) (mul p p1Sq))
        (0 :: add (scale 2 (mul pSq p3))
          (add (scale (-6) (mul (mul p p1) p2))
            (scale 4 (mul p1Sq p1))))))

def finiteOK (n : Nat) : Bool :=
  let p := modulusRec n
  let d := density p
  (p == pMod n) && p.all (fun c => decide (c>0)) &&
    decide (d.head! > 0) && (d.drop 1).all (fun c => decide (c ≤ 0)) &&
    (d.drop 1).any (fun c => decide (c < 0))

theorem finite_1 : finiteOK 1 = true := by decide
#print axioms finite_1
theorem finite_2 : finiteOK 2 = true := by decide
#print axioms finite_2
theorem finite_3 : finiteOK 3 = true := by decide
#print axioms finite_3
theorem finite_4 : finiteOK 4 = true := by decide
#print axioms finite_4
theorem finite_5 : finiteOK 5 = true := by decide
#print axioms finite_5
theorem finite_6 : finiteOK 6 = true := by decide
#print axioms finite_6
theorem finite_7 : finiteOK 7 = true := by decide
#print axioms finite_7
theorem finite_8 : finiteOK 8 = true := by decide
#print axioms finite_8
theorem finite_9 : finiteOK 9 = true := by decide
#print axioms finite_9
theorem finite_10 : finiteOK 10 = true := by decide
#print axioms finite_10
theorem finite_11 : finiteOK 11 = true := by decide
#print axioms finite_11
theorem finite_12 : finiteOK 12 = true := by decide
#print axioms finite_12
theorem finite_13 : finiteOK 13 = true := by decide
#print axioms finite_13
theorem finite_14 : finiteOK 14 = true := by decide
#print axioms finite_14
theorem finite_15 : finiteOK 15 = true := by decide
#print axioms finite_15
theorem finite_16 : finiteOK 16 = true := by decide
#print axioms finite_16
theorem finite_17 : finiteOK 17 = true := by decide
#print axioms finite_17
theorem finite_18 : finiteOK 18 = true := by decide
#print axioms finite_18
theorem finite_19 : finiteOK 19 = true := by decide
#print axioms finite_19
theorem finite_20 : finiteOK 20 = true := by decide
#print axioms finite_20
theorem finite_21 : finiteOK 21 = true := by decide
#print axioms finite_21
theorem finite_22 : finiteOK 22 = true := by decide
#print axioms finite_22
theorem finite_23 : finiteOK 23 = true := by decide
#print axioms finite_23
theorem finite_24 : finiteOK 24 = true := by decide
#print axioms finite_24
theorem finite_25 : finiteOK 25 = true := by decide
#print axioms finite_25
theorem finite_26 : finiteOK 26 = true := by decide
#print axioms finite_26
theorem finite_27 : finiteOK 27 = true := by decide
#print axioms finite_27
theorem finite_28 : finiteOK 28 = true := by decide
#print axioms finite_28
theorem finite_29 : finiteOK 29 = true := by decide
#print axioms finite_29
theorem finite_30 : finiteOK 30 = true := by decide
#print axioms finite_30
theorem finite_31 : finiteOK 31 = true := by decide
#print axioms finite_31
theorem finite_32 : finiteOK 32 = true := by decide
#print axioms finite_32
theorem finite_33 : finiteOK 33 = true := by decide
#print axioms finite_33
theorem finite_34 : finiteOK 34 = true := by decide
#print axioms finite_34
theorem finite_35 : finiteOK 35 = true := by decide
#print axioms finite_35
theorem finite_36 : finiteOK 36 = true := by decide
#print axioms finite_36
theorem finite_37 : finiteOK 37 = true := by decide
#print axioms finite_37
theorem finite_38 : finiteOK 38 = true := by decide
#print axioms finite_38
theorem finite_39 : finiteOK 39 = true := by decide
#print axioms finite_39
theorem finite_40 : finiteOK 40 = true := by decide
#print axioms finite_40
theorem finite_41 : finiteOK 41 = true := by decide
#print axioms finite_41
theorem finite_42 : finiteOK 42 = true := by decide
#print axioms finite_42
theorem finite_43 : finiteOK 43 = true := by decide
#print axioms finite_43
theorem finite_44 : finiteOK 44 = true := by decide
#print axioms finite_44
theorem finite_45 : finiteOK 45 = true := by decide
#print axioms finite_45
theorem finite_46 : finiteOK 46 = true := by decide
#print axioms finite_46
theorem finite_47 : finiteOK 47 = true := by decide
#print axioms finite_47
theorem finite_48 : finiteOK 48 = true := by decide
#print axioms finite_48
theorem finite_49 : finiteOK 49 = true := by decide
#print axioms finite_49

end Fisk103
