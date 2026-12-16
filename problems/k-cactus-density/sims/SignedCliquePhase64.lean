import Std

/-! Finite certificate for bounded-remainder signed clique templates.
The analytic expansion from anchor signatures to all-length counts is
proved separately.  This file computes all canonical gadget patterns
for m=1,...,5 on eight core and sixteen outside labels (enough for every
support and a fresh anchor label of each kind).  The m=1 certificate
is kernel reduced; m=2,...,5 are independent executable diagnostics.
No native_decide or untrusted oracle is used. -/
namespace SignedCliquePhase64
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Edge := Nat × Nat
abbrev Sig := Int × Int × Int
abbrev Opt := Nat × Nat

def q : Nat := 8
def n : Nat := 24

def norm (a b : Nat) : Edge := if a < b then (a,b) else (b,a)
def hit (e : Edge) (v : Nat) : Bool := e.1 == v || e.2 == v
def core (v : Nat) : Bool := v < q
def cross (e : Edge) : Bool := core e.1 != core e.2

def opts : List Opt :=
  ((List.range 3).flatMap fun i => (List.range 3).map fun j => (i,j)).filter
    (fun p => p.1 + p.2 ≤ 2)

structure T where
  J : List Edge
  p : Edge
  deriving DecidableEq, Repr

def pairUp : List Nat → List Edge
  | a::b::xs => norm a b :: pairUp xs
  | _ => []

def template (p : Edge) (x y : Opt) (m a : Nat) : T := Id.run do
  let cs := (List.range q).filter (fun v => !hit p v)
  let os := ((List.range (n-q)).map (q+·)).filter (fun v => !hit p v)
  let s1 := ((cs.take x.1) ++ (os.take x.2)).map (norm p.1 ·)
  let cs := cs.drop x.1
  let os := os.drop x.2
  let s2 := ((cs.take y.1) ++ (os.take y.2)).map (norm p.2 ·)
  let cs := cs.drop y.1
  let os := os.drop y.2
  let d := m+1-x.1-x.2-y.1-y.2-a
  let s3 := (cs.take a).zip (os.take a)
  let s4 := pairUp ((os.drop a).take (2*d))
  return ⟨s1++s2++s3++s4,p⟩

def templates (m : Nat) : List T :=
  [(q,q+1),(0,q)].flatMap fun p =>
    opts.flatMap fun x => opts.flatMap fun y =>
      if (p.1 < q && x.1 != 0) || x.1+x.2+y.1+y.2 > m+1 then [] else
        (List.range (m+2-x.1-x.2-y.1-y.2)).map (template p x y m)

def degree (es : List Edge) (v : Nat) : Nat := (es.filter (hit · v)).length

def kAt (t : T) (s w : Nat) : Int :=
  (degree t.J s : Int)+(degree t.J w : Int)-
    (if hit t.p s then 1 else 0)-(if hit t.p w then 1 else 0)

-- All fresh labels in either part are equivalent.  Retain every active
-- endpoint and a single fresh label per part, if present.
def active (t : T) : List Nat :=
  ((t.p::t.J).flatMap fun e => [e.1,e.2]).eraseDups

def reps (t : T) (vs : List Nat) : List Nat :=
  let av := active t
  (vs.filter av.contains) ++ ((vs.filter (fun v => !av.contains v)).take 1)

def anchors (t : T) : List Edge :=
  let cs := reps t (List.range q)
  let os := reps t ((List.range (n-q)).map (q+·))
  (cs.flatMap fun s => os.map (s,·)).filter (fun e => !t.J.contains e)

def sd (t : T) (v : Nat) : Int := (degree t.J v : Int)-(if hit t.p v then 1 else 0)

-- All signed exterior degrees in these templates are <=1.  Hence k<=1
-- iff every pair of positive vertices in opposite parts is deleted.
def kOne (t : T) : Bool :=
  let pos := (active t).filter (fun v => sd t v > 0)
  let cs := pos.filter core
  let os := pos.filter (fun v => !core v)
  cs.all (fun c => os.all (fun o => t.J.contains (c,o)))

def incidence (f e : Edge) : Int :=
  (if hit e f.1 then 1 else 0)+(if hit e f.2 then 1 else 0)

def labels (t : T) (e : Edge) : List (Edge × Int) :=
  (t.J.map fun f => (f,-1)) ++ (if t.p==e then [] else [(t.p,1)])

-- For two forced features, the anchor union features is a three-edge
-- forest exactly when no degree exceeds two and at least four distinct
-- vertices occur.  The other-component orientation factor is 2^(v-4).
def pairCoeff (e f g : Edge) : Int :=
  let es := [e,f,g]
  let vs := (es.flatMap fun p => [p.1,p.2]).eraseDups
  if vs.length < 4 || vs.any (fun v => degree es v > 2) then 0
  else (2 : Int)^(vs.length-4)

def pairs {A : Type} : List A → List (A × A)
  | [] => []
  | a::as => as.map (a,·) ++ pairs as

def signature (t : T) (e : Edge) : Sig :=
  let ls := labels t e
  let H := (ls.map fun (f,s) => if cross f then 0 else -s*(2-incidence f e)).sum
  let K1 := (ls.map fun (f,s) => if incidence f e == 0 then -s*(if cross f then 3 else 2) else 0).sum
  let K2 := ((pairs ls).map fun ((f,s),(g,z)) => s*z*pairCoeff e f g).sum
  (kAt t e.1 e.2,H,K1+K2)

def sigLE (a b : Sig) : Bool :=
  a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 ||
    (a.2.1 == b.2.1 && a.2.2 ≤ b.2.2)))

def capSig (t : T) : Sig :=
  ((anchors t).filter fun e => kAt t e.1 e.2 == 1).foldl
    (fun a e => let b := signature t e; if sigLE a b then b else a) (-10,0,0)

def expected (m : Nat) : Sig :=
  if m==1 then (1,-1,0) else (1,2*(m:Int)-1,2*(m:Int)*(m:Int)-2*(m:Int)-4)

def winner (m : Nat) (t : T) : Bool :=
  t.p == (q,q+1) &&
  (if m==1 then t.J==[(0,q),(1,q)] || t.J==[(0,q+1),(1,q+1)]
   else t.J==((List.range (m+1)).map fun i => (q+2+2*i,q+3+2*i)))

def cert (m : Nat) : Bool :=
  let ts := templates m
  let best := expected m
  ts.any (winner m) && ts.all (fun t =>
    if !kOne t then !winner m t else
      let s := capSig t
      sigLE best s && ((s==best)==winner m t))

def counts (m : Nat) : Nat × Nat × Nat :=
  let ts := templates m
  (ts.length,(ts.filter kOne).length,(ts.filter (winner m)).length)

#eval (List.range 5).map (fun i => (i+1,counts (i+1),cert (i+1)))

theorem m_one : cert 1 = true := by decide

-- The exact universal detached reference coefficient calculation.
theorem detached_pair_coefficient (m : Int) :
  (2*m-2) + 2*m*(m-1)-4*m+2*m-2 = 2*m*m-2*m-4 := by grind

-- Exact local overlap penalty at a positive endpoint with t negative
-- incidences (one or two).  All relevant pairs have the same forest
-- leading factors independently of core/outside endpoint classes.
theorem center_detachment_penalty (t : Int) (ht : 1 ≤ t ∧ t ≤ 2) :
  2*t-t*(t-1)=2 := by
  have h : t=1 ∨ t=2 := by omega
  rcases h with h | h <;> simp [h]

#print axioms m_one
#print axioms detached_pair_coefficient
#print axioms center_detachment_penalty
end SignedCliquePhase64
