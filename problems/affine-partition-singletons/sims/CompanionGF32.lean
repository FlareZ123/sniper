import Std

namespace CompanionGF32

def mulStep (a : Nat) : Nat := if a < 16 then 2*a else (2*a) ^^^ 37

def mul (a b : Nat) : Nat :=
  ((List.range 5).foldl (fun (v : Nat × Nat) i =>
    (if b.testBit i then v.1 ^^^ v.2 else v.1, mulStep v.2)) (0,a)).1

def trace (x : Nat) : Nat :=
  ((List.range 5).foldl (fun (v : Nat × Nat) _ => (v.1 ^^^ v.2, mul v.2 v.2)) (0,x)).1

def K : List Nat := [0,2,4,6,9,11,13,15,16,18,20,22,25,27,29,31]

def basis : List Nat := [2,4,9,16]

def span (bs : List Nat) : List Nat := bs.foldl (fun l b => l ++ l.map (· ^^^ b)) [0]

-- Perfect maps need two distinct roots for each x != 0; both roots
-- must avoid 0,1 and have trace(t*g)=1.
def roots (x f g : Nat) : List Nat := (List.range 32).filter (fun t =>
  (x ^^^ mul t f ^^^ mul (mul t t) g) == 0)

def rootMask (x f g : Nat) : Nat :=
  let r := roots x f g
  if r.length == 2 && r.all (fun t => t != 0 && t != 1 && trace (mul t g) == 1)
  then r.foldl (fun s t => s ||| (1 <<< t)) 0 else 0

def table : Array Nat := ((List.range 32).flatMap (fun x =>
  (List.range 32).flatMap (fun f => (List.range 32).map (fun g =>
    if K.contains x && K.contains f && K.contains g && x != 0 && f != 0 && g != 0
    then rootMask x f g else 0)))).toArray

def entries (T : Array Nat) (x : Nat) : List (Nat × Nat) :=
  K.flatMap (fun f => K.filterMap (fun g => if T[x*1024+f*32+g]! != 0 then some (f,g) else none))

structure Prefix where
  fs : List Nat
  gs : List Nat
  used : Nat
  deriving Inhabited

def addMasks (T : Array Nat) : List (Nat × (Nat × Nat)) → Nat → Option Nat
  | [], used => some used
  | (x,(a,b))::rest, used =>
    let m := T[x*1024+a*32+b]!
    if m == 0 || (used &&& m) != 0 then none else addMasks T rest (used ||| m)

def extend (T : Array Nat) (xs : List Nat) (p : Prefix) (f g : Nat) : Option Prefix := do
  let fs := p.fs.map (· ^^^ f)
  let gs := p.gs.map (· ^^^ g)
  let used ← addMasks T (List.zip xs (List.zip fs gs)) p.used
  pure ⟨p.fs ++ fs,p.gs ++ gs,used⟩

def layers (T : Array Nat) : List Nat := Id.run do
  let mut ps : List Prefix := [⟨[0],[0],0⟩]
  let mut xs := [0]
  let mut counts := [1]
  for b in basis do
    let ys := xs.map (· ^^^ b)
    let es := entries T b
    ps := ps.flatMap (fun p => es.filterMap (fun (f,g) => extend T ys p f g))
    xs := xs ++ ys
    counts := counts ++ [ps.length]
  return counts

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_hyperplane : (List.range 32).filter (fun x => trace x == 0) = K := by decide
#print axioms trace_hyperplane

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis_span : span basis = K := by decide
#print axioms basis_span

#eval layers table
-- Compiler evaluator, explicitly not a pure kernel certificate.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_perfect_companion : layers table = [1,60,776,170,0] := by native_decide
#print axioms no_perfect_companion
end CompanionGF32
