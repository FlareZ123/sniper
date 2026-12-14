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

def tokenScore (xs : List ScoreToken) : Int :=
  (xs.map tokenWeight).foldl (· + ·) 0

/-- The critical score S(w)=#a-2#b=3A(w)-2|w|. -/
def binaryScore : List Bool → Int
  | [] => 0
  | false :: xs => 1 + binaryScore xs
  | true :: xs => -2 + binaryScore xs

theorem liftScoreWord_injective :
    ∀ xs ys, liftScoreWord xs = liftScoreWord ys → xs = ys := by
  intro xs
  induction xs with
  | nil =>
      intro ys h
      cases ys <;> simp [liftScoreWord] at h ⊢
  | cons x xs ih =>
      intro ys h
      cases ys with
      | nil => simp [liftScoreWord] at h
      | cons y ys =>
          cases x <;> cases y <;> simp [liftScoreWord] at h
          · simp [ih ys h]
          · cases h
          · cases h
          · simp [ih ys h]

theorem liftScoreWord_preserves_score (xs : List Bool) :
    tokenScore (liftScoreWord xs) = binaryScore xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      cases x <;> simp [liftScoreWord, tokenScore, tokenWeight, binaryScore, ih]
