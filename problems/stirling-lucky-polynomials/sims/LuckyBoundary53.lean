import Std

namespace LuckyBoundary53

def ins (v : Nat) : List Nat -> List Nat
  | [] => [v]
  | h :: t => if h <= v then v :: h :: t else h :: ins v t

def twice (v : Nat) (s : List Nat) : List Nat := ins v (ins v s)

def base (s : List Nat) (v : Nat) : Nat × List Nat :=
  match s with
  | [] => (1,[v])
  | h :: t => if h <= v then (1,v :: h :: t) else (0,twice v t)

def high (s : List Nat) (i : Nat) : Nat × List Nat :=
  match s, s[i]? with
  | _ :: t, some v => (0,twice v t)
  | _, _ => (0,s)

def triple (s : List Nat) (x y i : Nat) : Nat × List Nat :=
  let a := base s x
  let b := base a.2 y
  let c := high b.2 (i+2)
  (a.1+b.1+c.1,c.2)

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

theorem neutral_triple (s : List Nat) (x y i a : Nat)
    (hs : ∀ z ∈ s, z ≤ x) (hxy : x < y) (ha : a < x)
    (hi : s[i]? = some a) :
    triple s x y i = (2,x :: twice a s) ∧
    triple s y x i = (1,x :: twice a s) := by
  have hsy : ∀ z ∈ s, z ≤ y := fun z hz => by have := hs z hz; omega
  have hxb := base_above x s hs
  have hyb := base_above y s hsy
  have htt := twice_above x s hs
  have hxyb : base (x::s) y = (1,y::x::s) := by simp [base,Nat.le_of_lt hxy]
  have hyxb : base (y::s) x = (0,x::x::s) := by simp [base,Nat.not_le_of_lt hxy,htt]
  have hya : high (y::x::s) (i+2) = (0,x::twice a s) := by
    simp [high, hi, twice_below a x s ha]
  have hxa : high (x::x::s) (i+2) = (0,x::twice a s) := by
    simp [high, hi, twice_below a x s ha]
  constructor
  · simp [triple,hxb,hxyb,hya]
  · simp [triple,hyb,hyxb,hxa]

theorem ratio_bound (G l : Nat) (hl : l <= G) (h : 5*G <= 8*l) :
    5*(G-l) <= 3*(l+1) := by omega

#print axioms twice_below
#print axioms twice_above
#print axioms neutral_triple
#print axioms ratio_bound
end LuckyBoundary53
