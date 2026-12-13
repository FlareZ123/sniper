import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace OddLCF145

-- A residue indicator for every modulus m, not a finite test.
def hit (m j d : Int) : Bool := decide (j % m = d % m)

theorem hit_shift (m j t d : Int) : hit m (j-t) d = hit m j (d+t) := by
  unfold hit
  apply decide_eq_decide.mpr
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  have h : j-t-d = j-(d+t) := by omega
  rw [h]

theorem hit_small_unique {m j a b : Int} (hm : 7 ≤ m)
    (ha : -3 ≤ a ∧ a ≤ 3) (hb : -3 ≤ b ∧ b ≤ 3)
    (h1 : hit m j a = true) (h2 : hit m j b = true) : a = b := by
  unfold hit at h1 h2
  simp only [decide_eq_true_eq] at h1 h2
  have h : a % m = b % m := h1.symm.trans h2
  by_cases hn : a = b
  · exact hn
  rcases Int.lt_or_gt_of_ne hn with hab | hba
  · have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h.symm
    have hb' : (b-a) % m = b-a := Int.emod_eq_of_lt (by omega) (by omega)
    omega
  · have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h
    have ha' : (a-b) % m = a-b := Int.emod_eq_of_lt (by omega) (by omega)
    omega

inductive Kind where | A | B | C deriving DecidableEq, Repr
open Kind

-- Edge X_i joins e_(i+left X) to o_(i+right X).
def left : Kind → Int | A => 0 | B => 1 | C => 0
def right : Kind → Int | A => 0 | B => 0 | C => 2

def neighbor (m e o : Int) : Bool := hit m o e || hit m o (e-1) || hit m o (e+2)

def selected (m : Int) (X Y : Kind) (d : Int) : Bool :=
  match X, Y with
  | A, A => hit m d (-3) || hit m d 3
  | B, B => hit m d (-2) || hit m d 2
  | C, C => hit m d (-1) || hit m d 1
  | A, B => !(hit m d 0 || hit m d (-1) || hit m d 2 || hit m d (-3))
  | B, A => !(hit m d 0 || hit m d 1 || hit m d (-2) || hit m d 3)
  | A, C => !(hit m d 0 || hit m d 1 || hit m d (-2) || hit m d (-3))
  | C, A => !(hit m d 0 || hit m d (-1) || hit m d 2 || hit m d 3)
  | B, C => !(hit m d 0 || hit m d 1 || hit m d (-1) || hit m d (-2))
  | C, B => !(hit m d 0 || hit m d (-1) || hit m d 1 || hit m d 2)

def remote (m : Int) (X Y : Kind) (d : Int) : Bool :=
  !(hit m (left X) (d+left Y) || hit m (right X) (d+right Y) ||
    neighbor m (left X) (d+right Y) || neighbor m (d+left Y) (right X))

-- All modular comparisons can be expressed using seven propositional atoms.
theorem hit_translate (m a d b : Int) : hit m (d+a) b = hit m d (b-a) := by
  unfold hit
  apply decide_eq_decide.mpr
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  have h : d+a-b = d-(b-a) := by omega
  rw [h]

