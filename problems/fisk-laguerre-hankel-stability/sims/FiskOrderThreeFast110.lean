import Std
namespace FastFisk110
set_option maxRecDepth 200000
set_option maxHeartbeats 0
abbrev Poly := List Int
def add : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q
def scale (c : Int) (p : Poly) : Poly := p.map (fun x => c*x)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def derivAux : Nat -> Poly -> Poly
  | _, [] => []
  | k, a::p => (Int.ofNat k*a)::derivAux (k+1) p
def deriv (p : Poly) : Poly := derivAux 1 (p.drop 1)
def fact (n : Nat) : Nat := (List.range n).foldl (fun s i => s*(i+1)) 1
def lagAux : Nat -> Nat -> Nat -> Poly
  | 0, _, c => [Int.ofNat c]
  | r+1, k, c => Int.ofNat c :: lagAux r (k+1) (c*(r+1)/((k+1)*(k+3)))
def lag (n : Nat) : Poly := lagAux n 0 (fact (n+2)/2)
def alt : Bool -> Poly -> Poly
  | _, [] => []
  | b, x::p => (if b then x else -x)::alt (!b) p
def evenAlt : Bool -> Poly -> Poly
  | _, [] => []
  | b, [x] => [if b then x else -x]
  | b, x::_::p => (if b then x else -x)::evenAlt (!b) p
def modulus (n : Nat) : Poly := let r := lag n; evenAlt true (mul r (alt true r))
def densityNumerator (n : Nat) : Poly :=
  let p := modulus n
  let dp := deriv p
  let v := add (mul p dp) (0 :: sub (mul p (deriv dp)) (mul dp dp))
  add (mul p v) (scale 2 (0 :: sub (mul p (deriv v)) (scale 2 (mul dp v))))
def finiteOK (n : Nat) : Bool :=
  let w := densityNumerator n
  (modulus n).all (fun c => decide (c > 0)) &&
  decide (w.headD 0 > 0) && (w.drop 1).all (fun c => decide (c <= 0)) && (w.drop 1).any (fun c => decide (c < 0))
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
end FastFisk110
