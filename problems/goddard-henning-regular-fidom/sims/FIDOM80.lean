import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace FIDOM80

-- A ranking is a strict priority order; adjacency is a symmetric relation.
def LocalMin {V : Type} (adj : V → V → Prop) (r : V → Nat) (x : V) : Prop :=
  ∀ y, adj x y → r x < r y

def Independent {V : Type} (adj : V → V → Prop) (M : V → Prop) : Prop :=
  ∀ x y, M x → M y → ¬ adj x y

def EarliestNeighbor {V : Type} (adj : V → V → Prop) (r : V → Nat) (v x : V) : Prop :=
  adj v x ∧ (∀ z, adj v z → z ≠ x → r x < r z) ∧ LocalMin adj r x

theorem minimaIndependent {V : Type} {adj : V → V → Prop} (symm : ∀ x y, adj x y → adj y x)
    (r : V → Nat) : Independent adj (LocalMin adj r) := by
  intro x y hx hy he
  have h1 := hx y he
  have h2 := hy x (symm x y he)
  omega

theorem eventDisjoint {V : Type} {adj : V → V → Prop} {r : V → Nat} {v x y : V}
    (hne : x ≠ y) (hx : EarliestNeighbor adj r v x) (hy : EarliestNeighbor adj r v y) : False := by
  have h1 := hx.2.1 y hy.1 (Ne.symm hne)
  have h2 := hy.2.1 x hx.1 hne
  omega

theorem eventExcludes {V : Type} {adj : V → V → Prop} {r : V → Nat} {M : V → Prop}
    (ind : Independent adj M) (extend : ∀ x, LocalMin adj r x → M x)
    {v x : V} (hx : EarliestNeighbor adj r v x) : ¬ M v := by
  intro hv
  exact ind v x hv (extend x hx.2.2) hx.1

-- Extra strict event: earliest neighbor x is blocked by b; another neighbor y is a local minimum.
theorem blockedFirstExcludes {V : Type} {adj : V → V → Prop} {r : V → Nat} {M : V → Prop}
    (ind : Independent adj M) (extend : ∀ x, LocalMin adj r x → M x)
    {v x y b : V} (hxy : adj v x) (hy : adj v y)
    (first : ∀ z, adj v z → z ≠ x → r x < r z)
    (block : adj x b) (early : r b < r x) (minY : LocalMin adj r y) :
    (¬ M v) ∧ (∀ z, ¬ EarliestNeighbor adj r v z) := by
  constructor
  · intro hv
    exact ind v y hv (extend y minY) hy
  · intro z hz
    by_cases h : z = x
    · subst z
      have h1 := hz.2.2 b block
      omega
    · have h1 := first z hz.1 h
      have h2 := hz.2.1 x hxy (Ne.symm h)
      omega

-- Greedy local recursion. All incoming messages are indexed by earlier neighbors.
-- Branching vertices accept iff neither child is already accepted.
def accept (a b : Bool) : Bool := !a && !b
def accept3 (a b c : Bool) : Bool := !a && !b && !c

theorem anti2 (a a' b b' : Bool) (ha : a = true → a' = true) (hb : b = true → b' = true) :
    accept a' b' = true → accept a b = true := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> simp_all [accept]

theorem anti3 (a a' b b' c c' : Bool) (ha : a = true → a' = true) (hb : b = true → b' = true)
    (hc : c = true → c' = true) : accept3 a' b' c' = true → accept3 a b c = true := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> cases c <;> cases c' <;> simp_all [accept3]

abbrev P := List Rat
-- Polynomial arithmetic in increasing powers of t.
def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q
def scale (a : Rat) (p : P) : P := p.map (a * ·)
def mul : P → P → P
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def integrate (p : P) : P := 0 :: (p.zipIdx.map fun (a,i) => a / ((i+1 : Nat) : Rat))
def integral01 (p : P) : Rat := (integrate p).foldl (· + ·) 0
def step (q : P) : P := add [1] (scale (-1) (integrate (mul q q)))
def q0 : P := [1,-1]
def q1 : P := step q0
def q2 : P := step q1
def q3 : P := step q2
def density4 : Rat := integral01 (mul q3 (mul q3 q3))
theorem q1exact : q1 = [1,-1,1,-1/3] := by decide +kernel
theorem density4exact : density4 = 158324879705924188457477/417798627112029998016000 := by decide +kernel
theorem density4bound : density4 < 2/5 := by decide +kernel
theorem density4reciprocal : 1/density4 > 13/5 := by decide +kernel
#print axioms minimaIndependent
#print axioms eventDisjoint
#print axioms eventExcludes
#print axioms blockedFirstExcludes
#print axioms anti2
#print axioms anti3
#print axioms q1exact
#print axioms density4exact
#print axioms density4bound
#print axioms density4reciprocal
end FIDOM80
