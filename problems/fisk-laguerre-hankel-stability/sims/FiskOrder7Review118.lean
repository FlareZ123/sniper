import Lean
open Lean.Grind
namespace FiskOrder7Review118
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Integer coefficient form of the gamma moment determinant, small shifts.
abbrev P := List Int
def coeff (p : P) (i : Nat) : Int := p.getD i 0
def add (p q : P) : P :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)
def neg (p : P) : P := p.map (- ·)
def sub (p q : P) : P := add p (neg q)
def mul (p q : P) : P :=
  (List.range (p.length+q.length-1)).map fun i =>
    (List.range (i+1)).foldl (fun s j => s + coeff p j * coeff q (i-j)) 0
def fact : Nat → Nat
 | 0 => 1
 | n+1 => (n+1)*fact n
def bin7 : List Int := [1,7,21,35,35,21,7,1]
def moment (j : Nat) : P :=
  (List.range 8).map (fun k => coeff bin7 k * Int.ofNat (fact (13+j-k)))
def det2 (a b c : P) : P := sub (mul a c) (mul b b)
def smallPoly : Nat → P
 | 0 => [1]
 | 1 => moment 0
 | 2 => det2 (moment 0) (moment 1) (moment 2)
 | _ =>
    let a := moment 0
    let b := moment 1
    let c := moment 2
    let d := moment 3
    let e := moment 4
    add (sub (mul a (det2 c d e))
      (mul b (sub (mul b e) (mul c d))))
      (mul c (sub (mul b d) (mul c c)))

-- Positive row rescaling of the classical Routh array; gcd never changes
-- a nonzero row's signs. Descending coefficient order.
def primitive (p : P) : P :=
  let g := p.foldl (fun a z => Nat.gcd a z.natAbs) 0
  if g = 0 then p else p.map (fun z => z / Int.ofNat g)
def routhRow (a b : P) : P :=
  primitive ((List.range (max a.length b.length)).map
    (fun j => coeff b 0 * coeff a (j+1) - coeff a 0 * coeff b (j+1)))
def positiveRouth : Nat → P → P → Bool
 | 0, _, _ => true
 | n+1, a,b => (coeff a 0 > 0) && positiveRouth n b (routhRow a b)
def routh (p : P) : Bool :=
  let q := p.reverse
  let k := (q.length+1)/2
  positiveRouth q.length
    (primitive ((List.range k).map (fun j => coeff q (2*j))))
    (primitive ((List.range k).map (fun j => coeff q (2*j+1))))
theorem smallShifts :
    (List.range 4).all (fun n => (smallPoly n).length == 7*n+1 &&
       (smallPoly n).all (fun c => c > 0) && routh (smallPoly n)) = true := by decide
#print axioms smallShifts

-- Algebraic preconditioning identities, arbitrary commutative ring.
section
variable {K : Type} [CommRing K]
def det3 (a b c d e f g h i : K) :=
 a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
theorem gramTri (a b c d e f A B C D : K) :
    det3 a (A*b+B*a) (A*A*c+C*A*b+D*a)
     (A*b+B*a) (A*A*d+2*A*B*b+B*B*a)
     (A*A*A*e+A*A*C*d+B*A*A*c+(A*D+B*C*A)*b+B*D*a)
     (A*A*c+C*A*b+D*a)
     (A*A*A*e+A*A*C*d+B*A*A*c+(A*D+B*C*A)*b+B*D*a)
     (A*A*A*A*f+2*A*A*A*C*e+C*C*A*A*d+2*A*A*D*c+2*C*A*D*b+D*D*a)
     = A^6*det3 a b c b d e c e f := by
   unfold det3
   grind
#print axioms gramTri
end
end FiskOrder7Review118
