import Std

namespace PureRay27

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def signedProducts : List Nat → List (Nat × Int)
  | [] => [(1, 1)]
  | p :: ps =>
    let t := signedProducts ps
    t ++ t.map (fun (n, c) => (p*n, -c))

def unsignedProducts : List Nat → List Nat
  | [] => [1]
  | p :: ps =>
    let t := unsignedProducts ps
    t ++ t.map (p*·)

def coefficient (terms : List (Nat × Int)) (base r : Nat) : Int :=
  (terms.map (fun (n, c) => if base*n % 32 = r then c else 0)).sum

def oddSignature (base r : Nat) : Int :=
  if r % 2 = 0 then 0 else if base % 4 = r % 4 then 1 else -1

def evenSignature (r : Nat) : Int :=
  if r % 2 = 1 then 0 else if r % 4 = 0 then 1 else -1

def stripTerms : List (Nat × Int) :=
  (List.range 8).flatMap (fun i =>
    let c : Int := if i % 2 = 0 then 1 else -1
    [(3^i, c), (5*3^i, c)])

def levelTerms (v : Nat) (ps : List Nat) (c : Int) : List (Nat × Int) :=
  (unsignedProducts ps).map (fun n => (2^v*n, c))

def evenTerms : List (Nat × Int) :=
  levelTerms 1 [31,5,41] (-1) ++ levelTerms 2 [31,5] 1 ++
  levelTerms 3 [31] 1 ++ levelTerms 4 [] 1 ++ levelTerms 5 [] 1

-- Exact finite group-ring signature, with arbitrary odd base residue.
theorem prime_window_signature : ∀ base r : Fin 32,
    base.val % 2 = 1 →
    coefficient (signedProducts [3,7,31,47]) base.val r.val =
      oddSignature base.val r.val := by decide

-- Independent composite multipliers with only the inert primes 3 and 5.
theorem inert_window_signature : ∀ base r : Fin 32,
    base.val % 2 = 1 →
    coefficient (signedProducts [3,15,135,1215]) base.val r.val =
      oddSignature base.val r.val := by decide

-- The two cosets of <3> give the full odd signed window with only b=0,1.
theorem strip_window_signature : ∀ base r : Fin 32,
    base.val % 2 = 1 →
    coefficient stripTerms base.val r.val = oddSignature base.val r.val := by decide

-- Every even residue appears exactly once, negative precisely at valuation 1.
theorem even_window_signature : ∀ base r : Fin 32,
    base.val % 2 = 1 →
    coefficient evenTerms base.val r.val = evenSignature r.val := by decide

-- One pair of adjacent 3-exponents in each coset.
theorem strip_pair (h00 h01 h10 h11 g0 g1 : Int)
    (eq0 : h10-h00 = g0) (eq1 : h11-h01 = g0+g1) :
    h00-h10+h01-h11 = -(2*g0+g1) := by omega

-- Exact plus-norm expansion in successive forward differences.
theorem plus_three (h a b c ab ac bc abc : Int) :
    h+a+b+c+ab+ac+bc+abc =
      8*h + 4*((a-h)+(b-h)+(c-h)) +
      2*((ab-a-b+h)+(ac-a-c+h)+(bc-b-c+h)) +
      (abc-ab-ac-bc+a+b+c-h) := by omega

-- Cancellation of the empty-slice terms in the even window modulo four.
theorem even_empty_slice (b0 b1 b2 b3 b4 b5 : Int) :
    (2*(b0+b1+b2+b3)+(b0+b1+b2+b3+b4)+
      (b0+b1+b2+b3+b4+b5)) % 4 = (2*b4+b5)%4 := by omega

-- Upper bounds on the primitive orders of the four possible triple-offset fields.
theorem fixed_field_witnesses :
    1^2 + 7*1^2 = (2:Nat)^3 ∧
    1^2 + 31*1^2 = (2:Nat)^5 ∧
    9^2 + 47*1^2 = (2:Nat)^7 ∧
    717^2 + (7*31*47)*1^2 = (2:Nat)^19 := by decide

#print axioms prime_window_signature
#print axioms inert_window_signature
#print axioms strip_window_signature
#print axioms even_window_signature
#print axioms strip_pair
#print axioms plus_three
#print axioms even_empty_slice
#print axioms fixed_field_witnesses

end PureRay27
