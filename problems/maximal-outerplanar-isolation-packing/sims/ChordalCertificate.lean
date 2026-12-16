import Lean

/- Kernel-checked finite numeric certificate for the twelve edge-rooted profiles.
   Graph semantics are proved separately in chordal-clique-three-agent47.md.
   No mathlib dependency. Lean 4.36.0-rc2; native_decide uses Lean.ofReduceBool. -/

abbrev St := Nat × Nat
abbrev Profile := Array (Option Int)
abbrev Rule := Nat × Nat × Nat × Int

def states : List St := (List.range 4).flatMap fun a => (List.range 4).map fun b => (a,b)
def idx (s : St) : Nat := 4*s.1+s.2
def packValid (s : St) : Bool :=
  let (a,b) := s
  (a <= b+1 && b <= a+1) && (a != 0 || b == 1) && (b != 0 || a == 1)
def bit (b : Bool) : Int := if b then 1 else 0
def flags (a : Nat) : Bool × Bool × Bool :=
  if a==0 then (false,false,false) else if a==1 then (true,true,true)
  else if a==2 then (false,true,false) else (false,true,true)
def code (s p o : Bool) : Nat := if s then 1 else if !p then 0 else if o then 3 else 2
def weaken (part : Nat) (s t : St) : Bool :=
  let (a,b) := s
  let (c,d) := t
  if part==0 then (a==c || (a==3 && c==2)) && (b==d || (b==3 && d==2))
  else packValid s && packValid t && (a==0)==(c==0) && (b==0)==(d==0) && c<=a && d<=b

def isoRule (op : Nat) (l r : St) : Option (St × Int) := Id.run do
  let (a,b) := l
  let (c,d) := r
  let (as_,ap,ao) := flags a
  let (bs,bp,bo) := flags b
  let (cs,cp,co) := flags c
  let (ds,dp,do_) := flags d
  if op==0 then
    if bs != cs || bp != cp || (bp && !(bo||co)) || !(ap||dp) then return none
    return some ((code as_ ap (ao||ds),code ds dp (do_||as_)), -bit bs)
  if op==1 then
    if as_ != cs || ap != cp || bs != ds || bp != dp then return none
    return some ((code as_ ap (ao||co),code bs bp (bo||do_)),0)
  let (ts,tp,to_) := if op==2 then flags a else flags b
  if ts != cs || tp != cp || (dp && !do_) then return none
  let u := code ts tp (to_||co)
  return some ((if op==2 then (u,b) else (a,u)), -bit ds)

def ports (op : Nat) : List Nat × List Nat :=
  if op==0 then ([0,1],[1,2]) else if op==1 then ([0,1],[0,1])
  else if op==2 then ([0,1],[0,2]) else ([0,1],[1,2])
def dist (op i j : Nat) : Nat :=
  if i==j then 0 else if (op==2 && ((i==1 && j==2)||(i==2 && j==1))) ||
    (op==3 && ((i==0 && j==2)||(i==2 && j==0))) then 2 else 1

def packRule (op : Nat) (l r : St) : Option (St × Int) := Id.run do
  if !packValid l || !packValid r then return none
  let (lp,rp) := ports op
  let L := lp.zip [l.1,l.2]
  let R := rp.zip [r.1,r.2]
  let pairs := L.flatMap fun x => R.map fun y => (x,y)
  if pairs.any (fun ((i,x),(j,y)) => i==j && (x==0)!=(y==0)) then return none
  let sh := pairs.any fun ((i,x),(j,y)) => i==j && x==0 && y==0
  if !sh && pairs.any (fun ((i,x),(j,y)) => x+dist op i j+y < 3) then return none
  let out (i : Nat) := (L++R).foldl (fun m (j,x) => min m (x+dist op i j)) 3
  let extra := if op==0 then (sh) else if op==1 then false else r.2==0
  return some ((out 0,out (if op==0 then 2 else 1)), bit extra)

def rules (op : Nat) : List Rule := Id.run do
  let mut T : List Rule := []
  for l in states do
    for r in states do
      for p in [0,1] do
        let z := if p==0 then isoRule op l r else packRule op l r
        if let some (k,c) := z then
          for j in states do
            if weaken p k j then T := (16*p+idx l,16*p+idx r,16*p+idx j,c)::T
  return T

def updateMax (A : Profile) (k : Nat) (v : Int) : Profile :=
  A.set! k (some (match A[k]! with | none => v | some u => max u v))

def merge (T : List Rule) (A B : Profile) : Profile := Id.run do
  let mut C := Array.replicate 32 none
  for (i,j,k,c) in T do
    if let some a := A[i]! then
      if let some b := B[j]! then C := updateMax C k (a+b+c)
  return C

