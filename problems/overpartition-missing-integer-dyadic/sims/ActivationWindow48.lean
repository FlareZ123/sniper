import Std

def windowWeight (Q d : Nat) : Nat :=
  if d ≤ Q then 8 else if d ≤ Q + 7 then Q + 8 - d else 0

def windowParity (Q d : Nat) : Nat :=
  if d ≤ Q then 0 else if d ≤ Q + 7 then (Q + 8 - d) % 2 else 0

def truncatedWeight (L d : Nat) : Nat :=
  if d ≤ L then L + 1 - d else 0

def truncatedParity (L d : Nat) : Nat :=
  if d ≤ L then (L + 1 - d) % 2 else 0

theorem windowWeight_parity (Q d : Nat) :
    windowWeight Q d % 2 = windowParity Q d := by
  by_cases h1 : d ≤ Q
  · simp [windowWeight, windowParity, h1]
  · by_cases h2 : d ≤ Q + 7
    · simp [windowWeight, windowParity, h1, h2]
    · simp [windowWeight, windowParity, h1, h2]

theorem truncatedWeight_parity (L d : Nat) :
    truncatedWeight L d % 2 = truncatedParity L d := by
  by_cases h : d ≤ L
  · simp [truncatedWeight, truncatedParity, h]
  · simp [truncatedWeight, truncatedParity, h]

#print axioms windowWeight_parity
#print axioms truncatedWeight_parity
