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

inductive Kind where | l | q | a | c | d | e | o
  deriving DecidableEq, Repr

def profiles : Kind → List Profile
  | .l => [⟨1,[0,0,1,-1,0]⟩,⟨2,[0,1,0,-1,0]⟩,⟨3,[1,0,0,-1,0]⟩,⟨5,[-1,-1,0,0,0]⟩]
  | .q => [⟨1,[0,-1,-1,0,1]⟩,⟨2,[-1,0,0,0,0]⟩,⟨2,[0,-1,-1,1,0]⟩,⟨3,[-1,0,1,-1,0]⟩]
  | .a => [⟨1,[-1,0,-1,1,0]⟩,⟨2,[-1,0,0,0,0]⟩,⟨2,[1,1,1,-1,-1]⟩,⟨3,[0,-1,0,0,0]⟩]
  | .c => [⟨1,[0,0,1,-1,0]⟩,⟨2,[1,0,-1,0,0]⟩,⟨3,[-2,0,-1,1,0]⟩]
  | .d => [⟨1,[2,0,0,-1,0]⟩,⟨2,[-1,0,0,0,0]⟩,⟨2,[1,-2,-1,0,1]⟩,⟨3,[0,0,-2,1,0]⟩]
  | .e => [⟨1,[0,0,1,-1,0]⟩,⟨1,[1,0,-2,1,0]⟩,⟨2,[0,0,2,-2,0]⟩,⟨3,[-2,0,-1,1,0]⟩]
  | .o => [⟨1,[-1,0,-1,1,0]⟩,⟨1,[2,0,0,-1,0]⟩,⟨2,[-1,0,0,0,0]⟩]

def residue : Kind → Nat | .l | .c | .e => 1 | _ => 3

def parent : Kind → Kind → Kind
  | .l, .l => .a
  | .l, .q | .q, .l => .c
  | .q, .q => .d
  | x, y => if (1 + residue x + residue y) % 4 = 1 then .e else .o

def joins (a b : Kind) : List Profile :=
  (profiles a).flatMap fun x => (profiles b).flatMap fun y => join x y

theorem closure (a b : Kind) : (profiles (parent a b)).all (fun s => (joins a b).contains s) = true := by
  cases a <;> cases b <;> decide

inductive Tree where | l | q | fork (left right : Tree)
def kind : Tree → Kind | .l => .l | .q => .q | .fork a b => parent (kind a) (kind b)
def order : Tree → Nat | .l => 5 | .q => 7 | .fork a b => 1 + order a + order b

inductive Realizes : Tree → Profile → Prop where
  | l {s} : s ∈ profiles .l → Realizes .l s
  | q {s} : s ∈ profiles .q → Realizes .q s
  | fork {a b x y s} : Realizes a x → Realizes b y → s ∈ join x y → Realizes (.fork a b) s

theorem allProfiles (t : Tree) (s : Profile) (hs : s ∈ profiles (kind t)) : Realizes t s := by
  induction t generalizing s with
  | l => exact .l hs
  | q => exact .q hs
  | fork a b ia ib =>
    change s ∈ profiles (parent (kind a) (kind b)) at hs
    have h := List.all_eq_true.mp (closure (kind a) (kind b)) s hs
    have hm : s ∈ joins (kind a) (kind b) := List.contains_iff_mem.mp h
    rcases List.mem_flatMap.mp hm with ⟨x, hx, hm⟩
    rcases List.mem_flatMap.mp hm with ⟨y, hy, hj⟩
    exact .fork (ia x hx) (ib y hy) hj

theorem parentResidue (a b : Kind) : residue (parent a b) = (1 + residue a + residue b) % 4 := by
  cases a <;> cases b <;> decide

theorem kindResidue (t : Tree) : residue (kind t) = order t % 4 := by
  induction t with
  | l => rfl
  | q => rfl
  | fork a b ia ib =>
    simp only [kind, order, parentResidue, ia, ib]
    omega

def neutral : Profile := ⟨2,[-1,0,0,0,0]⟩
theorem residueThreeNeutral (t : Tree) (h : order t % 4 = 3) : Realizes t neutral := by
  apply allProfiles
  have hk := kindResidue t
  rw [h] at hk
  cases he : kind t <;> rw [he] at hk <;> simp [residue] at hk
  all_goals decide

#print axioms allProfiles
#print axioms residueThreeNeutral
