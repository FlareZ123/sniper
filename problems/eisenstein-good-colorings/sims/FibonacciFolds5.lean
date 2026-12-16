import Std

/- The exact arithmetic of the slow Euclidean tree. This file does not
   formalize the geometric necklace decomposition or real-norm estimates. -/
namespace FibonacciFolds5

inductive Step where
  | left | right
  deriving DecidableEq, Repr

structure State where
  a : Int
  b : Int
  f : Int
  defect : Int
  deriving DecidableEq, Repr

def root : State := ⟨1, 1, 7, 0⟩

def advance (s : State) (d : Step) : State :=
  match d with
  | .left => ⟨s.a, s.a + s.b, s.f + 2 * (2*s.a+s.b), s.defect + (s.b-s.a)⟩
  | .right => ⟨s.b, s.a + s.b, s.f + 2 * (s.a+2*s.b), s.defect⟩

def eval (w : List Step) : State :=
  w.foldl advance root

def Good (s : State) : Prop :=
  0 < s.a ∧ s.a ≤ s.b ∧ 0 ≤ s.defect ∧
  s.f = 4*s.a+6*s.b+2*s.defect-3

theorem root_good : Good root := by unfold Good root; decide

theorem advance_good (s : State) (d : Step) (h : Good s) : Good (advance s d) := by
  cases d <;> simp [Good, advance] at h ⊢ <;> omega

theorem foldl_good (w : List Step) (s : State) (h : Good s) : Good (w.foldl advance s) := by
  induction w generalizing s with
  | nil => exact h
  | cons d w ih =>
    exact ih (advance s d) (advance_good s d h)

theorem word_good (w : List Step) : Good (eval w) := foldl_good w root root_good

theorem right_defect (s : State) : (advance s .right).defect = s.defect := rfl

theorem left_defect (s : State) : (advance s .left).defect = s.defect + s.b - s.a := by
  simp [advance]; omega

theorem left_positive_defect (s : State) (h : Good s) (h' : s.a < s.b) :
    0 < (advance s .left).defect := by
  simp [Good] at h
  simp [advance]; omega

theorem advance_strict (s : State) (d : Step) (h : Good s) :
    (advance s d).a < (advance s d).b ∧ s.b < (advance s d).b := by
  cases d <;> simp [Good, advance] at h ⊢ <;> omega

theorem advance_defect_mono (s : State) (d : Step) (h : Good s) :
    s.defect ≤ (advance s d).defect := by
  cases d <;> simp [Good, advance] at h ⊢ <;> omega

theorem foldl_defect_mono (w : List Step) (s : State) (h : Good s) :
    s.defect ≤ (w.foldl advance s).defect := by
  induction w generalizing s with
  | nil => simp
  | cons d w ih =>
    have h1 := advance_defect_mono s d h
    have h2 := ih (advance s d) (advance_good s d h)
    simp [List.foldl_cons]; omega

theorem zero_tail_all_right (w : List Step) (s : State) (h : Good s)
    (hs : s.a < s.b) (hz : (w.foldl advance s).defect = 0) :
    w = List.replicate w.length .right := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih =>
    have h2 := advance_good s d h
    have h3 := foldl_defect_mono w (advance s d) h2
    have hs2 := (advance_strict s d h).1
    have hw := ih (advance s d) h2 hs2 hz
    cases d with
    | left =>
      have hp := left_positive_defect s h hs
      simp [List.foldl_cons] at hz
      omega
    | right =>
      simpa only [List.length_cons, List.replicate_succ] using congrArg (List.cons Step.right) hw

theorem first_step_equal : advance root .left = advance root .right := rfl

theorem zero_defect_fibonacci (w : List Step) (hz : (eval w).defect = 0) :
    eval w = eval (List.replicate w.length .right) := by
  cases w with
  | nil => rfl
  | cons d w =>
    have h1 := advance_good root d root_good
    have h2 := (advance_strict root d root_good).1
    have hw := zero_tail_all_right w (advance root d) h1 h2 hz
    simp only [eval, List.foldl_cons, List.length_cons, List.replicate_succ]
    have he : advance root d = advance root .right := by cases d <;> rfl
    calc
      w.foldl advance (advance root d) = w.foldl advance (advance root .right) := by rw [he]
      _ = (List.replicate w.length .right).foldl advance (advance root .right) := congrArg (fun l => l.foldl advance (advance root .right)) hw

def normSq (a b : Int) : Int := a*a+a*b+b*b

theorem right_norm_gap (a b : Int) :
    3*normSq b (a+b)-7*normSq a b = 2*(b-a)*(2*a+b) := by
  unfold normSq
  grind

theorem right_norm_growth (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) :
    7*normSq a b ≤ 3*normSq b (a+b) := by
  have h : 0 ≤ 2*(b-a)*(2*a+b) := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have he := right_norm_gap a b
  omega

theorem scalar_constants :
    9*9 > 16*5 ∧ 3*3*3*25 < 26*26 ∧
    54*28 > 41*35 ∧ 3*4*4 < 7*7 ∧ 7*4 > 3*9 := by decide

theorem defect_surplus (D : Int) (h : 1 ≤ D) : 25*D-66 ≥ -41 := by omega

theorem high_defect_surplus (D : Int) (h : 3 ≤ D) : 25*D-66 > 0 := by omega

#eval eval [.right, .right, .right]
#print axioms word_good
#print axioms zero_defect_fibonacci
#print axioms right_norm_growth
#print axioms scalar_constants
#print axioms defect_surplus
#print axioms high_defect_surplus
end FibonacciFolds5
