import Lean

/-- A five-letter binary word, with 0 = label 1 and 1 = label 2.
The low-order bit is the leftmost position. -/
def bit (w i : Nat) : Nat := w / (2 ^ i) % 2

def has1221 (w : Nat) : Bool :=
  (List.range 5).any fun i =>
    (List.range 5).any fun j =>
      (List.range 5).any fun h =>
        (List.range 5).any fun l =>
          decide (i < j && j < h && h < l) &&
          (bit w i == 0) && (bit w j == 1) &&
          (bit w h == 1) && (bit w l == 0)

def hasConstrainedPosition (w : Nat) : Bool :=
  (List.range 5).any fun i =>
    (List.range 5).any fun p =>
      (List.range 5).any fun j =>
        decide (i < p && p < j) &&
        (bit w i == 0) && (bit w p == 1) && (bit w j == 0)

def isEndpoint (w p : Nat) : Bool :=
  ((List.range p).all fun i => bit w i != bit w p) ||
  ((List.range (4 - p)).all fun j => bit w (p + 1 + j) != bit w p)

def hasConstrainedEndpoint (w : Nat) : Bool :=
  (List.range 5).any fun i =>
    (List.range 5).any fun p =>
      (List.range 5).any fun j =>
        decide (i < p && p < j) &&
        (bit w i == 0) && (bit w p == 1) && (bit w j == 0) &&
        isEndpoint w p

def primitiveTwoLetter (w : Nat) : Bool :=
  ((List.range 5).countP (fun i => bit w i == 0) >= 2) &&
  ((List.range 5).countP (fun i => bit w i == 1) >= 2)

def primitiveAvoiderC0 (w : Nat) : Bool :=
  primitiveTwoLetter w && !has1221 w && !hasConstrainedPosition w

/-- The unique k=2 saturated event diagram: root 2 at the exterior
positions and the ordered nonroot triple (1,2,1) internally. -/
def saturatedTripleTwo (w : Nat) : Bool :=
  (bit w 0 == 1) && (bit w 1 == 0) && (bit w 2 == 1) &&
  (bit w 3 == 0) && (bit w 4 == 1)

def primitiveC0Words : List Nat :=
  (List.range 32).filter primitiveAvoiderC0

def primitiveC1Words : List Nat :=
  (List.range 32).filter fun w =>
    primitiveTwoLetter w && !has1221 w && hasConstrainedPosition w

def saturatedTripleWords : List Nat :=
  (List.range 32).filter saturatedTripleTwo

def primitiveAugmentedWords : List Nat :=
  (List.range 32).filter fun w =>
    primitiveTwoLetter w && !has1221 w &&
    hasConstrainedPosition w && !hasConstrainedEndpoint w

def saturatedC1Words : List Nat :=
  saturatedTripleWords.filter hasConstrainedEndpoint

theorem primitive_c0_length5_count : primitiveC0Words.length = 7 := by
  decide

theorem primitive_c1_length5_count : primitiveC1Words.length = 7 := by
  decide

theorem saturated_triple_length5_count : saturatedTripleWords.length = 1 := by
  decide

theorem primitive_augmented_length5_count : primitiveAugmentedWords.length = 1 := by
  decide

theorem saturated_c1_endpoint_count_zero : saturatedC1Words.length = 0 := by
  decide

theorem saturated_word_has_agent16_constraint : hasConstrainedPosition 21 = true := by
  decide

theorem saturated_word_has_no_agent65_constrained_endpoint : hasConstrainedEndpoint 21 = false := by
  decide

theorem c0_egf_coefficient_mismatch : primitiveC0Words.length ≠ saturatedTripleWords.length := by
  decide

theorem primitive_c0_words_exact : primitiveC0Words = [3, 7, 17, 19, 24, 25, 28] := by
  decide

theorem primitive_c1_words_exact : primitiveC1Words = [5, 9, 11, 18, 20, 21, 26] := by
  decide

theorem saturated_triple_words_exact : saturatedTripleWords = [21] := by
  decide

theorem primitive_augmented_words_exact : primitiveAugmentedWords = [21] := by
  decide

theorem saturated_c1_words_exact : saturatedC1Words = [] := by
  decide
