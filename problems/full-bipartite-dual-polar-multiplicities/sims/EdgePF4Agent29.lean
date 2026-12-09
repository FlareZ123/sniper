import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Agent29
-- Packed exponents with radix 128. All certificates have individual degrees < 128.
abbrev P := List (Nat × Int)
def base : Nat := 128
def c (n : Int) : P := if n == 0 then [] else [(0,n)]
def x : P := [(1,1)]
def y : P := [(base,1)]
def z : P := [(base*base,1)]
def merge : Nat → P → P → P
  | 0, _, _ => []
  | _+1, [], q => q
  | _+1, p, [] => p
  | n+1, (i,a)::ps, (j,b)::qs =>
    if i < j then (i,a)::merge n ps ((j,b)::qs)
    else if j < i then (j,b)::merge n ((i,a)::ps) qs
    else if a+b == 0 then merge n ps qs
    else (i,a+b)::merge n ps qs
def add (p q : P) : P := merge (p.length+q.length+1) p q
def neg (p : P) : P := p.map (fun (i,a) => (i,-a))
def mul (p q : P) : P := p.foldl (fun acc (i,a) => add acc (q.map (fun (j,b) => (i+j,a*b)))) []
def pow (p : P) : Nat → P
  | 0 => c 1
  | n+1 => mul p (pow p n)
instance : OfNat P n where ofNat := c n
instance : Add P where add := add
instance : Neg P where neg := neg
instance : Sub P where sub p q := add p (neg q)
instance : Mul P where mul := mul
instance : Pow P Nat where pow := pow
def expo (k i : Nat) : Nat := k/base^i % base
def diff (p : P) (i : Nat) : P := (p.filterMap (fun (k,a) => let e := expo k i; if e == 0 then none else some (k-base^i,a*Int.ofNat e)))
def coef (p : P) (i n : Nat) : P := (p.filterMap (fun (k,a) => if expo k i == n then some (k-n*base^i,a) else none))
def subst (p px py pz : P) : P :=
  let maxs (i : Nat) := p.foldl (fun m (k,_) => max m (expo k i)) 0
  let xs := (List.range (maxs 0+1)).map (fun n => px^n)
  let ys := (List.range (maxs 1+1)).map (fun n => py^n)
  let zs := (List.range (maxs 2+1)).map (fun n => pz^n)
  p.foldl (fun out (k,a) => out + c a * xs[expo k 0]! * ys[expo k 1]! * zs[expo k 2]!) []

def positive (p : P) : Bool := p.all (fun (_,a) => a>0) && p.any (fun (k,a) => k==0 && a>0)
def H : P :=
  let q := x; let v := y; let a := z
  let p := q+1; let r := q*q+q+1; let t := q*q+1; let M := q*p*p*r*t; let g := 1+q*v
  let f2 := a*a*q+(a+1)*(q-1); let f3 := a*(q*q*f2+(a+1)*q*(q*q-1)); let b := p+f2*v
  M*a^4*g^3-3*a*a*g*g*q*p*r*t*b+q*r*t*g*b*b+2*M*a*a*g*v+2*a*f3*g*v*(v-1)*p*t-p*r*t*v*(q+f2*(v-1))-(a*q*f3+(a+1)*(q^3-1)*f2)*v*(v-1)*(v-q-1)
def C : P := x*(x*x*y+x+1)*(x^3*y+x*x+x+1)*(x^4*y+x^3+x*x+x+1)
def Nq : P := diff H 0 * C - H * diff C 0
def Nv : P := diff H 1 * C - H * diff C 1
def shift (p : P) (qmin : Nat) : P := let q := x+c qmin; subst p q (q*q+q+1+y) (z+1)
-- Reduction theorems use only kernel checking, no native_decide.
theorem leading : coef H 2 4 = C := by decide
theorem coef0 : positive (subst (coef H 2 0) (x+2) (y+1) z) = true := by decide
theorem coef1 : positive (subst (coef H 2 1) (x+2) (y+1) z) = true := by decide
theorem coef2 : positive (subst (-coef H 2 2) (x+2) (y+1) z) = true := by decide
theorem coef3 : positive (subst (-coef H 2 3) (x+2) (y+1) z) = true := by decide
theorem coef4 : positive (subst (coef H 2 4) (x+2) (y+1) z) = true := by decide
theorem at4 : subst H 4 y 1 = c (-1190)*(322*y^3+723*y*y+281*y+30) := by decide
#print axioms leading
#print axioms coef0
#print axioms coef1
#print axioms coef2
#print axioms coef3
#print axioms coef4
#print axioms at4
-- Independent exact compiled replays of the three larger coefficient checks.
#eval positive (shift Nq 2)
#eval positive (shift (x*x*(x+1)*Nq+2*y*y*Nv) 2)
#eval positive (shift (diff H 2) 4)
end Agent29
