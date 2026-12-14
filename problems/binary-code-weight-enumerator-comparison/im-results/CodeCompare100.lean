import Std

namespace CodeCompare100

-- The two sums of weights have the same uniform part, so the
-- contrast is multiplied by a-b. Applies to a translated full
-- finite-field list with the exceptional point distinguished.
theorem contrast (a b f g F G : Int) (h : f + F = g + G) :
    (a*f + b*F) - (a*g + b*G) = (a-b)*(f-g) := by
  have h' : F - G = g - f := by omega
  calc
    (a*f+b*F)-(a*g+b*G) = a*(f-g)+b*(F-G) := by
      simp only [Int.mul_sub]; omega
    _ = (a-b)*(f-g) := by
      rw [h']; simp only [Int.sub_mul, Int.mul_sub]; omega

-- A uniform summation factor kills every contrast.
theorem false_constraint (a f g F G : Int) (h : f+F=g+G) :
    (a*f+a*F)-(a*g+a*G)=0 := by
  rw [contrast a a f g F G h]; simp

-- Repeated convolutions in the quotient by uniform distributions.
def deltaFactor (t : Bool) (x : Int) : Int := if t then 1-x else 0

def productFactor (ts : List Bool) (x : Int) : Int :=
  (ts.map (fun t => deltaFactor t x)).foldr (· * ·) 1

theorem productFactor_eq (ts : List Bool) (x : Int) :
    productFactor ts x = if ts.all id then (1-x)^ts.length else 0 := by
  induction ts with
  | nil => simp [productFactor]
  | cons t ts ih =>
    cases t <;> simp [productFactor, deltaFactor, List.all_cons] at *
    split <;> simp_all [Int.pow_succ, Int.mul_comm]

-- Literal projective representatives over prime fields, normalized
-- by their first nonzero coordinate. Check the equidistance count.
def digit (q x i : Nat) : Nat := x / q^i % q

def normal (q d v : Nat) : Bool :=
  ((List.range d).find? (fun i => digit q v i != 0)).any
    (fun i => digit q v i == 1)

def dot (q d v x : Nat) : Nat :=
  ((List.range d).foldr (fun i s => digit q v i * digit q x i + s) 0) % q

def projectiveCount (q d x : Nat) : Nat :=
  ((List.range (q^d)).filter (fun v => normal q d v && dot q d v x != 0)).length

def check (q d : Nat) : Bool :=
  (List.range (q^d)).all (fun x =>
    projectiveCount q d x == (if x == 0 then 0 else q^(d-1)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_dimensions : [1,2,3,4].all (check 2) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem ternary_dimensions : [1,2,3,4].all (check 3) = true := by decide

-- For a ternary symbol, the Hamming indicator equals its square modulo 3.
theorem ternary_symbol (x : Fin 3) :
    x.val*x.val % 3 = if x.val = 0 then 0 else 1 := by
  have h := x.isLt
  have hh : x.val = 0 ∨ x.val = 1 ∨ x.val = 2 := by omega
  rcases hh with h|h|h <;> simp [h]

-- F4 symbol x=a+b*w (w^2+w+1=0), norm is a+b+ab over F2.
theorem quaternary_symbol (a b : Bool) :
    (a.toNat+b.toNat+a.toNat*b.toNat)%2 =
      if a || b then 1 else 0 := by cases a <;> cases b <;> decide

-- Squared-modulus comparison for the MacWilliams transform on |z|=1.
-- We avoid division by expressing the difference of the squared norms.
theorem macwilliams_norm_difference (q r : Int) :
    (1+(q-1)^2+2*(q-1)*r)-(2-2*r) = q*(q-2+2*r) := by
  simp only [Int.pow_succ, Int.pow_zero, Int.mul_one, Int.sub_mul, Int.mul_sub,
    Int.mul_add, Int.one_mul, ← Int.mul_assoc]
  rw [Int.mul_comm q 2]
  omega

#print axioms contrast
#print axioms false_constraint
#print axioms productFactor_eq
#print axioms binary_dimensions
#print axioms ternary_dimensions
#print axioms ternary_symbol
#print axioms quaternary_symbol
#print axioms macwilliams_norm_difference
end CodeCompare100
