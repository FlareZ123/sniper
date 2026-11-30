import Std

structure Profile where
  p : Nat
  d : List Int
  deriving DecidableEq, Repr

def basis (n : Nat) : List Int := [2, 3, 4, 5, 6].map (fun i => if i = n then 1 else 0)
def sub (a b : List Int) : List Int := List.zipWith (· - ·) a b
def add (a b : List Int) : List Int := List.zipWith (· + ·) a b

def join (a b : Profile) : List Profile :=
  (if a.p + 1 ≤ 6 ∧ b.p + 1 ≤ 6 then
    [⟨a.p + 1, sub (sub a.d b.d) (basis (b.p + 1))⟩,
     ⟨b.p + 1, sub (sub b.d a.d) (basis (a.p + 1))⟩] else []) ++
  (if a.p + b.p + 1 ≤ 6 then
    [⟨1, sub ((add a.d b.d).map Int.neg) (basis (a.p + b.p + 1))⟩] else [])

inductive Kind where | leaf | cherry | even | odd
  deriving DecidableEq, Repr
def profiles : Kind → List Profile
  | .leaf => [⟨1,[0,0,1,-1,0]⟩,⟨2,[0,1,0,-1,0]⟩,⟨3,[1,0,0,-1,0]⟩,⟨5,[-1,-1,0,0,0]⟩]
  | .cherry => [⟨1,[-1,0,-1,1,0]⟩,⟨2,[-1,0,0,0,0]⟩,⟨2,[1,1,1,-1,-1]⟩,⟨3,[0,-1,0,0,0]⟩]
  | .even => [⟨1,[0,0,1,-1,0]⟩,⟨2,[0,1,0,-1,0]⟩,⟨3,[1,0,0,-1,0]⟩,⟨4,[-1,-1,-1,1,0]⟩,⟨4,[1,1,-1,-1,0]⟩]
  | .odd => [⟨1,[-1,0,-1,1,0]⟩,⟨1,[1,1,0,0,-1]⟩,⟨2,[-1,0,0,0,0]⟩,⟨3,[0,-1,0,0,0]⟩,⟨4,[0,-1,1,-1,0]⟩]

def kinds : List Kind := [.leaf, .cherry, .even, .odd]
def isEven : Kind → Bool | .leaf | .even => true | _ => false
def parent (a b : Kind) : Kind :=
  if a = .leaf ∧ b = .leaf then .cherry
  else if isEven a = isEven b then .odd else .even
def joins (a b : Kind) : List Profile :=
  (profiles a).flatMap fun x => (profiles b).flatMap fun y => join x y

theorem closure (a b : Kind) : (profiles (parent a b)).all (fun s => (joins a b).contains s) = true := by
  cases a <;> cases b <;> decide

inductive Tree where | leaf | fork (left right : Tree)
def kind : Tree → Kind | .leaf => .leaf | .fork a b => parent (kind a) (kind b)
def size : Tree → Nat | .leaf => 0 | .fork a b => 1 + size a + size b

-- Abstract realizability: graph interpretation is the gluing lemma in the manuscript.
inductive Realizes : Tree → Profile → Prop where
  | leaf {s} : s ∈ profiles .leaf → Realizes .leaf s
  | fork {a b x y s} : Realizes a x → Realizes b y → s ∈ join x y → Realizes (.fork a b) s

theorem allProfiles (t : Tree) (s : Profile) (hs : s ∈ profiles (kind t)) : Realizes t s := by
  induction t generalizing s with
  | leaf => exact .leaf hs
  | fork a b ia ib =>
    change s ∈ profiles (parent (kind a) (kind b)) at hs
    have h := List.all_eq_true.mp (closure (kind a) (kind b)) s hs
    have hm : s ∈ joins (kind a) (kind b) := List.contains_iff_mem.mp h
    rcases List.mem_flatMap.mp hm with ⟨x, hx, hm⟩
    rcases List.mem_flatMap.mp hm with ⟨y, hy, hj⟩
    exact .fork (ia x hx) (ib y hy) hj

theorem parentParity (a b : Kind) : isEven (parent a b) = !(isEven a == isEven b) := by
  cases a <;> cases b <;> decide

theorem kindParity (t : Tree) : isEven (kind t) = (size t % 2 == 0) := by
  induction t with
  | leaf => rfl
  | fork a b ia ib =>
    simp only [kind, size, parentParity, ia, ib]
    have ha : size a % 2 < 2 := Nat.mod_lt _ (by decide)
    have hb : size b % 2 < 2 := Nat.mod_lt _ (by decide)
    have ha' : size a % 2 = 0 ∨ size a % 2 = 1 := by omega
    have hb' : size b % 2 = 0 ∨ size b % 2 = 1 := by omega
    rcases ha' with h|h <;> rcases hb' with j|j <;>
      simp [h,j,Nat.add_mod]

def neutral : Profile := ⟨2,[-1,0,0,0,0]⟩
theorem oddNeutral (t : Tree) (h : size t % 2 = 1) : Realizes t neutral := by
  apply allProfiles
  have hk := kindParity t
  rw [h] at hk
  cases he : kind t <;> rw [he] at hk <;> simp [isEven] at hk
  all_goals decide

#print axioms allProfiles
#print axioms oddNeutral
