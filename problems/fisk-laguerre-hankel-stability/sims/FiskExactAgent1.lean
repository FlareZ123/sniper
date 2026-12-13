import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

/- Exact finite coefficient identities used in the ordinary Fisk certificate.
   No axioms, sorry, native_decide, or floating point. The analytic bridges
   (Cauchy--Binet, Taylor bounds, Hurwitz and winding) are in the manuscript. -/
namespace FiskExactAgent1
abbrev GI := Int × Int
abbrev GP := List GI

def zi : GI := (0,1)
def gadd (a b : GI) : GI := (a.1+b.1,a.2+b.2)
def gmul (a b : GI) : GI := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def gscale (c : Int) (a : GI) : GI := (c*a.1,c*a.2)
def gpow (a : GI) : Nat → GI
| 0 => (1,0)
| n+1 => gmul a (gpow a n)
def gpget (p : GP) (j : Nat) : GI := p.getD j (0,0)
def gpadd (p q : GP) : GP := (List.range (max p.length q.length)).map (fun j => gadd (gpget p j) (gpget q j))
def gpmul (p q : GP) : GP := (List.range (p.length+q.length-1)).map fun j =>
  ((List.range (j+1)).map (fun i => gmul (gpget p i) (gpget q (j-i)))).foldl gadd (0,0)
def gpscale (c : GI) (p : GP) : GP := p.map (gmul c)
def gppow (p : GP) : Nat → GP
| 0 => [(1,0)]
| n+1 => gpmul p (gppow p n)
def vp : GP := [(0,1),(1,0)]
def vm : GP := [(0,-1),(1,0)]
def ifact : Nat → Nat
| 0 => 1
| n+1 => (n+1)*ifact n
def choose (n k : Nat) : Nat := if k≤n then ifact n / (ifact k * ifact (n-k)) else 0

def pf (q a j : Nat) : Int :=
  (List.range (min a (q-j)+1)).foldl (fun s l => s + (-1 : Int)^l * (choose a l : Int) *
    (choose (2*q-j-l-1) (q-j-l) : Int) * (2 : Int)^(j+l-1)) 0

def pfsum (q a : Nat) : GP :=
  (List.range q).foldl (fun acc j0 =>
    let j := j0+1
    let c := gscale (pf q a j) (gpow zi ((j+4-a%4)%4))
    gpadd acc (gpscale c (gpmul (gppow vp (q-j)) (gppow vm q)))) [(0,0)]

def pfcheck (q a : Nat) : Bool :=
  (List.range (2*q+1)).all fun d =>
    (gpget (pfsum q a) d).1 == (if d==a then (2 : Int)^(2*q-2) else 0)

theorem even_pf : (List.range 7).all (fun a => pfcheck 4 (a+1)) = true := by decide
theorem odd_pf : (List.range 9).all (fun a => pfcheck 5 (a+1)) = true := by decide

-- The elementary positive odd-weight majorant: (v+1)^2 >= v^2+1.
theorem odd_majorant_square (v : Int) (hv : 0 ≤ v) : v*v+1 ≤ (v+1)*(v+1) := by simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]; omega
-- This arithmetic form alone does not assert existence of square roots.

abbrev IP := List Int
def ipget (p : IP) (j : Nat) : Int := p.getD j 0
def ipadd (p q : IP) : IP := (List.range (max p.length q.length)).map fun j => ipget p j+ipget q j
def ipneg (p : IP) : IP := p.map Neg.neg
def ipsub (p q : IP) : IP := ipadd p (ipneg q)
def ipmul (p q : IP) : IP := (List.range (p.length+q.length-1)).map fun j =>
  ((List.range (j+1)).map fun i => ipget p i * ipget q (j-i)).foldl (·+·) 0

def moment (m d : Nat) : IP := (List.range (m+1)).map fun j =>
  (choose m j * ifact (2*m-1+d-j) : Nat)
def smallDet (m n : Nat) : IP :=
  let a := moment m 0
  let b := moment m 1
  let c := moment m 2
  let d := moment m 3
  let e := moment m 4
  match n with
  | 0 => [1]
  | 1 => a
  | 2 => ipsub (ipmul a c) (ipmul b b)
  | _ => ipadd (ipsub (ipmul a (ipsub (ipmul c e) (ipmul d d)))
                       (ipmul b (ipsub (ipmul b e) (ipmul c d))))
                  (ipmul c (ipsub (ipmul b d) (ipmul c c)))

def normalizeRow (p : IP) : IP :=
  let g := p.foldl (fun a b => Nat.gcd a b.natAbs) 0
  p.map fun x => x / (max 1 g : Nat)
def routhNext (r s : IP) : IP := normalizeRow <|
  (List.range r.length).map fun j => ipget s 0 * ipget r (j+1) - ipget r 0 * ipget s (j+1)
def routh : Nat → IP → IP → Bool
| 0, _, _ => true
| n+1, r, s => if ipget r 0 > 0 then routh n s (routhNext r s) else false

def routhCheck (m n : Nat) : Bool :=
  let p := smallDet m n
  let a := p.reverse
  let r := normalizeRow ((List.range (m*n/2+1)).map fun j => ipget a (2*j))
  let s := normalizeRow ((List.range (m*n/2+1)).map fun j => ipget a (2*j+1))
  p.length==m*n+1 && routh (m*n+1) r s

theorem eight_small : (List.range 4).all (routhCheck 8) = true := by decide
theorem nine_small : (List.range 4).all (routhCheck 9) = true := by decide

#print axioms even_pf
#print axioms odd_pf
#print axioms odd_majorant_square
#print axioms eight_small
#print axioms nine_small
end FiskExactAgent1
