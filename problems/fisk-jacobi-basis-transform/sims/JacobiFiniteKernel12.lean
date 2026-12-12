import Std

namespace JacobiFiniteKernel12

/-- Exponents in (r,u,v,a,b), lexicographic monomial order. -/
abbrev Mon := Nat × Nat × Nat × Nat × Nat
def monCmp (m n : Mon) : Ordering :=
  let (i,j,k,p,q) := m; let (i',j',k',p',q') := n
  (compare i i').then ((compare j j').then ((compare k k').then ((compare p p').then (compare q q'))))
abbrev Poly := Std.TreeMap Mon Int monCmp

def zero : Poly := {}
def one : Poly := zero.insert (0,0,0,0,0) 1
def plusTerm (p : Poly) (m : Mon) (c : Int) : Poly :=
  p.alter m fun old => let k := old.getD 0 + c; if k == 0 then none else some k

def madd (m n : Mon) : Mon :=
  let (i,j,k,p,q) := m; let (i',j',k',p',q') := n
  (i+i',j+j',k+k',p+p',q+q')
def msub (m n : Mon) : Mon :=
  let (i,j,k,p,q) := m; let (i',j',k',p',q') := n
  (i-i',j-j',k-k',p-p',q-q')
def mdivides (m n : Mon) : Bool :=
  let (i,j,k,p,q) := m; let (i',j',k',p',q') := n
  i ≤ i' && j ≤ j' && k ≤ k' && p ≤ p' && q ≤ q'

def add (p q : Poly) : Poly := q.foldl plusTerm p
def neg (p : Poly) : Poly := p.foldl (fun acc m c => acc.insert m (-c)) zero
def sub (p q : Poly) : Poly := add p (neg q)
def termMul (p : Poly) (m : Mon) (c : Int) : Poly :=
  if c == 0 then zero else p.foldl (fun acc n d => acc.insert (madd m n) (c*d)) zero
def mul (p q : Poly) : Poly := p.foldl (fun acc m c => add acc (termMul q m c)) zero
instance : Add Poly := ⟨add⟩
instance : Sub Poly := ⟨sub⟩
instance : Mul Poly := ⟨mul⟩
def scalar (c : Int) : Poly := if c == 0 then zero else zero.insert (0,0,0,0,0) c
instance : OfNat Poly n := ⟨scalar n⟩
def pow (p : Poly) : Nat → Poly
  | 0 => one
  | n+1 => mul p (pow p n)
instance : HPow Poly Nat Poly := ⟨pow⟩

def r : Poly := zero.insert (1,0,0,0,0) 1
def u : Poly := zero.insert (0,1,0,0,0) 1
def v : Poly := zero.insert (0,0,1,0,0) 1
def a : Poly := zero.insert (0,0,0,1,0) 1
def b : Poly := zero.insert (0,0,0,0,1) 1
def W : Poly := u*v
def A : Poly := a*u+b*v

def diff (p : Poly) (var : Nat) : Poly := p.foldl (fun acc m c =>
  let (i,j,k,l,h) := m
  let (e,n) := if var == 0 then (i,(i-1,j,k,l,h)) else
    if var == 1 then (j,(i,j-1,k,l,h)) else (k,(i,j,k-1,l,h))
  if e == 0 then acc else acc.insert n ((e : Int)*c)) zero

def ds (p : Poly) : Poly := diff p 1 - diff p 2

def numerator (n : Nat) (p : Poly) : Poly :=
  let pr := diff p 0
  let ps := ds p
  (scalar (2*(n+2*n*(n-1))) * W + scalar n * r * A)*p*p
    - r*(r*r+W)*p*pr
    - r^3*(u-v)*(p*ds pr-pr*ps)
    - r^2*(r*r-W)*(p*diff pr 0-pr*pr)

/-- Exact lexicographic polynomial division, with explicit fuel and remainder checks. -/
def quotientLoop (divisor : Poly) (lead : Mon × Int) : Nat → Poly → Poly → Option Poly
  | 0, rem, acc => if rem.isEmpty then some acc else none
  | fuel+1, rem, acc =>
    match rem.maxEntry? with
    | none => some acc
    | some (m,c) =>
      let (d,k) := lead
      if mdivides d m && k != 0 && c % k == 0 then
        let t := msub m d
        let q := c / k
        quotientLoop divisor lead fuel (rem - termMul divisor t q) (plusTerm acc t q)
      else none

def exactDiv (p q : Poly) : Option Poly := do
  let lead ← q.maxEntry?
  let result ← quotientLoop q lead 100000 p zero
  if (result*q).toList == p.toList then some result else none

def generate : Nat → Option (Poly × Poly)
  | 0 => some (one, 2*W+r*A)
  | k+1 => do
    let (prev,p) ← generate k
    let next ← exactDiv (numerator (k+2) p) prev
    some (p,next)

/-- Substitute a=a0+X (if shift) or a=a0, similarly for b. -/
def specialize (p : Poly) (a0 b0 : Nat) (ashift bshift : Bool) : Poly :=
  let aa := if ashift then scalar a0 + a else scalar a0
  let bb := if bshift then scalar b0 + b else scalar b0
  p.foldl (fun acc (i,j,k,l,h) c =>
    add acc (termMul (aa^l*bb^h) (i,j,k,0,0) c)) zero

def cellOK (p : Poly) (m a0 b0 : Nat) : Bool :=
  let q := specialize p a0 b0 (a0 == m-2) (b0 == m-2)
  q.toList.all (fun (_,c) => c ≥ 0) && (q.get? (0,m*(m-1)/2,m*(m-1)/2,0,0)).any (fun c => c > 0)

def check (m : Nat) : Bool :=
  match generate (m-2) with
  | none => false
  | some (_,p) => (List.range (m-1)).all fun i => (List.range (m-1)).all fun j => cellOK p m i j

-- Compiled evaluator: exact integer computations, not a proof of
-- the analytic kernel theorem or a kernel-reduced certificate beyond order 2.
#eval (List.range 5).map (fun n => (n+2,check (n+2)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate2 : check 2 = true := by decide
#print axioms certificate2
end JacobiFiniteKernel12
