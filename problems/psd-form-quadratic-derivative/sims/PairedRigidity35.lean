import Std

/-! Finite partition obstruction for the rank-sixteen paired sign frame.
The real gradient block, binary SOS and minimax proofs are in the manuscript. -/
namespace PairedRigidity35

def repeated (n : Nat) : Nat := if n >= 2 then n else 0
def within (n : Nat) : Nat := n * (n - 1)
def T (xs : List Nat) : Nat := (xs.map repeated).sum
def C (xs : List Nat) : Nat := (xs.map within).sum

def admissible (k : Nat) (xs : List Nat) : Prop :=
  xs.sum = 8 ∧ (xs.all fun n => n <= k) ∧
  4 * (T xs)^2 + k * C xs <= k * ((T xs)^2 + 3 * T xs)

theorem four_three : ∀ a b c d : Fin 4,
    ¬ admissible 3 [a.val,b.val,c.val,d.val] := by
  unfold admissible T C repeated within
  decide

theorem six_two : ∀ a b c d e f : Fin 3,
    ¬ admissible 2 [a.val,b.val,c.val,d.val,e.val,f.val] := by
  unfold admissible T C repeated within
  decide

theorem seven_one : ∀ a b c d e f g : Fin 2,
    ¬ admissible 1 [a.val,b.val,c.val,d.val,e.val,f.val,g.val] := by
  unfold admissible T C repeated within
  decide

def count (xs : List Nat) (n : Nat) : Nat := (xs.filter (fun x => x == n)).length

theorem five_three_boundary : ∀ a b c d e : Fin 4,
    admissible 3 [a.val,b.val,c.val,d.val,e.val] →
      count [a.val,b.val,c.val,d.val,e.val] 2 = 3 ∧
      count [a.val,b.val,c.val,d.val,e.val] 1 = 2 := by
  unfold admissible T C repeated within count
  decide

theorem group_atom_count (p : Nat) (h : p <= 8) : 2*p <= 16 := by omega

theorem trace_arithmetic (t c k : Nat) :
    4*t^2 <= k*(t^2+3*t-c) →
    c <= t^2+3*t → 4*t^2+k*c <= k*(t^2+3*t) := by
  intro h hc
  rw [Nat.mul_sub] at h
  have h3 : k*c <= k*(t^2+3*t) := Nat.mul_le_mul_left k hc
  omega

#print axioms four_three
#print axioms six_two
#print axioms seven_one
#print axioms five_three_boundary
#print axioms group_atom_count
#print axioms trace_arithmetic
end PairedRigidity35
