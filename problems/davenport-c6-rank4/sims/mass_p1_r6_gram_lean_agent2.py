"""Emit ordinary kernel-checkable Lean statements from sparse Gram certificates."""
import json,sys
certs=json.load(open(sys.argv[1]))['certificates']
assert len(certs)==11
print('''import Std
namespace MassP1ProfileGram2
set_option maxRecDepth 8192
set_option maxHeartbeats 0
structure Row where
  k : Nat
  c : Nat
  d : Nat
  e : Nat
  a : Int
  deriving DecidableEq, Repr
structure Col where
  w : Nat
  i : Nat
  j : Nat
  l : Nat
  deriving DecidableEq, Repr

def dot (w t : Nat) : Nat :=
  ((w%2)*(t%2)+(w/2%2)*(t/2%2)+(w/4%2)*(t/4%2)+(w/8%2)*(t/8%2))%2

def degree (q1 q2 w : Nat) : Int :=
  3-(([7,9,10,11,12,13,14,15] : List Nat).map
    (fun t => (dot w t : Int)*(if t==q1 || t==q2 then -1 else 1))).sum

def cols (q1 q2 : Nat) : List Col := (List.range 16).flatMap fun w =>
  (List.range 4).flatMap fun i => (List.range 4).flatMap fun j =>
  ((List.range 4).filter fun l => ((i+j+l : Nat) : Int) <= degree q1 q2 w).map fun l => ⟨w,i,j,l⟩

def valid (r : Row) : Bool :=
  r.k < 2 && r.c < 4 && r.d < 4 && r.e < 4 &&
  let j : Int := (r.d : Int)-r.c-2*r.e
  if j == -2 || j == -4 then (r.k : Int) == (1+j/2)%2 else true

def eval (r : Row) (s : Col) : Int :=
  (if (dot s.w 4*r.k+dot s.w 5*r.c+dot s.w 6*r.d+dot s.w 8*r.e)%2 == 0 then 1 else -1) *
  (r.c : Int)^s.i * (r.d : Int)^s.j * (r.e : Int)^s.l

def rhs (r : Row) : Int :=
  if r.k==0 && r.c==0 && r.d==0 && r.e==0 then 1
  else if r.k==1 && r.c==3 && r.d==3 && r.e==3 then -1 else 0

def contraction (rs : List Row) (s : Col) : Int := (rs.map fun r => r.a*eval r s).sum

def check (rs : List Row) (q1 q2 : Nat) (target : Col) (den result : Int) : Bool :=
  rs.all valid && ((List.range 16).all fun w => degree q1 q2 w <= 3) &&
  (cols q1 q2).all (fun s => contraction rs s == if s==target then 48*den else 0) &&
  (rs.map fun r => r.a*rhs r).sum == den*result
''')
for i,c in enumerate(certs):
    q1,q2=c['Q']; a,b,d=c['z'];den=c['den'];rhs=c['rhs'];assert den in (1,2,4,5) and rhs%den==0
    rows=',\n  '.join('⟨'+','.join(map(str,(*r,w)))+'⟩' for r,w in c['terms'])
    print(f'def cert{i} : List Row := [\n  {rows}]')
    print(f'theorem checked{i} : check cert{i} {q1} {q2} ⟨0,{a},{b},{d}⟩ {den} ({rhs//den}) = true := by decide')
    print(f'#print axioms checked{i}')
print('''theorem gram_minor : (-2 : Int)*(-2)-(-3)*(-3) = -5 := by decide
#print axioms gram_minor
end MassP1ProfileGram2''')
