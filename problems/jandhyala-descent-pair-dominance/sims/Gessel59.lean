import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Gessel59
abbrev Q := Rat
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def falling (n s : Nat) : Nat := fact n / fact (n-s)
def binom (n k : Nat) : Nat := if k ≤ n then falling n k / fact k else 0
def qn (n : Nat) : Q := Rat.divInt (Int.ofNat n) 1
def A : Q := 1572/1000
def b : Q := 247/100
def eta : Q := 713/1000
def c : Q := 81/100
def C : Q := 823/1000
def x : Q := b/2
def N1 (d : Nat) : Q := A + qn d*b
def N2 (d : Nat) : Q := qn (binom d 2)*b^2+2*qn d*b*A+b
def N3 (d : Nat) : Q := qn (binom d 3)*b^3+(qn (binom d 2)+(qn d)^2)*b^2*A+3*qn d*b^2+5/6*b*A
def N (d q : Nat) : Q := if q=1 then N1 d else if q=2 then N2 d else N3 d
def u (n d q : Nat) : Q := min C (min (eta^(d-q)) (C*N d q/qn (binom (n-q) q)))
def ident (n d : Nat) : Q := if d=1 then (if n≥23 then (665/1000 : Q) else 67/100)^2 else eta^(2*d)/c^2
def low (d : Nat) : Q := ident 23 d + ([1,2,3] : List Nat).foldl (fun s q => s+(u 23 d q)^2/c^2*x^q/qn (fact q)) 0
def low6 : Q := eta^12/c^2 + ([1,2,3] : List Nat).foldl (fun s q => s+eta^(2*(6-q))/c^2*x^q/qn (fact q)) 0

theorem low_one : low 1 < 52/100 := by decide +kernel
theorem low_two : low 2 < 52/100 := by decide +kernel
theorem low_three : low 3 < 52/100 := by decide +kernel
theorem low_four : low 4 < 52/100 := by decide +kernel
theorem low_five : low 5 < 52/100 := by decide +kernel
theorem low_six_drop_placement : low6 < 52/100 := by decide +kernel

def expUpper (y : Q) (k : Nat) : Q := ((List.range (k+1)).foldl (fun a j => a+y^j/qn (fact j)) 0) + (y^(k+1)/qn (fact (k+1)))/(1-y/qn (k+2))
theorem exp_x : expUpper x 10 < 344/100 := by decide +kernel
theorem exp_26 : expUpper (26/10) 15 < 14 := by decide +kernel
theorem gf_exponent : x+(b/3)*(b/4)/(1-b/4) < 26/10 := by decide +kernel

def coeffs : Nat → List Q
  | 0 => [344/100]
  | n+1 => let fs := coeffs n
           fs ++ [((List.range (n+1)).foldl (fun a t => a+qn (t+1)*b^(t+2)/qn (t+3)*fs[n-t]!) 0)/qn (n+1)]
def tail2 : Q := ((List.range 6).foldl (fun a t => a+(coeffs 7)[t+2]!/qn (falling 23 (t+2))) 0) +
  ((List.range 13).foldl (fun a t => a+14*4^(t+8)/qn (falling 23 (t+8))) 0) +
  14*4^21/qn (falling 23 21)/(1-4/24)
def tail4 : Q := (C/c)^2*x^4/24/(1-x/5)
def tail1 : Q := (C/c)^2*b^2/(3*23)*(344/100-1)
theorem tail_four : tail4 < 133/1000 := by decide +kernel
theorem tail_one : tail1 < 223/1000 := by decide +kernel
theorem tail_two : tail2/c^2 < 71/1000 := by decide +kernel
theorem total_upper : (52/100 : Q)+133/1000+223/1000+71/1000 < 1 := by decide +kernel
-- Rational inequalities implied by 3.14159 < pi < 3.14160.
def piLo : Q := 314159/100000
def piHi : Q := 314160/100000
theorem inv_a : piHi/2 < A := by decide +kernel
theorem inv_a_sq : (piHi/2)^2 < b := by decide +kernel
theorem eta_bound : piHi^4/(16*12) < eta^2 := by decide +kernel
theorem endpoint_bound : piHi^2/12 < C ∧ piHi/4 < C := by decide +kernel
theorem alt_lower : 8/piHi^2-1/3^16 > c := by decide +kernel
theorem one_defect_large : ((8/piLo^2)*(1-piLo/2+piHi^2/8)+1/3^11)/c < 665/1000 := by decide +kernel
theorem one_defect_mid : ((8/piLo^2)*(1-piLo/2+piHi^2/8)+1/3^8)/c < 67/100 := by decide +kernel
#print axioms low_one
#print axioms low_two
#print axioms low_three
#print axioms low_four
#print axioms low_five
#print axioms low_six_drop_placement
#print axioms exp_x
#print axioms exp_26
#print axioms gf_exponent
#print axioms tail_four
#print axioms tail_one
#print axioms tail_two
#print axioms total_upper
#print axioms inv_a
#print axioms inv_a_sq
#print axioms eta_bound
#print axioms endpoint_bound
#print axioms alt_lower
#print axioms one_defect_large
#print axioms one_defect_mid

-- List all partitions of w into parts >= k with at most fuel parts.
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, w, _ => if w=0 then [[]] else []
  | fuel+1,w,k => if w=0 then [[]] else
      ((List.range (w+1)).filter (fun j => k≤j)).flatMap (fun j => (parts fuel (w-j) j).map (fun p => j::p))
def profiles (n : Nat) : List (List Nat) := (List.range (n+1)).flatMap (fun w => (parts w w 2).filter (fun p => p.any (fun j => j%2=0)))
def weight (n : Nat) (p : List Nat) : Q :=
  let w := p.sum
  let q := p.length
  let l := n-w+q
  let z := fact (n-w) * ((List.range (n+1)).foldl (fun a j => let k := (p.filter (·==j)).length; a*j^k*fact k) 1)
  qn (fact l)^2 / (qn (fact n)*qn z)*b^(w-q)/c^2
def perBound (n d : Nat) (p : List Nat) : Q :=
  let w := p.sum
  let q := p.length
  let l := n-w+q
  let v := min (if l≥2 then C else 1) (eta^(d-(w-q)))
  let v := if w=2*q ∧ q≤3 then min v (C*N d q/qn (binom l q)) else v
  weight n p*v^2
-- Ceiling each contribution at 10^-6 keeps the sum denominator bounded.
def scaledCeil (v : Q) : Nat :=
  let y := v * 1000000
  (y.num.toNat+y.den-1)/y.den
def midBound (n d : Nat) : Nat := scaledCeil (ident n d) + ((profiles n).foldl (fun a p => a+scaledCeil (perBound n d p)) 0)
def midOK (n : Nat) : Bool := ((List.range (n-2)).all (fun k => midBound n (k+1) < 1000000))
end Gessel59
