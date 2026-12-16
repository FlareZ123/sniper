import Std

inductive ScoreToken where
  | aPlus
  | bMinusTwo
  | separator
  deriving DecidableEq, Repr

open ScoreToken

/-- Injective token-monoid encoding of binary words. -/
def liftScoreWord : List Bool → List ScoreToken
  | [] => []
  | false :: xs => aPlus :: liftScoreWord xs
  | true :: xs => bMinusTwo :: separator :: liftScoreWord xs

def tokenWeight : ScoreToken → Int
  | aPlus => 1
  | bMinusTwo => -2
  | separator => 0

def tokenScore : List ScoreToken → Int
  | [] => 0
  | t :: ts => tokenWeight t + tokenScore ts

/-- The critical score S(w)=#a-2#b=3A(w)-2|w|. -/
def binaryScore : List Bool → Int
  | [] => 0
  | false :: xs => 1 + binaryScore xs
  | true :: xs => -2 + binaryScore xs

theorem liftScoreWord_injective (xs ys : List Bool) :
    liftScoreWord xs = liftScoreWord ys → xs = ys := by
  induction xs generalizing ys with
  | nil =>
      intro h
      cases ys <;> simp [liftScoreWord] at h ⊢
  | cons x xs ih =>
      intro h
      cases x with
      | false =>
          cases ys with
          | nil => simp [liftScoreWord] at h
          | cons y ys =>
              cases y with
              | false =>
                  simp [liftScoreWord] at h
                  have h' := ih ys h
                  simp [h']
              | true => simp [liftScoreWord] at h
      | true =>
          cases ys with
          | nil => simp [liftScoreWord] at h
          | cons y ys =>
              cases y with
              | false => simp [liftScoreWord] at h
              | true =>
                  simp [liftScoreWord] at h
                  have h' := ih ys h
                  simp [h']

theorem liftScoreWord_preserves_score (xs : List Bool) :
    tokenScore (liftScoreWord xs) = binaryScore xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      cases x <;> simp [liftScoreWord, tokenScore, tokenWeight, binaryScore, ih]

def countA : List Bool → Nat
  | [] => 0
  | false :: xs => countA xs + 1
  | true :: xs => countA xs

def wordLength : List Bool → Nat
  | [] => 0
  | _ :: xs => wordLength xs + 1

theorem binaryScore_formula (xs : List Bool) :
    binaryScore xs =
      (3 : Int) * Int.ofNat (countA xs) -
        2 * Int.ofNat (wordLength xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      cases x <;>
        simp [binaryScore, countA, wordLength, ih, Int.ofNat_add] <;> omega

theorem liftedScore_formula (xs : List Bool) :
    tokenScore (liftScoreWord xs) =
      (3 : Int) * Int.ofNat (countA xs) -
        2 * Int.ofNat (wordLength xs) := by
  rw [liftScoreWord_preserves_score, binaryScore_formula]
