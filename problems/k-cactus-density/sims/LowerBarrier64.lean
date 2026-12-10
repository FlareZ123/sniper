import Std

/-! Prefixes of exact forced-forest generating polynomials. Analytic
    comparison of the common matching factor is in the manuscript. -/
namespace LowerBarrier64
abbrev Edge := Nat × Nat
structure Poly where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving Repr, DecidableEq

def zero : Poly := ⟨0,0,0,0⟩
def one : Poly := ⟨1,0,0,0⟩
def Z : Poly := ⟨0,1,0,0⟩
def H : Poly := ⟨2,-2,0,0⟩
def R : Poly := ⟨1,-2,2,0⟩
def add (p q : Poly) : Poly := ⟨p.a+q.a,p.b+q.b,p.c+q.c,p.d+q.d⟩
def neg (p : Poly) : Poly := ⟨-p.a,-p.b,-p.c,-p.d⟩
def mul (p q : Poly) : Poly := ⟨p.a*q.a,p.a*q.b+p.b*q.a,
  p.a*q.c+p.b*q.b+p.c*q.a,p.a*q.d+p.b*q.c+p.c*q.b+p.d*q.a⟩
def pow (p : Poly) : Nat → Poly
  | 0 => one
  | n+1 => mul p (pow p n)
def lt (p q : Poly) : Bool :=
  p.a < q.a || (p.a == q.a && (p.b < q.b || (p.b == q.b &&
    (p.c < q.c || (p.c == q.c && p.d < q.d)))))
def maxP (p q : Poly) : Poly := if lt p q then q else p

def ord (u v : Nat) : Edge := if u<v then (u,v) else (v,u)
def hit (v : Nat) (e : Edge) : Bool := e.1==v || e.2==v
def degree (es : List Edge) (v : Nat) : Nat := (es.filter (hit v)).length
def vertices (es : List Edge) : List Nat :=
  (es.flatMap fun e => [e.1,e.2]).eraseDups

def removeLeaves (es : List Edge) : Nat → List Edge
  | 0 => es
  | n+1 => removeLeaves (es.filter fun e => degree es e.1 != 1 && degree es e.2 != 1) n

def term (e : Edge) (fs : List Edge) : Poly :=
  let j := fs.length
  if j>3 then zero else
  let es := e::fs
  let vs := vertices es
  if vs.any (fun v => degree es v>2) || !(removeLeaves es 4).isEmpty then zero else
  mul (pow Z j) (pow H (vs.length-j-2))

def subsets {A : Type} : List A → List (List A)
  | [] => [[]]
  | a::as => let q := subsets as; q ++ q.map (a::·)

def matching (k a : Nat) : List Edge := (List.range k).map fun i => (a+2*i,a+2*i+1)
def signed (a b : Nat) : List Edge :=
  ((List.range a).map fun i => (0,2+i)) ++
  ((List.range b).map fun i => (1,2+a+i)) ++ matching (6-a-b) (2+a+b)

def positive (J : List Edge) (p : Option Edge) (v : Nat) : Bool :=
  degree J v > (if p.any (hit v) then 1 else 0)

def localEdges (J : List Edge) (p : Option Edge) (e : Edge) : List Edge :=
  J.filter fun f => hit e.1 f || hit e.2 f || p.any (fun z => hit z.1 f || hit z.2 f)

def anchorPrefix (J : List Edge) (p : Option Edge) (e : Edge) : Poly :=
  let F := localEdges J p e
  let k := J.length-F.length
  let sum := (subsets F).foldl (fun acc fs =>
    let t := term e fs
    let t := match p with
      | some z => if z==e then t else add t (term e (z::fs))
      | none => t
    add acc (if fs.length%2==1 then neg t else t)) zero
  mul sum (pow R k)

-- C=5 is enough for all positive-anchor types: the largest gadget
-- still leaves two detached pairs. Extra detached pairs contribute
-- a common power R^(C-5), while isolates cannot be positive anchors.
def capPrefix (J : List Edge) (p : Option Edge) : Poly :=
  let vs := (List.range 14).filter (positive J p)
  let es := (vs.flatMap fun v => (vs.filter fun w => v<w).map (v,·)).filter (fun e => !J.contains e)
  es.foldl (fun acc e => maxP acc (anchorPrefix J p e)) zero

-- These are actual finite computations of the four coefficients; no
-- native_decide, no external oracle, and no claim of formal asymptotics.
set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem ordinary : capPrefix (matching 5 0) none = ⟨1,-8,31,-74⟩ := by decide

theorem s00 : capPrefix (signed 0 0) (some (0,1)) = ⟨1,-8,27,-34⟩ := by decide

theorem s01 : capPrefix (signed 0 1) (some (0,1)) = ⟨1,-8,29,-56⟩ := by decide

theorem s02 : capPrefix (signed 0 2) (some (0,1)) = ⟨1,-8,31,-74⟩ := by decide

theorem s11 : capPrefix (signed 1 1) (some (0,1)) = ⟨1,-8,31,-76⟩ := by decide

theorem s12 : capPrefix (signed 1 2) (some (0,1)) = ⟨1,-8,32,-80⟩ := by decide

theorem s22 : capPrefix (signed 2 2) (some (0,1)) = ⟨1,-8,32,-78⟩ := by decide

-- Exact support equation for the signed low-degree list.
theorem support (C M a b k : Int) (hk : k=C+1-a-b) :
  2+a+b+2*k <= M+2 ↔ 2*C+2-M <= a+b := by omega

#print axioms ordinary
#print axioms s00
#print axioms s01
#print axioms s02
#print axioms s11
#print axioms s12
#print axioms s22
#print axioms support
end LowerBarrier64
