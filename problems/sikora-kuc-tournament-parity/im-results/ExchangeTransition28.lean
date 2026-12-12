import Std

/- Exact finite certificate for the all-order carousel exchange-transition lemma.
The compressed old alternating blocks have lengths in {0,2,4,6,8}.  Each
certificate is a positive NONREGULAR m-support: zero weights mark omissions.
All graph and padding arguments are in the manuscript. This checker uses only
literal integer skew row equations and checks exhaustive case coverage. -/
namespace ExchangeTransition28

structure Case where
  l : Nat
  r : Nat
  e : Int
  kind : Nat -- 0 base; 1 A; 2 B; 3 D
  a0 : Int
  deriving DecidableEq, Repr

def Case.m (c : Case) : Nat := c.l + c.r + 3
def Case.j (c : Case) : Nat := c.l + 2
def Case.n (c : Case) : Nat := c.m + (if c.kind == 0 then 2 else 3)

def oldArc (u v : Nat) : Int :=
  if u == v then 0 else
  let p : Int := if (u+v)%2 == 0 then 1 else -1
  if u < v then p else -p

def baseLower (c : Case) (u v : Nat) : Int :=
  if u < c.m then oldArc u v
  else if u == c.m then
    if v == 0 || v == c.j then 1 else oldArc c.j v
  else if v == c.m then 1
  else if v == 0 then c.e else oldArc 0 v

def baseArc (c : Case) (u v : Nat) : Int :=
  if u == v then 0 else if u > v then baseLower c u v else -baseLower c v u

def zRow (c : Case) (v : Nat) : Int :=
  if v == 0 then c.a0 else if v == c.j then -1 else if v == c.m then 1 else
  let k := if c.kind == 1 then c.m+1 else if c.kind == 2 then 1 else c.j-1
  let s : Int := if c.kind == 2 then 1 else -1
  if v == k then s else baseArc c k v

def arc (c : Case) (u v : Nat) : Int :=
  if u == v then 0 else if u == c.m+2 then zRow c v
  else if v == c.m+2 then -zRow c u else baseArc c u v

structure Cert where
  c : Case
  w : List Nat
  deriving Repr

def valid (z : Cert) : Bool :=
  let c := z.c
  let vs := List.range c.n
  let w := fun i : Nat => z.w[i]?.getD 0
  let support := vs.filter (fun i => w i != 0)
  z.w.length == c.n && support.length == c.m &&
  support.all (fun i => ((vs.map (fun j => arc c i j * (w j : Int))).sum == 0)) &&
  support.any (fun i => support.any (fun j => w i != w j))

def lengths : List Nat := [0,2,4,6,8]
def cases : List (Nat × Nat × Int) :=
  lengths.flatMap fun l => lengths.flatMap fun r =>
    if l+r < 2 then [] else [ (l,r,-1), (l,r,1) ]

def covered (cs : List Cert) (b : Nat × Nat × Int) : Bool :=
  let (l,r,e) := b
  let existsC := fun k a => cs.any (fun z => z.c == ⟨l,r,e,k,a⟩)
  (l == 0 && e == 1) || existsC 0 0 ||
    [1,2,3].all (fun k => existsC k (-1) && existsC k 1)

def certs0 : List Cert := [
  ⟨⟨0, 2, -1, 0, 0⟩, [1, 0, 0, 3, 3, 1, 1]⟩
]
theorem check0 : certs0.all valid = true := by decide

def certs1 : List Cert := [
  ⟨⟨0, 4, -1, 0, 0⟩, [1, 0, 0, 3, 3, 3, 3, 1, 1]⟩
]
theorem check1 : certs1.all valid = true := by decide

