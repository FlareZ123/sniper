import Std

namespace LuckyNeutral137

/-- Insert in nonincreasing order. -/
def ins (v : Nat) : List Nat → List Nat
  | [] => [v]
  | h :: t => if h ≤ v then v :: h :: t else h :: ins v t

def twice (v : Nat) (s : List Nat) : List Nat := ins v (ins v s)

/-- A base choice at or above the maximum is lucky; otherwise remove
    the old maximum and insert two copies of the chosen value. -/
def base (s : List Nat) (v : Nat) : Nat × List Nat :=
  match s with
  | [] => (1,[v])
  | h :: t => if h ≤ v then (1, v :: h :: t) else (0, twice v t)

def run (s : List Nat) : List Nat → Nat × List Nat
  | [] => (0,s)
  | v :: vs =>
    let r := base s v
    let z := run r.2 vs
    (r.1 + z.1, z.2)

theorem twice_below (v h : Nat) (s : List Nat) (hvh : v < h) :
    twice v (h :: s) = h :: twice v s := by
  simp [twice, ins, Nat.not_le_of_lt hvh]

theorem twice_above (v : Nat) (s : List Nat) (h : ∀ x ∈ s, x ≤ v) :
    twice v s = v :: v :: s := by
  cases s with
  | nil => simp [twice, ins]
  | cons a t =>
    have ha := h a (by simp)
    simp [twice, ins, ha]

theorem base_above (v : Nat) (s : List Nat) (h : ∀ x ∈ s, x ≤ v) :
    base s v = (1, v :: s) := by
  cases s with
  | nil => rfl
  | cons a t =>
    have ha := h a (by simp)
    simp [base,ha]

/-- The neutral four-block: changing the order of the first two base
    choices changes luck by exactly one and leaves the complete state equal. -/
theorem neutral_block (s : List Nat) (x y a b : Nat)
    (hs : ∀ z ∈ s, z ≤ x) (hxy : x < y) (ha : a < x) (hb : b < x) :
    run s [x,y,a,b] = (2, twice b (twice a s)) ∧
    run s [y,x,a,b] = (1, twice b (twice a s)) := by
  have hsy : ∀ z ∈ s, z ≤ y := fun z hz => by have := hs z hz; omega
  have hxb := base_above x s hs
  have hyb := base_above y s hsy
  have htt := twice_above x s hs
  have hxyb : base (x::s) y = (1,y::x::s) := by simp [base,Nat.le_of_lt hxy]
  have hyxb : base (y::s) x = (0,x::x::s) := by simp [base,Nat.not_le_of_lt hxy,htt]
  have hya : base (y::x::s) a = (0,x::twice a s) := by
    have hay : a < y := by omega
    simp [base,Nat.not_le_of_lt hay,twice_below a x s ha]
  have hxa : base (x::x::s) a = (0,x::twice a s) := by
    simp [base,Nat.not_le_of_lt ha,twice_below a x s ha]
  have hxb' : base (x::twice a s) b = (0,twice b (twice a s)) := by
    simp [base,Nat.not_le_of_lt hb]
  constructor
  · simp only [run,hxb,hxyb,hya,hxb',Nat.reduceAdd]
  · simp only [run,hyb,hyxb,hxa,hxb',Nat.reduceAdd]

#print axioms twice_below
#print axioms twice_above
#print axioms neutral_block

end LuckyNeutral137
