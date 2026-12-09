import Std
namespace TreeStability39
abbrev Pattern := List Nat
abbrev Req := Nat × Nat

def depth : Nat → Nat
  | 0 => 33
  | 1 => 34
  | 2 => 4
  | 3 => 72
  | 4 => 80
  | _ => 0

def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def pathMasks : List Nat := pairs.map fun (i,j) => depth i ^^^ depth j
def left (i : Nat) : Bool := i < 2
def right (i : Nat) : Bool := i > 2

def armReq (s : List Nat) (side : Nat → Bool) (stem : Nat) : List Req :=
  (s.map fun i => (if side i then depth i else depth i ||| stem, 1)) ++
  ((s.filter side).flatMap fun i => (s.filter fun j => !side j).map fun j => (depth i ||| depth j, 2))

def reqs (s : List Nat) (flag : Nat) : List Req :=
  ((pairs.filter fun (i,j) => s.contains i && s.contains j).map fun (i,j) => (depth i ^^^ depth j, 1)) ++
  (if flag.testBit 0 then armReq s left 32 else []) ++
  (if flag.testBit 1 then armReq s right 64 else []) ++
  (if flag == 3 then
    [(96,1)] ++ ((s.filter left).map fun i => (depth i ||| 64,2)) ++
    ((s.filter right).map fun i => (depth i ||| 32,2)) ++
    ((s.filter left).flatMap fun i => (s.filter right).map fun j => (depth i ||| depth j,3))
   else [])

def outside (p m : Nat) : Nat := ((List.range 7).filter fun i => p.testBit i && !m.testBit i).length

def implied (q : Pattern) (r : Req) : Bool :=
  (pathMasks.zip q).any fun (p,k) => r.2 + outside p r.1 ≤ k

def witnesses : List (Nat × List Req) :=
  (List.range 32).flatMap fun mask =>
    let s := (List.range 5).filter fun i => mask.testBit i
    (List.range 4).map fun flag => (s.length + (if flag.testBit 0 then 1 else 0) + (if flag.testBit 1 then 1 else 0), reqs s flag)

def certified (q : Pattern) (target : Nat) : Bool :=
  witnesses.any fun (n,r) => n ≥ target && r.all (implied q)

def patterns : List Pattern :=
  (List.range 2).flatMap fun l =>
  (List.range 2).flatMap fun r =>
  (List.range 3).flatMap fun u =>
  (List.range 3).flatMap fun v =>
  if u > v then [] else
  (List.range 3).flatMap fun w =>
  (List.range 3).flatMap fun z =>
  if w > z then [] else
  (List.range 4).flatMap fun j =>
  (List.range (j+1)).flatMap fun m =>
  (List.range (j+1)).flatMap fun n =>
  (List.range (j+1)).flatMap fun o =>
  if m ≤ n && m ≤ o && n ≤ m+1 && o ≤ m+1 && j ≤ n+1 && j ≤ o+1 then
    [[l,u,m,n,v,o,j,w,z,r]]
  else []

def impossible (q : Pattern) : Bool :=
  (q[1]! == 2 && q[7]! == 2 && q[2]! < 2) ||
  (q[1]! == 2 && q[8]! == 2 && q[3]! < 2) ||
  (q[4]! == 2 && q[7]! == 2 && q[5]! < 2) ||
  (q[4]! == 2 && q[8]! == 2 && q[6]! < 2)

def passes (q : Pattern) : Bool :=
  let j := q[6]!
  if q.sum ≤ 2*j then true else
    let M := (q.sum - 2*j - 1)/4
    j+1 ≥ M+2 || impossible q || certified q (M+2)

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem all_patterns_pass : patterns.all passes = true := by decide

#print axioms all_patterns_pass
end TreeStability39
