import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace LaurentDerivativeFour46
-- Encode D^{-p} (delta V)^a ... (delta^5 V)^e in base 16.
-- All expressions below have p <= 11 and derivative order <= 4.
abbrev Poly := List (Nat × Int)
def m (p a b c d e : Nat) : Nat := p+16*a+256*b+4096*c+65536*d+1048576*e
def insert (t : Nat × Int) : Poly → Poly
  | [] => if t.2 == 0 then [] else [t]
  | u::us => if t.2 == 0 then u::us else if t.1 == u.1 then
      let a := u.2+t.2
      if a == 0 then us else (u.1,a)::us
    else if t.1 < u.1 then t::u::us else u::insert t us
def norm (p : Poly) : Poly := p.foldl (fun acc t => insert t acc) []
def scale (c : Int) (p : Poly) : Poly := p.map (fun (n,a) => (n,c*a))
def mul (p q : Poly) : Poly := norm (p.flatMap (fun (n,a) => q.map (fun (k,b) => (n+k,a*b))))
def divD (p : Poly) : Poly := p.map (fun (n,a) => (n+1,a))
def derivTerm (t : Nat × Int) : Poly :=
  let (n,c) := t
  let p := n%16
  -- delta D^{-p} = 2p (delta V) D^{-(p+2)}.
  let first := if p==0 then [] else [(n+18,2*Int.ofNat p*c)]
  first ++ ((List.range 4).filterMap fun j =>
    let b := 16^(j+1)
    let a := n/b%16
    if a==0 then none else some (n-b+16*b,Int.ofNat a*c))
def deriv (p : Poly) : Poly := norm (p.flatMap derivTerm)
def w1 : Poly := [(m 2 1 0 0 0 0,1)]
def w2 : Poly := scale (-1) (divD (norm (deriv w1++mul w1 w1)))
def w3 : Poly := scale (-1) (divD (norm (deriv w2++scale 2 (mul w1 w2))))
def w4 : Poly := scale (-1) (divD (norm (deriv w3++scale 2 (mul w1 w3)++mul w2 w2)))
theorem w2_formula : w2 = norm [(m 3 0 1 0 0 0,-1),(m 5 2 0 0 0 0,-5)] := by decide
theorem w3_formula : w3 = norm [(m 4 0 0 1 0 0,1),(m 6 1 1 0 0 0,18),(m 8 3 0 0 0 0,60)] := by decide
theorem w4_formula : w4 = norm [(m 5 0 0 0 1 0,-1),(m 7 1 0 1 0 0,-28),(m 7 0 2 0 0 0,-19),(m 9 2 1 0 0 0,-442),(m 11 4 0 0 0 0,-1105)] := by decide
-- Three times the order-four mean differs by a literal total derivative.
theorem fourth_mean_reduction :
  norm (scale 3 (w4++[(m 7 0 2 0 0 0,1),(m 11 4 0 0 0 0,-35)])) =
  norm (scale (-3) (deriv [(m 5 0 0 1 0 0,1)]) ++
        scale (-54) (deriv [(m 7 1 1 0 0 0,1)]) ++
        scale (-190) (deriv [(m 9 3 0 0 0 0,1)])) := by decide
-- Relative expansion factor: 35 * 4/(16*63) = 5/36.
theorem relative_factor : (35:Nat)*4*36 = 5*16*63 := by decide
-- 36 times -Q2^2+Q4+(5/36)*(3Q2^2-6Q4) = -21Q2^2+6Q4.
theorem weighted_coefficient (q2 q4 : Int) :
    36*(-q2*q2+q4)+5*(3*q2*q2-6*q4) = -21*q2*q2+6*q4 := by grind
-- Characteristic polynomial of four frequencies, expanded exactly.
theorem characteristic (a b c d x : Int) :
  x^4-(a+b+c+d)*x^3+(a*b+a*c+a*d+b*c+b*d+c*d)*x^2-
    (a*b*c+a*b*d+a*c*d+b*c*d)*x+a*b*c*d = (x-a)*(x-b)*(x-c)*(x-d) := by
  grind
#print axioms w2_formula
#print axioms w3_formula
#print axioms w4_formula
#print axioms fourth_mean_reduction
#print axioms relative_factor
#print axioms weighted_coefficient
#print axioms characteristic
end LaurentDerivativeFour46