def certs2 : List Cert := [
  ⟨⟨0, 6, -1, 0, 0⟩, [1, 0, 0, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check2 : certs2.all valid = true := by decide

def certs3 : List Cert := [
  ⟨⟨0, 8, -1, 0, 0⟩, [1, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check3 : certs3.all valid = true := by decide

def certs4 : List Cert := [
  ⟨⟨2, 0, -1, 1, -1⟩, [1, 0, 0, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 0, -1, 1, 1⟩, [1, 0, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨2, 0, -1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨2, 0, -1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨2, 0, -1, 3, -1⟩, [1, 0, 0, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 0, -1, 3, 1⟩, [1, 0, 0, 0, 3, 1, 1, 3]⟩
]
theorem check4 : certs4.all valid = true := by decide

def certs5 : List Cert := [
  ⟨⟨2, 0, 1, 1, -1⟩, [1, 0, 0, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 0, 1, 1, 1⟩, [1, 0, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨2, 0, 1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨2, 0, 1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨2, 0, 1, 3, -1⟩, [1, 0, 0, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 0, 1, 3, 1⟩, [1, 0, 1, 0, 3, 1, 0, 3]⟩
]
theorem check5 : certs5.all valid = true := by decide

def certs6 : List Cert := [
  ⟨⟨2, 2, -1, 0, 0⟩, [1, 1, 1, 0, 0, 3, 3, 1, 1]⟩
]
theorem check6 : certs6.all valid = true := by decide

def certs7 : List Cert := [
  ⟨⟨2, 2, 1, 1, -1⟩, [0, 0, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 2, 1, 1, 1⟩, [0, 0, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 2, 1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 2, 1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 2, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 2, 1, 3, 1⟩, [1, 0, 1, 0, 3, 3, 3, 1, 0, 3]⟩
]
theorem check7 : certs7.all valid = true := by decide

def certs8 : List Cert := [
  ⟨⟨2, 4, -1, 0, 0⟩, [1, 1, 1, 0, 0, 3, 3, 3, 3, 1, 1]⟩
]
theorem check8 : certs8.all valid = true := by decide

def certs9 : List Cert := [
  ⟨⟨2, 4, 1, 1, -1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 4, 1, 1, 1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 4, 1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 4, 1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 4, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 4, 1, 3, 1⟩, [1, 0, 1, 0, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check9 : certs9.all valid = true := by decide

def certs10 : List Cert := [
  ⟨⟨2, 6, -1, 0, 0⟩, [1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check10 : certs10.all valid = true := by decide

def certs11 : List Cert := [
  ⟨⟨2, 6, 1, 1, -1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 6, 1, 1, 1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 6, 1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 6, 1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 6, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 6, 1, 3, 1⟩, [1, 0, 1, 0, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check11 : certs11.all valid = true := by decide

def certs12 : List Cert := [
  ⟨⟨2, 8, -1, 0, 0⟩, [1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check12 : certs12.all valid = true := by decide

def certs13 : List Cert := [
  ⟨⟨2, 8, 1, 1, -1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 8, 1, 1, 1⟩, [0, 0, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨2, 8, 1, 2, -1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 8, 1, 2, 1⟩, [0, 0, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨2, 8, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨2, 8, 1, 3, 1⟩, [1, 0, 1, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check13 : certs13.all valid = true := by decide

def certs14 : List Cert := [
  ⟨⟨4, 0, -1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 0, -1, 1, 1⟩, [1, 0, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨4, 0, -1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨4, 0, -1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨4, 0, -1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 0, -1, 3, 1⟩, [1, 0, 0, 1, 1, 0, 3, 1, 1, 3]⟩
]
theorem check14 : certs14.all valid = true := by decide

def certs15 : List Cert := [
  ⟨⟨4, 0, 1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 0, 1, 1, 1⟩, [1, 0, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨4, 0, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨4, 0, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨4, 0, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 0, 1, 3, 1⟩, [1, 0, 1, 1, 1, 0, 3, 1, 0, 3]⟩
]
theorem check15 : certs15.all valid = true := by decide

def certs16 : List Cert := [
  ⟨⟨4, 2, -1, 0, 0⟩, [1, 1, 1, 1, 1, 0, 0, 3, 3, 1, 1]⟩
]
theorem check16 : certs16.all valid = true := by decide

def certs17 : List Cert := [
  ⟨⟨4, 2, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 2, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 2, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 2, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 2, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 2, 1, 3, 1⟩, [1, 0, 1, 1, 1, 0, 3, 3, 3, 1, 0, 3]⟩
]
theorem check17 : certs17.all valid = true := by decide

def certs18 : List Cert := [
  ⟨⟨4, 4, -1, 0, 0⟩, [1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 1, 1]⟩
]
theorem check18 : certs18.all valid = true := by decide

def certs19 : List Cert := [
  ⟨⟨4, 4, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 4, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 4, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 4, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 4, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 4, 1, 3, 1⟩, [1, 0, 1, 1, 1, 0, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check19 : certs19.all valid = true := by decide

def certs20 : List Cert := [
  ⟨⟨4, 6, -1, 0, 0⟩, [1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check20 : certs20.all valid = true := by decide

def certs21 : List Cert := [
  ⟨⟨4, 6, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 6, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 6, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 6, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 6, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 6, 1, 3, 1⟩, [1, 0, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check21 : certs21.all valid = true := by decide

def certs22 : List Cert := [
  ⟨⟨4, 8, -1, 0, 0⟩, [1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check22 : certs22.all valid = true := by decide

def certs23 : List Cert := [
  ⟨⟨4, 8, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 8, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨4, 8, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 8, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨4, 8, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨4, 8, 1, 3, 1⟩, [1, 0, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check23 : certs23.all valid = true := by decide

def certs24 : List Cert := [
  ⟨⟨6, 0, -1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 0, -1, 1, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨6, 0, -1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨6, 0, -1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨6, 0, -1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 0, -1, 3, 1⟩, [1, 0, 0, 1, 1, 1, 1, 0, 3, 1, 1, 3]⟩
]
theorem check24 : certs24.all valid = true := by decide

def certs25 : List Cert := [
  ⟨⟨6, 0, 1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 0, 1, 1, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨6, 0, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨6, 0, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨6, 0, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 0, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩
]
theorem check25 : certs25.all valid = true := by decide

def certs26 : List Cert := [
  ⟨⟨6, 2, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 1, 1]⟩
]
theorem check26 : certs26.all valid = true := by decide

def certs27 : List Cert := [
  ⟨⟨6, 2, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 2, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 2, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 2, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 2, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 2, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 3, 3, 1, 0, 3]⟩
]
theorem check27 : certs27.all valid = true := by decide

def certs28 : List Cert := [
  ⟨⟨6, 4, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 1, 1]⟩
]
theorem check28 : certs28.all valid = true := by decide

def certs29 : List Cert := [
  ⟨⟨6, 4, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 4, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 4, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 4, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 4, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 4, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check29 : certs29.all valid = true := by decide

def certs30 : List Cert := [
  ⟨⟨6, 6, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check30 : certs30.all valid = true := by decide

def certs31 : List Cert := [
  ⟨⟨6, 6, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 6, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 6, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 6, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 6, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 6, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check31 : certs31.all valid = true := by decide

def certs32 : List Cert := [
  ⟨⟨6, 8, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check32 : certs32.all valid = true := by decide

def certs33 : List Cert := [
  ⟨⟨6, 8, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 8, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨6, 8, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 8, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨6, 8, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨6, 8, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check33 : certs33.all valid = true := by decide

def certs34 : List Cert := [
  ⟨⟨8, 0, -1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 0, -1, 1, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨8, 0, -1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨8, 0, -1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨8, 0, -1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 0, -1, 3, 1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 0, 3, 1, 1, 3]⟩
]
theorem check34 : certs34.all valid = true := by decide

def certs35 : List Cert := [
  ⟨⟨8, 0, 1, 1, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 0, 1, 1, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩,
  ⟨⟨8, 0, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨8, 0, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 0, 1]⟩,
  ⟨⟨8, 0, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 0, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 1, 0, 3]⟩
]
theorem check35 : certs35.all valid = true := by decide

def certs36 : List Cert := [
  ⟨⟨8, 2, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 1, 1]⟩
]
theorem check36 : certs36.all valid = true := by decide

def certs37 : List Cert := [
  ⟨⟨8, 2, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 2, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 2, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 2, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 2, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 2, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 3, 3, 1, 0, 3]⟩
]
theorem check37 : certs37.all valid = true := by decide

def certs38 : List Cert := [
  ⟨⟨8, 4, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 1, 1]⟩
]
theorem check38 : certs38.all valid = true := by decide

def certs39 : List Cert := [
  ⟨⟨8, 4, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 4, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 4, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 4, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 4, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 4, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check39 : certs39.all valid = true := by decide

def certs40 : List Cert := [
  ⟨⟨8, 6, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check40 : certs40.all valid = true := by decide

def certs41 : List Cert := [
  ⟨⟨8, 6, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 6, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 6, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 6, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 6, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 6, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check41 : certs41.all valid = true := by decide

def certs42 : List Cert := [
  ⟨⟨8, 8, -1, 0, 0⟩, [1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1]⟩
]
theorem check42 : certs42.all valid = true := by decide

def certs43 : List Cert := [
  ⟨⟨8, 8, 1, 1, -1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 8, 1, 1, 1⟩, [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 1]⟩,
  ⟨⟨8, 8, 1, 2, -1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 8, 1, 2, 1⟩, [0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]⟩,
  ⟨⟨8, 8, 1, 3, -1⟩, [1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 3]⟩,
  ⟨⟨8, 8, 1, 3, 1⟩, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 0, 3]⟩
]
theorem check43 : certs43.all valid = true := by decide

def certs : List Cert := certs0 ++ certs1 ++ certs2 ++ certs3 ++ certs4 ++ certs5 ++ certs6 ++ certs7 ++ certs8 ++ certs9 ++ certs10 ++ certs11 ++ certs12 ++ certs13 ++ certs14 ++ certs15 ++ certs16 ++ certs17 ++ certs18 ++ certs19 ++ certs20 ++ certs21 ++ certs22 ++ certs23 ++ certs24 ++ certs25 ++ certs26 ++ certs27 ++ certs28 ++ certs29 ++ certs30 ++ certs31 ++ certs32 ++ certs33 ++ certs34 ++ certs35 ++ certs36 ++ certs37 ++ certs38 ++ certs39 ++ certs40 ++ certs41 ++ certs42 ++ certs43
theorem all_valid : certs.all valid = true := by
  simp only [certs, List.all_append, check0, check1, check2, check3, check4, check5, check6, check7, check8, check9, check10, check11, check12, check13, check14, check15, check16, check17, check18, check19, check20, check21, check22, check23, check24, check25, check26, check27, check28, check29, check30, check31, check32, check33, check34, check35, check36, check37, check38, check39, check40, check41, check42, check43, Bool.and_self]

theorem complete_coverage : cases.all (covered certs) = true := by decide
set_option maxRecDepth 10000 in
theorem exact_count : certs.length = 164 := by decide
theorem exact_base_count : cases.length = 48 := by decide
#print axioms all_valid
#print axioms complete_coverage
#print axioms exact_count
#print axioms exact_base_count
end ExchangeTransition28
