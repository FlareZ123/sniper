import Std
namespace Q12R39ScalarAgent20
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def R : Nat := 39
def cell (n c w p : Nat) : Array Nat := Id.run do
  let mut f := (Array.replicate 40 0).set! 0 1
  for j in [0:n] do
    let a := if j<c then p-w else w
    for k in [0:min (j+1) 39] do
      let i := min (j+1) 39-k
      f := f.set! i ((f[i]!+a*f[i-1]!)%p)
  return f

def mul (f g : Array Nat) (p : Nat) : Array Nat := (List.range 40).toArray.map fun k =>
  ((List.range (k+1)).foldl (fun s i => s+f[i]!*g[k-i]!) 0)%p

def dot (f g : Array Nat) (p : Nat) : Nat :=
  ((List.range 40).foldl (fun s k => s+f[k]!*g[39-k]!) 0)%p

def table (n w p : Nat) : Array (Array Nat) := (List.range (n+1)).toArray.map fun c => cell n c w p

def c4 (B p w : Nat) : Array (Nat × Nat) := Id.run do
  let a := table (78-B) 1 p
  let b := table B w p
  let mut out := #[]
  for i in [0:79-B] do
    for j in [0:B+1] do
      if dot a[i]! b[j]! p == 0 then out:=out.push (i,j)
  return out

def pairs (a b : Array (Array Nat)) (p : Nat) : Array (Nat × Nat × Array Nat) := Id.run do
  let mut out := #[]
  for i in [0:a.size] do
    for j in [0:b.size] do
      out:=out.push (i,j,mul a[i]! b[j]! p)
  return out

def c8 (a b c d p w : Nat) : Array (Nat × Nat × Nat × Nat) := Id.run do
  let L:=pairs (table a 1 p) (table b w p) p
  let H:=pairs (table c (w*w%p) p) (table d (w*w*w%p) p) p
  let mut out := #[]
  for (i,j,f) in L do
    for (k,l,g) in H do
      if dot f g p==0 then out:=out.push (i,j,k,l)
  return out

def rootOK (p w d : Nat) : Bool := w^d%p==1 && w^(d/2)%p != 1 && ((List.range d).map (fun i=>w^i%p)).sum%p==0

theorem roots : rootOK 65521 24297 4 = true ∧ rootOK 65521 7669 8 = true := by decide
theorem c4B15 : c4 15 65521 24297 = #[(31,7),(31,8),(32,7),(32,8)] := by native_decide
theorem c4B31 : c4 31 65521 24297 = #[(23,15),(23,16),(24,15),(24,16)] := by native_decide

def second8 (a b c d : Nat) (v : Nat × Nat × Nat × Nat) : Bool :=
  let (i,j,k,l):=v
  let p:=1009
  let w:=192
  dot (mul (cell a i 1 p) (cell b j w p) p) (mul (cell c k (w*w%p) p) (cell d l (w*w*w%p) p) p) p==0

def final8 (a b c d : Nat) : Array (Nat × Nat × Nat × Nat) :=
  (c8 a b c d 65521 7669).filter (second8 a b c d)

def norm8 (a b c d : Nat) : Array (Nat × Nat × Nat × Nat) :=
  (final8 a b c d).filter fun (i,j,_,_)=>i<=a/2 && j<=b/2

def box (a b : Nat) : Array (Nat × Nat × Nat × Nat) := Id.run do
  let mut out := #[]
  for i in [a:a+2] do
    for j in [b:b+2] do
      for k in [a:a+2] do
        for l in [b:b+2] do out:=out.push (i,j,k,l)
  return out

theorem rootSecond : rootOK 1009 192 8 = true := by decide
theorem c8B15 : (final8 32 8 31 7).size=36 ∧ norm8 32 8 31 7=box 15 3 := by native_decide
theorem c8B31 : (final8 24 16 23 15).size=36 ∧ norm8 24 16 23 15=box 11 7 := by native_decide
#print axioms roots
#print axioms rootSecond
#print axioms c4B15
#print axioms c4B31
#print axioms c8B15
#print axioms c8B31
end Q12R39ScalarAgent20
