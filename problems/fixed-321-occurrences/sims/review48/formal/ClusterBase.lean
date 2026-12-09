import Std
namespace Agent48.Fixed321.Cluster
abbrev Queue := List Nat
-- zero is an unmarked placeholder; positive values are marked opening times.
def closes (q : Queue) (t : Nat) : List (Queue × Nat) :=
  let rec go (rev : Queue) (q : Queue) : List (Queue × Nat) :=
    match q with
    | [] => []
    | op::rest =>
      let i := rev.length
      let tail := go (op::rev) rest
      if (i == 0 && op == 0) || (i > 0 && op > 0) then
        (rev.reverse ++ rest, i*(i+t-op)) :: tail
      else tail
  go [] q

def opens (q : Queue) (t : Nat) : List Queue := [q++[0], q++[t]]

structure Move where
  q : Queue
  p : Queue
  cost : Nat
  deriving Repr, DecidableEq

def steps (q p : Queue) (t : Nat) : List Move :=
  ((opens q t).flatMap fun u => (opens p t).map fun v => ⟨u,v,0⟩) ++
  ((closes q t).flatMap fun (u,c) => (closes p t).map fun (v,d) => ⟨u,v,c+d⟩) ++
  ((closes q t).flatMap fun (u,c) => (opens u t).map fun w => ⟨w,p,c⟩) ++
  ((closes p t).flatMap fun (v,c) => (opens v t).map fun w => ⟨q,w,c⟩) ++
  (if q.isEmpty then [] else [⟨q,p,q.length*q.length⟩])

def pending (q : Queue) (t : Nat) : Nat :=
  (q.map fun op => if op == 0 then 0 else t-op+2).sum

structure State where
  q : Queue
  p : Queue
  t : Nat
  cost : Nat
  deriving Repr, DecidableEq

inductive Action where
  | leaf (key : Nat)
  | child (s : State)
  deriving Repr, DecidableEq

def pack (R c e len : Nat) : Nat := (c*(R+1)+e)*(R+1)+len

def actions (R : Nat) (s : State) : List Action :=
  (steps s.q s.p s.t).flatMap fun u =>
    let cc := s.cost+u.cost
    let pd := pending u.q s.t + pending u.p s.t
    if cc+pd > R || u.q.headD 0 != 0 || u.p.headD 0 != 0 then []
    else if pd == 0 then
      if cc>0 && s.t<=cc then [.leaf (pack R cc u.q.length s.t)] else []
    else if s.t < R then [.child ⟨u.q,u.p,s.t+1,cc⟩] else []

abbrev Hist := List (Nat × Nat)

def addEntry (k v : Nat) : Hist → Hist
  | [] => [(k,v)]
  | (j,w)::rest => if k < j then (k,v)::(j,w)::rest
                   else if k == j then (j,w+v)::rest
                   else (j,w)::addEntry k v rest

def merge (a b : Hist) : Hist := b.foldl (fun z (k,v) => addEntry k v z) a

def evaluate (R : Nat) : Nat → State → Hist
  | 0, _ => []
  | fuel+1, s => (actions R s).foldl (fun z u => merge z (match u with
      | .leaf k => [(k,1)]
      | .child v => evaluate R fuel v)) []

end Agent48.Fixed321.Cluster
