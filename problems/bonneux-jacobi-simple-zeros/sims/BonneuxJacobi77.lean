import Std

/- Exact coefficient certificate for Bonneux's Conjecture 6.8.
   Lists store integer coefficients in increasing order. The Jacobi polynomials
   are multiplied by 2^n, so all arithmetic is integral. -/
namespace BonneuxJacobi77
abbrev Poly := List Int

def coeff (p : Poly) (k : Nat) : Int := p[k]?.getD 0

def sumInt (xs : List Int) : Int := xs.foldl (· + ·) 0

def add (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)

def neg (p : Poly) : Poly := p.map (fun x => -x)
def sub (p q : Poly) : Poly := add p (neg q)
def scale (c : Int) (p : Poly) : Poly := p.map (fun x => c*x)

def mul (p q : Poly) : Poly :=
  (List.range (p.length + q.length - 1)).map fun i =>
    sumInt ((List.range (i+1)).map (fun j => coeff p j * coeff q (i-j)))

def pow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul p (pow p n)

def deriv (p : Poly) : Poly :=
  (List.range (p.length-1)).map (fun i => (Int.ofNat (i+1)) * coeff p (i+1))

def factorial (n : Nat) : Int :=
  (List.range n).foldl (fun acc j => acc * Int.ofNat (j+1)) 1

def binom (a : Int) (k : Nat) : Int :=
  ((List.range k).foldl (fun acc j => acc * (a-Int.ofNat j)) 1) / factorial k

-- The literal classical binomial formula, with the factor 2^n removed.
def jacobiScaled (n : Nat) (a b : Int) : Poly :=
  (List.range (n+1)).foldl (fun acc k =>
    add acc (scale (binom (Int.ofNat n+a) k * binom (Int.ofNat n+b) (n-k))
      (mul (pow [-1,1] (n-k)) (pow [1,1] k)))) []

def wronskian (p q : Poly) : Poly := sub (mul p (deriv q)) (mul q (deriv p))

def p := jacobiScaled 1 10 (-67)
def q := jacobiScaled 4 10 (-67)
def W := wronskian q p

set_option maxHeartbeats 0 in
theorem literal_p : p = [77,-55] := by decide
set_option maxHeartbeats 0 in
theorem literal_q : q = [1539629,-4056052,3963414,-1701700,270725] := by decide
set_option maxHeartbeats 0 in
theorem exact_factorization : W = scale 51051 (mul (pow [-7,5] 3) [-13,7]) := by decide

-- Homogenized evaluation at a rational numerator/denominator.
def evalHom (p : Poly) (num den : Int) : Int :=
  sumInt ((List.range p.length).map (fun i => coeff p i * num^i * den^(p.length-1-i)))
set_option maxHeartbeats 0 in
theorem triple_zero : evalHom W 7 5 = 0 ∧ evalHom (deriv W) 7 5 = 0 ∧
    evalHom (deriv (deriv W)) 7 5 = 0 ∧ evalHom (deriv (deriv (deriv W))) 7 5 ≠ 0 := by decide

theorem source_degree_conditions : (10 : Int) > -1 ∧ (67 : Int) > 4 ∧
    (10-67+4 : Int) < -4 ∧ (10-67+1 : Int) < -1 := by decide

#print axioms literal_p
#print axioms literal_q
#print axioms exact_factorization
#print axioms triple_zero
#print axioms source_degree_conditions
end BonneuxJacobi77
