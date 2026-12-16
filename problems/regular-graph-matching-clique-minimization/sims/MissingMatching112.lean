import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace MissingMatching112
abbrev P := List Int
def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q
def scale (a : Int) (p : P) : P := p.map (a*·)
def sub (p q : P) : P := add p (scale (-1) q)
def mul : P → P → P
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)
def z : P := [0,1]
def K : Nat → P
  | 0 => [1]
  | 1 => [1]
  | n+2 => add (K (n+1)) (scale (Int.ofNat (n+1)) (0::K n))
def Hrec : Nat → Nat → P
  | 0, n => K n
  | k+1, n => sub (Hrec k n) (0::Hrec k (n-2))
def H (n k : Nat) := Hrec k n
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def choose (n k : Nat) : Nat := if k≤n then fact n / (fact k * fact (n-k)) else 0
def B (d : Nat) := H d (d/2-1)
def C (d : Nat) := H (d-1) (d/2-1)
def D (d : Nat) := add (pow (B d) 2) (0::pow (C d) 2)
def sum (ps : List P) : P := ps.foldl add []
def nneg (p : P) : Bool := p.all (fun a => a >= 0)
def pos (p : P) : Bool := nneg p && p.any (fun a => a > 0)
def zero (p : P) : Bool := p.all (fun a => a == 0)
def gap (d n l : Nat) (port : Bool) : P :=
  sub (mul (H (n-1) (if port then l-1 else l)) (B d)) (mul (H n l) (C d))
def mon (d : Nat) : Bool :=
  (List.range d).all (fun j => nneg (sub (mul (K j) (B d)) (mul (K (j+1)) (C d)))) &&
  (List.range (d/2)).all (fun kk =>
    let k := kk+1
    (List.range (k+1)).all (fun a =>
      (List.range (k-a+1)).all (fun b =>
        let n := d+1-2*a-b
        let l := k-a-b
        (if l>0 then nneg (gap d n l true) else true) &&
        (if b>0 then
          if d==6 && k==3 && a==0 && b==2 then
            zero (sub (gap d n l false) [0,1,7,20,-2,20])
          else nneg (gap d n l false)
        else true))))
def nearSum (d k : Nat) : P := sum <| (List.range (k+1)).flatMap (fun a =>
  (List.range (k-a+1)).map (fun b =>
    let j := 2*a+b
    scale (Int.ofNat (choose k a * choose (k-a) b * 2^b))
      (mul (mul (pow (0::C d) j) (pow (B d) (2*k-j))) (H (d+1-j) (k-a-b)))))
def nearCheck (d : Nat) : Bool := (List.range (d/2)).all (fun k =>
  pos (sub (nearSum d (k+1)) (mul (K (d+1)) (pow (D d) (k+1)))))
def completeSum (d : Nat) : P := sum <| (List.range (d+1)).map (fun j =>
  scale (Int.ofNat (choose d j)) (mul (mul (pow (0::C d) j) (pow (B d) (d-j))) (K (d-j))))
def completeCheck (d : Nat) : Bool := pos (sub (pow (completeSum d) (d+1))
  (mul (pow (K (d+1)) d) (pow (D d) (d*(d+1)/2))))
theorem monotone_four : mon 4 = true := by decide
theorem near_four : nearCheck 4 = true := by decide
theorem complete_four : completeCheck 4 = true := by decide
theorem monotone_six : mon 6 = true := by decide
theorem near_six : nearCheck 6 = true := by decide
theorem signed_identity : zero (sub (gap 6 5 1 false) [0,1,7,20,-2,20]) = true := by decide
#print axioms monotone_four
#print axioms near_four
#print axioms complete_four
#print axioms monotone_six
#print axioms near_six
#print axioms signed_identity
end MissingMatching112
