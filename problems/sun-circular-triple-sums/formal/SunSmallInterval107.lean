import Std

namespace SunSmallInterval107

-- Finite quotient certificate. Weights are scaled by 12.
-- 12 marks a dependency for which no conditional bound is asserted.
inductive Tag where | f | l | p | q | nil deriving DecidableEq, Repr

def coeff : Tag → List Int
  | .nil => [0,0,0,0]
  | .f => [0,0,1,0]
  | .l => [0,1,0,0]
  | .p => [1,1,0,0]
  | .q => [0,0,1,1]

def idx (xs : List Nat) (i : Nat) : Nat := xs[i]?.getD 0

def form (m : Nat) (a b : Tag) : Option Nat := Id.run do
  if m == 1 then return none
  let z := List.zipWith (· - ·) (coeff a) (coeff b)
  let z : List Int := if m == 2 then [0, z[1]! + z[3]! - z[0]! - z[2]!]
           else if m == 3 then [z[0]! + z[3]!,z[1]!,z[2]!]
           else z
  let ix := (List.range z.length).filter (fun i => z[i]! != 0)
  match ix with
  | [] => return none
  | [i] => if z[i]!.natAbs == 1 then return some (12/m) else return some 12
  | [i,j] => if m >= 3 && z[i]!.natAbs == 1 && z[j]!.natAbs == 1 &&
                         (j-i == 1 || (m == 3 && j-i == 2)) then
               return some 6
             else return some 12
  | _ => return some 12

abbrev Window := Nat × List (Nat × Tag)
abbrev Constraint := List (Nat × Nat)

def windows (p t : List Nat) : List Window := Id.run do
  let mut out : List Window := []
  for i in List.range p.length do
    let a := idx p i
    let b := idx p ((i+1)%p.length)
    let c := idx p ((i+p.length-1)%p.length)
    if idx t a > 1 then out := (2*a+b,[(a,.p),(b,.f)])::out
    if idx t b > 1 then out := (a+2*b,[(a,.l),(b,.q)])::out
    if idx t a == 1 then out := (c+a+b,[(c,.l),(a,.f),(b,.f)])::out
  return out

def tagAt (w : Window) (v : Nat) : Tag :=
  ((w.2.find? (fun x => x.1 == v)).map Prod.snd).getD .nil

def pairConstraint (t : List Nat) (a b : Window) : Constraint :=
  (List.range t.length).filterMap fun v =>
    (form (idx t v) (tagAt a v) (tagAt b v)).map (fun q => (v,q))

def pairs (xs : List Window) : List (Window × Window) :=
  match xs with
  | [] => []
  | a::as => (as.map fun b => (a,b)) ++ pairs as

def conWeight (c : Constraint) : Nat := c.foldl (fun s p => min s p.2) 12

def incident (cs : List Constraint) (v : Nat) : List Nat :=
  cs.filterMap (fun c => ((c.find? (fun p => p.1 == v)).map Prod.snd))

def discharge (k fuel : Nat) (cs : List Constraint) : Bool :=
  if cs.isEmpty then true
  else if cs.any (fun c => conWeight c == 12) then false
  else if cs.foldl (fun s c => s + conWeight c) 0 < 12 then true
  else match fuel with
    | 0 => false
    | f+1 =>
      match (List.range k).find? (fun v =>
        let ws := incident cs v
        !ws.isEmpty && ws.foldl (· + ·) 0 < 12) with
      | none => false
      | some v => discharge k f (cs.filter fun c => !(c.any fun p => p.1 == v))

def cert (p t : List Nat) : Bool :=
  let ws := windows p t
  if ws.any (fun w => w.1 % 3 == 0 && idx t (w.1/3) >= 3) then false
  else
    let cs := ((pairs ws).filter (fun ab => ab.1.1 == ab.2.1)).map fun ab => pairConstraint t ab.1 ab.2
    discharge t.length cs.length cs

def bank4 : List (List Nat) := [[0,1,2,3],[0,1,3,2]]
def bank5 : List (List Nat) := [[0,1,2,3,4],[0,1,2,4,3],[0,1,4,2,3],[0,1,3,4,2],[0,1,3,2,4],[0,1,4,3,2]]
def bank6 : List (List Nat) := [[0,1,2,3,5,4],[0,1,2,3,4,5],[0,1,3,2,5,4],[0,1,2,4,5,3],[0,1,2,5,4,3],[0,1,2,4,3,5],[0,1,2,5,3,4],[0,1,3,5,4,2],[0,1,5,4,3,2],[0,2,1,3,4,5],[0,1,3,4,5,2]]
def bank7 : List (List Nat) := [[0,1,2,3,4,5,6],[0,1,2,3,5,6,4],[0,1,2,3,5,4,6],[0,1,2,3,4,6,5],[0,1,2,4,3,5,6],[0,1,2,3,6,4,5],[0,1,2,4,3,6,5],[0,1,2,3,6,5,4],[0,1,2,6,5,3,4],[0,1,2,4,6,3,5],[0,1,3,2,6,5,4]]

def decode (k n : Nat) : List Nat := (List.range k).map fun i => (n/(4^i))%4+1

def cover (bank : List (List Nat)) (k n : Nat) : Bool := bank.any fun p => cert p (decode k n)

def countCoverage (bank : List (List Nat)) (k start count : Nat) : Nat :=
  (List.range count).foldl (fun s n => if cover bank k (start+n) then s+1 else s) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem base4 : countCoverage bank4 4 0 256 = 218 := by decide
#print axioms base4

-- Literal small safe-cut witnesses. Only finite checks, not the group proof.
def ts (r : Nat) (p : List Nat) : List (Nat × Nat) :=
  (List.range p.length).map fun i =>
    let a := idx p i; let b := idx p ((i+1)%p.length); let c := idx p ((i+2)%p.length)
    (a/r+b/r+c/r,(a%r+b%r+c%r)%r)

def distinct [DecidableEq α] (xs : List α) : Bool := xs.eraseDups.length == xs.length

def checkR4 : Bool :=
  let p := [0,1,4,2,5,3,6,7]
  (ts 4 p).all (fun t => t.1 == 1 || t.1 == 2) && distinct (ts 4 p)

def altCheck (w : List Nat) : Bool :=
  let r := w.length
  distinct w &&
  distinct ((List.range r).map fun j => (2*j+1+idx w j)%r) &&
  distinct ((List.range r).map fun j => (j+1+idx w j+idx w ((j+1)%r))%r)

theorem r4_good : checkR4 = true := by decide
theorem r6_good : altCheck [0,1,4,5,2,3] = true := by decide
theorem r12_good : altCheck [0,1,2,3,8,9,10,11,4,5,6,7] = true := by decide
#print axioms r4_good
#print axioms r6_good
#print axioms r12_good

theorem two_forbidden (m : Nat) (h : 3 ≤ m) : m+2 < 2*m := by omega
#print axioms two_forbidden

end SunSmallInterval107
