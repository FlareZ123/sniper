import Std

namespace MedialMixedThreshold19

def X : Rat := 253/100
def D : Rat := X*X
def C : Rat := 177/1000
def U : Rat := 92/1000
def W : Rat := 81/1000
def delta : Rat := 3/50
def eps : Rat := 1/10000
def th : Array Rat := #[1/4,3/10,1/3,2/5]
def caps : Array Rat := #[1/4,3/4,1/2,1]
def wt : Array Rat := #[U,2*W/3,C,W/3]

def endpoints : Bool := decide (4<D ∧ 1-X+4/X>0 ∧ 1-2/X<1/4 ∧ (1/6:Rat)*(5/6)<1/D)

def tupleOK (a b : Nat) : Bool :=
  if (a:Rat)*(2/5)+(b:Rat)*(3/10) >= 1 ∨ a+b<2 then true else
    let S : Rat := (a:Rat)+(b:Rat)*2/3
    let sq : Rat := (a:Rat)+(b:Rat)*4/9
    let M : Rat := if a>0 then 1 else 2/3
    decide (S*S-sq<=2*(S-M))

theorem endpoint_checks : endpoints=true := by decide +kernel

theorem mixed_tuple_checks : (List.range 4).all (fun a => (List.range 4).all (tupleOK a)) = true := by decide +kernel

-- All possible cap breakpoints, in increasing order; redundant breakpoints are harmless.
def intervals : List (Rat × Rat) := [(0,1/4),(1/4,1/2),(1/2,3/4),(3/4,1)]
def indices (i j : Nat) := (List.range (j-i)).map (i+·)

def blockMin (a : Array Rat) (i j : Nat) : Rat × Rat := Id.run do
  let ids := indices i j
  let A := (ids.map (fun k => a[k]!)).sum
  let mut best : Rat × Rat := (0,0)
  for (lo,hi) in intervals do
    let b := (ids.map (fun k => if caps[k]!>lo then wt[k]! else 0)).sum
    let q := if A>0 then max lo (min hi (b/(2*A))) else if b>0 then hi else lo
    let val := A*q*q-(ids.map (fun k => wt[k]! * min q caps[k]!)).sum
    if val<best.1 ∨ (val=best.1 ∧ q<best.2) then best := (val,q)
  return best

def parts : List (List (Nat × Nat)) := [
  [(0,4)],[(0,1),(1,4)],[(0,2),(2,4)],[(0,3),(3,4)],
  [(0,1),(1,2),(2,4)],[(0,1),(1,3),(3,4)],[(0,2),(2,3),(3,4)],
  [(0,1),(1,2),(2,3),(3,4)]]

def orderedMin (a : Array Rat) : Rat := Id.run do
  let bm := ((List.range 4).map (fun i => ((List.range 5).map (fun j => if i<j then blockMin a i j else (0,0))).toArray)).toArray
  let mut best : Option Rat := none
  for part in parts do
    let vals := part.map (fun (i,j) => bm[i]![j]!)
    if (vals.zip vals.tail).all (fun (x,y) => decide (x.2<=y.2)) then
      let v := (vals.map Prod.fst).sum
      best := some (match best with | none => v | some u => min u v)
  return best.getD (-1)

structure Box where
  h0 : Rat
  h1 : Rat
  l0 : Rat
  l1 : Rat
  deriving Inhabited, Repr

def boxOK (b : Box) : Bool := Id.run do
  let r := b.l0*b.l0
  let v0 := 1/b.h1
  let v1 := 1/b.h0
  let s := 1-b.h0
  let t := s-r
  if t<=0 then return false
  if 2*b.h0+r>1 ∨ v0/D+r>s then return true
  let a : Array Rat := (List.range 4).map (fun j => max (0:Rat) (1/th[j]!-max v1 (if j+1<4 then 1/th[j+1]! else v1))) |>.toArray
  let A := X/(D*D*s*t)
  let B := (1-X+X*r/s)/(D*t)
  let k := 2*A*(v0+delta)+B
  let base := -b.l1+C/4+U/8+W/4
  if k>=0 && A*v0*v0+B*v0-A*delta*delta+base+orderedMin (a.map (k*·))>eps then return true
  if b.h0<1/2 then
    let k2 := (1-X+X*r/(1-2*b.h0))/(D*t)
    if k2>=0 && k2*v0+base+orderedMin (a.map (k2*·))>eps then return true
  return false

def split (b : Box) : Box × Box :=
  if b.h1-b.h0>=b.l1-b.l0 then
    let m := (b.h0+b.h1)/2
    ({b with h1:=m},{b with h0:=m})
  else
    let m := (b.l0+b.l1)/2
    ({b with l1:=m},{b with l0:=m})

def verify : Nat → Box → Bool
  | 0,b => boxOK b
  | k+1,b => if boxOK b then true else let (l,r):=split b; verify k l && verify k r

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangle_check : verify 34 ⟨1/6,1/2,0,1/2⟩ = true := by native_decide

#print axioms endpoint_checks
#print axioms mixed_tuple_checks
#print axioms rectangle_check
end MedialMixedThreshold19
