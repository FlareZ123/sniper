import Std

namespace SunReview121

-- Use the literal residue types, not precomputed residue labels.
-- Fin p addition/multiplication are the modular operations on Z/pZ.
def admissible {p : Nat} (A : Fin p → Prop) (a : Fin 3 → Fin p) : Prop :=
  (∀ i, A (a i)) ∧ (∀ i j, a i = a j → i = j)

def weighted {p : Nat} [NeZero p] (w a : Fin 3 → Fin p) : Fin p :=
  w 0 * a 0 + w 1 * a 1 + w 2 * a 2

def attainable {p : Nat} [NeZero p] (A : Fin p → Prop) (w : Fin 3 → Fin p) (s : Fin p) : Prop :=
  ∃ a : Fin 3 → Fin p, admissible A a ∧ weighted w a = s

def triple {α : Type} (x y z : α) : Fin 3 → α := fun i => if i = 0 then x else if i = 1 then y else z

theorem triple_eta {α : Type} (a : Fin 3 → α) : triple (a 0) (a 1) (a 2) = a := by
  funext i
  have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases h with h | h | h <;> subst i <;> rfl

theorem admissible_triple {p : Nat} (A : Fin p → Prop) (x y z : Fin p) :
    admissible A (triple x y z) ↔ A x ∧ A y ∧ A z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  constructor
  · intro ⟨hA, hi⟩
    refine ⟨hA 0, hA 1, hA 2, ?_, ?_, ?_⟩
    · intro h; have hh : (0 : Fin 3) = 1 := hi 0 1 h; omega
    · intro h; have hh : (0 : Fin 3) = 2 := hi 0 2 h; omega
    · intro h; have hh : (1 : Fin 3) = 2 := hi 1 2 h; omega
  · intro ⟨hx,hy,hz,hxy,hxz,hyz⟩
    constructor
    · intro i
      have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
      rcases h with h | h | h <;> subst i <;> assumption
    · intro i j h
      have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
      have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      rcases hi with hi | hi | hi <;> rcases hj with hj | hj | hj <;> subst i <;> subst j <;> simp [triple] at h ⊢ <;> grind

def tripleAttainable {p : Nat} [NeZero p] (A : Fin p → Prop) (w : Fin 3 → Fin p) (s : Fin p) : Prop :=
  ∃ x y z : Fin p, A x ∧ A y ∧ A z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧
    w 0 * x + w 1 * y + w 2 * z = s

theorem literal_iff {p : Nat} [NeZero p] (A : Fin p → Prop) (w : Fin 3 → Fin p) (s : Fin p) :
    attainable A w s ↔ tripleAttainable A w s := by
  constructor
  · intro ⟨a, ha, hs⟩
    have h := (admissible_triple A (a 0) (a 1) (a 2)).mp (by rwa [triple_eta])
    exact ⟨a 0, a 1, a 2, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2, hs⟩
  · intro ⟨x,y,z,hx,hy,hz,hxy,hxz,hyz,hs⟩
    exact ⟨triple x y z, (admissible_triple A x y z).mpr ⟨hx,hy,hz,hxy,hxz,hyz⟩, hs⟩

-- Concrete literal image as a filtered list of all residues, counted once each.
def A11 (x : Fin 11) : Prop := x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 5
def A7 (x : Fin 7) : Prop := x.val < 4
instance (x : Fin 11) : Decidable (A11 x) := by unfold A11; infer_instance
instance (x : Fin 7) : Decidable (A7 x) := by unfold A7; infer_instance

def w11 : Fin 3 → Fin 11 := triple 1 2 3
def w7 : Fin 3 → Fin 7 := triple 1 1 2

instance (s : Fin 11) : Decidable (tripleAttainable A11 w11 s) := by unfold tripleAttainable; infer_instance
instance (s : Fin 7) : Decidable (tripleAttainable A7 w7 s) := by unfold tripleAttainable; infer_instance

def image11 : List (Fin 11) := (List.finRange 11).filter (fun s => decide (tripleAttainable A11 w11 s))
def image7 : List (Fin 7) := (List.finRange 7).filter (fun s => decide (tripleAttainable A7 w7 s))

theorem image11_exact : image11 = [0,1,2,4,5,6,7,8,9] := by decide
theorem image7_exact : image7 = [0,1,2,3,4,5] := by decide

theorem image11_literal (s : Fin 11) : s ∈ image11 ↔ attainable A11 w11 s := by
  rw [literal_iff]
  simp [image11]
theorem image7_literal (s : Fin 7) : s ∈ image7 ↔ attainable A7 w7 s := by
  rw [literal_iff]
  simp [image7]

def bound1 (p n m : Nat) : Nat := min p ((m-n)*(n*(n+1)/2)+n*(n^2-1)/6+1)
def bound2 (p n m sumWeights symTerm : Nat) : Nat := min p ((m-n)*sumWeights+symTerm+1)

theorem original_counterexample1 :
    3+1 < 11 ∧ 3+(if 3=3 then 1 else 0) ≤ ((List.finRange 11).filter (fun x => decide (A11 x))).length ∧
    image11.Nodup ∧ image11.length < bound1 11 3 4 := by decide

theorem original_counterexample2 :
    3+1 < 7 ∧ 3+(if 3=3 then 1 else 0) ≤ ((List.finRange 7).filter (fun x => decide (A7 x))).length ∧
    Nat.gcd (Nat.gcd 1 1) 2 = 1 ∧ image7.Nodup ∧ image7.length < bound2 7 3 4 (1+1+2) ((3+1-2)*(2-1)) := by decide

#print axioms triple_eta
#print axioms admissible_triple
#print axioms literal_iff
#print axioms image11_exact
#print axioms image7_exact
#print axioms image11_literal
#print axioms image7_literal
#print axioms original_counterexample1
#print axioms original_counterexample2
end SunReview121
