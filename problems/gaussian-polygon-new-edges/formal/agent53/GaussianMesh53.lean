import Std

/-! Core exact arithmetic for the compact Simpson mesh certificate.
Every table entry and every integration block is proved by kernel
reduction in generated declarations. Analytic error estimates and
probability identities are proved in the accompanying manuscript. -/
namespace GaussianMesh53

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Q : Nat := 1099511627776
abbrev S : Nat := 128
abbrev R : Nat := 7

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

def mulUp (a b : Nat) : Nat := ceilDiv (a*b) Q

def fact (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

def taylorNumerator (a b m : Nat) : Nat :=
  let term := fun j => a^j*b^(m-j)*(fact m / fact j)
  let p := (List.range (m+1)).foldl (fun s j => if j%2=0 then s+term j else s) 0
  let n := (List.range (m+1)).foldl (fun s j => if j%2=1 then s+term j else s) 0
  p-n

def expBounds (i : Nat) : Nat × Nat :=
  let a := i*i
  let b := 128*S*S
  let l := Q*taylorNumerator a b 13/(b^13*fact 13)
  let h := ceilDiv (Q*taylorNumerator a b 12) (b^12*fact 12)
  let (l,h) := (List.range 6).foldl (fun (l,h) _ => (l*l/Q,mulUp h h)) (l,h)
  (l,min Q h)

structure Entry where
  el : Nat
  eh : Nat
  fl : Nat
  fh : Nat
  sl : Nat
  sh : Nat
  deriving Repr, DecidableEq

def checkEntry (tab : Nat → Entry) (i : Nat) : Bool :=
  let a := tab i
  let (el,eh) := expBounds i
  a.el == el && a.eh == eh &&
  (if i=0 then a.fl==Q/2 && a.fh==Q/2 && a.sl==0 && a.sh==0
   else
     let b := tab (i-1)
     let sl := b.sl+b.el+a.el
     let sh := b.sh+b.eh+a.eh
     let err := ceilDiv (Q*i) (6*S^3)
     let x := sl/(2*S)-err
     let y := ceilDiv sh (2*S)+err
     a.sl==sl && a.sh==sh && a.fl==(Q/2+x*39894/100000) &&
       a.fh==min Q (Q/2+ceilDiv (y*39895) 100000))

def allRange (f : Nat → Bool) (start len : Nat) : Bool :=
  (List.range len).all (fun i => f (start+i))

theorem allRange_iff (f : Nat → Bool) (start len : Nat) :
    allRange f start len = true ↔ ∀ i < len, f (start+i) = true := by
  simp [allRange, List.all_eq_true, List.mem_range]

theorem allRange_join {f : Nat → Bool} {start a b : Nat}
    (ha : allRange f start a = true) (hb : allRange f (start+a) b = true) :
    allRange f start (a+b) = true := by
  rw [allRange_iff] at *
  intro i hi
  by_cases h : i<a
  · exact ha i h
  · have hbnd : i-a<b := by omega
    have he : start+a+(i-a)=start+i := by omega
    simpa [he] using hb (i-a) hbnd

def interp (tab : Nat → Entry) (isExp : Bool) (num den M : Nat) : Nat × Nat :=
  let i := num*S/den
  let rem := num*S%den
  let a := tab i
  let l := if isExp then a.el else a.fl
  let h := if isExp then a.eh else a.fh
  if rem==0 then (l,h) else
    let b := tab (i+1)
    let l' := if isExp then b.el else b.fl
    let h' := if isExp then b.eh else b.fh
    let err := ceilDiv (Q*M) (8*S*S)
    (((den-rem)*l+rem*l')/den-err,
      min Q (ceilDiv ((den-rem)*h+rem*h') den+err))

def powUp (x p : Nat) : Nat := ceilDiv (x^p) (Q^(p-1))

def weight (i lim : Nat) : Nat := if i=0 ∨ i=lim then 1 else if i%2=1 then 4 else 2

def simpsonNode (tab : Nat → Entry) (N n i j : Nat) (absOnly : Bool) : Nat :=
  let p := n-1
  let e1 := (interp tab true i N 2).2
  let f1 := interp tab false i N 1
  let e2 := (interp tab true (i*j) (N*N) 2).2
  let f2 := interp tab false (i*j) (N*N) 1
  let x := powUp f1.2 p
  let xb := powUp (Q-f1.1) p
  let y := powUp f2.2 p
  let yb := powUp (Q-f2.1) p
  let den := min Q (Nat.sqrt ((Q*N)^2/(N*N+j*j))+1)
  let w := mulUp (mulUp e1 e2) den
  let v := if absOnly then mulUp (x+xb) (y+yb) else mulUp x y+mulUp xb yb
  weight i (R*N)*weight j N*mulUp w v

def sumRange (f : Nat → Nat) (start : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => f start + sumRange f (start+1) n

theorem sumRange_join (f : Nat → Nat) (start a b : Nat) :
    sumRange f start (a+b) = sumRange f start a + sumRange f (start+a) b := by
  induction a generalizing start with
  | zero => simp [sumRange]
  | succ a ih =>
    have he : start+(a+1) = start+1+a := by omega
    rw [show a+1+b=a+b+1 by omega, sumRange, sumRange, ih, he]
    omega

theorem merge_checked (f : Nat → Nat) (start a b len next x y z : Nat)
    (hl : len=a+b) (hn : next=start+a)
    (ha : sumRange f start a=x) (hb : sumRange f next b=y)
    (hz : z=x+y) : sumRange f start len=z := by
  subst len
  subst next
  rw [sumRange_join, ha, hb, ← hz]

def rowEval (tab : Nat → Entry) (N n : Nat) (absOnly : Bool) (i : Nat) : Nat :=
  sumRange (fun j => simpsonNode tab N n i j absOnly) 0 (N+1)

def meshSum (tab : Nat → Entry) (N n : Nat) (absOnly : Bool) : Nat :=
  sumRange (rowEval tab N n absOnly) 0 (R*N+1)

def upper (N n z der tailExp : Nat) (absOnly : Bool) : Rat :=
  let b := if absOnly then 4 else 2
  (319200/314159 : Rat)*(n*n:Nat) *
    ((z:Rat)/(Q*9*N*N:Nat)+(R*der:Nat)/(180*N^4:Nat)+((b*tailExp:Nat):Rat)/(Q*R:Nat))

-- Monotonicity identity for the absolute maximum CDF.
theorem cdf_step (a b : Rat) (n : Nat) (hs : a+b=1) :
    (a^(n+2)-b^(n+2))-(a^(n+3)-b^(n+3)) = a*b*(a^(n+1)-b^(n+1)) := by
  simp [Rat.pow_succ]
  grind

theorem scalar_constants :
    (39894/100000:Rat)^2*2*(314160/100000) < 1 ∧
    1 < (39895/100000:Rat)^2*2*(314159/100000) ∧
    2 < (798/1000:Rat)^2*(314159/100000) ∧
    (7/5:Rat)^2 < 2 ∧
    227/100 < 2+(35/36:Rat)*2*(7/5)/(314160/100000)^2 := by decide +kernel

theorem scalar_comparisons :
    upper 24 3 1398072874219423 5235 26 false < 227/100 ∧
    upper 24 4 742591821678812 8866 26 false < 227/100 ∧
    upper 32 5 881997624742026 28384 26 true < 227/100 := by decide +kernel

end GaussianMesh53
#print axioms GaussianMesh53.allRange_join
#print axioms GaussianMesh53.sumRange_join
#print axioms GaussianMesh53.cdf_step
#print axioms GaussianMesh53.scalar_constants
#print axioms GaussianMesh53.scalar_comparisons
