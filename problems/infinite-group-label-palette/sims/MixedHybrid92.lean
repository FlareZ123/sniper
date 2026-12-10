import Std

namespace MixedHybrid92

/-- A profile has bulk b and its two cyclic nonbulk counts x,y. -/
structure P where
  b : Nat
  x : Nat
  y : Nat
  deriving DecidableEq, Repr

def colors : List Nat := [0,1,2]
def two : List Nat := [0,1]
def nums : List Nat := [0,1,2]
def profiles : List P := colors.flatMap fun b => nums.flatMap fun x => nums.map fun y => ⟨b,x,y⟩
def types : List P := colors.flatMap fun b => two.flatMap fun x => two.map fun y => ⟨b,x,y⟩
def typ (p : P) : P := ⟨p.b,p.x%2,p.y%2⟩
def c1 (p : P) : Nat := (p.b+1)%3
def c2 (p : P) : Nat := (p.b+2)%3
def count (p : P) (c : Nat) : Nat := if c == c1 p then p.x else if c == c2 p then p.y else 0
def isEven (p : P) : Bool := p.x%2 == 0 && p.y%2 == 0
/-- Universal compatible support-pair relation. -/
def rel (p q : P) : Bool :=
  if p.b == q.b then isEven p == isEven q else
    isEven p || isEven q || (count p q.b % 2 == 1 && count q p.b % 2 == 1)
def opp (a b : Nat) : Bool := a%2 != b%2
def unit (a b : Nat) : Bool := a == b+1 || b == a+1
def num (cs : List Nat) (c : Nat) : Nat := (cs.filter (· == c)).length
/-- The nonbulk comparison using parity. For counts <=2 it is an actual unit. -/
def safe (p : P) (cs : List Nat) : Bool := opp p.x (num cs (c1 p)) || opp p.y (num cs (c2 p))
def direct (p q : P) : Bool := colors.any fun c => c != p.b && c != q.b && opp (count p c) (count q c)
def pairs : List (Nat × Nat) := nums.flatMap fun x => nums.map fun y => (x,y)
/-- Nonbulk counts of a list of ports; all other ports are bulk. -/
def loads (p : P) (n : Nat) (good : Nat → Bool) (large : Bool) : List (Nat × Nat) :=
  pairs.filter fun (a,b) => a+b <= n && a <= p.x && b <= p.y &&
    (a == 0 || good (c1 p)) && (b == 0 || good (c2 p)) &&
    ((!large && a+b == n) || good p.b)
/-- Earlier hub uses its own bulk on every new incidence. A child port e on the eligible
piece must differ. Distinct ports suffice for both eligible kinds by the local list lemma. -/
def opts (p k : P) (d l : Nat) : List (Nat × Nat) :=
  if d == 1 && !direct p k then [] else
  let good := fun c => safe p [p.b,c] && safe k [p.b,c]
  (loads k l good (l == 3)).flatMap fun (a,b) =>
    (colors.filter (· != p.b)).filterMap fun e =>
      let x := a + (if e == c1 k then 1 else 0) + (if p.b == c1 k then d else 0)
      let y := b + (if e == c2 k then 1 else 0) + (if p.b == c2 k then d else 0)
      if x <= k.x && y <= k.y then some (x,y) else none

def leaves (k : P) (r : Nat) : List (Nat × Nat) := loads k r (fun c => safe k [c]) false

def extension (p q : P) (d l f m r : Nat) : Bool :=
  profiles.any fun k => rel p k && rel q k &&
    (opts p k d l).any (fun (a,b) => (opts q k f m).any fun (c,e) =>
      (leaves k r).any fun (u,v) => a+c+u == k.x && b+e+v == k.y)

def checkPair (p q : P) : Bool :=
  !rel p q || two.all fun d => ([0,1,2,3] : List Nat).all fun l => two.all fun f =>
    ([0,1,2,3] : List Nat).all fun m => nums.all fun r => extension p q d l f m r

def checkAll : Bool := types.all fun p => types.all fun q => checkPair p q

set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem row0 : types.all (fun q => checkPair ⟨0,0,0⟩ q) = true := by decide
theorem row1 : types.all (fun q => checkPair ⟨0,0,1⟩ q) = true := by decide
theorem row2 : types.all (fun q => checkPair ⟨0,1,0⟩ q) = true := by decide
theorem row3 : types.all (fun q => checkPair ⟨0,1,1⟩ q) = true := by decide
theorem row4 : types.all (fun q => checkPair ⟨1,0,0⟩ q) = true := by decide
theorem row5 : types.all (fun q => checkPair ⟨1,0,1⟩ q) = true := by decide
theorem row6 : types.all (fun q => checkPair ⟨1,1,0⟩ q) = true := by decide
theorem row7 : types.all (fun q => checkPair ⟨1,1,1⟩ q) = true := by decide
theorem row8 : types.all (fun q => checkPair ⟨2,0,0⟩ q) = true := by decide
theorem row9 : types.all (fun q => checkPair ⟨2,0,1⟩ q) = true := by decide
theorem row10 : types.all (fun q => checkPair ⟨2,1,0⟩ q) = true := by decide
theorem row11 : types.all (fun q => checkPair ⟨2,1,1⟩ q) = true := by decide

theorem closure_kernel : checkAll = true := by
  change (types.all (fun q => checkPair ⟨0,0,0⟩ q) && (types.all (fun q => checkPair ⟨0,0,1⟩ q) && (types.all (fun q => checkPair ⟨0,1,0⟩ q) && (types.all (fun q => checkPair ⟨0,1,1⟩ q) && (types.all (fun q => checkPair ⟨1,0,0⟩ q) && (types.all (fun q => checkPair ⟨1,0,1⟩ q) && (types.all (fun q => checkPair ⟨1,1,0⟩ q) && (types.all (fun q => checkPair ⟨1,1,1⟩ q) && (types.all (fun q => checkPair ⟨2,0,0⟩ q) && (types.all (fun q => checkPair ⟨2,0,1⟩ q) && (types.all (fun q => checkPair ⟨2,1,0⟩ q) && (types.all (fun q => checkPair ⟨2,1,1⟩ q) && true)))))))))))) = true
  rw [row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11]
  rfl


/-- Kernel checks of the local list obligations. -/
def inner (p : P) (a : Nat) : List Nat := colors.filter fun z => safe p [a,z]
def dlist (p : P) (a e : Nat) : List Nat := colors.filter fun z => safe p [a,e,z]

theorem inward_two : profiles.all (fun p => colors.all fun a => (inner p a).length >= 2) = true := by decide

theorem decorated_two : profiles.all (fun p => colors.all fun a => colors.all fun e =>
  a == e || (dlist p a e).length >= 2) = true := by decide

theorem parity_unit : nums.all (fun a => nums.all fun b => !opp a b || unit a b) = true := by decide

theorem type_invariance : profiles.all (fun p => profiles.all fun q =>
  rel p q == rel (typ p) (typ q) && direct p q == direct (typ p) (typ q)) = true := by decide

#print axioms closure_kernel
#print axioms inward_two
#print axioms decorated_two
#print axioms parity_unit
#print axioms type_invariance
end MixedHybrid92
