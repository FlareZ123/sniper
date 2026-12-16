import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace GesselReview126

def same (a b : Bool) : Nat := if a = b then 1 else 0

def defects : List Bool → Nat
  | a :: b :: xs => same a b + defects (b :: xs)
  | _ => 0

def removeAt : List Bool → Nat → List Bool
  | [], _ => []
  | _ :: xs, 0 => xs
  | x :: xs, i+1 => x :: removeAt xs i

theorem same_le_one (a b : Bool) : same a b ≤ 1 := by
  cases a <;> cases b <;> decide

theorem local_deletion (a b c : Bool) :
    same a b + same b c ≤ same a c + 1 := by
  cases a <;> cases b <;> cases c <;> decide

theorem defects_remove_one (xs : List Bool) (i : Nat) :
    defects xs ≤ defects (removeAt xs i) + 1 := by
  induction xs generalizing i with
  | nil => simp [defects, removeAt]
  | cons a xs ih =>
    cases xs with
    | nil => cases i <;> simp [defects, removeAt]
    | cons b ys =>
      cases i with
      | zero =>
        simp only [removeAt, defects]
        have h := same_le_one a b
        omega
      | succ i =>
        cases i with
        | zero =>
          cases ys with
          | nil =>
            simp [removeAt, defects, same_le_one]
          | cons c zs =>
            simp only [removeAt, defects]
            have h := local_deletion a b c
            omega
        | succ i =>
          simp only [removeAt, defects]
          have h := ih (i+1)
          simp only [removeAt] at h
          omega

def removeMany (xs : List Bool) : List Nat → List Bool
  | [] => xs
  | i :: is => removeMany (removeAt xs i) is

theorem defects_remove_many (xs : List Bool) (is : List Nat) :
    defects xs ≤ defects (removeMany xs is) + is.length := by
  induction is generalizing xs with
  | nil => simp [removeMany]
  | cons i is ih =>
    have h := defects_remove_one xs i
    have g := ih (removeAt xs i)
    simp only [removeMany, List.length_cons]
    omega

-- A weighted Gram reduction. Each term is (weight, x, y), with the
-- positive rational weight 1/z_nu in the actual character identity.
def gram (terms : List (Rat × Rat × Rat)) : Rat :=
  (terms.map fun (w,x,y) => w*x*y).sum

def diagX (terms : List (Rat × Rat × Rat)) : Rat :=
  (terms.map fun (w,x,_) => w*x^2).sum

def diagY (terms : List (Rat × Rat × Rat)) : Rat :=
  (terms.map fun (w,_,y) => w*y^2).sum

def gap (terms : List (Rat × Rat × Rat)) : Rat :=
  (terms.map fun (w,x,y) => w*(x-y)^2).sum

theorem gram_gap (terms : List (Rat × Rat × Rat)) :
    diagX terms + diagY terms - 2*gram terms = gap terms := by
  induction terms with
  | nil => simp [diagX, diagY, gram, gap] <;> grind
  | cons t ts ih =>
    rcases t with ⟨w,x,y⟩
    simp [diagX, diagY, gram, gap] at ih ⊢
    grind

theorem gap_nonneg (terms : List (Rat × Rat × Rat))
    (hw : ∀ t ∈ terms, 0 ≤ t.1) : 0 ≤ gap terms := by
  induction terms with
  | nil => simp [gap]
  | cons t ts ih =>
    rcases t with ⟨w,x,y⟩
    have hp : 0 ≤ w := hw (w,x,y) (by simp)
    have ht : 0 ≤ gap ts := ih (fun t h => hw t (by simp [h]))
    have hs : 0 ≤ (x-y)^2 := by
      by_cases h : 0 ≤ x-y
      · have := Rat.mul_nonneg h h
        grind
      · have h' : 0 ≤ y-x := by grind
        have := Rat.mul_nonneg h' h'
        grind
    have hh := Rat.mul_nonneg hp hs
    simp [gap] at ht ⊢
    grind

theorem gram_upper (terms : List (Rat × Rat × Rat)) (M : Rat)
    (hw : ∀ t ∈ terms, 0 ≤ t.1)
    (hx : diagX terms ≤ M) (hy : diagY terms ≤ M) : gram terms ≤ M := by
  have h := gram_gap terms
  have g := gap_nonneg terms hw
  grind

theorem gram_strict (terms : List (Rat × Rat × Rat)) (M : Rat)
    (hw : ∀ t ∈ terms, 0 ≤ t.1)
    (hx : diagX terms < M) (hy : diagY terms ≤ M) : gram terms < M := by
  have h := gram_gap terms
  have g := gap_nonneg terms hw
  grind

theorem gap_pos (terms : List (Rat × Rat × Rat))
    (hw : ∀ t ∈ terms, 0 ≤ t.1)
    (hd : ∃ t ∈ terms, 0 < t.1 ∧ t.2.1 ≠ t.2.2) : 0 < gap terms := by
  induction terms with
  | nil => simp at hd
  | cons t ts ih =>
    rcases t with ⟨w,x,y⟩
    have hp : 0 ≤ w := hw (w,x,y) (by simp)
    have htail : ∀ t ∈ ts, 0 ≤ t.1 := fun t h => hw t (by simp [h])
    have hn : 0 ≤ gap ts := gap_nonneg ts htail
    rcases hd with ⟨z,hz,hpos,hdiff⟩
    simp only [List.mem_cons] at hz
    rcases hz with h | h
    · subst z
      have hs : 0 < (x-y)^2 := by
        by_cases hxy : 0 < x-y
        · exact Rat.pow_pos hxy
        · have h' : 0 < y-x := by grind
          have hh : 0 < (y-x)^2 := Rat.pow_pos h'
          grind
      have hwp := Rat.mul_pos hpos hs
      simp [gap] at hn ⊢
      grind
    · have htailpos : 0 < gap ts := ih htail ⟨z,h,hpos,hdiff⟩
      have hs : 0 ≤ (x-y)^2 := by
        by_cases h : 0 ≤ x-y
        · have := Rat.mul_nonneg h h
          grind
        · have h' : 0 ≤ y-x := by grind
          have := Rat.mul_nonneg h' h'
          grind
      have hwp := Rat.mul_nonneg hp hs
      simp [gap] at htailpos ⊢
      grind

theorem gram_distinct_strict (terms : List (Rat × Rat × Rat)) (M : Rat)
    (hw : ∀ t ∈ terms, 0 ≤ t.1)
    (hx : diagX terms ≤ M) (hy : diagY terms ≤ M)
    (hd : ∃ t ∈ terms, 0 < t.1 ∧ t.2.1 ≠ t.2.2) : gram terms < M := by
  have h := gram_gap terms
  have g := gap_pos terms hw hd
  grind

#print axioms gap_pos
#print axioms gram_distinct_strict
#print axioms gram_gap
#print axioms gap_nonneg
#print axioms gram_upper
#print axioms gram_strict
#print axioms defects_remove_one
#print axioms defects_remove_many
end GesselReview126
