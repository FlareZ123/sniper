import Std

namespace PathBurningAgent23

def bit : Bool → Nat | false => 0 | true => 1

def active : List Bool → Nat
  | [] => 0
  | b :: bs => bit b + active bs

def unhitFrom (p : Bool) : List Bool → Nat
  | [] => if p then 0 else 1
  | b :: bs => (if p || b then 0 else 1) + unhitFrom b bs

def doubleFrom (p : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => (if p && b then 1 else 0) + doubleFrom b bs

-- The right endpoint is padded by false; the left one is supplied by p.
theorem singleton_balance (p : Bool) (xs : List Bool) :
    unhitFrom p xs + 2 * active xs + bit p = xs.length + 1 + doubleFrom p xs := by
  induction xs generalizing p with
  | nil => cases p <;> decide
  | cons b bs ih =>
    have h := ih b
    cases p <;> cases b <;> simp [unhitFrom, active, bit, doubleFrom] at * <;> omega

def defectsFrom (p : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => (if p == b then 1 else 0) + defectsFrom b bs

def defects : List Bool → Nat
  | [] => 0
  | b :: bs => defectsFrom b bs

theorem defects_le_unhit_double (p : Bool) (xs : List Bool) :
    defectsFrom p xs ≤ unhitFrom p xs + doubleFrom p xs := by
  induction xs generalizing p with
  | nil => cases p <;> decide
  | cons b bs ih =>
    have h := ih b
    cases p <;> cases b <;> simp [defectsFrom, unhitFrom, doubleFrom] at * <;> omega

theorem defects_tail (p : Bool) (xs : List Bool) : defects xs ≤ defectsFrom p xs := by
  cases xs with
  | nil => simp [defects, defectsFrom]
  | cons b bs => simp [defects, defectsFrom]

theorem defectsFrom_append (p : Bool) (xs ys : List Bool) :
    defectsFrom p xs + defects ys ≤ defectsFrom p (xs ++ ys) := by
  induction xs generalizing p with
  | nil => simpa [defectsFrom] using defects_tail p ys
  | cons b bs ih =>
    simp only [List.cons_append, defectsFrom]
    have h := ih b
    omega

theorem defects_append (xs ys : List Bool) : defects xs + defects ys ≤ defects (xs ++ ys) := by
  cases xs with
  | nil => simp [defects]
  | cons b bs => simpa [defects] using defectsFrom_append b bs ys

def badCount : List (List Bool) → Nat
  | [] => 0
  | xs :: xss => (if defects xs = 0 then 0 else 1) + badCount xss

theorem bad_count_bound (blocks : List (List Bool)) : badCount blocks ≤ defects blocks.flatten := by
  induction blocks with
  | nil => decide
  | cons xs xss ih =>
    have h := defects_append xs xss.flatten
    simp only [badCount, List.flatten_cons]
    split <;> omega

def flattenPairs : List (Bool × Bool) → List Bool
  | [] => []
  | (a,b) :: ps => a :: b :: flattenPairs ps

def missingPairs : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b) :: ps => (if a || b then 0 else 1) + missingPairs ps

theorem missing_bound (p : Bool) (ps : List (Bool × Bool)) :
    missingPairs ps ≤ unhitFrom p (flattenPairs ps) := by
  induction ps generalizing p with
  | nil => cases p <;> decide
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    have h := ih b
    cases p <;> cases a <;> cases b <;> simp [missingPairs, flattenPairs, unhitFrom] at * <;> omega

def consistent (t : Bool) (ps : List (Bool × Bool)) : Prop :=
  ∀ ab ∈ ps, ab.1 = t ∧ ab.2 = !t

theorem consistent_from (p : Bool) (ps : List (Bool × Bool))
    (h : defectsFrom p (flattenPairs ps) = 0) : consistent (!p) ps := by
  induction ps generalizing p with
  | nil => simp [consistent]
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    cases p <;> cases a <;> cases b <;> simp [flattenPairs, defectsFrom] at h
    · have h' := ih false h
      simp [consistent] at h' ⊢
      exact h'
    · have h' := ih true h
      simp [consistent] at h' ⊢
      exact h'

theorem zero_defects_consistent (ps : List (Bool × Bool))
    (h : defects (flattenPairs ps) = 0) : ∃ t, consistent t ps := by
  cases ps with
  | nil => exact ⟨false, by simp [consistent]⟩
  | cons ab ps =>
    rcases ab with ⟨a,b⟩
    cases a <;> cases b <;> simp [defects, flattenPairs, defectsFrom] at h
    · refine ⟨false, ?_⟩
      have h' := consistent_from true ps h
      simp [consistent] at h' ⊢
      exact h'
    · refine ⟨true, ?_⟩
      have h' := consistent_from false ps h
      simp [consistent] at h' ⊢
      exact h'

theorem global_bound (P A T V Z C : Nat)
    (balance : P + 2*A = 2*T+V+Z) (hP : P ≤ V+C) (hA : A ≤ T+C) : Z ≤ 3*C := by omega

theorem stage_bound (P Q Z V C S : Nat)
    (hP : P ≤ V+C) (hQ : Q ≤ P) (hZ : Z ≤ 3*C) (hS : S ≤ Q+Z) : S ≤ V+4*C := by omega

theorem impossible_shorter (P A T V Z s : Nat)
    (balance : P+2*A = 2*T+V+Z) (hP : P+s ≤ V) (hA : A+s ≤ T) (hs : 0 < s) : False := by omega

theorem suffix_contradiction (R D C later : Nat)
    (_hD : D ≤ later) (hcap : 3*R+later-D ≤ 2*R+later+C)
    (h : R > D+C) : False := by omega

theorem missing_threshold (D Q P V C : Nat)
    (hD : D ≤ Q) (hQ : Q ≤ P) (hP : P ≤ V+C) : D+C < V+2*C+1 := by omega

theorem clean_stage_contradiction (S V C L : Nat) (hs : S ≤ V+4*C) (h : L ≤ S)
    (hl : L=V+4*C+1) : False := by omega

theorem gap_stage_contradiction (S V C m : Nat)
    (hS : S ≤ V+4*C) (hV : V ≤ 3*m) (hC : C=m) (h : 7*m < S) : False := by omega

theorem quadratic_size (m L V R N : Nat) (hm : 1 ≤ m) (hV : V ≤ 3*m)
    (hR : R=V+2*m+1) (hN : N=12*m*L*R+V) : N ≤ (72*L+3)*m*m := by
  have hR' : R ≤ 6*m := by omega
  have hVR : V ≤ 3*m*m := by
    have hh := Nat.mul_le_mul_left (3*m) hm
    simpa using Nat.le_trans hV (by simpa using hh)
  calc
    N = 12*m*L*R+V := hN
    _ ≤ 12*m*L*(6*m)+3*m*m := Nat.add_le_add (Nat.mul_le_mul_left _ hR') hVR
    _ = (72*L+3)*m*m := by simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

#print axioms singleton_balance
#print axioms defects_le_unhit_double
#print axioms defects_append
#print axioms bad_count_bound
#print axioms missing_bound
#print axioms consistent_from
#print axioms zero_defects_consistent
#print axioms global_bound
#print axioms stage_bound
#print axioms impossible_shorter
#print axioms suffix_contradiction
#print axioms missing_threshold
#print axioms clean_stage_contradiction
#print axioms gap_stage_contradiction
#print axioms quadratic_size

end PathBurningAgent23