def base : Profile := Id.run do
  let mut A : Profile := Array.replicate 32 none
  for a in [0,1,2] do
    for b in [0,1,2] do
      if a != 0 || b != 0 then
        let (as_,ap,ao) := flags a
        let (bs,bp,bo) := flags b
        let k := (code as_ ap (ao||bs),code bs bp (bo||as_))
        for j in states do
          if weaken 0 k j then A := A.set! (idx j) (some 0)
  for k in [(0,1),(1,0),(3,3)] do
    for j in states do
      if weaken 1 k j then A := A.set! (16+idx j) (some 0)
  return A

def impliesProfile (A B : Profile) : Bool := Id.run do
  let mut lo : Option Int := none
  let mut hi : Option Int := none
  for i in List.range 32 do
    if let some a := A[i]! then
      if let some b := B[i]! then
        if i<16 then lo := some (match lo with | none => a-b | some x => max x (a-b))
        else hi := some (match hi with | none => b-a | some x => min x (b-a))
      else return false
  return match lo,hi with
    | some l,some h => l<=h
    | _,_ => false

def rootGap (A : Profile) : Int := Id.run do
  let mut x : Int := -100
  let mut y : Int := -100
  for (a,b) in states do
    if a != 2 && b != 2 then
      if let some i := A[idx (a,b)]! then x := max x (i-bit (a==1)-bit (b==1))
    if let some p := A[16+idx (a,b)]! then y := max y (p+bit (a==0)+bit (b==0))
  return x+y

def profiles : Array Profile := #[
  #[none,some 1,some 1,none,some 1,some 1,some 1,some 1,some 1,some 1,some 1,none,none,some 1,none,none,none,some (-1),none,none,some (-1),some (-1),some (-1),none,none,some (-1),some (-1),some (-1),none,none,some (-1),some (-1)],
  #[none,none,none,none,none,some 2,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,some 0,some (-1),none,none,some (-1),some (-2),none,none,none,none,none],
  #[none,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,none,none,none,none,none,some 0,some 0,none,none,some 0,some 0,none,none,none,none,none],
  #[none,none,none,none,some 1,some 1,some 1,some 1,none,none,none,none,none,none,none,none,none,none,none,none,none,some 0,some 0,none,none,some (-1),some (-1),none,none,none,none,none],
  #[none,some 1,none,none,none,some 1,none,none,none,some 1,none,none,none,some 1,none,none,none,none,none,none,none,some 0,some (-1),none,none,some 0,some (-1),none,none,none,none,none],
  #[none,some 1,none,none,some 1,some 1,some 1,some 1,none,some 1,some 1,some 0,none,some 1,some 0,some 0,none,some (-1),none,none,some (-1),some 0,some (-1),none,none,some (-1),some (-1),some (-1),none,none,some (-1),some (-1)],
  #[none,some 0,none,none,some 0,some 1,some 1,some 1,none,some 1,some 0,some 0,none,some 1,some 0,some 0,none,none,none,none,none,some 0,some 0,none,none,some 0,some (-1),none,none,none,none,none],
  #[none,some 1,none,none,some 1,some 1,some 1,some 1,none,some 1,some 1,some 0,none,some 1,some 1,some 0,none,none,none,none,some (-1),some 0,some (-1),none,none,some (-1),some (-1),some (-1),none,none,none,none],
  #[none,some 0,none,none,some 0,some 0,some 0,some 0,none,some 0,some 0,some 0,none,some 0,some 0,some 0,none,none,none,none,none,some 1,some 0,none,none,some 0,some 0,none,none,none,none,none],
  #[none,some 1,none,none,some 1,some 1,some 1,some 1,none,some 1,some 1,some 1,none,some 1,some 0,some 0,none,some (-1),none,none,none,some 0,some (-1),none,none,some (-1),some (-1),none,none,none,some (-1),none],
  #[none,some 0,some 0,none,some 0,some 0,some 0,some 0,some 0,some 0,some 0,none,some 0,some 0,some 0,none,none,none,none,none,some 0,some 0,some 0,none,none,some 0,some 0,some 0,none,none,none,none],
  #[none,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,some 0,none,some 0,none,none,none,some 0,none,none,none,some 0,some 0,none,none,some 0,some 0,none,none,none,some 0,none]
]

def baseOK : Bool := profiles.any fun A => impliesProfile A base
def terminalOK : Bool := profiles.all fun A => A.size==32 && rootGap A >= 0
def closedUnder (op : Nat) : Bool :=
  let T := rules op
  profiles.all fun A => profiles.all fun B =>
    let C := merge T A B
    profiles.any fun R => impliesProfile R C

theorem finite_base : baseOK = true := by decide +kernel
theorem finite_terminal : terminalOK = true := by decide +kernel
theorem finite_triangle : closedUnder 0 = true := by native_decide
theorem finite_parallel : closedUnder 1 = true := by native_decide
theorem finite_attach_left : closedUnder 2 = true := by native_decide
theorem finite_attach_right : closedUnder 3 = true := by native_decide

#print axioms finite_triangle
