import Std
namespace PQDualResponse38

-- Directed rank-coordinate edge predicate (endpoints inclusive).
def edge (h e : Nat → Nat) (a b : Nat) : Prop :=
  a < b ∧ b ≤ e a ∧ h a < h b

-- Literal universal family; i runs from 1 to m.
inductive V where
  | H | X (i : Nat) | P | A (i : Nat) | W (i : Nat) | T (i : Nat) | B (i : Nat)
  deriving DecidableEq

def valid (m : Nat) : V → Prop
  | .H | .P => True
  | .X i | .A i | .W i | .T i | .B i => 1 ≤ i ∧ i ≤ m

def anchor (m : Nat) : V → Nat
  | .H => 0
  | .X i => 1 + (m-i)
  | .P => m+1
  | .A i => m+2+(m-i)
  | .W i => 2*m+2+2*(i-1)
  | .T i => 2*m+3+2*(i-1)
  | .B i => 4*m+2+(i-1)

def height (m : Nat) : V → Nat
  | .H => 0
  | .X i => 4*i
  | .P => 8*m+10
  | .A i => 4*m+4*i+4
  | .W i => 4*i+1
  | .T i => 4*i+2
  | .B i => 4*m+4*i+5

def endpoint (m : Nat) : V → Nat
  | .H => anchor m (.X 1)
  | .X i => anchor m (.W i)
  | .A i => anchor m (.B i)
  | .W i => anchor m (.T i)
  | v => anchor m v

def literalEdge (m : Nat) (u v : V) : Prop :=
  anchor m u < anchor m v ∧ anchor m v ≤ endpoint m u ∧ height m u < height m v

def wanted : V → V → Prop
  | .H, .X _ => True
  | .X _, .P => True
  | .X _, .A _ => True
  | .X i, .W j => i = j
  | .W i, .T j => i = j
  | .A i, .B j => i = j
  | _, _ => False

theorem family_edges (m : Nat) (hm : 1 ≤ m) (u v : V)
    (hu : valid m u) (hv : valid m v) :
    literalEdge m u v ↔ wanted u v := by
  cases u <;> cases v <;>
    simp [valid, literalEdge, wanted, anchor, height, endpoint] at * <;> omega

theorem anchor_injective (m : Nat) (u v : V)
    (hu : valid m u) (hv : valid m v) (eq : anchor m u = anchor m v) : u = v := by
  cases u <;> cases v <;> simp [valid, anchor] at * <;> omega

theorem height_injective (m : Nat) (u v : V)
    (hu : valid m u) (hv : valid m v) (eq : height m u = height m v) : u = v := by
  cases u <;> cases v <;> simp [valid, height] at * <;> omega

theorem end_bounds (m : Nat) (hm : 1 ≤ m) (v : V) (hv : valid m v) :
    anchor m v ≤ endpoint m v ∧ endpoint m v < 5*m+2 := by
  cases v <;> simp [valid, anchor, endpoint] at * <;> omega

theorem pivot_maximum (m : Nat) (v : V) (hv : valid m v) (hn : v ≠ .P) :
    height m v < height m .P := by
  cases v <;> simp [valid, height] at * <;> omega

-- A private later neighbor forces a strict defect pair in every realization.
theorem private_witness (h e : Nat → Nat) (a b z : Nat)
    (hab : a < b) (hbz : b < z) (hd : h a ≠ h b)
    (ha : edge h e a z) (hnab : ¬ edge h e a b) (hnbz : ¬ edge h e b z) :
    h b < h a ∧ e b < z ∧ e b < e a := by
  unfold edge at *
  omega

-- Palette-specific X-W-T and A-B paths force a proper overlap.
theorem forced_overlap (hX eX hA eA : Nat → Nat) (x a w t b : Nat)
    (hxa : x < a) (haw : a < w) (hwt : w < t) (htb : t < b)
    (hxw : edge hX eX x w) (hwtE : edge hX eX w t)
    (hnxt : ¬ edge hX eX x t) (hab : edge hA eA a b) :
    x < a ∧ a ≤ eX x ∧ eX x < eA a := by
  unfold edge at *
  omega

-- Highest-stem split: lower selected left copies cannot reach the pivot.
theorem highest_split (h e : Nat → Nat) (a v b : Nat)
    (hav : a < v) (hvb : v < b) (hha : h a < h v) (hhb : h b < h v)
    (hn : ¬ edge h e a v) :
    e a < v ∧ ¬ edge h e a b ∧ ¬ edge h e v b := by
  unfold edge at *
  omega

-- Pair compatibility of the prefix for S and complement suffix for T.
def compatible {n : Nat} (s t : Fin n → Bool) : Prop :=
  ∀ i, s i = true → t i = true

-- If two accepting words splice at the same state, both crossed words accept.
-- The resulting state assignment is injective on all 2^n Boolean words.
theorem fooling_state_injective {n : Nat} {State : Type}
    (state : (Fin n → Bool) → State)
    (cross : ∀ s t, state s = state t → compatible s t) :
    Function.Injective state := by
  intro s t H
  funext i
  have H1 := cross s t H i
  have H2 := cross t s H.symm i
  cases hs : s i <;> cases ht : t i <;> simp_all

def pathWeight : List Nat → Nat
  | [] => 1
  | x :: xs => x * pathWeight xs

theorem weight_append (xs ys : List Nat) :
    pathWeight (xs ++ ys) = pathWeight xs * pathWeight ys := by
  induction xs with
  | nil => simp [pathWeight]
  | cons x xs ih => simp [pathWeight, ih, Nat.mul_assoc]

theorem weight_reverse (xs : List Nat) :
    pathWeight xs.reverse = pathWeight xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [List.reverse_cons, weight_append, pathWeight, ih, Nat.mul_comm]

#print axioms family_edges
#print axioms anchor_injective
#print axioms height_injective
#print axioms end_bounds
#print axioms pivot_maximum
#print axioms private_witness
#print axioms forced_overlap
#print axioms highest_split
#print axioms fooling_state_injective
#print axioms weight_append
#print axioms weight_reverse
end PQDualResponse38
