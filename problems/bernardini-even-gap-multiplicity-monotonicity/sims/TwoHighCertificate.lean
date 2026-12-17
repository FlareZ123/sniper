import Lean

/-! Exact finite polynomial certificate. The mathematical reduction to these
    finitely many checks is in two-high-gap-agent75.md. No native_decide. -/
namespace TwoHighCertificate
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def neg (p : Poly) : Poly := p.map (fun x => -x)
def sub (p q : Poly) : Poly := add p (neg q)
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (q.map (fun b => a*b)) (0::mul p q)
def pow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul p (pow p n)
def path : Nat → Poly
  | 0 => [1]
  | 1 => [1,1]
  | n+2 => add (path (n+1)) (0::path n)
def A : Poly := [1,1]
def B : Poly := [1,2]
def sh (p : Poly) (k : Nat) : Poly := List.replicate k 0 ++ p
def positive (p : Poly) : Bool := p.all (fun c => c >= 0)
def bit (b : Bool) : Nat := if b then 1 else 0

def p0 (M h : Nat) (d : Int) : Poly :=
  let D := d + (h : Int)
  if d == 0 || D == 0 then [] else
  if D < 0 then pow A M else
  if d < 0 then mul (pow A (M-D.toNat)) (pow B ((D.toNat-1)/2)) else
  let k := d.toNat/h
  let R := d.toNat%h
  let tail := pow A (M-D.toNat)
  if R == 0 then
    mul tail (mul (path (k-2)) (mul (pow (path (2*k+2)) ((h-1)/2))
      (pow (path k) (bit (h%2==0)))))
  else
    mul tail (mul (path (2*k+1))
      (mul (pow (path (2*k+4)) ((R-1)/2))
        (mul (pow (path (k+1)) (bit (R%2==0)))
          (mul (pow (path (2*k+2)) ((h-R-1)/2))
            (pow (path k) (bit ((h-R)%2==0)))))))

def p1 (M r h : Nat) (d : Int) : Poly :=
  let D := d + (h : Int)
  if d == 0 || D == 0 then [] else
  if D <= (r : Int) then pow A (M-r) else
  let n := (D.toNat-1)/2-r
  let f := M-r-1-bit (D.toNat%2==0 && D.toNat/2>r)-2*n
  mul (pow A f) (pow B n)

def p2 (M r h : Nat) (d : Int) : Poly :=
  if d == 0 || d+(h:Int)==0 then [] else
  pow A (M-r-h+bit (!(d==(h:Int) || d==(2*(h:Int)))))
def p3 (M r h : Nat) (d : Int) : Poly :=
  if d == 0 || d+(h:Int)==0 then [] else
  pow A (M-r-h+bit (h>r))

def rankPoly (M r h : Nat) (d : Int) (only0 : Bool) : Poly :=
  let p := sh (p0 M h d) 2
  if only0 then p else
  add p (add (sh (p1 M r h d) 1) (add (sh (p2 M r h d) 1) (p3 M r h d)))

def cluster (M r h : Nat) (d : Int) (only0 : Bool) : Poly :=
  let L : Nat := (d+(h:Int)).toNat/2+1
  (List.range L).foldl (fun p (i : Nat) =>
    let di := d-2*(i:Int)
    let a := rankPoly M r h di only0
    let b := rankPoly M r h (di-2) only0
    add p (sh (sub b a) (L-1-i))) []

def checkR (h r : Nat) : Bool :=
  (List.range (h+min r (2*h+2)+1)).all (fun j =>
    let d := (j:Int)-(h:Int)
    if d == 0 || d+(h:Int)==0 then true else
    positive (cluster (r+h) r h d false) &&
      (if r == 3*h+2 then positive (cluster (r+h) r h d true) else true))

def checkH (h : Nat) : Bool :=
  (List.range (3*h+2)).all (fun j => checkR h (j+1))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_h1 : checkH 1 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_h2 : checkH 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_h3 : checkH 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_h4 : checkH 4 = true := by decide

#print axioms small_h1
#print axioms small_h2
#print axioms small_h3
#print axioms small_h4
end TwoHighCertificate
