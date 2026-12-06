import Std
namespace ModularDualPolar74

inductive Step where
  | raise | lower
  deriving DecidableEq, Repr
open Step

-- A surviving word cannot contain lower immediately followed by raise.
def normal : List Step → Prop
  | [] => True
  | raise :: xs => normal xs
  | lower :: xs => xs = List.replicate xs.length lower

theorem normal_factor (xs : List Step) (h : normal xs) :
    ∃ a b : Nat, xs = List.replicate a raise ++ List.replicate b lower := by
  induction xs with
  | nil => exact ⟨0,0,rfl⟩
  | cons x xs ih =>
    cases x with
    | raise =>
      obtain ⟨a,b,he⟩ := ih h
      exact ⟨a+1,b,by simp [List.replicate_succ,he]⟩
    | lower =>
      exact ⟨0,xs.length+1,by simpa [normal,List.replicate_succ] using congrArg (List.cons lower) h⟩

-- Local no-LR condition expressed recursively; after a lower, the next
-- letter, if any, must be lower. It implies the normal form above.
def noBad : List Step → Prop
  | [] => True
  | [_] => True
  | lower :: raise :: _ => False
  | a :: b :: xs => noBad (b :: xs)

theorem noBad_lower (xs : List Step) (h : noBad (lower :: xs)) :
    xs = List.replicate xs.length lower := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases a with
    | raise => exact False.elim h
    | lower =>
      have hr : noBad (lower :: xs) := h
      have he := ih hr
      rw [List.length_cons,List.replicate_succ]
      exact congrArg (List.cons lower) he

theorem noBad_normal (xs : List Step) (h : noBad xs) : normal xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases a with
    | lower => exact noBad_lower xs h
    | raise =>
      have hh : noBad xs := by cases xs <;> simpa [noBad] using h
      exact ih hh

theorem noBad_factor (xs : List Step) (h : noBad xs) :
    ∃ a b : Nat, xs = List.replicate a raise ++ List.replicate b lower :=
  normal_factor xs (noBad_normal xs h)

theorem top_word (D a b : Nat) (ha : a ≤ D) (hb : b ≤ D) (hs : a+b=2*D) :
    a=D ∧ b=D := by omega

theorem beyond_top (D a b : Nat) (ha : a ≤ D) (hb : b ≤ D) :
    a+b < 2*D+1 := by omega

-- Any surviving term from source layer i to target j has a unique valley h.
theorem unique_valley (i j k h h' : Int)
    (H : (i-h)+(j-h)=k) (H' : (i-h')+(j-h')=k) : h=h' := by omega

theorem high_layer_valley (D i j k h : Int) (hi : 0 ≤ i ∧ i ≤ D)
    (hj : 0 ≤ j ∧ j ≤ D) (hk : D ≤ k) (hh : 0 ≤ h)
    (H : i+j-k=2*h) : h ≤ i ∧ h ≤ j := by omega

theorem kernel_dimension (D i j k h n r d : Int)
    (hN : i+j-D ≤ n) (hr : r ≤ d) (H : i+j-k=2*h) :
    2*h+(k-D-d) ≤ n-r := by omega

theorem alternating_threshold (D k h n0 d : Int)
    (hn : 2*h+(k-D-d) ≤ n0) (hk : D+d-1 ≤ k) : 2*h-1 ≤ n0 := by omega

theorem hermitian_threshold (D k h n0 d : Int)
    (hn : 2*h+(k-D-d) ≤ n0) (hk : D+d ≤ k) : 2*h ≤ n0 := by omega

theorem symmetric_odd_threshold (D k h n0 : Int)
    (hn : 2*h+(k-D) ≤ n0) (hk : D+1 ≤ k) : 2*h < n0 := by omega

-- Rank of the nonzero triangular layer block is its number of layers.
theorem layer_count (D k : Int) (hD : 0 ≤ D) (hk : D ≤ k ∧ k ≤ 2*D) :
    D-(k-D)+1=2*D-k+1 ∧ 0 < 2*D-k+1 := by omega

theorem triangular_position (D k i j : Int) :
    (i+(D-j) ≥ k) ↔ (i-(k-D) ≥ j) := by omega

#print axioms normal_factor
#print axioms noBad_lower
#print axioms noBad_normal
#print axioms noBad_factor
#print axioms top_word
#print axioms beyond_top
#print axioms unique_valley
#print axioms high_layer_valley
#print axioms kernel_dimension
#print axioms alternating_threshold
#print axioms hermitian_threshold
#print axioms symmetric_odd_threshold
#print axioms layer_count
#print axioms triangular_position
end ModularDualPolar74