theorem hit_flip (m a d b : Int) : hit m a (d+b) = hit m d (a-b) := by
  unfold hit
  apply decide_eq_decide.mpr
  rw [eq_comm (a := a % m), Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  have h : d+b-a = d-(a-b) := by omega
  rw [h]

-- The following lemma avoids relying on any congruence implementation or finite range of m.
private theorem hit_cases (m j : Int) (_hm : 7 ≤ m) :
  (hit m j (-3) = false ∧ hit m j (-2) = false ∧ hit m j (-1) = false ∧
   hit m j 0 = false ∧ hit m j 1 = false ∧ hit m j 2 = false ∧ hit m j 3 = false) ∨
  (∃ d : Int, -3 ≤ d ∧ d ≤ 3 ∧ hit m j d = true) := by
  by_cases a : hit m j (-3) = true
  · exact Or.inr ⟨-3, by omega, by omega, a⟩
  by_cases b : hit m j (-2) = true
  · exact Or.inr ⟨-2, by omega, by omega, b⟩
  by_cases c : hit m j (-1) = true
  · exact Or.inr ⟨-1, by omega, by omega, c⟩
  by_cases d : hit m j 0 = true
  · exact Or.inr ⟨0, by omega, by omega, d⟩
  by_cases e : hit m j 1 = true
  · exact Or.inr ⟨1, by omega, by omega, e⟩
  by_cases f : hit m j 2 = true
  · exact Or.inr ⟨2, by omega, by omega, f⟩
  by_cases g : hit m j 3 = true
  · exact Or.inr ⟨3, by omega, by omega, g⟩
  · exact Or.inl ⟨Bool.eq_false_iff.mpr a, Bool.eq_false_iff.mpr b,
      Bool.eq_false_iff.mpr c, Bool.eq_false_iff.mpr d, Bool.eq_false_iff.mpr e,
      Bool.eq_false_iff.mpr f, Bool.eq_false_iff.mpr g⟩

-- On the seven offsets, the indicator agrees with equality to the unique offset hit.
private theorem hit_of_known {m j d a : Int} (hm : 7 ≤ m)
    (hd : -3 ≤ d ∧ d ≤ 3) (ha : -3 ≤ a ∧ a ≤ 3)
    (h : hit m j d = true) : hit m j a = decide (a = d) := by
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  constructor
  · intro h'
    exact hit_small_unique hm ha hd h' h
  · intro h'
    subst a
    exact h

-- Eulerian partner subgraph: e_j incident to A_j, B_(j-1), C_j;
-- o_j incident to A_j, B_j, C_(j-2).
theorem partner_even (m j : Int) (hm : 7 ≤ m) (X : Kind) :
    ((selected m X A j ^^ selected m X B (j-1)) ^^ selected m X C j) = false ∧
    ((selected m X A j ^^ selected m X B j) ^^ selected m X C (j-2)) = false := by
  cases X <;> simp only [selected, hit_shift]
  all_goals
    -- Some shifts create numerals; simplify their integer arithmetic.
    simp only [Int.reduceAdd]
    rcases hit_cases m j hm with h | ⟨d, hl, hu, h⟩
    · rcases h with ⟨a,b,c,d,e,f,g⟩
      simp [a,b,c,d,e,f,g]
    · have a := hit_of_known hm ⟨hl,hu⟩ (a := -3) (by omega) h
      have b := hit_of_known hm ⟨hl,hu⟩ (a := -2) (by omega) h
      have c := hit_of_known hm ⟨hl,hu⟩ (a := -1) (by omega) h
      have d0 := hit_of_known hm ⟨hl,hu⟩ (a := 0) (by omega) h
      have e := hit_of_known hm ⟨hl,hu⟩ (a := 1) (by omega) h
      have f := hit_of_known hm ⟨hl,hu⟩ (a := 2) (by omega) h
      have g := hit_of_known hm ⟨hl,hu⟩ (a := 3) (by omega) h
      have hd : d = -3 ∨ d = -2 ∨ d = -1 ∨ d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
      rcases hd with hd|hd|hd|hd|hd|hd|hd <;> subst d <;> simp [a,b,c,d0,e,f,g]

-- Literal endpoint remoteness (both endpoint equalities and both possible cross-adjacencies).
theorem selected_remote (m d : Int) (hm : 7 ≤ m) (X Y : Kind)
    (hs : selected m X Y d = true) : remote m X Y d = true := by
  have h0 : hit m 0 d = hit m d 0 := by unfold hit; exact decide_eq_decide.mpr eq_comm
  have h1 : hit m 1 d = hit m d 1 := by unfold hit; exact decide_eq_decide.mpr eq_comm
  have h2 : hit m 2 d = hit m d 2 := by unfold hit; exact decide_eq_decide.mpr eq_comm
  cases X <;> cases Y <;> simp only [selected, remote, neighbor, left, right] at *
  all_goals
    simp only [Int.sub_eq_add_neg, Int.add_assoc, Int.reduceAdd, Int.add_zero,
      Int.reduceNeg, hit_flip, hit_translate, h0, h1, h2] at *
    rcases hit_cases m d hm with h | ⟨j, hl, hu, h⟩
    · rcases h with ⟨a,b,c,d0,e,f,g⟩
      simp [a,b,c,d0,e,f,g] at *
    · have a := hit_of_known hm ⟨hl,hu⟩ (a := -3) (by omega) h
      have b := hit_of_known hm ⟨hl,hu⟩ (a := -2) (by omega) h
      have c := hit_of_known hm ⟨hl,hu⟩ (a := -1) (by omega) h
      have d0 := hit_of_known hm ⟨hl,hu⟩ (a := 0) (by omega) h
      have e := hit_of_known hm ⟨hl,hu⟩ (a := 1) (by omega) h
      have f := hit_of_known hm ⟨hl,hu⟩ (a := 2) (by omega) h
      have g := hit_of_known hm ⟨hl,hu⟩ (a := 3) (by omega) h
      have hj : j = -3 ∨ j = -2 ∨ j = -1 ∨ j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
      rcases hj with hj|hj|hj|hj|hj|hj|hj <;> subst j <;> simp [a,b,c,d0,e,f,g] at *

-- Symmetry of the selected unordered pair relation.
theorem hit_neg (m j d : Int) : hit m (-j) d = hit m j (-d) := by
  unfold hit
  apply decide_eq_decide.mpr
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  rw [← Int.dvd_iff_emod_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  have h : -j-d = -(j-(-d)) := by omega
  rw [h, Int.dvd_neg]

theorem selected_symm (m d : Int) (X Y : Kind) :
    selected m X Y d = selected m Y X (-d) := by
  cases X <;> cases Y <;> simp [selected, hit_neg, Bool.or_comm, Bool.or_left_comm, Bool.or_assoc]

-- Four endpoint comparisons, modulo two, express convex-chord interlacement.
def countLT (a b : Nat) : Nat := if a < b then 1 else 0

def between (x a b : Nat) : Prop := (a < x ∧ x < b) ∨ (b < x ∧ x < a)

def alternates (a b c d : Nat) : Prop :=
    (between c a b ∧ ¬ between d a b) ∨ (between d a b ∧ ¬ between c a b)

theorem alternation_parity (a b c d : Nat)
    (_hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    ((countLT a c + countLT a d + countLT b c + countLT b d) % 2 = 1) ↔
    alternates a b c d := by
  unfold countLT alternates between
  split <;> split <;> split <;> split <;> omega

#print axioms hit_shift
#print axioms hit_small_unique
#print axioms partner_even
#print axioms selected_remote
#print axioms selected_symm
#print axioms alternation_parity
end OddLCF145
