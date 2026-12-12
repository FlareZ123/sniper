import Std
namespace SigmaEntropy103
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def D : Nat := 4096
def A : Nat := 10000
def B : Nat := 23769
def R : Nat := 158

def a1 (x : Nat) := D^5+x^5
def a3 (x y : Nat) := x^5+y^5
def t (x y : Nat) := D^7+x^7+y^7
def rootOK (n r : Nat) : Bool := decide (r*r ≤ n ∧ n < (r+1)*(r+1))
def p5lo (s r : Nat) := s*s*r
def p5hi (s r : Nat) := s*s*(r+1)
def p3lo (s r : Nat) := s*r
def p3hi (s r : Nat) := s*(r+1)
def p7hi (s r : Nat) := s^3*(r+1)

def nd (l u v w lr l3 lt ur u3 ut : Nat) : Nat :=
  let lo : Int := (A*(p5lo (a1 l) lr+p5lo (a3 l v) l3) : Nat) - (B*u*u*p3hi (t u w) ut : Nat)
  let hi : Int := (A*(p5hi (a1 u) ur+p5hi (a3 u w) u3) : Nat) - (B*l*l*p3lo (t l v) lt : Nat)
  u^4 * max lo.natAbs hi.natAbs * ((u-l+1)/2)
def normleaf (l u v w : Nat) (qs : List Nat) : Bool :=
  match qs with
  | [l1,l2,l3,lt,u1,u2,u3,ut,c1,c2,c3,ct] =>
    let x := (l+u)/2; let y := (v+w)/2
    let roots := rootOK (a1 l) l1 && rootOK (a1 v) l2 && rootOK (a3 l v) l3 && rootOK (t l v) lt &&
      rootOK (a1 u) u1 && rootOK (a1 w) u2 && rootOK (a3 u w) u3 && rootOK (t u w) ut &&
      rootOK (a1 x) c1 && rootOK (a1 y) c2 && rootOK (a3 x y) c3 && rootOK (t x y) ct
    let f1 := A*(p7hi (a1 u) u1+p7hi (a1 w) u2+p7hi (a3 u w) u3)
    let f2 := B*p5lo (t l v) lt
    let f : Int := (A*(p7hi (a1 x) c1+p7hi (a1 y) c2+p7hi (a3 x y) c3) : Nat) - (B*p5lo (t x y) ct : Nat)
    roots && (decide (f1 ≤ f2) || decide (2*f + (35*(nd l u v w l1 l3 lt u1 u3 ut+nd v w l u l2 l3 lt u2 u3 ut) : Nat) ≤ 0))
  | _ => false

def hmax (l u : Nat) : Nat :=
  let x := max l (min u (3*D/4))
  x^6*(D-x)^2

def imul (a b : Int × Int) : Int × Int :=
  let x := a.1*b.1; let y := a.1*b.2; let z := a.2*b.1; let w := a.2*b.2
  (min (min x y) (min z w), max (max x y) (max z w))
def rd (i j k m : Nat) : Nat :=
  let h := imul (imul (imul ((2*D^6 : Nat),(2*D^6 : Nat)) ((i^5 : Nat),(j^5 : Nat))) ((D-j : Nat),(D-i : Nat)))
                (((3*D : Nat) : Int)-(4*j : Nat),((3*D : Nat) : Int)-(4*i : Nat))
  let p := imul (imul (imul (imul (2,2) ((i^5 : Nat),(j^5 : Nat))) ((k^6 : Nat),(m^6 : Nat)))
                   ((i : Int)-m,(j : Int)-k))
                   ((4*i : Nat)- (3*m : Int), (4*j : Nat)-(3*k : Int))
  let lo : Int := (A : Int)*(h.1+p.1) - (14*R*j^6*t j m : Nat)
  let hi : Int := (A : Int)*(h.2+p.2) - (14*R*i^6*t i k : Nat)
  max lo.natAbs hi.natAbs * ((j-i+1)/2)
def rF (x y : Nat) : Int :=
  (A : Int)*(((x^6*(D-x)^2+y^6*(D-y)^2)*D^6 : Nat) + (x^6*y^6 : Nat)*((x : Int)-y)^2)
  - (R*(t x y)^2 : Nat)
def rcheck (l u v w : Nat) : Bool :=
  let ex := (hmax l u + hmax v w)*D^6 + u^6*w^6*(u-v)^2
  if A*ex ≤ R*(t l v)^2 then true else
    decide (rF ((l+u)/2) ((v+w)/2)+(rd l u v w+rd v w l u : Nat) ≤ 0)

-- A prefix-coded binary tree; none is a split, some roots is a terminal certificate.
def certify (test : Nat → Nat → Nat → Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List (Option (List Nat)) → Option (List (Option (List Nat)))
  | 0, _, _, _, _, _ => none
  | fuel+1, l, u, v, w, xs =>
    let l := max l v; let w := min w u
    if l > u || v > w then some xs else
      match xs with
      | [] => none
      | some qs :: rest => if test l u v w qs then some rest else none
      | none :: rest =>
        if max (u-l) (w-v) ≤ 1 then none else
          if u-l ≥ w-v then
            let m := (l+u)/2
            match certify test fuel l m v w rest with
            | none => none
            | some rs => certify test fuel m u v w rs
          else
            let m := (v+w)/2
            match certify test fuel l u v m rest with
            | none => none
            | some rs => certify test fuel l u m w rs

def certR (l u v w : Nat) (_ : List Nat) : Bool := rcheck l u v w

theorem scalar_gap : 100*(B*(A+R))^2 < 583*A^4 := by decide
#print axioms scalar_gap
